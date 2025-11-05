package cn.edu.neusoft.mall.dao.impl;

import cn.edu.neusoft.framework.db.JDBCTemplate;
import cn.edu.neusoft.framework.db.RowMapper;
import cn.edu.neusoft.mall.dao.GameTypeDao;
import cn.edu.neusoft.mall.entity.GamesType;
import cn.edu.neusoft.mall.entity.GamesInfo;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

public class GameTypeDaoImpl implements GameTypeDao {
    private final RowMapper<GamesType> rowMapper = new RowMapper<GamesType>() {
        @Override
        public GamesType mapRow(ResultSet rs, int rowNum) throws SQLException {
            GamesType games = new GamesType();
            games.setId(rs.getString("id"));
            games.setTypeName(rs.getString("type_name"));
            return games;
        }
    };
    @Override
    public GamesType getGameTypeByTypeId(String Id) throws Exception {
        String sql = "SELECT * FROM gametype WHERE id = ?";
        return JDBCTemplate.queryForObject(sql,rowMapper,Id);
    }

    @Override
    public List<GamesType> getGameTypeListByTypeId(String Id){
        String sql = "SELECT * FROM gametype WHERE id = ?";
        return JDBCTemplate.query(sql,rowMapper,Id);
    }
}
