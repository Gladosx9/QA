import '../models/team.dart';

class GameEngine {
  final List<Team> teams;
  int currentTeamIndex = 0;

  GameEngine(this.teams);

  Team get currentTeam => teams[currentTeamIndex];

  Team get otherTeam =>
      teams[(currentTeamIndex + 1) % teams.length];

  void nextTurn() {
    currentTeamIndex =
        (currentTeamIndex + 1) % teams.length;
  }

  void addScore(Team team, int points) {
    team.score += points;
  }
}
