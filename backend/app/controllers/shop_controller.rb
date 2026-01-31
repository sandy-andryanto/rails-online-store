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

class ShopController < ApplicationController

  def list

    topRating = Product.where('products.status = 1 AND published_at <= NOW()').order('total_rating DESC').limit(1).first
    page = params.has_key?(:page) ? params[:page] : 1
    limit = params.has_key?(:limit) ? params[:limit] : 9
    total_all = Product.where('products.status = 1 AND published_at <= NOW()').count
    offset = ((page.to_i-1)*limit.to_i)
    order_by = params.has_key?(:order) ? params[:order] : 'id'
    order_dir = params.has_key?(:dir) ? params[:dir] : 'desc'
    search = params.has_key?(:search) ? params[:search] : nil
    category = params.has_key?(:category) ? params[:category] : nil
    brand = params.has_key?(:brand) ? params[:brand] : nil
    maxPrice = params.has_key?(:maxPrice) ? params[:maxPrice] : nil
    minPrice = params.has_key?(:minPrice) ? params[:minPrice] : nil
    list = Product.where('products.status = 1 AND published_at <= NOW()')

    if(search != nil)
      search_key = "%#{search}%"
      list = list.where("products.name LIKE ? OR sku LIKE ? OR products.description LIKE ?", search_key, search_key, search_key)
    end

    if(category != nil)
      category_ids = params[:category].to_s.split(',').map(&:to_i)
      list = list
        .joins(:categories)
        .where(categories: { id: category_ids })
        .distinct
    end

    if(brand != nil)
      brand_id = params[:brand].to_i if params[:brand].present?
      list = list.where(brand_id: brand_id)
    end

    if(maxPrice != nil && minPrice != nil)
      list = list.where("price BETWEEN ? AND ?", minPrice, maxPrice)
    end

    total_filtered = list.count
    list = list.limit(limit).offset(offset).order(order_by+" "+order_dir)

    list = list.map do |row|
      categories_names = row.categories.map(&:name)
      randValue = rand(1..2)
      row.attributes.merge(
        "price_old" => row.price + (row.price * 0.05),
        "category_name" => categories_names.join(", "),
        "is_newest"=> randValue == 1,
        "is_discount"=> randValue == 2,
        "total_rating"=> (((row.total_rating.to_f / topRating.total_rating.to_f) * 100) / 20).floor
      )
    end

    payload = {
      total_filtered: total_filtered,
      total_all: total_all,
      list: list,
      limit: limit,
      order: order_by,
      sort: order_dir
    }
    
    render :json => payload, :status => :ok
    return
  end

  def filter

    maxPrice = Product.where('status = 1 AND published_at <= NOW()').order('price DESC').limit(1).first
    minPrice = Product.where('status = 1 AND published_at <= NOW()').order('price ASC').limit(1).first
    topRating = Product.where('status = 1 AND published_at <= NOW()').order('total_rating DESC').limit(1).first
    getTopSellings = Product.where('status = 1 AND published_at <= NOW()').limit(3).order('total_rating DESC')

    categories = Category
      .joins(:product_categories)
      .select("categories.id, categories.name, COUNT(*) as total")
      .group("categories.id, categories.name")

    brands = Brand
      .joins(:products)
      .select("brands.id, brands.name, COUNT(*) as total")
      .group("brands.id, brands.name")

    getTopSellings = getTopSellings.map do |row|
      categories_names = row.categories.map(&:name)
      randValue = rand(1..2)
      row.attributes.merge(
        "price_old" => row.price + (row.price * 0.05),
        "category_name" => categories_names[0],
        "is_newest"=> randValue == 1,
        "is_discount"=> randValue == 2,
        "total_rating"=> (((row.total_rating.to_f / topRating.total_rating.to_f) * 100) / 20).floor
      )
    end

    payload = {
      categories: categories,
      brands: brands,
      tops: getTopSellings,
      maxPrice: maxPrice.price,
      minPrice: minPrice.price
    }
    
    render :json => payload, :status => :ok
    return
  end

end
