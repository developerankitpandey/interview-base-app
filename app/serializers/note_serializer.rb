class NoteSerializer 
  include JSONAPI::Serializer

  attributes :id, :title, :body


  # attribute :created_by do |object, params|
  #   object.user_id == params[:current_user]&.id
  # end
end
