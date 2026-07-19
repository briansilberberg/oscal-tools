class AddTypeToRelatedControl < ActiveRecord::Migration[5.2]
  def change
    return unless table_exists?(:related_controls)

    add_column :related_controls, :rel, :string
  end
end
