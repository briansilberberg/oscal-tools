class RemoveForeignKeytoSecurityControls < ActiveRecord::Migration[5.2]
  # Several of these foreign keys were only ever present on hand-built
  # databases, so a from-scratch rebuild has nothing to remove. Guard each one
  # rather than assuming it exists.
  FOREIGN_KEYS = [
    [:related_controls, :security_controls],
    [:docs,             :security_policies],
    [:objectives,       :security_controls],
    [:objectives,       :objectives],
    [:objectives,       :requirements],
    [:params,           :params],
    [:profiles,         :security_controls],
    [:profiles,         :requirements]
  ].freeze

  def change
    FOREIGN_KEYS.each do |from_table, to_table|
      next unless table_exists?(from_table)
      next unless foreign_key_exists?(from_table, to_table)

      remove_foreign_key from_table, to_table
    end
  end
end
