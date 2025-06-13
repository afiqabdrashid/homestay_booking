class CreatePeople < ActiveRecord::Migration[8.0]
  def change
    create_table :people do |t|
      t.string :full_name
      t.string :email
      t.string :phone

      t.timestamps
    end
  end
end
