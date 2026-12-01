-- Verify the number of team-seasons and the analysis period
SELECT
    COUNT(*) AS total_team_seasons,
    MIN(yearID) AS first_season,
    MAX(yearID) AS last_season,
    COUNT(DISTINCT yearID) AS total_seasons
FROM mlb_teams;

-- Classify each team-season based on winning percentage
SELECT
    yearID,
    name,
    TimePeriod,
    ROUND(WinPct, 3) AS winning_percentage,
    CASE
        WHEN WinPct >= 0.600 THEN 'Elite'
        WHEN WinPct >= 0.550 THEN 'Strong'
        WHEN WinPct >= 0.500 THEN 'Average'
        WHEN WinPct >= 0.450 THEN 'Below Average'
        ELSE 'Poor'
    END AS performance_category
FROM mlb_teams
ORDER BY WinPct DESC;

-- Compare offensive and pitching statistics of elite teams across eras
-- Elite teams are defined as having a winning percentage of 60% or higher

SELECT
    TimePeriod,
    COUNT(*) AS elite_team_seasons,
    ROUND(AVG(WinPct), 3) AS avg_win_pct,
    ROUND(AVG(R_per_G), 2) AS avg_runs,
    ROUND(AVG(HR_per_G), 2) AS avg_home_runs,
    ROUND(AVG(BB_per_G), 2) AS avg_walks,
    ROUND(AVG(SO_per_G), 2) AS avg_batting_strikeouts,
    ROUND(AVG(SB_per_G), 2) AS avg_stolen_bases,
    ROUND(AVG(ERA), 2) AS avg_era,
    ROUND(AVG(RA_per_G), 2) AS avg_runs_allowed,
    ROUND(AVG(SOA_per_G), 2) AS avg_pitching_strikeouts
FROM mlb_teams
WHERE WinPct >= 0.600
GROUP BY TimePeriod
ORDER BY TimePeriod;

-- Compare elite teams against non-elite teams within each era
-- Calculate average offensive and pitching statistics for each group

SELECT
    TimePeriod,
    CASE
        WHEN WinPct >= 0.600 THEN 'Elite'
        ELSE 'Non-Elite'
    END AS team_category,
    COUNT(*) AS team_seasons,
    ROUND(AVG(WinPct), 3) AS avg_win_pct,
    ROUND(AVG(R_per_G), 2) AS avg_runs,
    ROUND(AVG(HR_per_G), 2) AS avg_home_runs,
    ROUND(AVG(BB_per_G), 2) AS avg_walks,
    ROUND(AVG(SB_per_G), 2) AS avg_stolen_bases,
    ROUND(AVG(ERA), 2) AS avg_era,
    ROUND(AVG(RA_per_G), 2) AS avg_runs_allowed,
    ROUND(AVG(SOA_per_G), 2) AS avg_pitching_strikeouts
FROM mlb_teams
GROUP BY TimePeriod, team_category
ORDER BY TimePeriod, team_category;

-- Calculate statistical differences between elite and non-elite teams
-- Positive values indicate higher averages for elite teams
-- Negative values indicate lower averages for elite teams

SELECT
    TimePeriod,

    ROUND(
        AVG(CASE WHEN WinPct >= 0.600 THEN HR_per_G END) -
        AVG(CASE WHEN WinPct < 0.600 THEN HR_per_G END), 3
    ) AS home_run_gap,

    ROUND(
        AVG(CASE WHEN WinPct >= 0.600 THEN BB_per_G END) -
        AVG(CASE WHEN WinPct < 0.600 THEN BB_per_G END), 3
    ) AS walks_gap,

    ROUND(
        AVG(CASE WHEN WinPct >= 0.600 THEN SB_per_G END) -
        AVG(CASE WHEN WinPct < 0.600 THEN SB_per_G END), 3
    ) AS stolen_base_gap,

    ROUND(
        AVG(CASE WHEN WinPct >= 0.600 THEN ERA END) -
        AVG(CASE WHEN WinPct < 0.600 THEN ERA END), 3
    ) AS era_gap,

    ROUND(
        AVG(CASE WHEN WinPct >= 0.600 THEN SOA_per_G END) -
        AVG(CASE WHEN WinPct < 0.600 THEN SOA_per_G END), 3
    ) AS pitching_strikeout_gap

FROM mlb_teams
GROUP BY TimePeriod
ORDER BY TimePeriod;

-- Calculate league-adjusted statistics for each team-season
-- Compare each team's performance against its season's MLB average

SELECT
    yearID,
    teamID,
    name,
    TimePeriod,
    ROUND(WinPct, 3) AS winning_percentage,

    ROUND(
        HR_per_G - AVG(HR_per_G) OVER (PARTITION BY yearID), 3
    ) AS hr_above_average,

    ROUND(
        BB_per_G - AVG(BB_per_G) OVER (PARTITION BY yearID), 3
    ) AS walks_above_average,

    ROUND(
        AVG(ERA) OVER (PARTITION BY yearID) - ERA, 3
    ) AS era_advantage,

    ROUND(
        SOA_per_G - AVG(SOA_per_G) OVER (PARTITION BY yearID), 3
    ) AS pitching_k_above_average

FROM mlb_teams
ORDER BY yearID, WinPct DESC;

-- Calculate league-adjusted statistics before filtering for Detroit
WITH league_comparison AS (
    SELECT
        yearID,
        teamID,
        name,
        W,
        L,
        WinPct,

        HR_per_G - AVG(HR_per_G) OVER (
            PARTITION BY yearID
        ) AS hr_advantage,

        BB_per_G - AVG(BB_per_G) OVER (
            PARTITION BY yearID
        ) AS walks_advantage,

        AVG(ERA) OVER (
            PARTITION BY yearID
        ) - ERA AS era_advantage,

        SOA_per_G - AVG(SOA_per_G) OVER (
            PARTITION BY yearID
        ) AS pitching_k_advantage

    FROM mlb_teams
)

-- Display Detroit Tigers performance relative to MLB averages
SELECT
    yearID,
    name,
    W,
    L,
    ROUND(WinPct, 3) AS winning_percentage,
    ROUND(hr_advantage, 3) AS hr_advantage,
    ROUND(walks_advantage, 3) AS walks_advantage,
    ROUND(era_advantage, 3) AS era_advantage,
    ROUND(pitching_k_advantage, 3) AS pitching_k_advantage
FROM league_comparison
WHERE teamID = 'DET'
ORDER BY yearID DESC;

-- Test whether the shortened 2020 season affects elite team frequency
SELECT
    TimePeriod,
    COUNT(*) AS total_team_seasons,
    SUM(CASE WHEN WinPct >= 0.600 THEN 1 ELSE 0 END)
        AS elite_team_seasons,
    ROUND(
        100.0 * AVG(
            CASE WHEN WinPct >= 0.600 THEN 1 ELSE 0 END
        ), 2
    ) AS elite_percentage
FROM mlb_teams
WHERE yearID != 2020
GROUP BY TimePeriod
ORDER BY TimePeriod;