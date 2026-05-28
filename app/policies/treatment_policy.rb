class TreatmentPolicy < ApplicationPolicy
  def create?
    admin? || manages_appointment_for_treatment?
  end

  def update?
    admin? || manages_appointment_for_treatment?
  end

  def destroy?
    update?
  end

  def permitted_attributes
    %i[name administered_at clinical_notes]
  end

  private

  def manages_appointment_for_treatment?
    record.appointment.present? && manages_appointment?(record.appointment)
  end
end
