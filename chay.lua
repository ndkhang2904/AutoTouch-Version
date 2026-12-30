require"func"
local label = {type=CONTROLLER_TYPE.LABEL, text="❤Tool VPBANK Version 7.12.4❤\nCập nhập ngày 20-10-2025 \nBy Khang Nguyễn\nHỗ trợ: 0333.95.8888"}
local batgiandoan = {type=CONTROLLER_TYPE.SWITCH, title="Bật thanh toán khi gián đoạn:", key="ADeveloper", value=0}
local batthanhtoan2ky = {type=CONTROLLER_TYPE.SWITCH, title="Bật thanh toán đơn nhiều kỳ:", key="ADeveloper", value=0}
local chupbill = {type=CONTROLLER_TYPE.SWITCH, title="Bật chụp bill thành công:", key="ADeveloper", value=0}
local thututaikhoan = {type=CONTROLLER_TYPE.PICKER, title="Chọn tài khoản thanh toán:", key="Position", value="Danh sách tài khoản thanh toán", options={"Thứ tự tài khoản","Tài khoản 1", "Tài khoản 2", "Tài khoản 3", "Tài khoản 4", "Tài khoản 5", "Tài khoản 6", "Tài khoản 7"} }
local thanhtoan2ky = {type=CONTROLLER_TYPE.PICKER,title="Chọn số kỳ thanh toán:", key="Position", value="Không thanh toán hóa đơn nhiều kỳ", options={"Không thanh toán hóa đơn nhiều kỳ","Có thanh toán hóa đơn nhiều kỳ"} }
local nhacungcap = {type=CONTROLLER_TYPE.PICKER, title="Chọn nhà cung cấp:", key="Position", value="Điện lực toàn quốc", options={ "Điện lực Hà Nội", "Điện lực toàn quốc"} }
local btn1 = {type=CONTROLLER_TYPE.BUTTON, title="Bắt đầu thanh toán", color=0x71C69E, width=1, flag=1, collectInputs=true}
local btn5 = {type=CONTROLLER_TYPE.BUTTON, title="Thanh toán 1 kỳ đầu", color=0x71C69E, width=1, flag=5, collectInputs=true}
local btn2 = {type=CONTROLLER_TYPE.BUTTON, title="Xem mã không cước và nhiều kỳ", color=0x71C69E, width=1, flag=2,}
local btn3 = {type=CONTROLLER_TYPE.BUTTON, title="Xóa mã không cước và nhiều kỳ", color=0x71C69E, width=1, flag=3,}
local btn4 = {type=CONTROLLER_TYPE.BUTTON, title="Đóng", color=0xFF5733,width=1, flag=4, collectInputs=false}
--local controls = {label, thututaikhoan,nhacungcap,batgiandoan,batthanhtoan2ky,chupbill, btn1,btn5, btn2, btn3, btn4}
local controls = {label,nhacungcap, btn1,btn5, btn2, btn3, btn4}

--local controls = {label, thututaikhoan,thanhtoan2ky,nhacungcap, btn1, btn2, btn3, btn4}
local orientations = { ORIENTATION_TYPE.PORTRAIT };
local result = dialog(controls,orientations);
local danhsach = string.format(thututaikhoan.value)
local khuvuc = (danhsach)
local chonnhacungcap = string.format(nhacungcap.value)
local dsnhacungcap = (chonnhacungcap)
--local sokyhoadon = string.format(thanhtoan2ky.value)
--local soky = (thanhtoannhieuky)



