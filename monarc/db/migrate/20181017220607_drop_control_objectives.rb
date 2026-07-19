class DropControlObjectives < ActiveRecord::Migration[5.2]
  def change
    # control_objectives is never created by any migration (it was built by hand
    # on the original database), so a from-scratch build has nothing to drop.
    return unless table_exists?(:control_objectives)

    drop_table :control_objectives
  end
end
