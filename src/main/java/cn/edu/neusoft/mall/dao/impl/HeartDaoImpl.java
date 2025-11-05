package cn.edu.neusoft.mall.dao.impl;

import cn.edu.neusoft.framework.db.JDBCTemplate;
import cn.edu.neusoft.framework.db.RowMapper;
import cn.edu.neusoft.mall.dao.HeartDao;
import cn.edu.neusoft.mall.entity.Heart;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

public class HeartDaoImpl implements HeartDao {
    private RowMapper<Heart> rowMapper = new RowMapper<Heart>() {
        @Override
        public Heart mapRow(ResultSet rs, int rowNum) throws SQLException {
            Heart row = new Heart();
            row.setId(rs.getString("id"));
            row.setUserId(rs.getString("user_id"));
            row.setGameId(rs.getString("game_id"));
            return row;
        }
    };

    @Override
    public List<Heart> getHeartList(String userId) {
        String sql = "SELECT id,user_id,game_id FROM heart WHERE user_id = ? ";
        try {
            return JDBCTemplate.query(sql, rowMapper, new Object[]{userId});
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }


    @Override
    public Heart selectByGameAndUser(String userId, String gameId) {
        String sql = "SELECT id,user_id,game_id FROM heart WHERE (user_id = ? and game_id = ? )";
        try {
            return JDBCTemplate.queryForObject(sql, rowMapper, new Object[]{userId, gameId});
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    @Override
    public int insert(Heart heart) {
        String sql = "INSERT INTO heart ( id, user_id, game_id ) VALUES ( ?, ?, ? )";
        return JDBCTemplate.update(sql, heart.getId(),heart.getUserId()
                ,heart.getGameId());
    }


    @Override
    public int deleteById(String id) {
        String sql = "delete from heart where id=?";
        return JDBCTemplate.update(sql, id);
    }

    @Override
    public Heart getById(String id) {
        String sql = "SELECT id,user_id,game_id FROM heart WHERE id = ?";
        try {
            return JDBCTemplate.queryForObject(sql, rowMapper, id);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

}