class PatientsController < ApplicationController
  before_action :set_patient, only: [:show, :edit, :update, :destroy]

  def index
    @patients = policy_scope(Patient).includes(:appointments).order(:name)
    authorize Patient
  end

  def show
    authorize @patient
  end

  def new
    @patient = Patient.new
    authorize @patient
  end

  def edit
    authorize @patient
  end

  def create
    @patient = Patient.new(patient_params)
    # If the current user is a patient, associate the created patient record with them.
    @patient.user = current_user if current_user&.patient?
    authorize @patient

    if @patient.save
      redirect_to @patient, notice: 'Paciente criado com sucesso.'
    else
      render :new
    end
  end

  def update
    authorize @patient
    if @patient.update(patient_params)
      redirect_to @patient, notice: 'Paciente atualizado com sucesso.'
    else
      render :edit
    end
  end

  def destroy
    authorize @patient
    @patient.destroy
    redirect_to patients_url, notice: 'Paciente excluído com sucesso.'
  end

  private

  def set_patient
    @patient = Patient.find(params[:id])
  end

  def patient_params
    params.require(:patient).permit(:name, :birth_date, :email, :phone, :address, :emergency_contact, :medical_notes)
  end
end