if (result == 1) then	
	
	if batgiandoan.value == 1 then
		function thanhtoangiandoan()
				giandoan()
			end	
		else
					function thanhtoangiandoan()
			end	
		end
	
	if chupbill.value == 1 then
		function chupanhthanhcong()
			sleep(250)
				screenshot();
			end	
		else
				function chupanhthanhcong()
				
			end	
		end
	



	local chonncc = string.find(dsnhacungcap,"Điện lực toàn quốc")
		if chonncc ~= nil then
				function chondienluc()
				dienluctoanquoc()
				end	
						end
				local chonncc = string.find(dsnhacungcap,"Điện lực TP Hà Nội")
				if chonncc ~= nil then
				function chondienluc()
				dienluctphanoi()
				end	
						end		


					
				--local tt2ky = string.find(soky,"Không thanh toán hóa đơn nhiều kỳ")
				--if tt2ky ~= nil then
				--function kythanhtoan()
				--thanhtoan1ky()
				--end
						
				--		end	
					
				--local tt2ky = string.find(soky,"Có thanh toán hóa đơn nhiều kỳ")
				--if tt2ky ~= nil then
				--function kythanhtoan()
				--thanhtoannhieuky()
				--end
						
				--		end		
					
					
					
					
local chonkhuvuc = string.find(khuvuc,"Tài khoản 1")
				if chonkhuvuc ~= nil then
				function taikhoan()
				--taikhoan1()
				end

				end
local chonkhuvuc = string.find(khuvuc,"Tài khoản 2")
			if chonkhuvuc ~= nil then
				function taikhoan()
					doitaikhoan()
					local result = findImage(rootDir().."/VPBANK/images/chontaikhoan.PNG", 1,0.99,{225,227,400,100},false)
	if result[1] ~= nil then
		toast("Chọn tài khoản số 2")
		sleep(100)
		-------------------------
		taikhoan2()
		-------------------------
				sleep(100)
		
					end
				
				end
			end
local chonkhuvuc = string.find(khuvuc,"Tài khoản 3")
			if chonkhuvuc ~= nil then
				function taikhoan()
					doitaikhoan()
					local result = findImage(rootDir().."/VPBANK/images/chontaikhoan.PNG", 1,0.99,{225,227,400,100},false)
	if result[1] ~= nil then
		toast("Chọn tài khoản số 3")
		sleep(100)
		-------------------------
		taikhoan3()
		-------------------------
				sleep(100)
		
					end
				
				end
			end
local chonkhuvuc = string.find(khuvuc,"Tài khoản 4")
			if chonkhuvuc ~= nil then
				function taikhoan()
					doitaikhoan()
					local result = findImage(rootDir().."/VPBANK/images/chontaikhoan.PNG", 1,0.99,{225,227,400,100},false)
	if result[1] ~= nil then
		toast("Chọn tài khoản số 4")
		sleep(100)
		-------------------------
		taikhoan4()
		-------------------------
				sleep(100)
		
					end
				
				end
			end
local chonkhuvuc = string.find(khuvuc,"Tài khoản 5")
			if chonkhuvuc ~= nil then
				function taikhoan()
					doitaikhoan()
					local result = findImage(rootDir().."/VPBANK/images/chontaikhoan.PNG", 1,0.99,{225,227,400,100},false)
	if result[1] ~= nil then
		toast("Chọn tài khoản số 5")
		sleep(100)
		-------------------------
		taikhoan5()
		-------------------------
				sleep(100)
		
					end
				
				end
			end
local chonkhuvuc = string.find(khuvuc,"Tài khoản 6")
			if chonkhuvuc ~= nil then
				function taikhoan()
					doitaikhoan()
					local result = findImage(rootDir().."/VPBANK/images/chontaikhoan.PNG", 1,0.99,{225,227,400,100},false)
	if result[1] ~= nil then
		toast("Chọn tài khoản số 6")
		sleep(100)
		-------------------------
		taikhoan6()
		-------------------------
				sleep(100)
		
					end
				
				end
			end
