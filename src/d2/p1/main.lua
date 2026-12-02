input =
"ryoogvrrgrygvryorrvvyvrogrovvvvvooooggyoorvyrygvyyooggrroororyrorrryooyyvvrovgvyogyvvrvoyorvvrygoryorogoyoyvoogrrrrgyrrorogrovorvoorvoooyggoyrrorovgorgvyyrooyrovyvgggyyooggorrrooorryvyyororrryovrooyrorvooogvyvorygvryyyrrygyrvorogrogorooogvyvyoryvvvryyrvoovvoyrrgrryyyoorrooyoryovoogryvoyrrorgyvoyvoogovoyvroooyyrooyyrrooooryyyvoyryorrgrrrryrrroorgrorryyrovorvgroogogovvovoyogyoyvyvrovgyyovyoogorovovorrogyorrogrvryrvogvyyrgvgrrvgvggoyryrovyroovrroyorgooovroyvgggrrvvvrggorvygogovygrrgogroyygooooyvvggyovorgyovrryrgrrroooyrggovroroorrooyrororrvgogoogyrgoovyrorogroovovoogorgyyyrvooyrgrogooyrvgrvyvrvorogoroogyrroyvrovyoyvyoryorvooorgorvgroryoorvgogyvogrovvovoyovooyoovroyyorrorrrrororvrorrrvoooooyyrrrrvrvrrgrvroovgvrovgooyvoororoovgrvyrgrgryyyvvvrovyoooogroooyvoorrygryrvrrvgvvvryrgorgrooogoyoyoovvyrogygyrvrvrygorogroovovorvyoovgrvgogovryvoogoyogovvrogorroorvyrrvggggogyvvyvvoorrorrvooovyvogggggyyroorgoovrvrvorrryvoooyrrgorovyrvgyyooyrooyrvgvyyyrorvvoryroryrgooooororyyroooyoryryrroyoryyg"

pre_computed = {}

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

function pre_compute()
  for i = 1, 6 do
    t = {}
    for j = 1, 6 do
      if i == j then
        t[#t + 1] = 6
      else
        if i < j then
          t[#t + 1] = j - i
        else
          t[#t + 1] = 6 - (i - j)
        end
      end
    end
    pre_computed[#pre_computed + 1] = t
  end
end

pre_compute()

running_count = 0
last = "r"
for i = 1, #input do
  c_char = input:sub(i, i)
  index1 = get_index(last)
  index2 = get_index(c_char)

  running_count = running_count + pre_computed[index1][index2]
  last = c_char
end

print(running_count)
