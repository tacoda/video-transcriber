class Video < ApplicationRecord
  scope :captioned, ->{ where(captions: true) }
  scope :uncaptioned, ->{ where(captions: false) }

  broadcasts_refreshes
  after_commit :transcribe, on: [:create, :update], unless: :captions?

  def download_url
    "https://tacoda-pull.b-cdn.net/speech.mp4"
  end

  def thumbnail_url
    "https://tacoda-pull.b-cdn.net/thumbnail.jpg"
  end

  def transcribe
    TranscribeJob.perform_later(self)
  end
end
