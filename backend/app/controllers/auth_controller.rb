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

class AuthController < ApplicationController

  before_action :authorize_request, except: %i[login register confirm forgot_password reset_password]

  def login

      if(!params.has_key?(:email))
          payload = {
              message: "The field 'email' can not be empty!",
              status: false,
              data: nil
          }
          render :json => payload, :status => :bad_request
          return
      end

      if(!params.has_key?(:password))
          payload = {
              message: "The field 'password' can not be empty!",
              status: false,
              data: nil
          }
          render :json => payload, :status => :bad_request
          return
      end

      cek_user  = User.find_by_email(params[:email])
      if(cek_user == nil)
          payload = {
              message: "These credentials do not match our records.!",
              status: false,
              data: nil
          }
          render :json => payload, :status => :unauthorized
          return
      end

      if(cek_user.status.to_i == 0)
          payload = {
              message: "You need to confirm your account. We have sent you an activation code, please check your email.!",
              status: false,
              data: nil
          }
          render :json => payload, :status => :unauthorized
          return
      end

      @user = User.find_by_email(params[:email])
      if @user&.authenticate(params[:password])

          activity = Activity.new(
              :user_id => @user.id,
              :subject=> "User Login",
              :event=> "Sign In",
              :description => "Sign in to application"
          )
          activity.save!

          token = JsonWebToken.encode(user_id: @user.id)
          time = Time.now.utc + 8760.hours.to_i
          render json: { token: token, exp: time }, status: :ok
          return
      end 

      response = {
          message: "Incorrect password please try again !!",
          status: false,
          data: nil
      }
      render :json => response, :status => :unauthorized
      return

  end

  def register

      if(!params.has_key?(:name))
          payload = {
              message: "The field 'name' can not be empty!",
              status: false,
              data: nil
          }
          render :json => payload, :status => :bad_request
          return
      end

      if(!params.has_key?(:email))
          payload = {
              message: "The field 'email' can not be empty!",
              status: false,
              data: nil
          }
          render :json => payload, :status => :bad_request
          return
      end
  
  
      if(!params.has_key?(:password))
          payload = {
              message: "The field 'password' can not be empty!",
              status: false,
              data: nil
          }
          render :json => payload, :status => :bad_request
          return
      end
  
      if(!params.has_key?(:password_confirm))
          payload = {
              message: "The field 'password_confirm' can not be empty!",
              status: false,
              data: nil
          }
          render :json => payload, :status => :bad_request
          return
      end
  
      name = params[:name]
      email = params[:email]
      password = params[:password]
      password_confirm = params[:password_confirm]
      user_by_email  = User.find_by_email(params[:email])

      if(password.length < 8)
          payload = {
              message: "The password must be at least 8 characters.!",
              status: false,
              data: nil
          }
          render :json => payload, :status => :bad_request
          return
      end
  
      if(password != password_confirm)
          payload = {
              message: "The password confirmation does not match.!",
              status: false,
              data: nil
          }
          render :json => payload, :status => :bad_request
          return
      end
  
      if(user_by_email != nil)
          payload = {
              message: "The email has already been taken.!",
              status: false,
              data: nil
          }
          render :json => payload, :status => :bad_request
          return
      end
      
      first_name = nil
      last_name = nil
      names = name.split

      if(names.length > 0)
        first_name = names[0]
        last_name = names[1..-1].join(" ")
      else
        first_name = names[0]
      end

      token = Faker::Internet.uuid
      
      user = User.new(
        :email => email,
        :first_name=> first_name,
        :last_name=> last_name,
        :password=> password,
        :status => 0
      )
      user.save!

      authentication = Authentication.new(
        :user_id => user.id,
        :type_auth => 'email_confirm',
        :credential => user.email,
        :token => token,
        :expired_at=> Time.zone.today.to_time.in_time_zone + 30.minutes
      )
      authentication.save!

      activity = Activity.new(
          :user_id => user.id,
          :subject => "User Register",
          :event=> "Sign Up",
          :description => "Register new user account"
      )
      activity.save!
  
      payload = {
          message: "You need to confirm your account. We have sent you an activation code, please check your email.!",
          status: true,
          token: token
      }
      render :json => payload, :status => :ok
      return
  end

  def confirm

    token = params[:token]
    authentication = Authentication.where('status = 0 AND expired_at > NOW() AND token = ?', params[:token]).order('id DESC').limit(1).first

    if(authentication == nil)
      payload = { message: "We can't find a user with that  token is invalid.!" }
      render :json => payload, :status => :unauthorized
      return
    end

    user = User.where('id = ?', authentication.user_id).order('id DESC').limit(1).first
    user.status = 1
    user.save()

    authentication.status = 2
    authentication.expired_at = Time.zone.today
    authentication.save()

    activity = Activity.new(
        :user_id => user.id,
        :subject => "User Verification",
        :event=> "Email Verification",
        :description => "Confirm new member registration account"
    )
    activity.save!

    payload = {
      message: "Your e-mail is verified. You can now login.",
      status: true,
    }
    render :json => payload, :status => :ok
    return
  end

  def forgot_password

      if(!params.has_key?(:email))
          payload = {
            message: "The field 'email' can not be empty!",
            status: false,
            data: nil
          }
          render :json => payload, :status => :bad_request
          return
      end
  
      token = Faker::Internet.uuid
      user  = User.find_by_email(params[:email])
      if(user == nil)
          payload = {
              message: "We can't find a user with that e-mail address.!",
              status: false,
              data: nil
          }
          render :json => payload, :status => :bad_request
          return
      end
  
      authentication = Authentication.new(
        :user_id => user.id,
        :type_auth => 'password_reset',
        :credential => user.email,
        :token => token,
        :expired_at=> Time.zone.today.to_time.in_time_zone + 30.minutes
      )
      authentication.save!

      activity = Activity.new(
          :user_id => user.id,
          :subject => "Request Reset Password",
          :event=> "Forgot Password",
          :description => "Request reset password link"
      )
      activity.save!
  
      payload = {
          message: "We have e-mailed your password reset link!",
          status: true,
          token: token
      }
      render :json => payload, :status => :ok
      return
  end

  def reset_password

    token = params[:token]

    if(!params.has_key?(:email))
      payload = {
        message: "The field 'email' can not be empty!",
        status: false,
        data: nil
      }
      render :json => payload, :status => :bad_request
      return
    end

    if(!params.has_key?(:password))
      payload = {
        message: "The field 'password' can not be empty!",
        status: false,
        data: nil
      }
      render :json => payload, :status => :bad_request
      return
    end

    if(!params.has_key?(:password_confirm))
      payload = {
        message: "The field 'password_confirm' can not be empty!",
        status: false,
        data: nil
      }
      render :json => payload, :status => :bad_request
      return
    end

    email = params[:email]
    password = params[:password]
    password_confirm = params[:password_confirm]

    if(password.length < 8)
      payload = {
        message: "The password must be at least 8 characters.!",
        status: false,
        data: nil
      }
      render :json => payload, :status => :bad_request
      return
    end

    if(password != password_confirm)
      payload = {
        message: "The password confirmation does not match.!",
        status: false,
        data: nil
      }
      render :json => payload, :status => :bad_request
      return
    end

    user  = User.where("email = ?",  params[:email]).order('id DESC').limit(1).first
    if(user == nil)
      payload = {
        message: "We can't find a user with that e-mail address or password reset token is invalid.!",
        status: false,
        data: nil
      }
      render :json => payload, :status => :unauthorized
      return
    end

    authentication = Authentication.where('status = 0 AND expired_at > NOW() AND token = ? AND credential = ? ', params[:token], params[:email]).order('id DESC').limit(1).first

    if(authentication == nil)
      payload = { message: "We can't find a user with that  token is invalid.!" }
      render :json => payload, :status => :unauthorized
      return
    end


    user.password = password
    user.status = 1
    user.save()

    authentication.status = 2
    authentication.expired_at = Time.zone.today
    authentication.save()

    activity = Activity.new(
        :user_id => user.id,
        :subject => "Reset Account Password",
        :event=> "Reset Password",
        :description => "Reset account password"
    )
    activity.save!
    
    payload = {
        message: "Your password has been reset!",
        status: true
    }
    render :json => payload, :status => :ok
    return  
  end

end
