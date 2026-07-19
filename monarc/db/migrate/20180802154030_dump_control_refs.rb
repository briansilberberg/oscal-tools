class DumpControlRefs < ActiveRecord::Migration[5.2]
  def change
    # control_refs is never created by any migration (it was built by hand on
    # the original database), so a from-scratch build has nothing to drop.
    return unless table_exists?(:control_refs)

    drop_table :control_refs
  end
end
