class DropOrgFromScf < ActiveRecord::Migration[5.2]
  def change
    # orgs is never created by any migration (it was built by hand on the
    # original database), so a from-scratch build has nothing to drop.
    return unless table_exists?(:orgs)

    drop_table :orgs
  end
end
