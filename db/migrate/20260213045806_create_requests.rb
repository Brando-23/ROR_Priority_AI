class CreateRequests < ActiveRecord::Migration[6.1]
  def change
    create_table :requests do |t|
      t.integer :urgency_level
      t.string :resource_type
      t.integer :people_level
      t.boolean :vulnerability,default: false
      t.string :place
      t.integer :priority_score
      t.string :priority_level,default: "low"
      t.string :status,default: "pending",null: false
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
