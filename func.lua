appActivate("com.vnp.VpBankOnline");
function keolen(from,to,timesleepRandom)
	math.randomseed(os.time());
	local fingerID = math.random(1,9);
	local timesleep = timesleepRandom--500000
	touchDown(fingerID, math.random(199,204), 1500);
	usleep(timesleep);
	touchMove(fingerID, math.random(199,204), 1000);
	usleep(timesleep);
	touchUp(fingerID, math.random(199,204), 1000);
	usleep(timesleep);
	touchUp(fingerID, math.random(199,204), 1000);
	usleep(1000);
	usleep(1000000);

end
function keoxuong(from,to,timesleepRandom)
	math.randomseed(os.time());
	local fingerID = math.random(1,9);
local timesleep = timesleepRandom--500000
	touchDown(fingerID, math.random(199,204), 400);
	usleep(timesleep);
	touchMove(fingerID, math.random(199,204), 1000);
	usleep(timesleep);
	touchUp(fingerID, math.random(199,204), 1000);
	usleep(timesleep);
	touchUp(fingerID, math.random(199,204), 1000);
	usleep(1000);
	usleep(1000000);

end
function keoxuong1();
touchDown(6, 332.55, 697.86);
usleep(13516.25);
touchMove(6, 338.71, 708.06);
usleep(16530.00);
touchMove(6, 339.73, 718.23);
usleep(16669.71);
touchMove(6, 341.79, 733.50);
usleep(16660.62);
touchMove(6, 342.81, 750.80);
usleep(16650.00);
touchMove(6, 344.87, 769.14);
usleep(16718.96);
touchMove(6, 345.89, 789.50);
usleep(16714.88);
touchMove(6, 347.95, 807.82);
usleep(16447.50);
touchMove(6, 349.99, 825.14);
usleep(16671.71);
touchMove(6, 352.05, 843.46);
usleep(16824.00);
touchMove(6, 355.13, 860.76);
usleep(16570.25);
touchMove(6, 357.18, 875.03);
usleep(16661.92);
touchMove(6, 359.23, 890.30);
usleep(16665.42);
touchMove(6, 362.31, 904.55);
usleep(16564.67);
touchUp(6, 369.50, 914.72);
end
function bamvao(x, y)
	math.random(os.time());
	local FingerID = math.random(0, 9)
    touchDown(FingerID, x, y);
    usleep(50000);
	touchUp(FingerID, x, y);
	usleep(200000);
end

function sleep(x)
	usleep(x*10000);
end
function splitString (inputstr, sep)
        if sep == nil then
                sep = "%s"
        end
        local t={}
        for str in string.gmatch(inputstr, "([^"..sep.."]+)") do
                table.insert(t, str)
        end
        return t
end

function readFile(path)
    local file = io.open(path,"r");
    if file then
        local _list = {};
        for l in file:lines() do
			l = l:gsub("\n", "");--remove xún dòng
            table.insert(_list,l)
        end
        file:close();
        return _list
    end
end

function ReadFileWithSpecChar(path,specchar)
local file = io.open(path,"r");
    if file then
        local _list = {};
        for l in file:lines() do
            table.insert(_list,splitString(l,specchar))
        end
        file:close();
        return _list
    end
end

function writeFile(path,text,mode)
    local file = io.open(path,mode);--a:append mode, 
    if file then
        file:write(text);
        file:close();
    end
end

function writeFileTable(path,Table)
	os.remove(path);
	usleep(1000000);
    local file = io.open(path,"w");--a:append mode, 
    if file then
        for _,l in ipairs(Table) do
            --table.insert(_list,l)
			file:write(l.."\n");
        end
        file:close();
	end
end

function sleepWithToast(x,mess)
	local timeslepp = x
	repeat 
		toast(mess.." "..timeslepp/1000);
		timeslepp = timeslepp - 1000
		usleep(1000000);
	until timeslepp <= 0
end

function readFileString(path)
 local file = io.open(path,"rb");
   if file then
	local content = file:read "*a"
