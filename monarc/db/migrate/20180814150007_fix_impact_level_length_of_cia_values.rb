class FixImpactLevelLengthOfCiaValues < ActiveRecord::Migration[5.2]
  def change
    # impact_levels is never created by any migration (it was built by hand on
    # the original database), so skip it on a from-scratch build.
    return unless table_exists?(:impact_levels)

  	change_column :impact_levels, :confidentiality, :string, :limit => 10
    change_column :impact_levels, :integrity, :string, :limit => 10
    change_column :impact_levels, :availability, :string, :limit => 10

  end
end
