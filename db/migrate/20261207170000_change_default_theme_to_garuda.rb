class ChangeDefaultThemeToGaruda < ActiveRecord::Migration[8.1]
  def change
    change_column_default :users, :theme, from: 8, to: 12
  end
end
