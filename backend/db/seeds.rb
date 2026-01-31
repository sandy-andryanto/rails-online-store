# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

require 'date'

def seed_user

  total = User.count
  if total === 0

      for i in 1..10 do
      
          gender = rand(1..2)
          email = Faker::Internet.email

          first_name = Faker::Name.male_first_name
          last_name = Faker::Name.last_name
          gender_index = "undefined"

          if gender === 1
              gender_index = "M"
          else
              gender_index = "F"
          end
          
          user = User.new(
              :email => email,
              :password=> "Qwerty123!",
              :phone=> Faker::PhoneNumber.cell_phone,
              :first_name=> first_name,
              :last_name=> last_name,
              :gender=> gender_index,
              :address=> Faker::Address.full_address,
              :country=> Faker::Address.country,
              :city=> Faker::Address.city,
              :zip_code=> Faker::Address.zip_code,
              :status=> 1
          )
          user.save!

          authentication = Authentication.new(
            :user_id => user.id,
            :type_auth => 'email_confirm',
            :credential => user.email,
            :token => Faker::Internet.uuid,
            :expired_at=> Time.zone.today
          )
          authentication.save!
  
      end

  end

end

def seed_setting

  total = Setting.count

  if total === 0

    current = DateTime.now

    settings = {
      about_section: "Lorem ipsum dolor sit amet, consectetur adipisicing elit, sed do eiusmod tempor incididunt ut.",
      com_location: "West Java, Indonesia",
      com_phone: "+62-898-921-8470",
      com_email: "sandy.andryanto.official@gmail.com",
      com_currency: "USD",
      installed: 1,
      discount_active: 1,
      discount_value: 5,
      discount_start: current.strftime("%Y-%m-%d %H:%M:%S"),
      discount_end: (current + 7).strftime("%Y-%m-%d %H:%M:%S"),
      taxes_value: 10,
      total_shipment: 50
    }

    settings.each do |key, value|
      setting = Setting.new(
        :key_name=> key,
        :key_value=> value,
        :status=> 1
      )
      setting.save!
    end

  end

end

def seed_category

  total = Category.count

  if total === 0

    items = {
      "Laptop"      => "https://5an9y4lf0n50.github.io/demo-images/demo-commerce/product01.png",
      "Smartphone"  => "https://5an9y4lf0n50.github.io/demo-images/demo-commerce/product02.png",
      "Camera"      => "https://5an9y4lf0n50.github.io/demo-images/demo-commerce/product03.png",
      "Accessories" => "https://5an9y4lf0n50.github.io/demo-images/demo-commerce/product04.png",
      "Others"      => "https://5an9y4lf0n50.github.io/demo-images/demo-commerce/product05.png"
    }

    items.each_with_index do |(name, url), index|
      category = Category.new(
        :image=> url,
        :name=> name,
        :description=> Faker::Lorem.paragraph(sentence_count: 3),
        :displayed=> index < 3 ? 1 : 0,
        :status=> 1
      )
      category.save!
    end

  end

end

def seed_brand

  total = Brand.count

  if total === 0

    items = ["Samsung", "LG", "Sony", "Apple", "Microsoft"]
    items.each do |item|
      brand = Brand.new(
        :name=> item,
        :description=> Faker::Lorem.paragraph(sentence_count: 3),
        :status=> 1
      )
      brand.save!
    end

  end

end

def seed_size

  total = Size.count

  if total === 0
     items = ["11 to 12 Inches", "13 to 14 Inches", "15 to 16 Inches", "17 to 18 Inches"]
     items.each do |item|
      size = Size.new(
        :name=> item,
        :description=> Faker::Lorem.paragraph(sentence_count: 3),
        :status=> 1
      )
      size.save!
    end
  end

end

def seed_colour

  total = Colour.count

  if total === 0

    items = {
      "#FF0000"   => "Red",
      "#0000FF"   => "Blue",
      "#FFFF00"   => "Yellow",
      "#000000"   => "Black",
      "#FFFFFF"   => "White",
      "#666"      => "Dark Gray",
      "#AAA"      => "Light Gray"
    }

    items.each_with_index do |(code, name)|
      colour = Colour.new(
        :code=> code,
        :name=> name,
        :description=> Faker::Lorem.paragraph(sentence_count: 3),
        :status=> 1
      )
      colour.save!
    end

  end

end

def seed_payment

  total = Payment.count

  if total === 0
    items = ["Direct Bank Transfer", "Cheque Payment", "Paypal System"]
    items.each do |item|
      payment = Payment.new(
        :name=> item,
        :description=> Faker::Lorem.paragraph(sentence_count: 3),
        :status=> 1
      )
      payment.save!
    end
  end

end

def seed_product

  total = Product.count

  if total === 0

    colours = Colour.all
    sizes = Size.all
    current = DateTime.now

    images = [
      "https://5an9y4lf0n50.github.io/demo-images/demo-commerce/product01.png",
      "https://5an9y4lf0n50.github.io/demo-images/demo-commerce/product02.png",
      "https://5an9y4lf0n50.github.io/demo-images/demo-commerce/product03.png",
      "https://5an9y4lf0n50.github.io/demo-images/demo-commerce/product04.png",
      "https://5an9y4lf0n50.github.io/demo-images/demo-commerce/product05.png",
      "https://5an9y4lf0n50.github.io/demo-images/demo-commerce/product06.png",
      "https://5an9y4lf0n50.github.io/demo-images/demo-commerce/product07.png",
      "https://5an9y4lf0n50.github.io/demo-images/demo-commerce/product08.png",
      "https://5an9y4lf0n50.github.io/demo-images/demo-commerce/product09.png"
    ]

    (1..9).each do |i|
      
      image = images.sample
      brand = Brand.order(Arel.sql('RAND()')).limit(1).first
      categories = Category.order(Arel.sql('RAND()')).limit(3)
      reviewers = User.order(Arel.sql('RAND()')).limit(5)

      product = Product.new(
        :brand_id => brand.id,
        :image => image,
        :sku => "P00 "+i.to_s,
        :name => "Product "+i.to_s,
        :price => rand(100..999),
        :total_order => rand(100..1000),
        :total_rating =>rand(100..1000),
        :details => Faker::Lorem.paragraph(sentence_count: 5),
        :description => Faker::Lorem.paragraph(sentence_count: 5),
        :status => 1,
        :categories => categories,
        :published_at=> Time.zone.today
      )
      product.save!

      (1..3).each do |j|
        img = ProductImage.new(
          :path => images.sample,
          :product_id => product.id,
          :sort => j,
          :status=>1
        )
        img.save!
      end

      reviewers.each do |item|
        pr = ProductReview.new(
          :product_id => product.id,
          :user_id => item.id,
          :rating =>rand(0..100),
          :review =>Faker::Lorem.paragraph(sentence_count: 2),
          :status=>1
        )
        pr.save!
      end

      colours.each do |colour|
        sizes.each do |size|
          inv = ProductInventory.new(
            :product_id=> product.id,
            :colour_id=> colour.id,
            :size_id=> size.id,
            :stock=>rand(1..50),
            :status=>1
          )
          inv.save!
        end 
      end

    end

  end

end

seed_user()
seed_setting()
seed_category()
seed_brand()
seed_size()
seed_colour()
seed_payment()
seed_product()