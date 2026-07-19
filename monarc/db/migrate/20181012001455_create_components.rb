class CreateComponents < ActiveRecord::Migration[5.2]
  def change
    create_table :components do |t|
      t.references :provider, foreign_key: true
      # No foreign_key: the component_types table is never created by any
      # migration. The column itself is removed again by 20181016205018.
      t.references :component_type
      t.string :name
      t.string :description
      t.string :make
      t.string :model
      t.string :version

      t.timestamps
    end
  end
end
