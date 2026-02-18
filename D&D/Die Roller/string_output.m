function [] = string_output(rolls,total,~,avg,~,expected_total)
string_rolls = "Numbers Rolled: ";
str = join(string(rolls),", ");

string_total = "Sum of Rolled: ";
string_totals = [[string_rolls,str] newline string_total num2str(total)];

string_avg = "Average Roll: ";
string_totals = [string_totals newline string_avg num2str(avg)];

string_expected = "Expected roll: ";
string_totals = [string_totals newline string_expected num2str(expected_total)];

str_totals = strjust(string_totals,'left');
setappdata(0,'error',str_totals)
error_block
end

