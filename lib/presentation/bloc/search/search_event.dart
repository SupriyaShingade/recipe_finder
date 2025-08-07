abstract class SearchEvent {}
class SearchMealsEvent extends SearchEvent {
  final String query;
  SearchMealsEvent(this.query);
}