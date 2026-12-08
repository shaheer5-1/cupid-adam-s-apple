function love.load()
  math.randomseed(os.time())
  player={x=370,y=540,w=60,h=20,speed=350}
  apple ={x=400,y=0,size=20,speed=200}
  score=0
  lives=3
  gameover=false
  font = love.graphics.newFont(24)
  love.graphics.setFont(font)
  applesprite=love.graphics.newImage("sprites/apple.png")
end

function resetapple()
    apple.y=0;
    apple.x=math.random(0,800-apple.size);
end

function love.update(dt)
  if (lives==0) then
    gameover = true
    return
  end
  if love.keyboard.isDown("right") then
    player.x = player.x + player.speed * dt
  end
  if love.keyboard.isDown("left") then
    player.x = player.x - player.speed * dt
  end
  if (player.x<0) then
    player.x=0
  end
  if (player.x+player.w>800) then
    player.x=800-player.w
  end
  apple.y = apple.y + apple.speed * dt
  if (apple.y > 600) then
    resetapple()
    lives=lives-1;
  end;
  if (apple.y+apple.size>=player.y and ((player.x<=apple.x and apple.x<=player.x+player.w) or (player.x<=apple.x+apple.size and apple.x+apple.size<=player.x+player.w))) then
    score=score+1
    if (score%10==0) then
      apple.speed=apple.speed+50
    end
    resetapple()
  end
end

function love.draw()
  if (gameover) then
    love.graphics.printf("Game over ", 0, 280, 800, "center")
    if love.keyboard.isDown("r") then
      love.load()
    end
    return
  end
  love.graphics.rectangle("fill", player.x, player.y, player.w, player.h)
  -- love.graphics.setColor(1,0,0)
  -- love.graphics.rectangle("fill",apple.x,apple.y,apple.size,apple.size)
  love.graphics.draw(applesprite,apple.x,apple.y)
  love.graphics.setColor(1,1,1)

  love.graphics.print("Score: " .. score, 10,10)
  love.graphics.print("Lives: " .. lives, 10,30)
end
