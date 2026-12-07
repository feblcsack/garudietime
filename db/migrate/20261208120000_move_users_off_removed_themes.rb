class MoveUsersOffRemovedThemes < ActiveRecord::Migration[8.1]
  def up
    execute "UPDATE users SET theme = 12 WHERE theme NOT IN (12, 13)"
  end

  def down
    # The previous theme of each user is not kept, so there is nothing to restore.
  end
end
