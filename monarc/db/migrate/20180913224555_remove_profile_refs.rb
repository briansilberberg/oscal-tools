class RemoveProfileRefs < ActiveRecord::Migration[5.2]
  def change
    # impact_levels is never created by any migration (it was built by hand on
    # the original database), so skip it on a from-scratch build.
    if table_exists?(:impact_levels)
      remove_reference :impact_levels, :profile
    end

    # profiles is likewise never created by any migration.
    if table_exists?(:profiles)
      drop_table :profiles
    end
  end
end
