require 'rails_helper'

RSpec.describe "Notes", type: :request do

  let!(:notes) { create_list(:note, 3) }
  let(:note_id) { notes.first.id }

  describe "GET /index" do
    it "returns http success" do
      get "/notes"
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)["data"].length).to eq(3)
    end
  end

  describe "GET /show" do
    it "returns http success" do
      get "/notes/#{note_id}"
     
      expect(response).to have_http_status(:ok)
      debugger
      expect(JSON.parse(response.body)["data"]["id"]).to eq(note_id.to_s)
    end
  end

  describe "POST /create" do

    let(:valid_params) do
      {
        note: {
          title: "Test Note",
          body: "This is a test",
          pinned: true
        }
      }
    end

    it "returns http success" do
      post "/notes", params: valid_params

      expect(response).to have_http_status(:created)
      expect(JSON.parse(response.body)["data"]["attributes"]["title"]).to eq("Test Note")
    end
  end

  describe "GET /destroy" do
    it "deletes the note" do
      expect {
        delete "/notes/#{note_id}"
      }.to change(Note, :count).by(-1)

      expect(response).to have_http_status(:no_content)
    end
  end
end
