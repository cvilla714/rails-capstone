# Example content, written for this demo. Nobody can sign in as these authors online,
# because each one gets a random password there.
authors = %w[luffy zorro sanji jinbei robin].map do |name|
  User.find_or_create_by!(email: "#{name}@example.com") do |user|
    user.name = name.capitalize
    user.password = Rails.env.production? ? SecureRandom.base58(40) : 'local-only-password'
  end
end

content = {
  'Soccer Headlines' => ['soccer', [
    ['Why the first touch matters most',
     "A good first touch gives a player time. The ball stops where the next move begins, and the defender arrives too late.\n\n" \
     'Coaches train it with short passes against a wall: both feet, one touch to control, one touch to return.'],
    ['How a high press wins the ball back',
     "Teams that press high try to win the ball close to the other goal. Every player moves at the same time and closes the nearest pass.\n\n" \
     'The risk is the space behind the last line, so the goalkeeper has to stay awake.']
  ]],
  'NBA Headlines' => ['basketball', [
    ['The pick and roll, explained in one minute',
     "One player sets a screen, the other dribbles past it, and the defense has to choose. If both defenders follow the ball, the screener rolls to the basket alone.\n\n" \
     'It is one of the oldest plays in basketball, and still one of the hardest to stop.'],
    ['What the three-point line changed',
     'The three-point line moved shooters away from the basket and opened the middle of the court. Tall players now practice long shots as well.']
  ]],
  'NFL Top-Stories' => ['football', [
    ['Reading a defense before the snap',
     "Quarterbacks look for clues in the seconds before a play. How many safeties are deep? Is a linebacker leaning forward?\n\n" \
     'The answers decide whether the play stays the same or changes at the line.'],
    ['Special teams decide close games',
     'Field position is easy to forget and hard to win without. A good punt can be worth as much as a long drive.']
  ]],
  'MLB Latest-News' => ['baseball', [
    ['Why pitchers change speeds',
     "A hitter has less than half a second to decide. A slower pitch that looks like a fastball makes the swing start too early.\n\n" \
     'That is why the changeup works best when the arm moves exactly the same way.'],
    ['The quiet value of a walk',
     'A walk looks boring on the scoreboard, but it puts a runner on base and makes the pitcher work harder.']
  ]],
  'NHL Top News' => ['hockey', [
    ['How a power play finds its shot',
     "With one player more on the ice, the team spreads out and moves the puck quickly. The goal is to pull the defenders out of the middle.\n\n" \
     'When a lane opens, the shot has to leave the stick at once.'],
    ['Goalkeepers and the art of the angle',
     'A goalkeeper who moves a step forward makes the net look smaller. A step too many leaves the back of the net open.']
  ]]
}

content.each_with_index do |(name, (image, articles)), index|
  category = Category.find_or_create_by!(name:) do |new_category|
    new_category.priority = (index * 2) + 1
    new_category.creator = authors[index]
  end

  articles.each_with_index do |(title, body), position|
    author = authors[(index + position) % authors.size]
    article = Article.find_or_create_by!(title:) do |new_article|
      new_article.assign_attributes(body:, author:, image: "/demo/#{image}.svg", categories: [category])
    end
    article.likes.find_or_create_by!(user: author)
  end
end
