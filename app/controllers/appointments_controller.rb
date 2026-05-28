class AppointmentsController < ApplicationController
  before_action :set_appointment, only: %i[edit update destroy]
  before_action :set_appointment_for_show, only: :show

  def index
    @appointments = policy_scope(Appointment).includes(:vet, pet: :owner)
  end

  def show
    authorize @appointment
  end

  def new
    @appointment = Appointment.new
    authorize @appointment
    load_form_collections
  end

  def edit
    authorize @appointment
    load_form_collections
  end

  def create
    @appointment = Appointment.new(appointment_params)
    authorize @appointment
    apply_locked_associations

    if @appointment.save
      redirect_to appointment_url(@appointment), notice: "Appointment created successfully."
    else
      load_form_collections
      render :new, status: :unprocessable_entity
    end
  end

  def update
    authorize @appointment
    apply_locked_associations

    if @appointment.update(appointment_params)
      redirect_to appointment_url(@appointment), notice: "Appointment updated successfully."
    else
      load_form_collections
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    authorize @appointment

    @appointment.destroy
    redirect_to appointments_url, notice: "Appointment deleted."
  end

  private

  def set_appointment
    @appointment = Appointment.find(params[:id])
  end

  def set_appointment_for_show
    @appointment = Appointment.includes(:vet, { pet: :owner }, { treatments: :rich_text_clinical_notes }).find(params[:id])
  end

  def appointment_params
    params.require(:appointment).permit(*policy(@appointment || Appointment).permitted_attributes)
  end

  def load_form_collections
    @available_pets = policy_scope(Pet).includes(:owner)
    @available_vets = policy_scope(Vet).order(:last_name, :first_name)
  end

  def apply_locked_associations
    if policy(@appointment).permitted_attributes.exclude?(:pet_id)
      selected_pet = policy_scope(Pet).find_by(id: params[:pet_id])
      @appointment.pet = selected_pet if selected_pet
    end

    if policy(@appointment).permitted_attributes.exclude?(:vet_id)
      @appointment.vet = current_user.vet
    end
  end
end
