--Tool thanh toán hóa đơn điện VPBank
--Phiên bản VPBank NEO 6.7.4
--By Khang Nguyễn 
--Hotline: 0333.95.8888
--Cập nhập ngày 02-09-2024
------------------------------------

require"func"
require"dangnhap"
  repeat
::tieptuc::
	local sochuathanhtoan = ReadFileWithSpecChar(rootDir().."/VPBANK/makhachhang.txt")
			toast("Còn "..#sochuathanhtoan.." hóa đơn chưa thanh toán",1)
	local ListHoaDonnew = readFile(rootDir().."/VPBANK/makhachhang.txt");
		if #ListHoaDonnew == 0 then 
alert("Không có đơn mà lại đòi thanh toán".."\n".."Nạp đơn đi đại ca ơi");
		stop()
			return false
			end
	
	--sleep(300)
    local count = 0
  repeat
tatquangcao()
  thongbao()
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
dangngapvp()
end


			-- Thành công ok
local colors = {
        { 1710875, 0, 0 },
        { 1710875, 1, 0 },
        { 1710875, 2, 0 },
        { 1710875, 4, 0 },
        { 1710875, 2, -1 },
        { 1710875, -1, -4 },
        { 1710875, -4, -6 },
        { 1710875, -6, -8 },
        { 1710875, -7, -6 },
        { 1710875, -12, -7 },
        { 1710875, -14, -5 },
        { 1710875, -17, -2 },
        { 1710875, -19, -3 },
        { 1710875, -19, 2 },
        { 1710875, -22, 7 },
        { 1710875, -17, 7 },
        { 1710875, -20, 11 },
        { 1710875, -20, 13 },
        { 1710875, -17, 15 },
        { 1710875, -18, 18 },
        { 1710875, -13, 20 },
        { 1710875, -8, 21 },
        { 1710875, -9, 18 },
        { 1710875, -4, 19 },
        { 1710875, -5, 18 },
        { 1710875, 2, 16 },
        { 1710875, 1, 14 },
        { 1710875, 3, 12 },
        { 1710875, -1, 12 }

}
local region = {628, 424, 65, 65}
local result = findColors(colors, 0, region)
if result[1] ~= nil then
			-- Chọn vào trang chủ ok
local colors = {
        { 49250, 0, 0 },
        { 49250, -11, 7 },
        { 49250, -25, 21 },
        { 49250, -24, 42 },
        { 49250, -17, 57 },
        { 49250, -3, 57 },
        { 49250, 21, 55 },
        { 49250, 26, 46 },
        { 49250, 25, 30 },
        { 49250, 22, 17 },
        { 49250, 13, 10 },
        { 49250, 5, 36 },
        { 49250, -7, 37 },
        { 49250, -8, 48 },
        { 49250, 10, 55 },
        { 49250, 8, 44 },
        { 49250, 9, 39 }
}
local region = {1118, 96, 100, 100}
local result = findColors(colors, 0, region)
if result[1] ~= nil then
    local x = result[1][1]
    local y = result[1][2]
    tap(x, y)
    sleep(50)
            	
end	
end	
-- Đăng nhập lại ok
local colors = {
        { 2537323,  0,  0 },
        { 5949069,  4,  4 },
        { 1619042,  0,  35 },
        { 3127921,  12,  16 },
        { 634712,  48,  1 },
        { 109907,  42,  4 },
        { 240980,  35,  14 },
        { 109907,  54,  35 },
        { 109907,  63,  10 },
        { 569176,  62,  35 },
        { 503383,  83,  35 },
        { 2471787,  113,  9 },
        { 1881445,  93,  38 },
        { 109907,  90,  21 },
        { 569176,  133,  10 },
        { 503383,  154,  35 }
}
local region = {660, 1250, 280, 100}
local result = findColors(colors, 0, region)
if result[1] ~= nil then
    local x = result[1][1]
    local y = result[1][2]
    toast("Đăng nhập lại")
    tap(x, y)
    sleep(200)
dangngapvp()
end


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
toast("Đăng nhập mã pin")
dangngapvp()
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
    local x = result[1][1]
    local y = result[1][2]
    usleep(500000)
    tap(x, y)
    usleep(1000000)
end

-- Tìm chỗ Dịch vụ thẻ ok
local colors = {
        { 2763563, 0, 0 },
        { 0, 2, 19 },
        { 15856886, 13, 16 },
        { 1579032, -1, 33 },
        { 0, 0, 33 },
        { 0, 27, 17 },
        { 1513239, 32, 0 },
        { 0, 33, 9 },
        { 3026735, 34, 8 },
        { 0, 38, 33 },
        { 0, 36, 41 },
        { 5658456, 32, 41 },
        { 986895, 67, 15 },
        { 2500135, 66, 25 },
        { 0, 45, 20 },
        { 0, 74, 31 },
        { 0, 79, -1 },
        { 4868939, 90, 33 },
        { 0, 112, 9 },
        { 0, 121, 33 },
        { 3026735, 135, 8 },
}
local region = {58, 1600, 200, 350}
local result = findColors(colors, 0, region)
if result[1] ~= nil then
keotimthanhtoan()
    usleep(1000000)
end



-- Chọn thanh toán hóa đơn ok
local colors = {
        { 0, 0, 0 },
        { 0, 9, 0 },
        { 0, 15, 0 },
        { 0, 8, 8 },
        { 16777215, 10, 15 },
        { 0, 7, 21 },
        { 0, 22, -1 },
        { 0, 23, 6 },
        { 0, 23, 20 },
        { 0, 33, 6 },
        { 0, 35, 12 },
        { 0, 34, 19 },
        { 0, 43, 7 },
        { 0, 46, 6 },
        { 0, 51, 5 },
        { 0, 53, 11 },
        { 0, 42, 17 },
        { 0, 53, 18 },
        { 0, 61, 6 },
        { 0, 63, 10 },
        { 0, 62, 19 },
        { 0, 73, 19 },
        { 0, 73, 13 },
        { 0, 82, -1 },
        { 0, 81, 20 },
        { 0, 88, 6 },
        { 0, 93, 20 },
        { 16777215, 91, 21 }
}
local region = {660, 1100, 160, 900}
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
        goto tieptuc
            end	
end


-- Chọn Điện ok
local colors = {
        { 7394972,  0,  0 },
        { 3196016,  -13,  13 },
        { 46926,  -3,  19 },
        { 10478781,  0,  36 },
        { 2146404,  12,  21 },
        { 2838161,  -4,  -21 },
        { 9347524,  -1,  55 },
        { 13029856,  1,  65 },
        { 1917833,  -36,  14 },
        { 1917833,  35,  15 },
        { 1917833,  24,  -11 },
        { 3758743,  -23,  -13 },
        { 7506614,  -34,  2 },
        { 5665446,  -22,  51 },
        { 11188434,  23,  51 },
        { 2903696,  30,  35 },
        { 5665446,  3,  48 }
}
local region = {173, 483, 120, 120}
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
        goto tieptuc
            end	
            	--break
end


-- Tìm hóa đơn điện ok
local colors = {
        { 0, 0, 0 },
        { 0, -24, 18 },
        { 0, -41, 49 },
        { 0, -22, 61 },
        { 0, 0, 56 },
        { 0, 0, 37 },
        { 15856886, 6, 33 },
        { 0, 24, -1 },
        { 15856886, 34, -1 },
        { 0, 20, 41 },
        { 15856886, 18, 59 },
        { 0, 30, 66 },
        { 0, 56, 4 },
        { 0, 65, -6 },
        { 9540244, 67, -9 },
        { 0, 78, 5 },
        { 0, 50, 36 },
        { 0, 69, 40 },
        { 0, 88, 38 },
        { 0, 68, 17 },
        { 0, 70, 62 },
        { 0, 86, 55 },
        { 0, 67, 84 },
        { 0, 104, 16 },
        { 0, 112, 66 },
        { 0, 138, 62 },
        { 0, 136, 17 }

}
local region = {460, 214, 230, 130}
local result = findColors(colors, 0, region)
if result[1] ~= nil then
toast("Chuẩn bị thanh toán hóa đơn điện",1)
            	break
end

-- Vui lòng nhập ok
local colors = {
        { 12895430, 0, 0 },
        { 12895430, 5, 16 },
        { 12895430, 10, 29 },
        { 12895430, 18, 10 },
        { 12895430, 21, -1 },
        { 12895430, 29, 6 },
        { 12895430, 31, 27 },
        { 12895430, 47, 30 },
        { 12895430, 48, 6 },
        { 12895430, 56, 6 },
        { 13027016, 59, 30 },
        { 12895430, 57, -2 },
        { 13027016, 79, -4 },
        { 12895430, 82, 30 },
        { 12895430, 89, 14 },
        { 12895430, 105, 7 },
        { 12895430, 100, 1 },
        { 12895430, 95, -5 },
        { 12895430, 100, 30 }
}
local region = {91, 832, 200, 100}
local result = findColors(colors, 0, region)
if result[1] ~= nil then
toast("Chuẩn bị thanh toán hóa đơn điện",1)
            	break        
end
 
 thongbao()
  until 1==2


chondienluc()

::thanhtoantiep::

 repeat
 tatquangcao()
 thongbao()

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
dangngapvp()
goto tieptuc
    count = count + 1
            if count >= 15 then
        toast("Đơ APP chạy lại")
        sleep(100)
            appKill("com.vnp.VpBankOnline");
            sleep(500)
		appActivate("com.vnp.VpBankOnline");
        count = 0
        goto tieptuc
            end	
end
		
-- Đăng nhập lại ok
local colors = {
        { 2537323,  0,  0 },
        { 5949069,  4,  4 },
        { 1619042,  0,  35 },
        { 3127921,  12,  16 },
        { 634712,  48,  1 },
        { 109907,  42,  4 },
        { 240980,  35,  14 },
        { 109907,  54,  35 },
        { 109907,  63,  10 },
        { 569176,  62,  35 },
        { 503383,  83,  35 },
        { 2471787,  113,  9 },
        { 1881445,  93,  38 },
        { 109907,  90,  21 },
        { 569176,  133,  10 },
        { 503383,  154,  35 }
}
local region = {660, 1250, 280, 100}
local result = findColors(colors, 0, region)
if result[1] ~= nil then
    local x = result[1][1]
    local y = result[1][2]
    tap(x, y)
    sleep(200)
dangngapvp()
goto tieptuc
end

-- Vui lòng nhập ok
local colors = {
        { 12895430, 0, 0 },
        { 12895430, 5, 16 },
        { 12895430, 10, 29 },
        { 12895430, 18, 10 },
        { 12895430, 21, -1 },
        { 12895430, 29, 6 },
        { 12895430, 31, 27 },
        { 12895430, 47, 30 },
        { 12895430, 48, 6 },
        { 12895430, 56, 6 },
        { 13027016, 59, 30 },
        { 12895430, 57, -2 },
        { 13027016, 79, -4 },
        { 12895430, 82, 30 },
        { 12895430, 89, 14 },
        { 12895430, 105, 7 },
        { 12895430, 100, 1 },
        { 12895430, 95, -5 },
        { 12895430, 100, 30 }
}
local region = {91, 832, 200, 100}
local result = findColors(colors, 0, region)
if result[1] ~= nil then
    local x = result[1][1]
    local y = result[1][2]
    usleep(500000)
    tap(x, y)
    usleep(1000000)
           
end

-- xác nhận mã khách hàng ok
local colors = {
        { 5724249, 0, 0 },
        { 0, 9, 67 },
        { 0, 31, 66 },
        { 3618615, 53, 1 },
        { 5724249, 68, 0 },
        { 6842730, 57, 67 },
        { 6645351, 85, 11 },
        { 0, 116, -2 },
        { 0, 80, 32 },
        { 0, 122, 67 },
        { 0, 154, 1 },
        { 6579558, 167, 66 },
        { 0, 198, 18 },
        { 0, 198, 67 },
        { 0, 215, 2 },
        { 0, 215, 65 }

}
local region = {40, 575, 300, 100}
local result = findColors(colors, 0, region)
if result[1] ~= nil then
-- tìm nhập mã khách hàng ok
local colors = {
        { 13619151, 0, 0 },
        { 11447982, 0, 29 },
        { 13619151, 19, 0 },
        { 14671839, 21, 29 },
        { 12040119, 29, -1 },
        { 14211288, 27, 29 },
        { 11513775, 42, 9 },
        { 11447982, 44, 29 },
        { 11447982, 58, -2 },
        { 11579568, 67, 28 },
        { 11447982, 52, 12 },
        { 11447982, 76, 8 },
        { 11447982, 85, 29 },
        { 11447982, 93, 17 },
        { 11447982, 75, 36 },
        { 11447982, 113, 8 },
        { 11974326, 114, 28 },
        { 11447982, 127, 29 },
        { 11447982, 139, 29 },
        { 11447982, 126, 11 }
}
local region = {96, 883, 150, 100}
local result = findColors(colors, 0, region)
if result[1] ~= nil then
    local x = result[1][1]
    local y = result[1][2]
    usleep(500000)
    tap(x, y)
                sleep(50)
		nhapmakhachhang()
        sleep(10)
        bamvao(375,898);
sleep(50)
    	break
		end
        end       







	if result[1] == nil then
  	dangchay()
  			end
	 until 1==2
repeat

 thongbao()
-- Đăng nhập lại ok
local colors = {
        { 2537323,  0,  0 },
        { 5949069,  4,  4 },
        { 1619042,  0,  35 },
        { 3127921,  12,  16 },
        { 634712,  48,  1 },
        { 109907,  42,  4 },
        { 240980,  35,  14 },
        { 109907,  54,  35 },
        { 109907,  63,  10 },
        { 569176,  62,  35 },
        { 503383,  83,  35 },
        { 2471787,  113,  9 },
        { 1881445,  93,  38 },
        { 109907,  90,  21 },
        { 569176,  133,  10 },
        { 503383,  154,  35 }
}
local region = {660, 1250, 280, 100}
local result = findColors(colors, 0, region)
if result[1] ~= nil then
    local x = result[1][1]
    local y = result[1][2]
    tap(x, y)
    sleep(200)
dangngapvp()
goto tieptuc
end
 
-- Chọn Dán ok
local colors = {
        { 10000536, 0, 0 },
        { 3947580, -3, 10 },
        { 16777215, -1, 24 },
        { 16777215, 20, 13 },
        { 197379, 10, 15 },
        { 16777215, 38, -1 },
        { 16777215, 32, 9 },
        { 15198183, 29, 22 },
        { 16777215, 42, 24 },
        { 197379, 35, 23 },
        { 16777215, 51, 9 },
        { 11447982, 50, 13 },
        { 6645093, 68, 25 },
        { 11447982, 50, 28 }

}
local region = {80, 745, 100, 100}
local result = findColors(colors, 0, region)
if result[1] ~= nil then
    local x = result[1][1]
    local y = result[1][2]
    usleep(500000)
    tap(x, y)
    sleep(5)
                    --bamvao(739,861);
--sleep(50)
--tìm bấm vào xong ok
local colors = {
        { 109907, 0, 0 },
        { 109907, 5, 0 },
        { 109907, -1, 34 },
        { 109907, 4, 34 },
        { 109907, 23, 0 },
        { 109907, 27, 0 },
        { 109907, 13, 16 },
        { 109907, 23, 34 },
        { 109907, 28, 34 },
        { 109907, 41, 8 },
        { 109907, 31, 21 },
        { 109907, 55, 21 },
        { 109907, 44, 34 },
        { 109907, 62, 8 },
        { 109907, 66, 34 },
        { 109907, 80, 34 },
        { 109907, 84, 34 },
        { 109907, 81, 9 },
        { 109907, 115, 8 },
        { 109907, 93, 38 },
        { 109907, 91, 20 },
        { 109907, 115, 23 },
}
local region = {1055, 1439, 150, 100}
local result = findColors(colors, 0, region)
if result[1] ~= nil then
    local x = result[1][1]
    local y = result[1][2]
    sleep(50)
    tap(x, y)
    sleep(100)    
    break       
end
            	
end




 until 1==2
repeat
 thongbao()
-- Đăng nhập lại ok
local colors = {
        { 2537323,  0,  0 },
        { 5949069,  4,  4 },
        { 1619042,  0,  35 },
        { 3127921,  12,  16 },
        { 634712,  48,  1 },
        { 109907,  42,  4 },
        { 240980,  35,  14 },
        { 109907,  54,  35 },
        { 109907,  63,  10 },
        { 569176,  62,  35 },
        { 503383,  83,  35 },
        { 2471787,  113,  9 },
        { 1881445,  93,  38 },
        { 109907,  90,  21 },
        { 569176,  133,  10 },
        { 503383,  154,  35 }
}
local region = {660, 1250, 280, 100}
local result = findColors(colors, 0, region)
if result[1] ~= nil then
    local x = result[1][1]
    local y = result[1][2]
    tap(x, y)
    sleep(200)
dangngapvp()
goto tieptuc
end
		-- Chọn Áp Dụng ok
local colors = {
        { 16777215, 0, 0 },
        { 9823678, -9, 11 },
        { 49250, -5, 27 },
        { 16777215, -15, 31 },
        { 16777215, -14, 44 },
        { 16777215, 10, 44 },
        { 9758141, 15, 21 },
        { 16777215, 21, 51 },
        { 16252410, 33, 27 },
        { 16777215, 39, 35 },
        { 16777215, 78, 11 },
        { 16777215, 58, 38 },
        { 10282946, 80, 29 },
        { 13562849, 92, 19 },
        { 11726032, 110, 42 },
        { 9758141, 116, 28 },
        { 16777215, 138, 41 },
        { 13825251, 144, 32 },
        { 9298873, 169, 35 },
        { 16777215, 148, 49 }
}
local region = {523, 1942, 200, 80}
local result = findColors(colors, 0, region)
if result[1] ~= nil then
    local x = result[1][1]
    local y = result[1][2]
    usleep(500000)
    tap(x, y)
    sleep(50)
            	break
end


	 until 1==2



-- ==============================
-- HÀM OCR CHỈ LẤY SỐ
-- ==============================
local function laySoOCR()
    local options = {
        method = OCR_METHOD.IOS_VISION,
        region = {775, 1787, 400, 150},
        whitelist = "0123456789",
        languages = {'en-US'},
        correct = false
    }

    local result = ocr(options)

    local text = ""
    if result then
        for i = 1, #result do
            text = text .. result[i].text
        end
    end

    -- lọc lại cho chắc
    text = text:gsub("%D", "")

    return text
end
-- ==============================
-- LẤY CỘT 2 DÒNG 1
-- ==============================
local function layCot2()
   local path = (rootDir().."/VPBANK/makhachhang.txt")

    local file = io.open(path, "r")
    if not file then return "" end

    local line = file:read("*l")
    file:close()

    if not line then return "" end

    local cols = {}
    for word in string.gmatch(line, "%S+") do
        table.insert(cols, word)
    end

    local cot2 = cols[2] or ""

    -- chỉ giữ số
    cot2 = cot2:gsub("%D", "")

    return cot2
end


-- ==============================
-- LOOP KIỂM TRA + RETRY
-- ==============================
local timeout = 60
local startTime = os.time()

local cot2 = layCot2()



local retry = 0
local maxRetry = 5

while true do
    local soOCR = laySoOCR()

    --toast("OCR: " .. soOCR)

    if soOCR ~= "" then
	        if cot2 == "" then
            toast("❌Không có dữ liệu cước thanh toán",3)
            break
        end
        if soOCR == cot2 then
            toast("✅ Đúng số tiền: " .. soOCR, 3)
            break
        else
            retry = retry + 1
            toast("❌ Không đúng số tiền " .. retry .. "/" .. maxRetry)
			usleep(2000000)
            if retry >= maxRetry then
                toast("❌ Đã kiểm tra 5 lần\nSố tiền check: " .. soOCR .. "\nSố tiền trong file: " .. cot2)

                	ListHoaDon = ReadFileWithSpecChar(rootDir().."/VPBANK/makhachhang.txt");
			        local ListHoaDonnew = readFile(rootDir().."/VPBANK/makhachhang.txt");
			        local thoigian = os.date("%H:%M:%S %d-%m-%Y")
			         writeFile(rootDir().."/VPBANK/check/saicuoc.txt",ListHoaDon[1][1].." Cước thanh toán " .. cot2 .. " Cước đúng " .. soOCR .. " - "..thoigian.."\n","a")
                      table.remove(ListHoaDonnew,1);
	                    writeFileTable(rootDir().."/VPBANK/makhachhang.txt",ListHoaDonnew)
		
	                 usleep(500000);
		             local sohoadonkhongcuoc = ReadFileWithSpecChar(rootDir().."/VPBANK/check/khongcuoc.txt")
				        local khongnocuoc = readFileString(rootDir().."/VPBANK/check/khongcuoc.txt")
                        local sohoadonsaicuoc = ReadFileWithSpecChar(rootDir().."/VPBANK/check/saicuoc.txt")
				        local saicuoc = readFileString(rootDir().."/VPBANK/check/saicuoc.txt")
		                if #ListHoaDonnew == 0 then 
		                alert("Thanh Toán Hết Rồi".."\n".."Có "..#sohoadonkhongcuoc.." hóa đơn không nợ cước ".."\n"..khongnocuoc.."\n".."Có "..#sohoadonsaicuoc.." hóa đơn sai cước ".."\n"..saicuoc);
		                stop()
			            return false
			            end
                    usleep(1000000);
                    touchDown(1, 73, 129);
                    usleep(50000);
                    touchUp(1, 73, 129);
		            usleep(1000000);
                    goto tieptuc
                break
            end
        end
    else
        toast("⏳ Đang check cước...")
    end
		-- Không nợ cước ok
local colors = {
        { 109651, 0, 0 },
        { 552818, 90, -5 },
        { 805766, 126, 33 },
        { 807044, 106, 53 },
        { 807298, 95, 74 },
        { 935562, 96, 108 },
        { 934284, 87, 139 },
        { 807044, 59, 146 },
        { 617079, 37, 117 },
        { 553076, 12, 149 },
        { 10212823, -23, 144 },
        { 300894, -40, 137 },
        { 172634, -44, 117 },
        { 236637, -18, 81 },
        { 364643, 10, 65 },
        { 615801, 69, 66 },
        { 679292, 68, 91 },
        { 428134, 7, 91 },
        { 236637, 4, 41 },
        { 553076, 68, 39 },
        { 679804, 100, 25 },
        { 109139, -16, 34 },
        { 172888, -17, 60 }
}
local region = {516, 1669, 210, 210}
local result = findColors(colors, 0, region)
if result[1] ~= nil then
		toast("Hóa đơn không còn nợ cước")
			khongcuoc()
		sleep(100)
bamvao(539,841)
sleep(100)
		goto thanhtoantiep
	break		
			end

    -- timeout tổng
    if os.time() - startTime > timeout then
             toast("Lỗi hoặc đơ app chạy lại")
        sleep(100)
            appKill("com.vnp.VpBankOnline");
            sleep(500)
		appActivate("com.vnp.VpBankOnline");
        sleep(100)
        goto tieptuc
        return
    end

    usleep(500000)
end


repeat
 thongbao()

-- Đăng nhập lại ok
local colors = {
        { 2537323,  0,  0 },
        { 5949069,  4,  4 },
        { 1619042,  0,  35 },
        { 3127921,  12,  16 },
        { 634712,  48,  1 },
        { 109907,  42,  4 },
        { 240980,  35,  14 },
        { 109907,  54,  35 },
        { 109907,  63,  10 },
        { 569176,  62,  35 },
        { 503383,  83,  35 },
        { 2471787,  113,  9 },
        { 1881445,  93,  38 },
        { 109907,  90,  21 },
        { 569176,  133,  10 },
        { 503383,  154,  35 }
}
local region = {660, 1250, 280, 100}
local result = findColors(colors, 0, region)
if result[1] ~= nil then
    local x = result[1][1]
    local y = result[1][2]
    tap(x, y)
    sleep(200)
dangngapvp()
goto tieptuc
end

		-- Không nợ cước ok
local colors = {
        { 109651, 0, 0 },
        { 552818, 90, -5 },
        { 805766, 126, 33 },
        { 807044, 106, 53 },
        { 807298, 95, 74 },
        { 935562, 96, 108 },
        { 934284, 87, 139 },
        { 807044, 59, 146 },
        { 617079, 37, 117 },
        { 553076, 12, 149 },
        { 10212823, -23, 144 },
        { 300894, -40, 137 },
        { 172634, -44, 117 },
        { 236637, -18, 81 },
        { 364643, 10, 65 },
        { 615801, 69, 66 },
        { 679292, 68, 91 },
        { 428134, 7, 91 },
        { 236637, 4, 41 },
        { 553076, 68, 39 },
        { 679804, 100, 25 },
        { 109139, -16, 34 },
        { 172888, -17, 60 }
}
local region = {516, 1669, 210, 210}
local result = findColors(colors, 0, region)
if result[1] ~= nil then
		toast("Hóa đơn không còn nợ cước")
			khongcuoc()
		sleep(100)
bamvao(539,841)
sleep(100)
		goto thanhtoantiep
	break		
			end

		-- Chọn Tiếp tục thanh toán ok
local colors = {
        { 13825251, 0, 0 },
        { 16777215, 15, 33 },
        { 8970934, 26, 2 },
        { 16777215, 34, 0 },
        { 8970934, 30, 10 },
        { 16777215, 36, 33 },
        { 16777215, 47, 4 },
        { 16055544, 67, -11 },
        { 9495739, 50, 18 },
        { 16777215, 64, 28 },
        { 13562849, 73, 8 },
        { 16777215, 77, 41 },
        { 16580349, 95, 15 },
        { 16317947, 120, 2 },
        { 16777215, 125, 29 },
        { 16777215, 137, 9 },
        { 11726032, 154, 32 },
        { 16777215, 142, 41 },
        { 16777215, 180, 14 },
        { 16777215, 166, 30 },
        { 16777215, 163, 20 }

}
local region = {522, 1958, 220, 80}
local result = findColors(colors, 0, region)
if result[1] ~= nil then
    local x = result[1][1]
    local y = result[1][2]
    usleep(500000)
    tap(x, y)
    sleep(100)
            	break
end



until 1==2
::xacnhan::
repeat
 thongbao()
-- Đăng nhập lại ok
local colors = {
        { 2537323,  0,  0 },
        { 5949069,  4,  4 },
        { 1619042,  0,  35 },
        { 3127921,  12,  16 },
        { 634712,  48,  1 },
        { 109907,  42,  4 },
        { 240980,  35,  14 },
        { 109907,  54,  35 },
        { 109907,  63,  10 },
        { 569176,  62,  35 },
        { 503383,  83,  35 },
        { 2471787,  113,  9 },
        { 1881445,  93,  38 },
        { 109907,  90,  21 },
        { 569176,  133,  10 },
        { 503383,  154,  35 }
}
local region = {660, 1250, 280, 100}
local result = findColors(colors, 0, region)
if result[1] ~= nil then
    local x = result[1][1]
    local y = result[1][2]
    tap(x, y)
    sleep(200)
dangngapvp()
goto tieptuc
end

		-- Chọn Xác nhận thanh toán ok
local colors = {
        { 15793142, 0, 0 },
        { 13825251, 6, -1 },
        { 13825251, 28, -1 },
        { 16777215, 0, 32 },
        { 13431520, 28, 31 },
        { 13431520, 33, 13 },
        { 16777215, 49, -3 },
        { 16777215, 53, 13 },
        { 16777215, 38, 22 },
        { 49250, 43, 24 },
        { 16777215, 54, 32 },
        { 16777215, 82, 15 },
        { 16777215, 64, 10 },
        { 16777215, 61, 24 },
        { 16777215, 81, 25 },
        { 13956325, 78, 24 },
        { 8183726, 72, 33 }
}
local region = {505, 1964, 100, 80}
local result = findColors(colors, 0, region)
if result[1] ~= nil then
    local x = result[1][1]
    local y = result[1][2]
    usleep(500000)
    tap(x, y)
    sleep(50)
            	break
end




	 until 1==2

repeat
 thongbao()

-- Đăng nhập lại ok
local colors = {
        { 2537323,  0,  0 },
        { 5949069,  4,  4 },
        { 1619042,  0,  35 },
        { 3127921,  12,  16 },
        { 634712,  48,  1 },
        { 109907,  42,  4 },
        { 240980,  35,  14 },
        { 109907,  54,  35 },
        { 109907,  63,  10 },
        { 569176,  62,  35 },
        { 503383,  83,  35 },
        { 2471787,  113,  9 },
        { 1881445,  93,  38 },
        { 109907,  90,  21 },
        { 569176,  133,  10 },
        { 503383,  154,  35 }
}
local region = {660, 1250, 280, 100}
local result = findColors(colors, 0, region)
if result[1] ~= nil then
    local x = result[1][1]
    local y = result[1][2]
    tap(x, y)
    sleep(200)
dangngapvp()
goto tieptuc
end

		-- OTP ok
local colors = {
        { 8092539,  0,  0 },
        { 9211020,  -17,  -14 },
        { 1710618,  -34,  0 },
        { 12829635,  2,  20 },
        { 1710618,  -34,  21 },
        { 1842204,  8,  -1 },
        { 2434341,  29,  33 },
        { 8618883,  59,  33 },
        { 11711154,  66,  9 },
        { 5526612,  95,  33 },
        { 5921370,  64,  24 },
        { 13684944,  102,  -1 },
        { 11053224,  123,  -2 },
        { 14671839,  124,  6 },
        { 11908533,  131,  -10 },
        { 6579300,  147,  28 },
        { 9408399,  189,  -14 },
        { 8816262,  229,  -13 },
        { 4671303,  266,  19 }

}
local region = {448, 247, 350, 100}
local result = findColors(colors, 0, region)
if result[1] ~= nil then
sleep(50)
            otp()
		
		
				sleep(50)
            	break
end




	 until 1==2
	
repeat

 thongbao()

-- Đăng nhập lại ok
local colors = {
        { 2537323,  0,  0 },
        { 5949069,  4,  4 },
        { 1619042,  0,  35 },
        { 3127921,  12,  16 },
        { 634712,  48,  1 },
        { 109907,  42,  4 },
        { 240980,  35,  14 },
        { 109907,  54,  35 },
        { 109907,  63,  10 },
        { 569176,  62,  35 },
        { 503383,  83,  35 },
        { 2471787,  113,  9 },
        { 1881445,  93,  38 },
        { 109907,  90,  21 },
        { 569176,  133,  10 },
        { 503383,  154,  35 }
}
local region = {660, 1250, 280, 100}
local result = findColors(colors, 0, region)
if result[1] ~= nil then
    local x = result[1][1]
    local y = result[1][2]
    tap(x, y)
    sleep(200)
dangngapvp()
goto tieptuc
end
		-- Xác nhận giao dịch ok
local colors = {
        { 7590560,  0,  0 },
        { 4965765,  18,  16 },
        { 13299419,  28,  33 },
        { 16777215,  1,  33 },
        { 13299419,  28,  0 },
        { 8378024,  49,  -3 },
        { 7327901,  40,  4 },
        { 10740161,  32,  14 },
        { 10543295,  52,  32 },
        { 16777215,  34,  27 },
        { 11986894,  31,  27 },
        { 12380626,  80,  16 },
        { 16777215,  80,  26 },
        { 8312231,  58,  22 },
        { 2734702,  97,  8 },
        { 12643285,  102,  33 },
        { 6015632,  119,  33 },
        { 7262365,  130,  -2 },
        { 1881701,  125,  33 },
        { 9887160,  147,  33 },
        { 14152420,  171,  4 },
        { 16777215,  172,  33 },
        { 16777215,  180,  9 },
        { 6015632,  201,  33 }
}
local region = {406, 2050, 220, 80}
local result = findColors(colors, 0, region)
if result[1] ~= nil then
    local x = result[1][1]
    local y = result[1][2]
    usleep(2000000)
    tap(x, y)
    sleep(50)
            	break
end


	
until 1==2
	
repeat
 thongbao()


-- Đăng nhập lại ok
local colors = {
        { 2537323,  0,  0 },
        { 5949069,  4,  4 },
        { 1619042,  0,  35 },
        { 3127921,  12,  16 },
        { 634712,  48,  1 },
        { 109907,  42,  4 },
        { 240980,  35,  14 },
        { 109907,  54,  35 },
        { 109907,  63,  10 },
        { 569176,  62,  35 },
        { 503383,  83,  35 },
        { 2471787,  113,  9 },
        { 1881445,  93,  38 },
        { 109907,  90,  21 },
        { 569176,  133,  10 },
        { 503383,  154,  35 }
}
local region = {660, 1250, 280, 100}
local result = findColors(colors, 0, region)
if result[1] ~= nil then
    local x = result[1][1]
    local y = result[1][2]
    tap(x, y)
    sleep(200)
dangngapvp()
goto tieptuc
end
			-- Thành công ok
local colors = {
        { 1710875, 0, 0 },
        { 1710875, 1, 0 },
        { 1710875, 2, 0 },
        { 1710875, 4, 0 },
        { 1710875, 2, -1 },
        { 1710875, -1, -4 },
        { 1710875, -4, -6 },
        { 1710875, -6, -8 },
        { 1710875, -7, -6 },
        { 1710875, -12, -7 },
        { 1710875, -14, -5 },
        { 1710875, -17, -2 },
        { 1710875, -19, -3 },
        { 1710875, -19, 2 },
        { 1710875, -22, 7 },
        { 1710875, -17, 7 },
        { 1710875, -20, 11 },
        { 1710875, -20, 13 },
        { 1710875, -17, 15 },
        { 1710875, -18, 18 },
        { 1710875, -13, 20 },
        { 1710875, -8, 21 },
        { 1710875, -9, 18 },
        { 1710875, -4, 19 },
        { 1710875, -5, 18 },
        { 1710875, 2, 16 },
        { 1710875, 1, 14 },
        { 1710875, 3, 12 },
        { 1710875, -1, 12 }
}
local region = {628, 424, 65, 65}
local result = findColors(colors, 0, region)
if result[1] ~= nil then
			-- Chọn vào trang chủ ok
local colors = {
        { 49250, 0, 0 },
        { 49250, -11, 7 },
        { 49250, -25, 21 },
        { 49250, -24, 42 },
        { 49250, -17, 57 },
        { 49250, -3, 57 },
        { 49250, 21, 55 },
        { 49250, 26, 46 },
        { 49250, 25, 30 },
        { 49250, 22, 17 },
        { 49250, 13, 10 },
        { 49250, 5, 36 },
        { 49250, -7, 37 },
        { 49250, -8, 48 },
        { 49250, 10, 55 },
        { 49250, 8, 44 },
        { 49250, 9, 39 }
}
local region = {1118, 96, 100, 100}
local result = findColors(colors, 0, region)
if result[1] ~= nil then
    local x = result[1][1]
    local y = result[1][2]
    thanhcong()
    tap(x, y)
    sleep(50)
            	break
end	
end	

		
	until 1==2
	
 until 1==2