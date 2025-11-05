package cn.edu.neusoft.mall.dao.impl;

import cn.edu.neusoft.framework.db.JDBCTemplate;
import cn.edu.neusoft.framework.db.RowMapper;
import cn.edu.neusoft.mall.dao.GameConsolesDao;
import cn.edu.neusoft.mall.entity.GameConsoles;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

public class GameConsolesDaoImpl implements GameConsolesDao {
    private final RowMapper<GameConsoles> rowMapper = new RowMapper<GameConsoles>() {
        @Override
        public GameConsoles mapRow(ResultSet rs, int rowNum) throws SQLException {
            GameConsoles games = new GameConsoles();
            games.setId(Long.parseLong(rs.getString("id")));
            games.setName(rs.getString("name"));
            games.setManufacturer(rs.getString("manufacturer"));
            games.setPrice(rs.getDouble("price"));
            games.setReleaseDate(rs.getDate("release_date"));
            games.setConsolesId(rs.getString("consoles_id"));
            return games;
        }
    };
    @Override
    public List<GameConsoles> getConsolesList() {
        return JDBCTemplate.query("select * from game_consoles", rowMapper,null);
    }
    @Override
    public GameConsoles getConsolesByid(String id) throws Exception {
        return JDBCTemplate.queryForObject("select * from game_consoles where consoles_id = ?", rowMapper, id);
    }
}
