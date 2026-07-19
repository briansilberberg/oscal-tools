class CreateDomainEnvironments < ActiveRecord::Migration[5.2]
  def change
    create_table :domain_environments do |t|
      t.string :name
      t.string :description
      t.string :data_classification
      # No foreign_key: the organizations table is never created by any
      # migration. The column itself is removed again by 20180918150823.
      t.belongs_to :organization

      t.timestamps
    end
  end
end