local chonkhuvuc = string.find(khuvuc,"Tài khoản 7")
			if chonkhuvuc ~= nil then
				function taikhoan()
					doitaikhoan()
					local result = findImage(rootDir().."/VPBANK/images/chontaikhoan.PNG", 1,0.99,{225,227,400,100},false)
	if result[1] ~= nil then
		toast("Chọn tài khoản số 7")
		sleep(100)
		-------------------------
		taikhoan7()
		-------------------------
				sleep(100)
		
					end
				
				end
			end
	--	local chonkhuvuc = string.find(khuvuc,"Danh sách tài khoản thanh toán")
	--	if chonkhuvuc ~= nil then
	 --alert("Chọn tài khoản thanh toán trước khi bắt đầu")
	--	return
	--	end
	--	local chonkhuvuc = string.find(khuvuc,"Thứ tự tài khoản")
	--	if chonkhuvuc ~= nil then
	 --	alert("Chọn tài khoản thanh toán trước khi bắt đầu")
	--	return
	--	end
	
		if batthanhtoan2ky.value == 1 then
		require"main-nhieuky"
		
		else
				require"main"
		end

		
end

		

if (result == 2) then
	local sohoadonkhongcuoc = ReadFileWithSpecChar(rootDir().."/VPBANK/check/khongcuoc.txt")
	local khongnocuoc = readFileString(rootDir().."/VPBANK/check/khongcuoc.txt")
	local nhieuky = readFileString(rootDir().."/VPBANK/check/2ky.txt")
local  haiky = ReadFileWithSpecChar(rootDir().."/VPBANK/check/2ky.txt")
	if #sohoadonkhongcuoc  > 0 then
		if #haiky > 0 then
