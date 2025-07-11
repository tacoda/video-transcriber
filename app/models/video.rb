class Video < ApplicationRecord
  scope :captioned, ->{ where(captions: true) }
  scope :uncaptioned, ->{ where(captions: false) }

  after_commit :transcribe, on: [:create, :update], unless: :captions?

  def download_url
    "https://tacoda-pull.b-cdn.net/speech.mp4"
    # "https://tacoda-pull.b-cdn.net/#{guid}/play_240.mp4"
  end

  def transcribe
    TranscribeJob.perform_later(self)
  end
end
