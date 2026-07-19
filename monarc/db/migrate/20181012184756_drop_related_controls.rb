class DropRelatedControls < ActiveRecord::Migration[5.2]
  def change
    return unless table_exists?(:related_controls)

    drop_table :related_controls
  end
end