file:close();
return content
   end
	 end

    function nhapmakhachhang()
    local path = rootDir().."/VPBANK/makhachhang.txt"
	    local ListHoaDon = ReadFileWithSpecChar(path) -- thay bằng phân cách thực tế nếu khác
    local ListHoaDonnew = readFile(path)

    -- Nếu file trống
    if not ListHoaDonnew or #ListHoaDonnew == 0 then 
    	local sohoadonkhongcuoc = ReadFileWithSpecChar(rootDir().."/VPBANK/check/khongcuoc.txt")
				local khongnocuoc = readFileString(rootDir().."/VPBANK/check/khongcuoc.txt")		
                local  haiky = ReadFileWithSpecChar(rootDir().."/VPBANK/check/2ky.txt")
                local sohoadonsaicuoc = ReadFileWithSpecChar(rootDir().."/VPBANK/check/saicuoc.txt")
				local saicuoc = readFileString(rootDir().."/VPBANK/check/saicuoc.txt")
		       -- if #ListHoaDonnew == 0 then 
        alert("Thanh toán hết rồi đại ca ơi".."\n".."Có "..#sohoadonkhongcuoc.." hóa đơn không nợ cước và "..#haiky.." hóa đơn nhiều kỳ ".."\n"..khongnocuoc.."\n".."Có "..#sohoadonsaicuoc.." hóa đơn sai cước ".."\n"..saicuoc);
            lockScreen();
		stop()
			--end
    end

    -- Nếu dòng đầu là rỗng/khoảng trắng
    if not ListHoaDon[1] or #ListHoaDon[1] == 0 or ListHoaDon[1][1]:match("^%s*$") then
     	local sohoadonkhongcuoc = ReadFileWithSpecChar(rootDir().."/VPBANK/check/khongcuoc.txt")
				local khongnocuoc = readFileString(rootDir().."/VPBANK/check/khongcuoc.txt")		
                local  haiky = ReadFileWithSpecChar(rootDir().."/VPBANK/check/2ky.txt")
                local sohoadonsaicuoc = ReadFileWithSpecChar(rootDir().."/VPBANK/check/saicuoc.txt")
				local saicuoc = readFileString(rootDir().."/VPBANK/check/saicuoc.txt")
		      --  if #ListHoaDonnew == 0 then 
        alert("Thanh toán hết rồi đại ca ơi".."\n".."Có "..#sohoadonkhongcuoc.." hóa đơn không nợ cước và "..#haiky.." hóa đơn nhiều kỳ ".."\n"..khongnocuoc.."\n".."Có "..#sohoadonsaicuoc.." hóa đơn sai cước ".."\n"..saicuoc);
            lockScreen();
		stop()
		--	end
    end
        copyText(ListHoaDon[1][1])
	
end

function haiky()
	ListHoaDon = ReadFileWithSpecChar(rootDir().."/VPBANK/makhachhang.txt");
			 local ListHoaDonnew = readFile(rootDir().."/VPBANK/makhachhang.txt");
			 local thoigian = os.date("%H:%M:%S %d-%m-%Y")
			writeFile(rootDir().."/VPBANK/check/2ky.txt",ListHoaDon[1][1].." - "..thoigian.."\n","a")
table.remove(ListHoaDonnew,1);
	writeFileTable(rootDir().."/VPBANK/makhachhang.txt",ListHoaDonnew)
		
	usleep(500000);
		if #ListHoaDonnew == 0 then 
		        local sohoadonkhongcuoc = ReadFileWithSpecChar(rootDir().."/VPBANK/check/khongcuoc.txt")
				local khongnocuoc = readFileString(rootDir().."/VPBANK/check/khongcuoc.txt")
                local  haiky = ReadFileWithSpecChar(rootDir().."/VPBANK/check/2ky.txt")
                local sohoadonsaicuoc = ReadFileWithSpecChar(rootDir().."/VPBANK/check/saicuoc.txt")
				local saicuoc = readFileString(rootDir().."/VPBANK/check/saicuoc.txt")
	--	if #ListHoaDonnew == 0 then 
        alert("Thanh toán hết rồi đại ca ơi".."\n".."Có "..#sohoadonkhongcuoc.." hóa đơn không nợ cước và "..#haiky.." hóa đơn nhiều kỳ ".."\n"..khongnocuoc.."\n".."Có "..#sohoadonsaicuoc.." hóa đơn sai cước ".."\n"..saicuoc);
            lockScreen();
		stop()
			return false
		--	end
		end
end

function khongcuoc()
	ListHoaDon = ReadFileWithSpecChar(rootDir().."/VPBANK/makhachhang.txt");
			 local ListHoaDonnew = readFile(rootDir().."/VPBANK/makhachhang.txt");
			 local thoigian = os.date("%H:%M:%S %d-%m-%Y")
			writeFile(rootDir().."/VPBANK/check/khongcuoc.txt",ListHoaDon[1][1].." - "..thoigian.."\n","a")
table.remove(ListHoaDonnew,1);
	writeFileTable(rootDir().."/VPBANK/makhachhang.txt",ListHoaDonnew)
		
	usleep(500000);
		if #ListHoaDonnew == 0 then 
		local sohoadonkhongcuoc = ReadFileWithSpecChar(rootDir().."/VPBANK/check/khongcuoc.txt")
				local khongnocuoc = readFileString(rootDir().."/VPBANK/check/khongcuoc.txt")
                local  haiky = ReadFileWithSpecChar(rootDir().."/VPBANK/check/2ky.txt")
                local sohoadonsaicuoc = ReadFileWithSpecChar(rootDir().."/VPBANK/check/saicuoc.txt")
				local saicuoc = readFileString(rootDir().."/VPBANK/check/saicuoc.txt")
	--	if #ListHoaDonnew == 0 then 
        alert("Thanh toán hết rồi đại ca ơi".."\n".."Có "..#sohoadonkhongcuoc.." hóa đơn không nợ cước và "..#haiky.." hóa đơn nhiều kỳ ".."\n"..khongnocuoc.."\n".."Có "..#sohoadonsaicuoc.." hóa đơn sai cước ".."\n"..saicuoc);
            lockScreen();
		stop()
			return false
		--	end
		end
end




function thanhcong()
		toast("Giao dịch thành công")
		ListHoaDon = ReadFileWithSpecChar(rootDir().."/VPBANK/makhachhang.txt");
			 local ListHoaDonnew = readFile(rootDir().."/VPBANK/makhachhang.txt");
			 local thoigian = os.date("%H:%M:%S %d-%m-%Y")
			writeFile(rootDir().."/VPBANK/check/thanhcong.txt",ListHoaDon[1][1].." - "..thoigian.."\n","a")
        table.remove(ListHoaDonnew,1);
	    writeFileTable(rootDir().."/VPBANK/makhachhang.txt",ListHoaDonnew)	
	    --usleep(500000);
		local sohoadonkhongcuoc = ReadFileWithSpecChar(rootDir().."/VPBANK/check/khongcuoc.txt")
				local khongnocuoc = readFileString(rootDir().."/VPBANK/check/khongcuoc.txt")
                local  haiky = ReadFileWithSpecChar(rootDir().."/VPBANK/check/2ky.txt")
                local sohoadonsaicuoc = ReadFileWithSpecChar(rootDir().."/VPBANK/check/saicuoc.txt")
				local saicuoc = readFileString(rootDir().."/VPBANK/check/saicuoc.txt")
		if #ListHoaDonnew == 0 then 
        alert("Thanh toán hết rồi đại ca ơi".."\n".."Có "..#sohoadonkhongcuoc.." hóa đơn không nợ cước và "..#haiky.." hóa đơn nhiều kỳ ".."\n"..khongnocuoc.."\n".."Có "..#sohoadonsaicuoc.." hóa đơn sai cước ".."\n"..saicuoc);
        lockScreen();
		stop()
			return false
			end
		
end

function xoa()

	bamvao(609, 1236)
	end
function so0()

	bamvao(631, 2047)
	end
	
	function so1()
bamvao(260, 1429)
	end
	
	function so2()
bamvao(611, 1429)
	end
	
		function so3()
bamvao(997, 1429)
	end
	
		function so4()
bamvao(242, 1635)
	end
	
			function so5()
bamvao(631, 1633)
	end
	
				function so6()
bamvao(1003, 1614)
	end
	
			function so7()
bamvao(256, 1846)
	end
	
				function so8()
bamvao(611, 1842)
	end
	
				function so9()
bamvao(1007, 1824)
	end
function taikhoan1()
bamvao(300, 376)	
end
function taikhoan2()
bamvao(300, 500)		
end
	
function taikhoan3()
bamvao(300, 623)	
end
function taikhoan4()
bamvao(300, 742)		
end
function taikhoan5()
bamvao(300, 860)	
end
function taikhoan6()
bamvao(300, 975)	
end
function taikhoan7()
bamvao(300, 1083)	
end

function dangnhap()
math.random(os.time());
local FingerID = math.random(0, 9)
so2()
so9()
so0()
so4()
	so9()
	so6()

end

function dangchay()
toast("Đang chạy")
		sleep(30)
		toast("Đang chạy.")
		sleep(30)
		toast("Đang chạy..")
		sleep(30)
		toast("Đang chạy...")
	end


function dienluctoanquoc()

local count = 0
	  repeat
-- thông báo ok
local colors = {
        { 4802889, 0, 0 },
        { 4802889, -4, 4 },
        { 4802889, 6, 14 },
        { 4802889, 11, 11 },
        { 0, 12, 17 },
        { 4802889, -4, 29 },
        { 4802889, 7, 26 },
        { 4802889, 4, 21 },
        { 0, 4, 26 },
        { 0, 7, 10 },
        { 4802889, 25, 0 },
        { 4802889, 29, 4 },
        { 4802889, 20, 13 },
        { 4802889, 17, 8 },
        { 0, 19, 24 },
        { 4802889, 23, 31 },
        { 4802889, 29, 29 },
        { 4802889, 25, 33 },
        { 8355711, 28, 31 },
        { 4802889, 22, 22 },
        { 4802889, 18, 26 },
        { 0, -1, 3 },
        { 8355711, -2, 1 },
        { 4802889, 0, 33 },
        { 0, 15, 22 }
}
local region = {39, 181, 50, 50}
local result = findColors(colors, 0, region)
if result[1] ~= nil then
    local x = result[1][1]
    local y = result[1][2]
    usleep(500000)
    tap(x, y)
    sleep(50)                   
            --break
end


-- Vui lòng chọn nhà cung cấp ok
local colors = {
        { 11447982, 0, 0 },
        { 11447982, 12, 28 },
        { 11447982, 21, 0 },
        { 11447982, 28, 7 },
        { 11447982, 33, 26 },
        { 11447982, 42, 28 },
        { 11447982, 44, 7 },
        { 11447982, 52, 7 },
        { 11447982, 52, 28 },
        { 11447982, 53, 0 },
        { 11447982, 74, -1 },
        { 11447982, 76, 28 }
}
local region = {244, 509, 100, 100}
local result = findColors(colors, 0, region)
if result[1] ~= nil then
    local x = result[1][1]
    local y = result[1][2]
    usleep(500000)
    tap(x, y)
    usleep(1000000)
            count = count + 1  -- Tăng biến đếm lên 1
               if count >= 15 then
        toast("Đơ APP chạy lại")
        sleep(100)
            appKill("com.vnp.VpBankOnline");
            sleep(500)
		appActivate("com.vnp.VpBankOnline");
        count = 0
        break
            end	
end
	
-- Tìm nhà cung cấp ok
local colors = {
        { 0, 0, 0 },
        { 4145217, 13, 66 },
        { 0, 45, 66 },
        { 5658456, 55, -1 },
        { 5658456, 80, -1 },
        { 0, 68, 66 },
        { 1315860, 101, 66 },
        { 3553079, 114, 66 },
        { 0, 127, 30 },
        { 0, 135, -4 },
        { 0, 151, 9 },
        { 0, 168, 65 },
        { 0, 243, 33 },
        { 0, 243, 50 },
        { 65793, 222, 67 },
        { 0, 262, 19 },
        { 0, 266, 64 },
        { 0, 294, 20 },
        { 2565928, 298, 65 },
        { 0, 310, 65 },
        { 0, 321, 17 }
}
local region = {46, 1050, 450, 600}
local result = findColors(colors, 0, region)
if result[1] ~= nil then
sleep(50)
-- Chọn điện lực toàn quốc ok
local colors = {
        { 1710875, 0, 0 },
        { 4211266, 2, -1 },
        { 1710875, 7, 24 },
        { 1776668, 13, 11 },
        { 1710875, 28, 7 },
        { 1710875, 24, 26 },
        { 2434598, 40, -5 },
        { 1710875, 45, 0 },
        { 1710875, 38, 9 },
        { 2040097, 53, 18 },
        { 1710875, 42, 25 },
        { 1710875, 61, 5 },
        { 3289907, 63, 25 },
        { 1710875, 77, 26 },
        { 1710875, 111, 7 },
        { 1710875, 111, 32 },
        { 1710875, 95, 16 },
        { 1710875, 136, 6 },
        { 1710875, 135, 26 },
        { 1710875, 159, -7 },
        { 4934732, 152, -4 },
        { 5658455, 143, 16 },
        { 1710875, 162, 17 }

}
local region = {376, 1400, 200, 600}
local result = findColors(colors, 0, region)
if result[1] ~= nil then
    local x = result[1][1]
    local y = result[1][2]
    usleep(500000)
    tap(x, y)
    usleep(1000000)
                break
			end
	end
-- TT bằng điện lực toàn quốc ok
local colors = {
        { 3947580, 0, 0 },
        { 1316117, 5, 25 },
        { 1316117, 13, 9 },
        { 5526612, 27, 8 },
        { 1316117, 19, 27 },
        { 1316117, 36, 10 },
        { 1316117, 40, -3 },
        { 1710618, 51, 27 },
        { 6316128, 58, 7 },
        { 1316117, 75, 27 },
        { 1316117, 98, 7 },
        { 1316117, 110, 7 },
        { 11908790, 112, 33 },
        { 6184542, 121, 8 },
        { 1316117, 135, 26 },
        { 3487286, 146, 1 },
        { 1316117, 158, -8 },
        { 1316117, 160, 16 },
        { 1316117, 183, 11 },
        { 1513496, 168, 23 },
        { 1316117, 183, 23 }

}
local region = {417, 508, 200, 600}
local result = findColors(colors, 0, region)
if result[1] ~= nil then

					break
		end	
		
 until 1==2
end



function dienluchanoi()
--	repeat
--		local result = findImage(rootDir().."/VPBANK/images/chonnhacungcap.PNG", 1,0.99,{254,322,300,100},false)
--	if result[1] ~= nil then
--		toast("Đổi sang điện lực hà nội",1)
--		sleep(50)
--		tap(result[1][1],result[1][2])
--				sleep(100)
--		end
--	local result = findImage(rootDir().."/VPBANK/images/nhacungcap.PNG", 1,0.99,{8,542,500,100},false)
--	if result[1] ~= nil then
		result = findImage(rootDir().."/VPBANK/images/dienluchanoi.PNG", 1,0.99,{48,789,550,500},false)
--	if result[1] ~= nil then
--			sleep(50)
--		tap(result[1][1],result[1][2])
--				sleep(100)
--                break
--			end
--	end
--local result = findImage(rootDir().."/VPBANK/images/ttdlhn.PNG", 1,0.99,{50,305,500,100},false)
--	if result[1] ~= nil then
--			toast("Chuẩn bị nhập mã khách hàng",1)
--		sleep(50)
--					break
--		end	
--		
--		until 1==2
end


function thongbao()
-- thông báo ok
local colors = {
        { 4802889, 0, 0 },
        { 4802889, -4, 4 },
        { 4802889, 6, 14 },
        { 4802889, 11, 11 },
        { 0, 12, 17 },
        { 4802889, -4, 29 },
        { 4802889, 7, 26 },
        { 4802889, 4, 21 },
        { 0, 4, 26 },
        { 0, 7, 10 },
        { 4802889, 25, 0 },
        { 4802889, 29, 4 },
        { 4802889, 20, 13 },
        { 4802889, 17, 8 },
        { 0, 19, 24 },
        { 4802889, 23, 31 },
        { 4802889, 29, 29 },
        { 4802889, 25, 33 },
        { 8355711, 28, 31 },
        { 4802889, 22, 22 },
        { 4802889, 18, 26 },
        { 0, -1, 3 },
        { 8355711, -2, 1 },
        { 4802889, 0, 33 },
        { 0, 15, 22 }
}
local region = {39, 181, 50, 50}
local result = findColors(colors, 0, region)
if result[1] ~= nil then
    local x = result[1][1]
    local y = result[1][2]
    usleep(500000)
    tap(x, y)
    sleep(50)                   
            
end
-- bấm đã hiểu
local colors = {
        { 109907,  0,  0 },
        { 11002820,  12,  -1 },
        { 109907,  18,  -12 },
        { 2472299,  16,  12 },
        { 109907,  35,  -14 },
        { 109907,  46,  -15 },
        { 109907,  33,  -2 },
        { 16777215,  39,  9 },
        { 503639,  48,  15 },
        { 3850105,  35,  15 },
        { 2012775,  69,  -15 },
        { 109907,  67,  14 },
        { 109907,  93,  -14 },
        { 6868632,  90,  15 },
        { 109907,  113,  -11 },
        { 2865775,  112,  -23 },
        { 109907,  115,  -18 },
        { 4768899,  116,  10 },
        { 5359497,  127,  -6 },
        { 13693151,  142,  13 }

}
local region = {190, 1274, 200, 100}
local result = findColors(colors, 0, region)
if result[1] ~= nil then
    local x = result[1][1]
    local y = result[1][2]
    usleep(500000)
    tap(x, y)
    sleep(50)                   
         usleep(1000000)   
end


end


function keotimthanhtoan()
touchDown(2, 269.94, 1102.07);
usleep(17677.79);
touchMove(2, 270.96, 1091.89);
usleep(16610.67);
touchMove(2, 270.96, 1073.55);
usleep(17010.17);
touchMove(2, 270.96, 1051.16);
usleep(16670.21);
touchMove(2, 273.02, 1022.65);
usleep(16376.38);
touchMove(2, 279.18, 984.99);
usleep(16741.88);
touchMove(2, 288.41, 936.12);
usleep(16614.75);
touchMove(2, 299.70, 884.19);
usleep(16745.79);
touchMove(2, 309.96, 830.23);
usleep(16826.75);
touchMove(2, 321.26, 777.28);
usleep(16362.04);
touchMove(2, 330.49, 726.38);
usleep(16688.71);
touchMove(2, 333.57, 687.68);
usleep(16985.25);
touchMove(2, 335.63, 651.04);
usleep(16374.83);
touchMove(2, 336.65, 623.54);
usleep(16739.21);
touchMove(2, 336.65, 599.12);
usleep(16658.67);
touchMove(2, 336.65, 581.79);
usleep(16614.96);
touchMove(2, 336.65, 566.53);
usleep(16676.42);
touchMove(2, 336.65, 553.30);
usleep(16720.67);
touchMove(2, 336.65, 543.12);
usleep(16580.04);
touchMove(2, 335.63, 536.99);
usleep(16668.00);
touchMove(2, 334.60, 531.90);
usleep(16942.50);
touchMove(2, 332.55, 530.88);
usleep(16369.17);
touchMove(2, 331.52, 529.87);
usleep(33349.58);
touchMove(2, 330.49, 529.87);
usleep(33421.92);
touchMove(2, 329.46, 529.87);
usleep(33471.83);
touchMove(2, 329.46, 528.85);
usleep(15564.88);
touchUp(2, 331.52, 524.78);
end


function tatquangcao()
-- Tắt quảng cáo ok
local colors = {
        { 14606046, 0, 0 },
        { 16777215, -19, -10 },
        { 16777215, 1, -9 },
        { 14540253, -20, -3 },
        { 14606046, -17, 1 },
        { 14935011, -9, -8 },
        { 14606046, -9, 9 },
        { 13619151, 2, 19 },
        { 13948116, 10, 11 },
        { 16053492, 6, 15 },
        { 13619151, -19, 19 },
        { 16053492, -23, 15 },
        { 13817300, -27, 11 },
        { 16777215, 2, -17 },
        { 16777215, 9, -10 },
        { 16777215, -2, -13 },
        { 16184821, -20, -17 },
        { 16184821, -26, -11 },
        { 16777215, -8, 3 },
        { 16777215, -18, 9 },
        { 16777215, -3, 7 },
        { 16777215, 1, 10 }
}
local region = {1127, 380, 70, 70}
local result = findColors(colors, 0, region)
if result[1] ~= nil then
    local x = result[1][1]
    local y = result[1][2]
    usleep(500000)
    tap(x, y)
    usleep(1000000)
end

local colors = {
        { 16777215,  0,  0 },
        { 14671839,  0,  1 },
        { 16777215,  7,  -7 },
        { 14803425,  8,  -7 },
        { 16053749,  0,  22 },
        { 16777215,  0,  21 },
        { 16777215,  7,  28 },
        { 16053492,  6,  28 },
        { 16777215,  28,  28 },
        { 14408667,  27,  28 },
        { 16777215,  35,  0 },
        { 14671839,  35,  1 },
        { 16777215,  28,  -7 },
        { 14803425,  27,  -7 }
}
local region = {1100, 370, 100, 100}
local result = findColors(colors, 0, region)
if result[1] ~= nil then
    local x = result[1][1]
    local y = result[1][2]
    usleep(500000)
    tap(x, y)
    usleep(1000000)
end
local colors = {
      { 16777215,  0,  0 },
        { 14737632,  1,  0 },
        { 16777215,  -7,  7 },
        { 14606046,  -7,  8 },
        { 16777215,  -7,  28 },
        { 16053749,  -7,  29 },
        { 16777215,  0,  35 },
        { 14408667,  1,  35 },
        { 16053492,  22,  35 },
        { 16777215,  21,  35 },
        { 16777215,  28,  28 },
        { 16119285,  28,  29 },
        { 16185078,  28,  6 },
        { 16777215,  28,  7 },
        { 16185078,  22,  0 },
        { 16777215,  21,  0 }
}
local region = {1100, 370, 100, 100}
local result = findColors(colors, 0, region)
if result[1] ~= nil then
    local x = result[1][1]
    local y = result[1][2]
    usleep(500000)
    tap(x, y)
    usleep(1000000)
end
  local colors = {
        { 16777215,  0, 0 },
        { 16185078,  -1, 0 },
        { 16777215,  -7, 7 },
        { 14671839,  -7, 8 },
        { 16777215,  -7, 28 },
        { 16053749,  -7, 29 },
        { 16777215,  0, 35 },
        { 14408667,  1, 35 },
        { 16777215,  21, 35 },
        { 16119285,  28, 29 },
        { 16777215,  28, 28 },
        { 16777215,  28, 7 },
        { 14671839,  28, 8 },
        { 16185078,  22, 0 },
        { 16777215,  21, 0 },
        { 16053492,  22, 35 }
}
local region = {1100, 370, 100, 100}
local result = findColors(colors, 0, region)
if result[1] ~= nil then
    local x = result[1][1]
    local y = result[1][2]
    usleep(500000)
    tap(x, y)
    usleep(1000000)
end
end


