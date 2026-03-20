function create_example_model()

cla = [0.1, 0.08]; %per deg

cma  = [-0.006, -0.002];
cma2 = [0.0002,0.0004];
cld = -cla/10;
cmd = -cld * 1.5; 

mach = [0.2,0.4];
alpha = [-2:2:12];
dp    = [-10:5:10];

fid = fopen('Model_example.csv','w');
fprintf(fid,'mach, alpha, dp, CFz, CMy\n');
for i1=1:length(mach)
    for i2=1:length(alpha)
        for i3 = 1:length(dp)
            CMy = cma(i1) * alpha(i2) + cma2(i1) * alpha(i2)^2 + cmd(i1) * dp(i3);
            CFz = cla(i1) * alpha(i2) + cld(i1) * dp(i3);
            
            fprintf(fid,'%6.3f, %6.3f, %6.3f, %6.3f, %6.3f\n',mach(i1),alpha(i2),dp(i3),CFz,CMy);
        end
    end
end

fclose(fid);
            
            

end