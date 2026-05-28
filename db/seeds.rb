puts "Resetting seed data..."

Treatment.destroy_all
Appointment.destroy_all
Pet.destroy_all
Vet.destroy_all
Owner.destroy_all
User.destroy_all

puts "Creating users..."
admin_user = User.create!(
  first_name: "Alice",
  last_name: "Admin",
  email: "admin@vetclinic.com",
  password: "password123",
  password_confirmation: "password123",
  role: :admin
)

vet_user = User.create!(
  first_name: "Victor",
  last_name: "Vet",
  email: "vet@vetclinic.com",
  password: "password123",
  password_confirmation: "password123",
  role: :vet
)

owner_user = User.create!(
  first_name: "Olivia",
  last_name: "Owner",
  email: "owner@vetclinic.com",
  password: "password123",
  password_confirmation: "password123",
  role: :owner
)

puts "Creating owners and vets..."
owner_account = Owner.create!(
  first_name: "Olivia",
  last_name: "Owner",
  email: "owner.person@vetclinic.com",
  phone: "987654321",
  address: "123 Owner Street",
  user: owner_user
)

other_owner = Owner.create!(
  first_name: "Carla",
  last_name: "Pinto",
  email: "carla.pinto@example.com",
  phone: "912345678",
  address: "456 Other Avenue"
)

linked_vet = Vet.create!(
  first_name: "Victor",
  last_name: "Vet",
  email: "victor.vet@vetclinic.com",
  phone: "944444444",
  specialization: "General Practice",
  user: vet_user
)

other_vet = Vet.create!(
  first_name: "Diego",
  last_name: "Silva",
  email: "diego.silva@vetclinic.com",
  phone: "955555555",
  specialization: "Surgery"
)

puts "Creating pets..."
owner_pet_one = Pet.create!(
  name: "Luna",
  species: "dog",
  breed: "Mixed",
  weight: 15.5,
  date_of_birth: Date.new(2019, 5, 10),
  owner: owner_account
)

owner_pet_two = Pet.create!(
  name: "Milo",
  species: "cat",
  breed: "Tabby",
  weight: 4.2,
  date_of_birth: Date.new(2020, 8, 20),
  owner: owner_account
)

other_owner_pet = Pet.create!(
  name: "Nala",
  species: "dog",
  breed: "Beagle",
  weight: 12.0,
  date_of_birth: Date.new(2021, 3, 15),
  owner: other_owner
)

puts "Creating appointments..."
owner_visible_appointment = Appointment.create!(
  pet: owner_pet_one,
  vet: linked_vet,
  date: 2.days.ago.change(hour: 10, min: 0),
  reason: "Annual checkup",
  status: :completed
)

owner_other_vet_appointment = Appointment.create!(
  pet: owner_pet_two,
  vet: other_vet,
  date: 1.day.from_now.change(hour: 14, min: 30),
  reason: "Follow-up visit",
  status: :scheduled
)

other_owner_appointment = Appointment.create!(
  pet: other_owner_pet,
  vet: other_vet,
  date: 2.days.from_now.change(hour: 9, min: 0),
  reason: "Vaccination review",
  status: :scheduled
)

puts "Creating treatments..."
first_treatment = owner_visible_appointment.treatments.create!(
  name: "General Checkup",
  administered_at: 2.days.ago.change(hour: 10, min: 30)
)
first_treatment.clinical_notes = "<p>Healthy patient. Normal vitals and no concerns.</p>"
first_treatment.save!

second_treatment = other_owner_appointment.treatments.create!(
  name: "Vaccine Follow-up",
  administered_at: 2.days.from_now.change(hour: 9, min: 30)
)
second_treatment.clinical_notes = "<p>Observe for 24 hours after vaccination.</p>"
second_treatment.save!

puts "Seed completed successfully."
puts "Admin login: #{admin_user.email} / password123"
puts "Vet login: #{vet_user.email} / password123"
puts "Owner login: #{owner_user.email} / password123"
