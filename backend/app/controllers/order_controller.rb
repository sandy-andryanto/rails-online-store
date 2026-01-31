=begin
 * This file is part of the Sandy Andryanto Blog Application.
 *
 * @author     Sandy Andryanto <sandy.andryanto.official@gmail.com>
 * @copyright  2025
 *
 * For the full copyright and license information,
 * please view the LICENSE.md file that was distributed
 * with this source code.
=end

class OrderController < ApplicationController

  before_action :authorize_request

  def session

    user = @current_user
    order = Order.where("user_id = ? AND status  = 0", user.id).order('id DESC').limit(1).first
    order_id = 0

    if order != nil
      order_id = order.id
    end

    carts = OrderDetail
      .joins("INNER JOIN products_inventories ON products_inventories.id = orders_details.inventory_id")
      .joins("INNER JOIN products ON products.id = products_inventories.product_id")
      .select(
        "orders_details.id",
        "products.name",
        "products.image",
        "orders_details.price",
        "orders_details.qty",
        "orders_details.total"
      )
      .where(order_id: order_id)

    whislists = Product
      .joins("INNER JOIN products_whishlists ON products_whishlists.product_id = products.id")
      .select("products.image, products.name, products.price")
      .where("products_whishlists.user_id = ? ", user.id)
      .select(
        "products.id",
        "products.name",
        "products.image",
        "products.price",
      )

    response = { 
      order: order,
      whislists: whislists,
      carts: carts
    }

    render :json => response, :status => :ok
    return
  end

  def wishlist

    id = params[:id]
    user = @current_user

    existing_ids = user.product_whishlist.pluck(:product_id)
    ids_to_add = [id].map(&:to_i) - existing_ids
    ids_to_add.each do |pid|
      user.product_whishlist.create(product_id: pid)
    end

    user.save()

    activity = Activity.new(
        :user_id => user.id,
        :subject => "Add Wishlist",
        :event=> "Add Product To Wishlist",
        :description => "Your has been added product to your wishlist."
    )
    activity.save!

    render :json => { message: 'ok' }, :status => :ok
    return
  end

  def list_cart

    id = params[:id]
    topRating = Product.where('status = 1 AND published_at <= NOW()').order('total_rating DESC').limit(1).first
    images = ProductImage.where('product_id = ? ', id).order('sort ASC')
    inventories = ProductInventory.where('product_id = ? ', id)
    sizes = Size.where('status = 1').order('name ASC')
    colours = Size.where('status = 1').order('name ASC')
    getProduct = Product.where('id = ? ', id)
    getTopSellings = Product.where('status = 1 AND published_at <= NOW() AND id != ?', id).limit(3).order('total_order DESC')

    getProduct = getProduct.map do |row|
      categories_names = row.categories.map(&:name)
      randValue = rand(1..2)
      row.attributes.merge(
        "price_old" => row.price + (row.price * 0.05),
        "categories" => categories_names,
        "is_newest"=> randValue == 1,
        "is_discount"=> randValue == 2,
        "total_rating"=> (((row.total_rating.to_f / topRating.total_rating.to_f) * 100) / 20).floor
      )
    end

    getTopSellings = getTopSellings.map do |row|
      categories_names = row.categories.map(&:name)
      randValue = rand(1..2)
      row.attributes.merge(
        "price_old" => row.price + (row.price * 0.05),
        "categories" => categories_names,
        "is_newest"=> randValue == 1,
        "is_discount"=> randValue == 2,
        "total_rating"=> (((row.total_rating.to_f / topRating.total_rating.to_f) * 100) / 20).floor
      )
    end

    payload = {
      images: images,
      product: getProduct[0],
      productRelated: getTopSellings,
      sizes: sizes,
      colours: colours,
      inventories: inventories
    }

    render :json => payload, :status => :ok
    return
  end

  def create_cart

    product_id = params[:id]
    user = @current_user

    if(!params.has_key?(:size_id))
        payload = {
            message: "The field 'size_id' can not be empty!",
            status: false,
            data: nil
        }
        render :json => payload, :status => :bad_request
        return
    end

    if(!params.has_key?(:colour_id))
        payload = {
            message: "The field 'colour_id' can not be empty!",
            status: false,
            data: nil
        }
        render :json => payload, :status => :bad_request
        return
    end

    qty = params[:qty].to_i
    order = Order.where("user_id = ? AND status  = 0", user.id).order('id DESC').limit(1).first
    product =  Product.where("id = ?", product_id).order('id DESC').limit(1).first
    payment =  Payment.where("status = 1").limit(1).first
    price = product.price.to_f
    tick = (Time.now.to_f * 1000).to_i
    total = price * qty

    inventory = ProductInventory.where("product_id = ? AND size_id = ? AND colour_id = ?", product_id, params[:size_id], params[:colour_id])
      .order('id DESC')
      .limit(1)
      .first

    if (inventory != nil)

      if(order == nil)
        order = Order.new(
            :payment_id=> payment.id,
            :user_id => user.id,
            :invoice_number=> tick.to_s,
            :total_item=> qty,
            :subtotal => total,
            :total_paid => total,
            :status => 0
        )
        order.save!
      else
        order.total_item = order.total_item + qty
        order.subtotal = order.subtotal + total
        order.total_paid = order.total_paid + total
        order.save()
      end

      detail = OrderDetail.where("order_id = ? AND inventory_id = ?", order.id, inventory.id)
        .order('id DESC')
        .limit(1)
        .first

      if (detail == nil)
        dd = OrderDetail.new(
          :order_id=> order.id,
          :inventory_id => inventory.id,
          :price => price,
          :qty => qty,
          :total => total,
          :status => 1
        )
        dd.save!
      else
        detail.status = 1
        detail.qty = detail.qty + qty
        detail.total = detail.total + total
        detail.save()
      end

      existing_ids = order.order_cart.pluck(:product_id)
      ids_to_add = [product_id].map(&:to_i) - existing_ids

      if ids_to_add.length > 0
        ids_to_add.each do |pid|
          order.order_cart.create(product_id: pid)
        end
      end

      activity = Activity.new(
          :user_id => user.id,
          :subject => "Add Cart",
          :event=> "Add Product To Cart",
          :description => "Your has been added product to cart."
      )
      activity.save!

    end

    render :json => { message: 'ok' }, :status => :ok
    return
  end

  def order_review
    product_id = params[:id]
    reviews  = ProductReview.where('product_id = ? ', product_id)
      .joins("INNER JOIN users ON users.id = products_reviewers.user_id")
      .select(
        "products_reviewers.id",
        "users.first_name",
        "users.last_name",
        "products_reviewers.rating",
        "products_reviewers.review",
        "products_reviewers.created_at"
      )
      .order("products_reviewers.id DESC")

    topRating  = ProductReview.where('product_id = ? ', product_id)
      .order("rating DESC")
      .limit(1)
      .first

    reviews = reviews.map do |row|
      row.attributes.merge(
        "reviewer"=> row.first_name+" "+row.last_name,
        "rating_index"=> (((row.rating.to_f / topRating.rating.to_f) * 100) / 20).floor,
        "percentage"=> ((row.rating.to_f / topRating.rating.to_f) * 100).floor,
      )
    end

    render :json => reviews, :status => :ok
    return
  end

  def create_review

    product_id = params[:id]
    user = @current_user
    product =  Product.where("id = ?", product_id).order('id DESC').limit(1).first

    review = ProductReview.new(
      :product_id=> product_id,
      :user_id => user.id,
      :rating => params[:rating].to_i,
      :review => params[:review]
    )
    review.save!

    activity = Activity.new(
      :user_id => user.id,
      :subject => "Create new review",
      :event=> "Add review to "+product.name,
      :description => "Your has been added new review to "+product.name
    )
    activity.save!

    render :json => review, :status => :ok
    return
  end

  def order_initial

    user = @current_user
    order = Order.where("user_id = ? AND status  = 0", user.id).order('id DESC').limit(1).first
    order_id = 0
    
    iDiscount = 0
    iTaxes = 0
    iShipment = 0
    
    payments = Payment.where('status = 1').order('name ASC')
    discount = Setting.where('key_name = ?', 'discount_value').limit(1).first
    taxes = Setting.where('key_name = ?', 'taxes_value').limit(1).first
    shipment = Setting.where('key_name = ?', 'total_shipment').limit(1).first

    if (discount != nil)
      iDiscount = discount.key_value.to_f
    end

    if (taxes != nil)
      iTaxes = taxes.key_value.to_f
    end

    if (shipment !=nil)
      iShipment = shipment.key_value.to_f
    end

    if (order != nil)
      order_id = order.id
    end

    carts = OrderDetail
      .joins(product_inventory: :product)
      .select(
        "orders_details.id",
        "products.name",
        "products.image",
        "orders_details.price",
        "orders_details.qty",
        "orders_details.total"
      )
      .where(order_id: order_id)

    order.total_shipment = iShipment
    order.total_discount = (order.subtotal * (iDiscount/100))
    order.total_taxes =  (order.subtotal * (iTaxes/100))
    order.total_paid = (order.subtotal + order.total_taxes + iShipment) - order.total_discount

    user = user.as_json.merge(password_digest: '')

    payload = {
      order: order,
      carts: carts,
      user: user,
      payments: payments,
      discount: iDiscount,
      taxes: iTaxes,
      shipment: iShipment
    }

    render :json => payload, :status => :ok
    return
  end

  def checkout_submit

    user = @current_user
    order = Order.where("user_id = ? AND status  = 0", user.id).order('id DESC').limit(1).first
    details = OrderDetail.where("order_id = ? ", order.id)
    
    iDiscount = 0
    iTaxes = 0
    iShipment = 0

    discount = Setting.where('key_name = ?', 'discount_value').limit(1).first
    taxes = Setting.where('key_name = ?', 'taxes_value').limit(1).first
    shipment = Setting.where('key_name = ?', 'total_shipment').limit(1).first

    if (discount != nil)
      iDiscount = discount.key_value.to_f
    end

    if (taxes != nil)
      iTaxes = taxes.key_value.to_f
    end

    if (shipment != nil)
      iShipment = shipment.key_value.to_f
    end

    details.each do |detail|

      inventory = ProductInventory.where("id = ? ", detail.inventory_id).first
      inventory.stock = inventory.stock - detail.qty
      inventory.save()

      product = Product.where("id = ? ", inventory.product_id).first
      product.total_order = product.total_order + detail.qty
      product.save()

      wishlist = ProductWhishlist.find_by(user: user, product: product)
      wishlist&.destroy

    end

    order.payment_id = params[:payment_id]
    order.total_shipment = iShipment
    order.status = 1
    order.total_discount = (order.subtotal * (iDiscount/100))
    order.total_taxes =  (order.subtotal * (iTaxes/100))
    order.total_paid = (order.subtotal + order.total_taxes + iShipment) - order.total_discount
    order.products = []
    order.save()

   

    OrderBilling.new(:order_id => order.id, :name => 'first_name', :status => 1, :description => params[:first_name]).save!
    OrderBilling.new(:order_id => order.id, :name => 'last_name',  :status => 1, :description => params[:last_name]).save!
    OrderBilling.new(:order_id => order.id, :name => 'gender',  :status => 1, :description => params[:gender]).save!
    OrderBilling.new(:order_id => order.id, :name => 'email',  :status => 1, :description => params[:email]).save!
    OrderBilling.new(:order_id => order.id, :name => 'phone',  :status => 1, :description => params[:phone]).save!
    OrderBilling.new(:order_id => order.id, :name => 'address',  :status => 1, :description => params[:address]).save!
    OrderBilling.new(:order_id => order.id, :name => 'country',  :status => 1, :description => params[:country]).save!
    OrderBilling.new(:order_id => order.id, :name => 'city',  :status => 1, :description => params[:city]).save!
    OrderBilling.new(:order_id => order.id, :name => 'zip_code',  :status => 1, :description => params[:zip_code]).save!
    OrderBilling.new(:order_id => order.id, :name => 'notes',  :status => 1, :description => params[:notes]).save!

    activity = Activity.new(
      :user_id => user.id,
      :subject => "Checkout Order",
      :event=> "Completed Checkout Current Order",
      :description => "Your order has been finished."
    )
    activity.save!

    render :json => { message: 'ok' }, :status => :ok
    return
  end

  def order_list
    
    user = @current_user
    page = params.has_key?(:page) ? params[:page] : 1
    limit = params.has_key?(:limit) ? params[:limit] : 9
    total_all = Order.where('user_id = ? ', user.id).count
    list = Order.where('user_id = ? ', user.id)
    offset = ((page.to_i-1)*limit.to_i)
    order = params.has_key?(:order) ? params[:order] : 'id'
    order_dir = params.has_key?(:dir) ? params[:dir] : 'desc'
    search = params.has_key?(:search) ? params[:search] : nil

    if(search != nil)
      search_key = "%#{search}%"
      list = list.where("invoice_number LIKE ?", search_key)
    end

    total_filtered = list.count
    list = list.limit(limit).offset(offset).order(order+" "+order_dir)

    payload = {
      total_filtered: total_filtered,
      total_all: total_all,
      list: list,
      limit: limit,
      order: order,
      sort: order_dir
    }

    render :json => payload, :status => :ok
    return

  end

  def order_detail

    order_id = params[:id]
    order = Order.where("id = ? ", order_id).order('id DESC').limit(1).first
    billings = OrderBilling.where("order_id = ? ", order_id).order('id DESC')
    payment = Payment.where("id = ? ", order.payment_id).order('id DESC').limit(1).first

    carts = OrderDetail
    .joins(product_inventory: :product)
    .select(
      "orders_details.id",
      "products.image",
      "products.name",
      "orders_details.price",
      "orders_details.qty",
      "orders_details.total"
    )
    .where(order_id: order_id)

    discount = (order.total_discount /  order.subtotal) * 100
    taxes = (order.total_taxes /  order.subtotal) * 100

    billing = {}
    billings.each do |bb|
      billing[bb.name] = bb.description
    end

    payload ={
      discount: discount,
      taxes: taxes,
      shipment: order.total_shipment,
      carts: carts,
      order: order,
      payment: payment,
      billing: billing
    }

    render :json => payload, :status => :ok
    return
  end

  def order_cancel

    user = @current_user
    order_id = params[:id]
    order = Order.where("id = ? ", order_id).order('id DESC').limit(1).first
    order.products = []
    order.save()

    OrderDetail.where("order_id = ?", order_id).delete_all
    OrderBilling.where("order_id = ?", order_id).delete_all
    Order.where("id = ?", order_id).delete_all

    activity = Activity.new(
      :user_id => user.id,
      :subject => "Cancel Order",
      :event=> "Canceling Current Order",
      :description => "Your has been canceling current order."
    )
    activity.save!

    render :json => { message: 'ok' }, :status => :ok
    return
  end

end
