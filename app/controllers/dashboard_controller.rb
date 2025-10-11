class DashboardController < ApplicationController
  def index
    if current_user.admin?
      @patients_count = Patient.count
      @doctors_count = Doctor.count
      @appointments_count = Appointment.count
      @recent_appointments = Appointment.includes(:patient, :doctor).order(created_at: :desc).limit(5)
    elsif current_user.doctor?
      # Use doctor_profile helper so we always have a Doctor object (builds one if missing)
      @doctor = current_user.doctor_profile
      @appointments_count = @doctor.appointments.count
      @patients_count = @doctor.patients.distinct.count
      @today_appointments = @doctor.appointments.where(
        appointment_date: DateTime.now.beginning_of_day..DateTime.now.end_of_day
      ).order(:appointment_date)
    elsif current_user.patient?
      # If the user is a patient, send them to their own Patient record (or to the new form)
      if current_user.patient&.persisted?
        redirect_to patient_path(current_user.patient)
      else
        redirect_to new_patient_path, alert: "Complete seu perfil de paciente para acessar o painel."
      end
    else
      # Fallback for any other role: avoid redirecting to root (dashboard) to prevent loops
      redirect_to patients_path, alert: "Acesso não autorizado."
    end
  end
end