alert("Có "..#sohoadonkhongcuoc.." hóa đơn không nợ cước và "..#haiky.." hóa đơn nhiều kỳ ".."\nCác mã không nợ cước".."\n"..khongnocuoc.."\nCác mã nhiều kỳ".."\n"..nhieuky);
	else
		if #sohoadonkhongcuoc == 0 then
			if #haiky == 0 then
		alert("Không có mã nào không cước và nhiều kỳ")
			
				end
			end
		end
	end
		local sohoadonkhongcuoc = ReadFileWithSpecChar(rootDir().."/VPBANK/check/khongcuoc.txt")
	local khongnocuoc = readFileString(rootDir().."/VPBANK/check/khongcuoc.txt")
	local nhieuky = readFileString(rootDir().."/VPBANK/check/2ky.txt")
local  haiky = ReadFileWithSpecChar(rootDir().."/VPBANK/check/2ky.txt")
	if #sohoadonkhongcuoc  > 0 then
		if #haiky == 0 then
alert("Có "..#sohoadonkhongcuoc.." hóa đơn không nợ cước và "..#haiky.." hóa đơn nhiều kỳ ".."\nCác mã không nợ cước".."\n"..khongnocuoc);
	else
		if #sohoadonkhongcuoc == 0 then
			if #haiky == 0 then
		alert("Không có mã nào không cước và nhiều kỳ")
			
			end
		end
		end
	end
		local sohoadonkhongcuoc = ReadFileWithSpecChar(rootDir().."/VPBANK/check/khongcuoc.txt")
	local khongnocuoc = readFileString(rootDir().."/VPBANK/check/khongcuoc.txt")
	local nhieuky = readFileString(rootDir().."/VPBANK/check/2ky.txt")
local  haiky = ReadFileWithSpecChar(rootDir().."/VPBANK/check/2ky.txt")
	if #sohoadonkhongcuoc  == 0 then
		if #haiky > 0 then
alert("Có "..#sohoadonkhongcuoc.." hóa đơn không nợ cước và "..#haiky.." hóa đơn nhiều kỳ ".."\nCác mã nhiều kỳ".."\n"..nhieuky);
	else
		if #sohoadonkhongcuoc == 0 then
		if #haiky == 0 then
	alert("Không có mã nào không cước và nhiều kỳ")
		
			end
		end
		end
	end
	return
 end
if (result == 3) then
writeFile(rootDir().."/VPBANK/check/khongcuoc.txt","","w+")
	writeFile(rootDir().."/VPBANK/check/2ky.txt","","w+")
	alert("Đã xóa hết mã không cước và nhiều kỳ");
	return
 end
if (result == 4) then
	return
 end



 if (result == 5) then	
	
	if batgiandoan.value == 1 then
		function thanhtoangiandoan()
				giandoan()
			end	
		else
					function thanhtoangiandoan()
			end	
		end
	
	if chupbill.value == 1 then
		function chupanhthanhcong()
			sleep(250)
				screenshot();
			end	
		else
				function chupanhthanhcong()
				
			end	
		end
	



	local chonncc = string.find(dsnhacungcap,"Điện lực toàn quốc")
		if chonncc ~= nil then
				function chondienluc()
				dienluctoanquoc()
				end	
						end
				local chonncc = string.find(dsnhacungcap,"Điện lực TP Hà Nội")
				if chonncc ~= nil then
				function chondienluc()
				dienluctphanoi()
				end	
						end		
					local chonncc = string.find(dsnhacungcap,"Điện lực HCM")
				if chonncc ~= nil then
				function chondienluc()
				dienluchcm()
				end	
						end	
					
						local chonncc = string.find(dsnhacungcap,"Điện lực Hà Nội")
				if chonncc ~= nil then
				function chondienluc()
				dienluchanoi()
				end	
						end	

					
				--local tt2ky = string.find(soky,"Không thanh toán hóa đơn nhiều kỳ")
				--if tt2ky ~= nil then
				--function kythanhtoan()
				--thanhtoan1ky()
				--end
						
				--		end	
					
				--local tt2ky = string.find(soky,"Có thanh toán hóa đơn nhiều kỳ")
				--if tt2ky ~= nil then
				--function kythanhtoan()
				--thanhtoannhieuky()
				--end
						
				--		end		
					
					
					
					
					local chonkhuvuc = string.find(khuvuc,"Tài khoản 1")
				if chonkhuvuc ~= nil then
				function taikhoan()
				taikhoan1()
				end
				toast("Thanh toán bằng tài khoản số 1",3)
				usleep(3000000);
				end
			local chonkhuvuc = string.find(khuvuc,"Tài khoản 2")
			if chonkhuvuc ~= nil then
				function taikhoan()
				taikhoan2()
				end
						toast("Thanh toán bằng tài khoản số 2",3)
						usleep(3000000);
				end
					local chonkhuvuc = string.find(khuvuc,"Tài khoản 3")
				if chonkhuvuc ~= nil then
				function taikhoan()
		taikhoan3()
						end
		toast("Thanh toán bằng tài khoản số 3",3)
		usleep(3000000);
		end
		local chonkhuvuc = string.find(khuvuc,"Tài khoản 4")
		if chonkhuvuc ~= nil then
		function taikhoan()
		taikhoan4()
		end
		toast("Thanh toán bằng tài khoản số 4",3)
		usleep(3000000);
		end
		local chonkhuvuc = string.find(khuvuc,"Tài khoản 5")
		if chonkhuvuc ~= nil then
		function taikhoan()
		taikhoan5()
		end
		toast("Thanh toán bằng tài khoản số 5",3)
		usleep(3000000);
		end
		local chonkhuvuc = string.find(khuvuc,"Tài khoản 6")
		if chonkhuvuc ~= nil then
		function taikhoan()
		taikhoan6()
		end
		toast("Thanh toán bằng tài khoản số 6",3)
		usleep(3000000);
		end
		local chonkhuvuc = string.find(khuvuc,"Tài khoản 7")
		if chonkhuvuc ~= nil then
		function taikhoan()
		taikhoan7()
			end
		toast("Thanh toán bằng tài khoản số 7",3)
		usleep(3000000);
		end
		local chonkhuvuc = string.find(khuvuc,"Danh sách tài khoản thanh toán")
		if chonkhuvuc ~= nil then
	 alert("Chọn tài khoản thanh toán trước khi bắt đầu")
		return
		end
		local chonkhuvuc = string.find(khuvuc,"Thứ tự tài khoản")
		if chonkhuvuc ~= nil then
	 	alert("Chọn tài khoản thanh toán trước khi bắt đầu")
		return
		end
	
		
		require"main-kydau"
		
		

		
end
