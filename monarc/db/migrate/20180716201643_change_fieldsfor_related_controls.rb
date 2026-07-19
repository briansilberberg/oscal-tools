class ChangeFieldsforRelatedControls < ActiveRecord::Migration[5.2]
  def change
    # related_controls is never created by any migration (it predates them or
    # was made by hand) and is dropped by 20181012184756. Guard so a from-scratch
    # rebuild no-ops while existing databases still get the change.
    return unless table_exists?(:related_controls)

    remove_column :related_controls, :relatedcontrol
    add_column :related_controls, :related_control_id, :string
  end
end
