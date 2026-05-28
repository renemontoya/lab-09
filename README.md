# VetClinic - Lab 9 Authorization with Pundit

This Rails app builds on Lab 8 authentication by enforcing role-based authorization with Pundit. Self-registration is disabled, and users are created only through seeds or the Rails console.

## Setup

Run the setup from this directory:

```bash
bin/rails db:drop db:create db:migrate db:seed
```

Then start the app:

```bash
bin/rails server
```

## Authorization Matrix

Admins have full CRUD access to owners, pets, vets, appointments, and treatments. Vets can read all owners, pets, and vets, edit only their own vet record, and manage only appointments and treatments assigned to them. Owners can view and update only their own owner record, manage only their own pets and appointments, browse vets when booking appointments, and view treatments only through their own appointment pages.

## Seeded Credentials

### Admin

- Email: `admin@vetclinic.com`
- Password: `password123`

### Vet

- Email: `vet@vetclinic.com`
- Password: `password123`

### Owner

- Email: `owner@vetclinic.com`
- Password: `password123`

## Notes

- Self-registration is disabled. `/users/sign_up` does not exist.
- Seeded owner and vet users are linked through `owners.user_id` and `vets.user_id`.
- Seeds include additional owner, pet, vet, appointment, and treatment records so the TA can verify Pundit scopes against data that should stay hidden.
- No known deviations from the Lab 9 authorization matrix.
- Pundit policies exist for Owner, Pet, Vet, Appointment, and Treatment.
- All resource index actions use `policy_scope`, and non-index resource actions use `authorize`.
- Unauthorized actions are rescued in `ApplicationController` and displayed through the shared flash partial.
