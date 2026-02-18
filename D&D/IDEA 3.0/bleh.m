function [] = bleh()
d = 1/12:1/12:30;
vf = [0.6;0.9];
t = (2.*d) ./ (3e8.*vf);
figure
plot(d,t(2,:).* 1e9,d,t(1,:).* 1e9)
xlabel('Distance (ft)');
ylabel('Time (nSec)');
title('Signal Transmission Time (1 inch to 30 ft)')
legend('High Vf','Low Vf','Location', 'southeast')

f = 1./ t;
figure
plot(d,f(2,:),d,f(1,:))
xlabel('Distance (ft)');
ylabel('Frequency Error');
title('Signal Transmission Frequency (1 inch to 30 ft)')
legend('Low Vf','High Vf')
set(gca,'YTick',[])
ylim([0 1e9])

% f = 1./ t;
% figure
% plot(d,f(1,:)+5250,d,f(2,:)+5250,d,f(1,:)-5250,'b--',d,f(2,:)-5250,'r--')
% xlabel('Distance (ft)');
% ylabel('Frequency (Hz)');
% title('Signal Transmission Frequency (1 inch to 30 ft)')
% legend('High Vf, max error','Low Vf, max error','High Vf, min error','Low Vf, min error')


end

