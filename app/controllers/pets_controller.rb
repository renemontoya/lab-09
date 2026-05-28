class PetsController < ApplicationController
  before_action :set_pet, only: %i[show edit update destroy]

  def index
    @pets = policy_scope(Pet).includes(:owner).with_attached_photo
  end

  def show
    authorize @pet
  end

  def new
    @pet = Pet.new
    authorize @pet
    load_owner_options
  end

  def edit
    authorize @pet
    load_owner_options
  end

  def create
    @pet = Pet.new(pet_params)
    authorize @pet
    assign_locked_owner

    if @pet.save
      redirect_to pet_url(@pet), notice: "Pet created successfully."
    else
      load_owner_options
      render :new, status: :unprocessable_entity
    end
  end

  def update
    authorize @pet

    if @pet.update(pet_params)
      redirect_to pet_url(@pet), notice: "Pet updated successfully."
    else
      load_owner_options
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    authorize @pet

    @pet.destroy
    redirect_to pets_url, notice: "Pet deleted."
  end

  private

  def set_pet
    @pet = Pet.find(params[:id])
  end

  def pet_params
    params.require(:pet).permit(*policy(@pet || Pet).permitted_attributes)
  end

  def load_owner_options
    @available_owners = policy_scope(Owner).order(:last_name, :first_name)
  end

  def assign_locked_owner
    return if policy(@pet).permitted_attributes.include?(:owner_id)

    @pet.owner ||= current_user.owner
  end
end
