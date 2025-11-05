package cn.edu.neusoft.mall.dao.impl;

import cn.edu.neusoft.framework.db.JDBCTemplate;
import cn.edu.neusoft.framework.db.RowMapper;
import cn.edu.neusoft.mall.dao.GamesInfoDao;
import cn.edu.neusoft.mall.entity.GamesInfo;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

public class GamesInfoDaoImpl implements GamesInfoDao {
    private final RowMapper<GamesInfo> rowMapper = new RowMapper<GamesInfo>() {
        @Override
        public GamesInfo mapRow(ResultSet rs, int rowNum) throws SQLException {
            GamesInfo games = new GamesInfo();
            games.setId(rs.getString("id"));
            games.setGameId(rs.getString("game_id"));
            games.setGameName(rs.getString("game_name"));
            games.setChineseName(rs.getString("chinese_name"));
            games.setDeveloper(rs.getString("developer"));
            games.setPlatform(rs.getString("platform"));
            games.setReleaseDate(rs.getDate("release_date"));
            games.setPositiveRate(rs.getString("positive_rate"));
            games.setPrice(rs.getString("price"));
            games.setGametype_id(rs.getString("gametype_id"));
            return games;
        }

    };
    @Override
    public GamesInfo searchInfoByGamesId(String gameId) throws Exception {
        String sql="select * from gamesinfo where game_id=?";
        return JDBCTemplate.queryForObject(sql,rowMapper,gameId);
    }
    @Override
    public List<GamesInfo> searchGamesList() {
        String sql = "select * from gamesinfo";
        return JDBCTemplate.query(sql,rowMapper,null);
    }

    @Override
    public GamesInfo selectById(String id) throws Exception {
        String sql = "SELECT * FROM gamesinfo WHERE id = ?";
        return JDBCTemplate.queryForObject(sql,rowMapper,id);
    }

    @Override
    public List<GamesInfo> getInfoById(String Id) {
        String sql = "SELECT * FROM gamesinfo WHERE id = ?";
        return JDBCTemplate.query(sql,rowMapper,Id);
    }

    @Override
    public List<GamesInfo> searchGamesByTypeId(String typeId) {
        String sql="select * from gamesinfo where gametype_id = ?";
        return JDBCTemplate.query(sql,rowMapper,typeId);
    }
    @Override
    public List<GamesInfo> searchGamesByplatformId(String platformId) {
        String sql="select * from gamesinfo where platform = ?";
        return JDBCTemplate.query(sql,rowMapper,platformId);
    }
    @Override
    public List<GamesInfo> searchGamesByGamesName(String gameName) {
        String nameLike="%"+gameName+"%";
        String sql="SELECT * FROM gamesinfo WHERE game_name LIKE ? OR chinese_name LIKE ? ORDER BY release_date DESC";
        return JDBCTemplate.query(sql,rowMapper,nameLike,nameLike);
    }

    @Override
    public List<GamesInfo> searchInfoByReleaseDate(Date releaseDate) {
        String sql = "SELECT * FROM gamesinfo WHERE release_date > ?";
        return JDBCTemplate.query(sql, rowMapper, new java.sql.Date(releaseDate.getTime()));
    }

    @Override
    public List<GamesInfo> filterGames(String typeId, String yearId, String platformId) {
    StringBuilder sql = new StringBuilder("SELECT * FROM gamesinfo WHERE 1=1");
    List<Object> params = new ArrayList<>();

    if (typeId != null && !typeId.isEmpty()) {
        sql.append(" AND gametype_id = ?");
        params.add(typeId);
    }

    if (yearId != null && !yearId.isEmpty()) {
        String year = yearId.substring(0, 4); // 提取年份部分
        sql.append(" AND YEAR(release_date) = ?");
        params.add(year);
    }

    if (platformId != null && !platformId.isEmpty()) {
        sql.append(" AND platform = ?");
        params.add(platformId);
    }

    return JDBCTemplate.query(sql.toString(), rowMapper, params.toArray());
}

}
