class AddParentToOrgs < ActiveRecord::Migration[5.2]
  def change
    # organizations is never created by any migration (it was built by hand on
    # the original database), so skip it on a from-scratch build.
    return unless table_exists?(:organizations)

    add_reference :organizations, :parent, foreign_key: { to_table: :organizations}
  end
end
