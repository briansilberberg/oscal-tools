class RemoveComponentTypes < ActiveRecord::Migration[5.2]
  def change
    # component_types is never created by any migration (it was built by hand on
    # the original database), so components never gains its component_type_id
    # reference and there is nothing to drop on a from-scratch build.
    # The column is created by 20181012001455 on every build, but the foreign
    # key only exists on legacy databases that have the component_types table.
    if column_exists?(:components, :component_type_id)
      if table_exists?(:component_types) && foreign_key_exists?(:components, :component_types)
        remove_foreign_key :components, :component_types
      end
      remove_reference :components, :component_type
    end

    drop_table :component_types if table_exists?(:component_types)
  end
end
