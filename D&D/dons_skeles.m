function [] = dons_skeles()
dons_skele.Bongo.shortbow = [6,2,4];
dons_skele.Bongo.shortsword = [6,2,4];

dons_skele.Clyde_Fraug.shortbow = [6,2,4];
dons_skele.Clyde_Fraug.shortsword = [6,2,4];

dons_skele.Drybones.shortbow = [6,2,4];
dons_skele.Drybones.shortsword = [6,2,4];

dons_skele.Kackles.shortbow = [6,2,4];
dons_skele.Kackles.shortsword = [6,2,4];
skele_names = string(fieldnames(dons_skele));
for i = 1:length(skele_names)
    base_roll = rolld(20);
    adv_dadv = rolld(20);
    dmg_roll = rolld(dons_skele.(skele_names(i)).shortbow(1))
    if (base_roll == 20)
    adv_dadv = rolld(dons_skele.(skele_names(i)).shortbow(1))
    
end
    

end

