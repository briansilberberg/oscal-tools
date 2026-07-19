class RemoveFieldsFromSecurityPolicies < ActiveRecord::Migration[5.2]
  def change
    
    # The indexes below back these foreign keys, so the FKs must go first.
    # Keyed by column rather than the generated fk_rails_* names, which are
    # not stable across a from-scratch rebuild.
    remove_foreign_key :security_policies, column: :requirements_id
    remove_foreign_key :security_policies, column: :security_controls_id
    remove_foreign_key :security_policies, column: :security_control_families_id
    remove_index :security_policies, name: "index_security_policies_on_requirements_id"
    remove_index :security_policies, name: "index_security_policies_on_security_controls_id"
    remove_index :security_policies, name: "index_security_policies_on_security_control_families_id"
    change_column :security_policies, :security_controls_id, :blob
    change_column :security_policies, :security_control_families_id, :blob
    change_column :security_policies, :requirements_id, :blob
    
  end
end
