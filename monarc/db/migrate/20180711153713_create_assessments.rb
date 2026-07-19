class CreateAssessments < ActiveRecord::Migration[5.2]
  def change
  #  drop_table :assessments
    create_table :assessments do |t|
      t.string :assesment_id
      t.string :method
      # No foreign_key: :assesment_objects (sic) never exists as a table; the
      # real assessment_objects table is created by a later migration, and
      # 20180716171116 removes this column outright.
      t.references :assesment_objects

      t.timestamps
    end
  end
end
