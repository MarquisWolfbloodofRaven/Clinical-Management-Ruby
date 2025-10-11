class AppointmentsController < ApplicationController
  before_action :set_appointment, only: [:show, :edit, :update, :destroy]

  def index
    @appointments = policy_scope(Appointment)
                    .includes(:patient, :doctor)
                    .order(appointment_date: :desc)
    authorize Appointment
  end

  def show
    authorize @appointment
  end

  def new
    @appointment = Appointment.new
    authorize @appointment
    
    # Se for médico, só pode criar consultas para ele mesmo
    if current_user.doctor?
      @appointment.doctor = current_user.doctor
    end
  end

  def edit
    authorize @appointment
  end

  def create
    @appointment = Appointment.new(appointment_params)
    authorize @appointment

    if @appointment.save
      redirect_to @appointment, notice: 'Consulta agendada com sucesso.'
    else
      render :new
    end
  end

  def update
    authorize @appointment
    if @appointment.update(appointment_params)
      redirect_to @appointment, notice: 'Consulta atualizada com sucesso.'
    else
      render :edit
    end
  end

  def destroy
    authorize @appointment
    @appointment.destroy
    redirect_to appointments_url, notice: 'Consulta excluída com sucesso.'
  end

  private

  def set_appointment
    @appointment = Appointment.find(params[:id])
  end

  def appointment_params
    params.require(:appointment).permit(:patient_id, :doctor_id, :appointment_date, :status, :notes)
  end
end
