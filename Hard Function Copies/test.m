function [ ] = test(  )
file = 'C:\Users\Mitch\Documents\Dungeons and Dragons\dnd matlab\General Functions\2.0\player_info.xlsx';
sheet = 'Sheet1';  %can be name or numeric index
row = 10;
excel = actxserver('Excel.Application');
workbook = excel.Workbooks.Open(file);
worksheet = workbook.Worksheets.Item(sheet);
worksheet.Rows.Item(row).Delete;
workbook.Save;
excel.Quit;
end

