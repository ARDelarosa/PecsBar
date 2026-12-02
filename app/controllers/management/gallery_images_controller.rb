module Management
  class GalleryImagesController < ApplicationController
    before_action :authenticate_admin!
    before_action :set_gallery_image, only: [:edit, :update, :destroy, :toggle]

    def index
      @gallery_images = GalleryImage.order(:display_order, :created_at)
    end

    def new
      @gallery_image = GalleryImage.new
    end

    def create
      @gallery_image = GalleryImage.new(gallery_image_params)

      if @gallery_image.save
        redirect_to management_gallery_images_path,
                    notice: "#{@gallery_image.title} was uploaded successfully."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
    end

    def update
      if @gallery_image.update(gallery_image_params)
        redirect_to management_gallery_images_path,
                    notice: "#{@gallery_image.title} was updated successfully."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def toggle
      @gallery_image.update(active: !@gallery_image.active?)

      status = @gallery_image.active? ? "activated" : "deactivated"

      redirect_to management_gallery_images_path,
                  notice: "#{@gallery_image.title} has been #{status}."
    end

    def destroy
      title = @gallery_image.title
      @gallery_image.destroy

      redirect_to management_gallery_images_path,
                  notice: "#{title} was deleted successfully.",
                  status: :see_other
    end

    private

    def set_gallery_image
      @gallery_image = GalleryImage.find(params[:id])
    end

    def gallery_image_params
      params.require(:gallery_image).permit(
        :title,
        :description,
        :display_order,
        :active,
        :image
      )
    end
  end
end