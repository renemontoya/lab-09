class AddUserReferencesToOwnersAndVets < ActiveRecord::Migration[8.1]
  def change
    add_reference :owners, :user, null: true, foreign_key: true, index: { unique: true }
    add_reference :vets, :user, null: true, foreign_key: true, index: { unique: true }
  end
end
