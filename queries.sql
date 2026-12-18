-- The Best of Baseball Awards
-- Author: John Mitchell

SELECT * FROM people LIMIT 10;

SELECT * FROM batting LIMIT 10;

SELECT * FROM pitching LIMIT 10;

SELECT * FROM teams LIMIT 10;


-- =========================
-- Award 1: Heaviest Hitters
-- Objective: Find the heaviest hitter and 
-- report back the team and year
-- =========================
SELECT ROUND(AVG(people.weight), 2) AS average_weight,
       batting.teamid,
       batting.yearid
FROM people
JOIN batting
ON people.playerid = batting.playerid
GROUP BY batting.teamid, batting.yearid
ORDER BY average_weight DESC NULLS LAST
LIMIT 1;


-- ==========================
-- Award 2: Shortest Sluggers
-- Objective: Find the shorting slugger
-- =========================
SELECT ROUND(AVG(people.height),2) AS average_height,
       batting.teamid,
       batting.yearid
FROM people
JOIN batting
ON people.playerid = batting.playerid
GROUP BY batting.teamid, batting.yearid
ORDER BY average_height ASC NULLS LAST
LIMIT 1;

-- ==========================
-- Award 3: Biggest Spenders
-- Objective: Find the the team that 
-- was the biggest spender 
-- ==========================
SELECT SUM(salary) AS total_salary,
    teamid,
    yearid
FROM salaries
GROUP BY salaries.teamid, salaries.yearid
ORDER BY total_salary DESC NULLS LAST
LIMIT 1;

-- ==========================
-- Award 4: Cost per Win
-- Objective: Find the team with the least cost per win
-- Eligibility: Must during the year 2010
-- ==========================
SELECT
    salaries.teamid,
    salaries.yearid,
    ROUND((SUM(salaries.salary) / teams.w)::numeric, 2) AS cost_per_win
FROM salaries
JOIN teams
ON salaries.teamid = teams.teamid
AND salaries.yearid = teams.yearid
WHERE teams.yearid = 2010
GROUP BY  salaries.teamid, salaries.yearid, teams.w
ORDER BY cost_per_win ASC
LIMIT 1;

-- ==========================
-- Award 5: Priciest Starter
-- Objective: Find the highest salary per game started
-- Eligibility: At least 10 games started
-- ==========================
SELECT 
    salaries.playerid,
    salaries.yearid,
    salaries.salary,
    pitching.gs,
    ROUND((salaries.salary / pitching.gs)::numeric, 2) AS cost_per_start
FROM salaries
JOIN pitching
ON salaries.playerid = pitching.playerid
AND salaries.teamid = pitching.teamid
AND salaries.yearid = pitching.yearid
WHERE pitching.gs >= 10
ORDER BY cost_per_start DESC
LIMIT 1;

-- ============================================
-- Award 6: Best Value Batter (Custom Award)
-- Objective: Identify the player with the most
-- home runs per million dollars of salary.
-- Eligibility: At least 100 at-bats and a
-- salary greater than zero.
-- Scope: Individual player-team-season records.
-- ============================================
SELECT
    salaries.playerid,
    salaries.yearid,
    salaries.salary,
    batting.hr,
    ROUND(((batting.hr / salaries.salary) * 1000000)::numeric, 2) AS home_run_per_million
FROM batting
JOIN salaries
ON  salaries.playerid = batting.playerid
AND salaries.team_id = batting.team_id
AND salaries.yearid = batting.yearid
WHERE batting.ab >= 100
AND salaries.salary > 0
ORDER BY home_run_per_million DESC
LIMIT 1;
