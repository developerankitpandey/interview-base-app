class NotesController < ApplicationController
  before_action :set_note, only: [:show, :destroy]
  def index
    notes = Note.all
    render json: NoteSerializer.new(notes).serializable_hash.to_json, status: :ok
    # render json: NoteSerializer.new(note, { params: { current_user: current_user } }).serializable_hash.to_json
  end

  def show
    render json: NoteSerializer.new(@note), status: :ok
  end

  def create
    note = Note.new(note_params)
    if note.save
      render json: NoteSerializer.new(note).serializable_hash.to_json, status: :created
    else 
      render json: { errors: note.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    @note.destroy
    head :no_content
  end

  private

  def note_params
    params.require(:note).permit(:title, :body)
  end

  def set_note
    @note = Note.find_by(id: params[:id])
  end
end
