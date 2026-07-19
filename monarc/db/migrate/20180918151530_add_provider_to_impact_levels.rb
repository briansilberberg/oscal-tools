class AddProviderToImpactLevels < ActiveRecord::Migration[5.2]
  def change
    # impact_levels is never created by any migration (it was built by hand on
    # the original database), so skip it on a from-scratch build.
    return unless table_exists?(:impact_levels)

    add_reference :impact_levels, :provider
    remove_reference :impact_levels, :organization
  end
end
