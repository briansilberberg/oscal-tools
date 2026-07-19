class DropExternalFromRelatedControls < ActiveRecord::Migration[5.2]
  def change
    return unless table_exists?(:related_controls)

    remove_column :related_controls, :external
  end
end
