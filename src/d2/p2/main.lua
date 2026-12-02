input =
"ryoogvrrgrygvryorrvvyvrogrovvvvvooooggyoorvyrygvyyooggrroororyrorrryooyyvvrovgvyogyvvrvoyorvvrygoryorogoyoyvoogrrrrgyrrorogrovorvoorvoooyggoyrrorovgorgvyyrooyrovyvgggyyooggorrrooorryvyyororrryovrooyrorvooogvyvorygvryyyrrygyrvorogrogorooogvyvyoryvvvryyrvoovvoyrrgrryyyoorrooyoryovoogryvoyrrorgyvoyvoogovoyvroooyyrooyyrrooooryyyvoyryorrgrrrryrrroorgrorryyrovorvgroogogovvovoyogyoyvyvrovgyyovyoogorovovorrogyorrogrvryrvogvyyrgvgrrvgvggoyryrovyroovrroyorgooovroyvgggrrvvvrggorvygogovygrrgogroyygooooyvvggyovorgyovrryrgrrroooyrggovroroorrooyrororrvgogoogyrgoovyrorogroovovoogorgyyyrvooyrgrogooyrvgrvyvrvorogoroogyrroyvrovyoyvyoryorvooorgorvgroryoorvgogyvogrovvovoyovooyoovroyyorrorrrrororvrorrrvoooooyyrrrrvrvrrgrvroovgvrovgooyvoororoovgrvyrgrgryyyvvvrovyoooogroooyvoorrygryrvrrvgvvvryrgorgrooogoyoyoovvyrogygyrvrvrygorogroovovorvyoovgrvgogovryvoogoyogovvrogorroorvyrrvggggogyvvyvvoorrorrvooovyvogggggyyroorgoovrvrvorrryvoooyrrgorovyrvgyyooyrooyrvgvyyyrorvvoryroryrgooooororyyroooyoryryrroyoryyg"

count = { 0, 0, 0, 0, 0, 0 }

function get_index(letter)
  if letter == "r" then
    return 1
  end

  if letter == "o" then
    return 2
  end

  if letter == "y" then
    return 3
  end

  if letter == "g" then
    return 4
  end

  if letter == "b" then
    return 5
  end

  if letter == "v" then
    return 6
  end
end

for i = 1, #input do
  char = input:sub(i, i)
  index = get_index(char)

  count[index] = count[index] + 1
end

running_count = count[1] * 6
last_existence = 1

for i = 2, #count do
  if count[i] > 1 then
    running_count = running_count + (count[i] - 1) * 6 + 6 - (i - last_existence)
  end
  if count[i] >= 1 then
    last_existence = i
  end
end

print(running_count)
