hands = ["グー", "チョキ", "パー"]
puts "じゃんけん・・・ホイ！"

while true

  #自分の手を入力
  while true
    puts "0: グー、1: チョキ、2: パー、3: 戦わない"

    my_hand = gets.to_i

    if my_hand >= 0 && my_hand <= 3
      break
    else
      puts "0〜3の数字を入力してください"
    end
  end

  #戦わない場合
  if my_hand == 3
    puts "ゲームを終了します"
    break
  end

  enemy_hand = rand(3)
  puts "-------------------------------------"
  puts "あなた：#{hands[my_hand]}を出しました"
  puts "相手：#{hands[enemy_hand]}を出しました"
  puts "-------------------------------------"

  #じゃんけんの勝敗
  if my_hand == enemy_hand
    puts "あいこで〜〜ショ！"
    next
  elsif (my_hand == 0 && enemy_hand == 1) ||
        (my_hand == 1 && enemy_hand == 2) ||
        (my_hand == 2 && enemy_hand == 0)
    winner = "あなた"
    loser = "相手"

  else
    winner = "相手"
    loser = "あなた"
  end

  # あっち向いてホイ
  directions = ["上", "下", "左", "右"]

  puts "あっち向いてホイ！"

  if winner == "あなた"
    while true
      puts "0: 上、1: 下、2: 左、3: 右"

      winner_direction = gets.to_i

      if winner_direction >= 0 && winner_direction <= 3
        break
      else
        puts "0〜3の数字を入力してください"
      end
    end
  else
    winner_direction = rand(4)
  end

  if loser == "あなた"
    while true
      puts "0: 上、1: 下、2: 左、3: 右"

      loser_direction = gets.to_i

      if loser_direction >= 0 && loser_direction <= 3
        break
      else
        puts "0〜3の数字を入力してください"
      end
    end
  else
    loser_direction = rand(4)
  end

  puts "#{winner}：#{directions[winner_direction]}"
  puts "#{loser}：#{directions[loser_direction]}"

  #方向が一致したか判定
  if winner_direction == loser_direction
    puts "-------------------------------------"
    puts "#{winner}の勝ち！"
    puts "ゲーム終了です"
    puts "-------------------------------------"
    break
  else
    puts "-------------------------------------"
    puts "方向が違いました！"
    puts "もう一度じゃんけんをします。じゃんけん・・・ホイ！"
    puts "-------------------------------------"
  end
end