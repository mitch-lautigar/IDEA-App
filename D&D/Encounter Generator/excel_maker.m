function [] = excel_maker()


player_levels = 1:20;
num_players = 2;
filename = [num2str(num_players),'_players_excel.xlsx'];
for i = 1:length(player_levels)
    end_table = creature_number(player_levels(1,i),num_players);
    sheet_name = ['Level ',num2str(player_levels(1,i))];
    xlswrite(filename,end_table,sheet_name)    


end




end

