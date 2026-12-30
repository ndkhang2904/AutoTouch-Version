require"func"

function pindangnhap()
--xoa()xoa()xoa()xoa()xoa()
so2()so9()so0()so4()so9()so6()
--so0()so1()so0()so1()so6()so3()
end
function otp()
so9()so9()so9()so9()so9()so6()
--so1()so1()so1()so1()so1()so1()
-- 	so2()so0()so1()so5()
end
function dangngapvp()
local count = 0
repeat
-- Đăng nhập lại ok
local colors = {
        { 2537323, 0, 0 },
        { 5883276, 4, 4 },
        { 1618786, 0, 35 },
        { 109907, 28, 21 },
        { 831578, 12, 18 },
        { 8114083, -5, 17 },
        { 5030532, 53, -3 },
        { 109907, 37, -2 },
        { 109907, 54, 35 },
        { 1946981, 35, 15 },
        { 2471786, 65, 9 },
        { 9885108, 66, 35 },
        { 9950901, 79, 35 },
        { 11853511, 109, 9 },
        { 1881189, 93, 38 },
        { 109907, 113, 35 },
        { 2471786, 136, 9 },
        { 569176, 133, 35 },
        { 9885364, 137, 31 },
        { 10016693, 150, 32 },
        { 6080142, 166, 0 },
        { 4505470, 162, 34 },
        { 12181706, 184, 34 },
        { 1225310, 208, 4 },
        { 1946981, 193, 4 },
        { 1487713, 190, 31 },
        { 109907, 209, 35 },
        { 109907, 201, 42 }
}
local region = {660, 1250, 250, 100}
local result = findColors(colors, 0, region)
if result[1] ~= nil then
    local x = result[1][1]
    local y = result[1][2]
    tap(x, y)
    sleep(200)
end


-- Ấn vào đăng nhập
-- Đăng nhập ok
local colors = {
        { 7459231, 0, 0 },
        { 8443561, 19, -12 },
        { 16777215, 23, -2 },
        { 12577492, 34, 3 },
        { 16777215, 12, 24 },
        { 16777215, 68, -2 },
        { 9952953, 63, -4 },
        { 16777215, 60, 10 },
        { 10149819, 85, 6 },
        { 10215356, 72, 11 },
        { 9165489, 106, -5 },
        { 7327901, 93, 9 },
        { 11396552, 114, 4 },
        { 15005421, 117, 25 },
        { 6606230, 132, 24 },
        { 16777215, 130, 9 },
        { 16777215, 156, 4 },
        { 16777215, 139, 16 },
        { 16777215, 139, 29 },
        { 16777215, 155, 26 },
        { 16383483, 62, 25 },
        { 16777215, 22, 14 },
        { 16777215, -5, 14 },
        { 109907, 1, 7 },
        { 109907, 14, 7 },
        { 109907, 44, 33 },
        { 109907, 49, 19 },
        { 109907, 123, 15 },
        { 109907, 109, 15 },
        { 109907, 146, 15 }
}
local region = {837, 1196, 350, 100}
local result = findColors(colors, 0, region)
if result[1] ~= nil then
    local x = result[1][1]
    local y = result[1][2]
    usleep(500000)
    tap(x, y)

    usleep(2000000)
    count = count + 1
            if count >= 15 then
        toast("Đơ APP chạy lại")
        sleep(100)
            appKill("com.vnp.VpBankOnline");
            sleep(500)
		appActivate("com.vnp.VpBankOnline");
        count = 0
            end	
end
		

--Nhập mã pin ok
local colors = {
        { 0, 0, 0 },
        { 0, 0, 12 },
        { 0, 0, 26 },
        { 0, 10, 12 },
        { 0, 20, 28 },
        { 0, 22, -1 },
        { 0, 32, -2 },
        { 0, 33, 12 },
        { 0, 31, 27 },
        { 0, 42, 7 },
        { 0, 49, 26 },
        { 0, 60, 9 },
        { 0, 71, 8 },
        { 0, 62, -2 },
        { 0, 67, -5 },
        { 0, 72, -1 },
        { 0, 73, 25 },
        { 0, 62, 25 },
        { 0, 66, 35 },
        { 0, 85, 17 },
        { 0, 95, 6 },
        { 0, 102, 17 },
        { 0, 85, 34 },
        { 0, 166, -2 },
        { 0, 173, -2 },
        { 0, 178, -4 }

}
local region = {473, 135, 300, 100}
local result = findColors(colors, 0, region)
if result[1] ~= nil then
			toast("Nhập mã pin đăng nhập")
		sleep(100)
		pindangnhap()
        sleep(200)
    count = count + 1
            if count >= 15 then
        toast("Đơ APP chạy lại")
        sleep(100)
            appKill("com.vnp.VpBankOnline");
            sleep(500)
		appActivate("com.vnp.VpBankOnline");
        count = 0
            end	
            break
end

-- Ấn vào thẻ ok
local colors = {
        { 16635289, 0, 0 },
        { 16635289, -6, 3 },
        { 16635289, -1, 9 },
        { 16635289, 12, 4 },
        { 16635289, 12, 8 },
        { 16635289, 6, 7 },
        { 16635289, 18, 4 },
        { 16635289, 16, 9 },
        { 16635289, 29, 1 },
        { 16635289, 28, 8 },
        { 16635289, 23, 7 },
        { 16635289, 35, -1 },
        { 16635289, 35, 5 },
        { 16635289, 32, 10 },
        { 16635289, 37, 10 },
        { 16635289, 47, 3 },
        { 16635289, 43, 9 },
        { 16635289, 51, 5 },
        { 16635289, 57, 8 },
        { 16635289, 66, 6 },
        { 16635289, 60, 6 },
        { 16635289, 67, 5 },
        { 16635289, 57, 4 },
        { 16635289, 51, 9 }
}
local region = {560, 300, 200, 200}
local result = findColors(colors, 0, region)
if result[1] ~= nil then
break
end

  	if result[1] == nil then
  --	dangchay()
	toast("Đang đợi đăng nhập")
  			end
  until 1==2
  sleep(300)
end


