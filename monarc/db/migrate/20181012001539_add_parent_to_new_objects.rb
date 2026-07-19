class AddParentToNewObjects < ActiveRecord::Migration[5.2]
  def change
    # component_types is never created by any migration (it was built by hand on
    # the original database), so skip it on a from-scratch build.
    if table_exists?(:component_types)
      add_reference :component_types, :parent, foreign_key: { to_table: :component_types}
    end

    add_reference :components, :parent, foreign_key: { to_table: :components}
    add_reference :control_implementations, :inheritied_by, foreign_key: { to_table: :control_implementations}
  end
end
