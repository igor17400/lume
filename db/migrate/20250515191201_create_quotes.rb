class CreateQuotes < ActiveRecord::Migration[8.0]
  def change
    create_table :quotes do |t|
      t.string :quote
      t.string :author

      t.timestamps
    end
  end
end
