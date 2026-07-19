class Fixrelations < ActiveRecord::Migration[5.2]
  def change
    # impact_levels and profiles are never created by any migration, and these
    # foreign keys may not exist even on legacy databases where they are.
    if table_exists?(:impact_levels) && table_exists?(:profiles) &&
       foreign_key_exists?(:impact_levels, :profiles)
      remove_foreign_key :impact_levels, :profiles
    end

    if table_exists?(:impact_levels) && foreign_key_exists?(:impact_levels, :security_controls)
      remove_foreign_key :impact_levels, :security_controls
    end

    remove_foreign_key :related_refs, :refs
  end
end
