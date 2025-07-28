class PictureUploader < CarrierWave::Uploader::Base
  storage :file

  include CarrierWave::MiniMagick
  version :thumb do
    process :resize_to_fit => [150, 150]
  end

  def store_dir
    "uploads/#{model.class.to_s.underscore}/#{mounted_as}/#{model.id}"
  end
end
