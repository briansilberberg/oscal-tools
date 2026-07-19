class FixDomainEnviromentProvider < ActiveRecord::Migration[5.2]
  def change
    # organizations is never created by any migration (it was built by hand on
    # the original database), so domain_environments never gains its
    # organization_id reference on a from-scratch build.
    # The column is created by 20180913222324 on every build, but the foreign
    # key only exists on legacy databases that have the organizations table.
    if column_exists?(:domain_environments, :organization_id)
      if table_exists?(:organizations) && foreign_key_exists?(:domain_environments, :organizations)
        remove_foreign_key :domain_environments, :organizations
      end
      remove_reference :domain_environments, :organization
    end

    add_reference :domain_environments, :provider, foreign_key: { to_table: :providers}

    # organizations is never created by any migration, so nothing to drop.
    if table_exists?(:organizations)
      drop_table :organizations
    end
  end
end
