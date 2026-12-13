class Food {
  final String name;
  final double calories, protein, carbs, fat, fibre;
  final String category;
  const Food(this.name, this.calories, this.protein, this.carbs,
      this.fat, this.fibre, {this.category = 'General'});
}
