class CreateUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :users do |t|
      t.string :name
      t.string :email

      t.timestamps
    end
  end
end

#need to make sure to record the changes (.e.g if you need to undo or to keep track)
#the creation of the file date is included in the file name
#helps keep track of last migration
