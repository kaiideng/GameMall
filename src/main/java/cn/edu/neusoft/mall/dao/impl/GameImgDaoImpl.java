package cn.edu.neusoft.mall.dao.impl;

import cn.edu.neusoft.framework.db.JDBCTemplate;
import cn.edu.neusoft.framework.db.RowMapper;
import cn.edu.neusoft.mall.dao.GameImgDao;
import cn.edu.neusoft.mall.entity.GamesImg;
import cn.edu.neusoft.mall.entity.GamesType;

import java.sql.ResultSet;
import java.sql.SQLException;

public class GameImgDaoImpl implements GameImgDao {
    private final RowMapper<GamesImg> rowMapper = new RowMapper<GamesImg>() {
        @Override
        public GamesImg mapRow(ResultSet rs, int rowNum) throws SQLException {
            GamesImg games = new GamesImg();
            games.setId(rs.getString("id"));
            games.setImg(rs.getString("img"));
            games.setImg2(rs.getString("img2"));
            games.setImg3(rs.getString("img3"));
            games.setImg4(rs.getString("img4"));
            games.setImg5(rs.getString("img5"));
            return games;
        }

    };
    @Override
    public GamesImg getGameImgByGameId(String Id) throws Exception {
        String sql = "SELECT * FROM game_img WHERE id = ?";
        return JDBCTemplate.queryForObject(sql,rowMapper,Id);
    }
}
