class CreateDevices < ActiveRecord::Migration[5.1]
  def change
    create_table :devices do |t|
      t.string :label
      t.string :mac # ideally macaddr
      t.string :ip # ideally inet
      t.string :uplink # ideally cidr
      t.references :network, foreign_key: true
      t.string :type
      t.integer :status

      t.timestamps
    end
  end
end
