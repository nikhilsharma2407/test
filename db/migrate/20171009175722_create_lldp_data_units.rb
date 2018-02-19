class CreateLldpDataUnits < ActiveRecord::Migration[5.1]
  def change
    create_table :lldp_data_units do |t|
      t.text :lldp_json # ideally json
      t.references :network, foreign_key: true
      t.references :device, foreign_key: true
      t.integer :port
      t.string :mac
      t.string :ip

      t.timestamps
    end
  end
end
