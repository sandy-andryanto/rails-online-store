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

class HomeController < ApplicationController

  def ping
    response = { message: "Connected Established !!", status: true }
    render :json => response, :status => :ok
    return
  end

  def component

    categories =  Category.where('status = 1 AND displayed = 1').order('name ASC')
    settings = Setting.all
    setting = {}

    settings.each do |item|
      setting[item.key_name] = item.key_value
    end

    payload = {
      setting: setting,
      categories: categories
    }

    render :json => payload, :status => :ok
  end

  def page

    categories =  Category.where('status = 1 AND displayed = 1').limit(3).order('name ASC')
    topRating = Product.where('status = 1 AND published_at <= NOW()').order('total_rating DESC').limit(1).first
    getNewest = Product.where('status = 1 AND published_at <= NOW()').limit(4).order('id DESC')
    getBestSellers = Product.where('status = 1 AND published_at <= NOW()').limit(3).order('total_rating DESC')
    getTopSellings = Product.where('status = 1 AND published_at <= NOW()').limit(6).order('total_order DESC')

    getNewest = getNewest.map do |row|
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

    getBestSellers = getBestSellers.map do |row|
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
      products: getNewest,
      bestSellers: getBestSellers,
      topSellings: getTopSellings
    }

    render :json => payload, :status => :ok
  end

  def newsletter
    ip_address = request.remote_ip
    email = params[:email]
    model = Newletter.new(
      :email => email,
      :ip_address=> ip_address,
      :status => 1
    )
    model.save!
    payload = {
        message: "Message sent successfully!",
        status: true,
        data: nil
    }
    render :json => payload, :status => :ok
  end

  def serve
    file_path = Rails.root.join("storage", "uploads", params[:filename])
    if File.exist?(file_path)
      send_file file_path,
                type: mime_type(file_path),
                disposition: "inline"  # 👈 shows file in browser
    else
      render plain: "File not found", status: :not_found
    end
  end

  private

  def mime_type(file_path)
    Marcel::MimeType.for Pathname.new(file_path)
  end


end
