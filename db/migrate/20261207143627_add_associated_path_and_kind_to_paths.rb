class AddAssociatedPathAndKindToPaths < ActiveRecord::Migration[8.1]
  def change
    add_column :paths, :associated_path, :integer
    add_column :paths, :kind, :string
  end
end
