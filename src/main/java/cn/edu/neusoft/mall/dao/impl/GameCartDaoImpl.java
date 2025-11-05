package cn.edu.neusoft.mall.dao.impl;

import cn.edu.neusoft.framework.db.JDBCTemplate;
import cn.edu.neusoft.framework.db.RowMapper;
import cn.edu.neusoft.mall.dao.GameCartDao;
import cn.edu.neusoft.mall.entity.GameCart;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

public class GameCartDaoImpl implements GameCartDao {
    private RowMapper<GameCart> rowMapper = new RowMapper<GameCart>() {
        @Override
        public GameCart mapRow(ResultSet rs, int rowNum) throws SQLException {
            GameCart row = new GameCart();
            row.setId(rs.getString("id"));
            row.setUserId(rs.getString("user_id"));
            row.setGameId(rs.getString("game_id"));
            row.setGameCount(rs.getInt("game_count"));
            return row;
        }
    };

    @Override
    public List<GameCart> getCartList(String userId) {
        String sql = "SELECT id,user_id,game_id,game_count FROM game_cart WHERE user_id = ? ";
        try {
            return JDBCTemplate.query(sql, rowMapper, new Object[]{userId});
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }


    @Override
    public GameCart selectByGameAndUser(String userId, String gameId) {
        String sql = "SELECT id,user_id,game_id,game_count FROM game_cart WHERE (user_id = ? and game_id = ? )";
        try {
            return JDBCTemplate.queryForObject(sql, rowMapper, new Object[]{userId, gameId});
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    @Override
    public int insert(GameCart Cart) {
        String sql = "INSERT INTO game_cart ( id, user_id, game_id, game_count ) VALUES ( ?, ?, ?, ? )";
        return JDBCTemplate.update(sql, Cart.getId(), Cart.getUserId()
                , Cart.getGameId(), Cart.getGameCount());
    }

    @Override
    public int updateById(GameCart row) {
        String sql = "update game_cart set game_count=? where id=?";
        return JDBCTemplate.update(sql, row.getGameCount(), row.getId());
    }

    @Override
    public int deleteById(String id) {
        String sql = "delete from game_cart where id=?";
        return JDBCTemplate.update(sql, id);
    }

    @Override
    public GameCart getById(String id) {
        String sql = "SELECT id,user_id,game_id,game_count FROM game_cart WHERE id = ?";
        try {
            return JDBCTemplate.queryForObject(sql, rowMapper, id);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

}