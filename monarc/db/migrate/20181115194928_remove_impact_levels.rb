class RemoveImpactLevels < ActiveRecord::Migration[5.2]
  def change
    # impact_levels is never created by any migration (it was built by hand on
    # the original database), so a from-scratch build has nothing to drop.
    return unless table_exists?(:impact_levels)

    drop_table :impact_levels
  end
end
