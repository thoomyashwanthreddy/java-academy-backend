package com.academy.learning;
import org.springframework.jdbc.core.JdbcTemplate;
import java.time.LocalDate;
import java.util.*;
public final class StudyService {
 private StudyService(){}
 public static void record(JdbcTemplate db,UUID uid){
  db.update("INSERT INTO study_days(user_id,day) SELECT id,(now() AT TIME ZONE timezone)::date FROM users WHERE id=? ON CONFLICT DO NOTHING",uid);
 }
 static Map<String,Object> summary(JdbcTemplate db,UUID id){
  var goal=db.queryForMap("SELECT daily_goal,learning_goal,(now() AT TIME ZONE timezone)::date::text AS today FROM users WHERE id=?",id);
  LocalDate today=LocalDate.parse((String)goal.get("today"));
  Set<LocalDate> dates=new HashSet<>(db.query("SELECT day FROM study_days WHERE user_id=?",(rs,n)->rs.getObject(1,LocalDate.class),id));
  return Map.of("streak",streak(dates,today),"dailyGoal",goal.get("daily_goal"),"learningGoal",goal.get("learning_goal"),
    "todayXp",db.queryForObject("SELECT coalesce(sum(x.points),0)::int FROM xp_ledger x JOIN users u ON u.id=x.user_id WHERE u.id=? AND (x.created_at AT TIME ZONE u.timezone)::date=(now() AT TIME ZONE u.timezone)::date",Integer.class,id),
    "dueReviews",db.queryForObject("SELECT count(*)::int FROM review_queue WHERE user_id=? AND stage<3 AND due_at<=now()",Integer.class,id),
    "weakTopics",db.queryForList("""
     SELECT l.slug,l.title,sum(r.mistakes)::int AS mistakes FROM review_queue r JOIN questions q ON q.id=r.question_id JOIN lessons l ON l.id=q.lesson_id
     WHERE r.user_id=? AND r.stage<3 GROUP BY l.slug,l.title ORDER BY mistakes DESC,l.title LIMIT 5
     """,id),
    "exercisesSolved",db.queryForObject("SELECT count(DISTINCT exercise_id)::int FROM exercise_attempts WHERE user_id=? AND passed=total",Integer.class,id));
 }
 public static int streak(Set<LocalDate> days,LocalDate today){
  int n=0;LocalDate day=days.contains(today)?today:today.minusDays(1);
  while(days.contains(day)){n++;day=day.minusDays(1);}return n;
 }
 public static int intervalDays(int nextStage){return switch(nextStage){case 1->2;case 2->4;default->0;};}
}
