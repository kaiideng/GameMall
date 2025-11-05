package cn.edu.neusoft.mall.controller;

import cn.edu.neusoft.framework.annotations.Controller;
import cn.edu.neusoft.framework.annotations.RequestMapping;
import cn.edu.neusoft.framework.annotations.RequestParam;
import cn.edu.neusoft.framework.annotations.ResponseBody;
import cn.edu.neusoft.framework.model.ModelAndView;
import cn.edu.neusoft.mall.entity.GameConsoles;
import cn.edu.neusoft.mall.entity.GamesInfo;
import cn.edu.neusoft.mall.service.GameConsolesService;
import cn.edu.neusoft.mall.service.GameInfoService;
import cn.edu.neusoft.mall.service.impl.GameConsolesServiceImpl;
import cn.edu.neusoft.mall.service.impl.GameInfoServiceImpl;
import org.springframework.http.ResponseEntity;


import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Controller
public class MallController {
    GameInfoService gamesInfoService = new GameInfoServiceImpl();
    GameConsolesService gameConsolesService = new GameConsolesServiceImpl();

    @RequestMapping("/index")
    public ModelAndView mallIndex() {
        ModelAndView mv = new ModelAndView("index");
        return mv;
    }

    @RequestMapping("/search")
    public ModelAndView searchGameName(@RequestParam(name = "keyword") String keyword) {
        ModelAndView mv = new ModelAndView("gameType");
        List<GamesInfo> gamesList = gamesInfoService.searchGamesListByGameName(keyword);
        mv.addObject("games", gamesList);
        return mv;
    }
    @RequestMapping("/searchSuggestion")
    @ResponseBody // 返回 JSON 数据
    public ResponseEntity<?> searchSuggestion(@RequestParam(name = "keyword") String keyword) {
        List<GamesInfo> suggestions = gamesInfoService.searchGamesListByGameName(keyword);
        // 将结果封装为 Map 并返回
        Map<String, Object> result = new HashMap<>();
        result.put("suggestions", suggestions);
        System.out.println("Search suggestions: " + suggestions);
        System.out.println(ResponseEntity.ok(result));
        return ResponseEntity.ok(result);

    }

    @RequestMapping("/filterGames")
    public ModelAndView filterGames(
            @RequestParam(name = "typeId") String typeId,
            @RequestParam(name = "yearId") String yearId,
            @RequestParam(name = "platformId") String platformId) {

        ModelAndView mv = new ModelAndView("game");
        List<GamesInfo> gamesList = gamesInfoService.filterGames(typeId, yearId, platformId);

        if (typeId != null && !typeId.isEmpty()) {
            mv.addObject("typeId", typeId);
            mv.addObject("typeGames", gamesList);
        } else if (yearId != null && !yearId.isEmpty()) {
            mv.addObject("yearId", yearId);
            mv.addObject("yearGames", gamesList);
        } else if (platformId != null && !platformId.isEmpty()) {
            mv.addObject("platformId", platformId);
            mv.addObject("platformGames", gamesList);
        } else {
            mv.addObject("allGames", gamesList);
        }
        return mv;
    }

    @RequestMapping("/gameDetail")
    public ModelAndView gameDetail(@RequestParam(name = "gameId") String gameId) throws Exception {
        ModelAndView mv = new ModelAndView("gameDetail");
        GamesInfo games = gamesInfoService.searchGamesListByGameId(gameId);
        System.out.println(games);
        mv.addObject("games", games);
        return mv;
    }

    @RequestMapping("/gameNew")
    public ModelAndView gameNew(@RequestParam(name = "releaseDate") String releaseDateStr) throws Exception {
        ModelAndView mv = new ModelAndView("gameNew");
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        Date releaseDate = null;
        try {
            releaseDate = sdf.parse(releaseDateStr);
        } catch (ParseException e) {
            throw new IllegalArgumentException("日期格式错误");
        }
        List<GamesInfo> games = gamesInfoService.searchGamesByReleaseDate(releaseDate);
        mv.addObject("games", games);

        return mv;
    }

    @RequestMapping("/consoles")
    public ModelAndView GameConsole() {
        ModelAndView mv = new ModelAndView("consoles");
        List<GameConsoles> consolesList = gameConsolesService.listAllGameConsoles();
        mv.addObject("consoles", consolesList);
        return mv;
    }
    @RequestMapping("/consolesDetail")
    public ModelAndView ConsolesDetail(@RequestParam(name = "consolesId") String consolesId) throws Exception {
        ModelAndView mv = new ModelAndView("consolesDetail");
        GameConsoles consoles = gameConsolesService.searchConsolesListByConsolesId(consolesId);
        System.out.println(consoles);
        mv.addObject("consoles", consoles);
        return mv;
    }
}