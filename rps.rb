def janken
    puts "----------------------------"
    puts "じゃんけん..."

    loop do
        puts "0(グー) 1(チョキ) 2(パー) 3(戦わない)"
        player_hand = gets.chomp

        #3が入力されたら終了
        exit if player_hand == "3"

        #　バリデーション　(0,1,2以外を弾く)
        unless ["0","1","2"].include?(player_hand)
            puts "不正な値です。0~#の数字を入力してください。"
            next
        end

        player_hand = player_hand.to_i
        program_hand = rand(3) #0,1,2をランダムに生成

        hands = ["グー","チョキ","パー"]
        puts "ホイ！"
        puts "あなた: #{hands[player_hand]},相手: #{hands[program_hand]}"

        if player_hand == program_hand
            puts "あいこで..."
            next # あいこなのでループの最初に戻る
        elsif (player_hand == 0 && program_hand == 1) ||
              (player_hand == 1 && program_hand == 2) ||
              (player_hand == 2 && program_hand == 0) 
            return "player_win" # 勝ち
        else
            return "program_win" #　負け
        end
    end
end

def attimuite_hoi(winner)
    puts "------------------------"
    puts "あっち向いて〜"

    loop do
        puts "0(上) 1(下) 2(左) 3(右)"
        input = gets.chomp # 一旦入力を受け取る

        unless ["0","1","2","3"].include?(input)
            puts "不正な値です。0~3の数字を入力してください。"
            next
        end

        player_direction = input.to_i
        program_direction = rand(4)
        directions = ["上","下","左","右"]

        puts "ホイ！"
        puts "あなた: #{directions[player_direction]}, 相手: #{directions[program_direction]}"

       #　指と顔が同じ向きならtrue(勝ち/負け決定)、違うならfalse(じゃんけんへ)
       return player_direction == program_direction
    end
end

# メインの実行処理
loop do
    # 1.　じゃんけんをする
    result = janken

    # 2. あっち向いてホイをする
    if attimuite_hoi(result)
        if result == "player_win"
            puts "あなたの勝ちです！おめでとう！"
        else
            puts "相手の勝ちです！残念..."
        end
        break #　ゲーム終了
    else
        puts "引き分け！じゃんけんからやり直しです。"
        # 勝負がつかなかったので、loopによりじゃんけんに戻る
    end
end