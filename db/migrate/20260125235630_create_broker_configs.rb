class CreateBrokerConfigs < ActiveRecord::Migration[8.1]
  def change
    create_table :broker_configs do |t|
      t.string :name
      t.string :broker_type
      t.json :settings
      t.string :encrypted_credentials
      t.boolean :active
      t.belongs_to :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
