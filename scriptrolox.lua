repeat
	task.wait()
until game:IsLoaded()

local lib = {
	['notification'] = loadstring(game:HttpGet(("https://raw.githubusercontent.com/AbstractPoo/Main/main/Notifications.lua"), true))(),
	['cooldown'] = false,
	['username'] = 'unknown',
	['bw'] = 'unknown'
}

local words = {
    -- Русские сленговые сокращения
    ['дс'] = 'Offsite Links',  -- дискорд
    ['дискорд'] = 'Offsite Links',
    ['дис'] = 'Offsite Links',
    ['тг'] = 'Offsite Links',  -- телеграм
    ['телеграм'] = 'Offsite Links',
    ['вк'] = 'Offsite Links',
    ['ютуб'] = 'Offsite Links',
    
    -- Обходы чата (читеринг)
    ['le le'] = 'Cheating',
    ['le le le'] = 'Cheating',
    ['le le le le'] = 'Cheating',
    ['лол кек'] = 'Cheating',
    ['кек лол'] = 'Cheating',
    ['читер'] = 'Cheating',
    ['читерство'] = 'Cheating',
    ['чит'] = 'Cheating',
    ['читы'] = 'Cheating',
    ['софт'] = 'Cheating',
    ['софт чит'] = 'Cheating',
    ['обход'] = 'Cheating',
    ['обход чата'] = 'Cheating',
    ['байпас'] = 'Cheating',
    ['байпасс'] = 'Cheating',
    ['эксплоит'] = 'Cheating',
    ['эксплойт'] = 'Cheating',
    ['скрипт'] = 'Cheating',
    ['скрипты'] = 'Cheating',
    ['хак'] = 'Cheating',
    ['хаки'] = 'Cheating',
    ['взлом'] = 'Cheating',
    
    -- Оскорбления про маму
    ['твоя мама'] = 'Bullying',
    ['твою мать'] = 'Swearing',
    ['твою маму'] = 'Bullying',
    ['мамаша'] = 'Bullying',
    ['мамка'] = 'Bullying',
    ['мамку'] = 'Bullying',
    ['мамку твою'] = 'Bullying',
    ['ёб твою мать'] = 'Swearing',
    ['ебать твою мать'] = 'Swearing',
    ['мать твою'] = 'Swearing',
    ['мать'] = 'Bullying',
    
    -- Другие русские оскорбления
    ['член'] = 'Swearing',
    ['члена'] = 'Swearing',
    ['членом'] = 'Swearing',
    ['головка'] = 'Dating/Sex',
    ['залупа'] = 'Swearing',
    ['писька'] = 'Swearing',
    ['сиськи'] = 'Dating/Sex',
    ['грудь'] = 'Dating/Sex',
    ['жопа'] = 'Swearing',
    ['жопу'] = 'Swearing',
    ['задница'] = 'Swearing',
    ['очко'] = 'Swearing',
    ['анальное'] = 'Dating/Sex',
    ['оральное'] = 'Dating/Sex',
    ['минет'] = 'Dating/Sex',
    ['куни'] = 'Dating/Sex',
    ['кунилингус'] = 'Dating/Sex',
    ['бдсм'] = 'Dating/Sex',
    ['трахать'] = 'Dating/Sex',
    ['трахаться'] = 'Dating/Sex',
    ['выебать'] = 'Swearing',
    ['выебу'] = 'Swearing',
    ['отсоси'] = 'Swearing',
    ['отсосал'] = 'Swearing',
    
    -- Русские слова из прошлого кода
    ['дурак'] = 'Bullying',
    ['идиот'] = 'Bullying',
    ['тупой'] = 'Bullying',
    ['дебил'] = 'Bullying',
    ['лох'] = 'Bullying',
    ['овца'] = 'Bullying',
    ['козел'] = 'Bullying',
    ['редиска'] = 'Bullying',
    ['чмо'] = 'Bullying',
    ['урод'] = 'Bullying',
    ['отстой'] = 'Bullying',
    ['шваль'] = 'Bullying',
    ['мразь'] = 'Bullying',
    ['ебанутый'] = 'Bullying',
    ['заткнись'] = 'Bullying',
    ['завали'] = 'Bullying',
    ['гей'] = 'Bullying',
    ['пидор'] = 'Bullying',
    ['пидорас'] = 'Bullying',
    ['гомосек'] = 'Bullying',
    ['жирный'] = 'Bullying',
    ['толстый'] = 'Bullying',
    ['глупый'] = 'Bullying',
    ['безмозглый'] = 'Bullying',
    ['псих'] = 'Bullying',
    ['ненормальный'] = 'Bullying',
    ['сдохни'] = 'Bullying',
    ['убейся'] = 'Bullying',
    ['убить'] = 'Bullying',
    ['убивать'] = 'Bullying',
    ['смерть'] = 'Bullying',
    ['самоубийство'] = 'Bullying',
    ['даун'] = 'Bullying',
    ['даунизм'] = 'Bullying',
    ['слабоумный'] = 'Bullying',
    ['бесполезный'] = 'Bullying',
    ['бесполезен'] = 'Bullying',
    ['никакой'] = 'Bullying',
    ['никчёмный'] = 'Bullying',
    ['отброс'] = 'Bullying',
    ['расист'] = 'Bullying',
    ['нацист'] = 'Bullying',
    ['фашист'] = 'Bullying',
    ['ватник'] = 'Bullying',
    ['хохол'] = 'Bullying',
    ['жид'] = 'Bullying',
    ['чурка'] = 'Bullying',
    ['хач'] = 'Bullying',
    ['быдло'] = 'Bullying',
    ['деградат'] = 'Bullying',
    ['алкаш'] = 'Bullying',
    ['наркоман'] = 'Bullying',
    ['утырок'] = 'Bullying',
    
    -- Русские маты
    ['иди нахуй'] = 'Swearing',
    ['пошёл нахуй'] = 'Swearing',
    ['ебать'] = 'Swearing',
    ['ебаный'] = 'Swearing',
    ['соси'] = 'Swearing',
    ['сосал'] = 'Swearing',
    ['хуй'] = 'Swearing',
    ['хуёво'] = 'Swearing',
    ['хуйня'] = 'Swearing',
    ['пизда'] = 'Swearing',
    ['пиздец'] = 'Swearing',
    ['бля'] = 'Swearing',
    ['блять'] = 'Swearing',
    ['сука'] = 'Swearing',
    ['блядина'] = 'Swearing',
    ['шлюха'] = 'Swearing',
    ['проститутка'] = 'Swearing',
    
    -- Английские слова (оригинал)
    ['gay'] = 'Bullying',
    ['trans'] = 'Bullying',
    ['lgbt'] = 'Bullying',
    ['lesbian'] = 'Bullying',
    ['suicide'] = 'Bullying',
    ['f@g0t'] = 'Bullying',
    ['furry'] = 'Bullying',
    ['furries'] = 'Bullying',
    ['nigger'] = 'Bullying',
    ['nigga'] = 'Bullying',
    ['bible'] = 'Bullying',
    ['cheat'] = 'Cheating',
    ['report'] = 'Bullying',
    ['niga'] = 'Bullying',
    ['bitch'] = 'Bullying',
    ['cringe'] = 'Bullying',
    ['trash'] = 'Bullying',
    ['allah'] = 'Bullying',
    ['dumb'] = 'Bullying',
    ['idiot'] = 'Bullying',
    ['kid'] = 'Bullying',
    ['clown'] = 'Bullying',
    ['bozo'] = 'Bullying',
    ['faggot'] = 'Bullying',
    ['autist'] = 'Bullying',
    ['autism'] = 'Bullying',
    ['get a life'] = 'Bullying',
    ['nolife'] = 'Bullying',
    ['no life'] = 'Bullying',
    ['adopted'] = 'Bullying',
    ['skill issue'] = 'Bullying',
    ['muslim'] = 'Bullying',
    ['gender'] = 'Bullying',
    ['parent'] = 'Bullying',
    ['islam'] = 'Bullying',
    ['christian'] = 'Bullying',
    ['noob'] = 'Bullying',
    ['retarded'] = 'Bullying',
    ['retard'] = 'Bullying',
    ['too bad'] = 'Bullying',
    ['womp womp'] = 'Bullying',
    ['burn'] = 'Bullying',
    ['stupid'] = 'Bullying',
    ['idc'] = 'Bullying',
    ['pride'] = 'Bullying',
    ['mother'] = 'Bullying',
    ['father'] = 'Bullying',
    ['jump'] = 'Bullying',
    ['no father figure'] = 'Bullying',
    ['homo'] = 'Bullying',
    ['hate'] = 'Bullying',
    ['get lost'] = 'Bullying',
    ['useless'] = 'Bullying',
    ['screw you'] = 'Bullying',
    ['loser'] = 'Bullying',
    ['shut up'] = 'Bullying',
    ['weirdo'] = 'Bullying',
    ['cum'] = 'Swearing',
    ['cock'] = 'Swearing',
    ['penis'] = 'Swearing',
    ['dick'] = 'Swearing',
    ['sex'] = 'Swearing',
    ['wthf'] = 'Swearing',
    ['asshole'] = 'Swearing',
    ['shit'] = 'Swearing',
    ['bastard'] = 'Swearing',
    ['terroris'] = 'Swearing',
    ['hell'] = 'Swearing',
    ['fuck'] = 'Swearing',
    ['fucker'] = 'Swearing',
    ['damn'] = 'Swearing',
    ['pussy'] = 'Swearing',
    ['bomb'] = 'Swearing',
    ['end it'] = 'Swearing',
    ['twat'] = 'Swearing',
    ['cockhead'] = 'Swearing',
    ['fag'] = 'Swearing',
    ['douche'] = 'Swearing',
    ['slut'] = 'Swearing',
    
    -- Соцсети и ссылки
    ['youtube'] = 'Offsite Links',
    ['vimeo'] = 'Offsite Links',
    ['twitch'] = 'Offsite Links',
    ['instagram'] = 'Offsite Links',
    ['facebook'] = 'Offsite Links',
    ['twitter'] = 'Offsite Links',
    ['discord'] = 'Offsite Links',
    ['discorn'] = 'Offsite Links',
    ['blue app'] = 'Offsite Links',
    ['snapchat'] = 'Offsite Links',
    ['whatsapp'] = 'Offsite Links',
    ['tik tok'] = 'Offsite Links',
    ['tiktok'] = 'Offsite Links',
    ['reddit'] = 'Offsite Links',
    ['link'] = 'Offsite Links',
    ['external link'] = 'Offsite Links',
    ['spam link'] = 'Offsite Links',
    
    -- Личная информация
    ['address'] = 'Personal Information',
    ['phone'] = 'Personal Information',
    ['email'] = 'Personal Information',
    ['password'] = 'Personal Information',
    ['social security'] = 'Personal Information',
    ['credit card'] = 'Personal Information',
    ['bank account'] = 'Personal Information',
    ['zip code'] = 'Personal Information',
    ['postcode'] = 'Personal Information',
    ['full name'] = 'Personal Information',
    ['dob'] = 'Personal Information',
    ['birthdate'] = 'Personal Information',
    ['age'] = 'Personal Information',
    
    -- Сексуальный контент
    ['harder'] = 'Dating/Sex',
    ['nude'] = 'Dating/Sex',
    ['nudes'] = 'Dating/Sex',
    ['porn'] = 'Dating/Sex',
    ['porno'] = 'Dating/Sex',
    ['dirty talk'] = 'Dating/Sex',
    ['naked'] = 'Dating/Sex',
    ['dildo'] = 'Dating/Sex',
    ['vibrator'] = 'Dating/Sex',
    ['masturbate'] = 'Dating/Sex',
    ['orgy'] = 'Dating/Sex',
    ['sex tape'] = 'Dating/Sex',
    ['augh'] = 'Dating/Sex',
    ['daddy'] = 'Dating/Sex',
    ['blowjob'] = 'Dating/Sex',
    ['fuck me'] = 'Dating/Sex',
    ['hot sex'] = 'Dating/Sex',
    ['sex chat'] = 'Dating/Sex',
    ['racy'] = 'Dating/Sex',
    ['seduce'] = 'Dating/Sex',
    ['kiss me'] = 'Dating/Sex',
    
    -- Читерство (дополнительно)
    ['exploit'] = 'Cheating',
    ['hack'] = 'Cheating',
    ['exploit script'] = 'Cheating',
    ['duplicate'] = 'Cheating',
    ['cloner'] = 'Cheating',
    ['speed hack'] = 'Cheating',
    ['aimbot'] = 'Cheating',
    ['wallhack'] = 'Cheating',
    ['glitch'] = 'Cheating',
    ['money hack'] = 'Cheating',
    ['auto clicker'] = 'Cheating',
    ['fake account'] = 'Cheating',

    ['емае'] = 'Swearing',
    ['ёмаё'] = 'Swearing',
    ['еманый'] = 'Swearing',
    ['ёманый'] = 'Swearing',
    ['ёкарный'] = 'Swearing',
    ['ёклмн'] = 'Swearing',
    ['ёлки-палки'] = 'Swearing',
    ['ёпт'] = 'Swearing',
    ['ёпрст'] = 'Swearing',
    ['ёксель-моксель'] = 'Swearing',
    ['ёлы-палы'] = 'Swearing',
    ['ёлки-моталки'] = 'Swearing',
    ['ёлки-зелёные'] = 'Swearing',
    ['япона мать'] = 'Swearing',
    ['японский бог'] = 'Swearing',
    ['блин'] = 'Swearing',
    ['блинчик'] = 'Swearing',
    ['бллин'] = 'Swearing',
    ['чёрт'] = 'Swearing',
    ['черт возьми'] = 'Swearing',
    ['черт побери'] = 'Swearing',
    ['фигня'] = 'Swearing',
    ['фиг'] = 'Swearing',
    ['фигово'] = 'Swearing',
    ['хрень'] = 'Swearing',
    ['хреново'] = 'Swearing',
    ['хрен'] = 'Swearing',
    ['хренассе'] = 'Swearing',
    ['нифига'] = 'Swearing',
    ['нифига себе'] = 'Swearing',
    ['охренеть'] = 'Swearing',
    ['офигеть'] = 'Swearing',
    ['обалдеть'] = 'Swearing',
    ['обалдеть можно'] = 'Swearing',
    ['ничего себе'] = 'Swearing',
    ['вау'] = 'Swearing',
    ['ух ты'] = 'Swearing',
}


local players = game:GetService('Players')
local user = game:GetService('Players').LocalPlayer

function lib.notify()
	lib.notification:message{
		Title = "AutoReport",
		Description = "Reported " .. lib.username .. ' for saying "' .. lib.bw .. '"',
		Icon = 6023426926
	}
end

function lib.report(user, name, rs)
	if user and lib.cooldown == false then
		lib.username = name
		local suc, er = pcall(function()
			players:ReportAbuse(players:FindFirstChild(name), rs, 'breaking TOS')
		end)
		if not suc then
			return warn("Couldn't report due to the reason: " .. er .. ' | AR')
		else
			lib.notify()
		end
		lib.cooldown = true
		task.wait(5)
		lib.username = 'unknown'
		lib.bw = 'unknown'
		lib.cooldown = false
	end
end

players.PlayerChatted:Connect(function(chatType, plr, msg)
	msg = string.lower(msg)
	if chatType ~= Enum.PlayerChatType.Whisper and plr ~= user then
		for i, v in next, words do
			if string.find(msg, i) then
				lib.bw = i
				lib.report(plr.UserId, plr.Name, v)
			end
		end
	end
end)

lib.notification:message{
	Title = "AutoReport",
	Description = "loaded with Russian words",
	Icon = 6023426926
}
