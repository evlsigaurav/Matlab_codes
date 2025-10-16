fidh = fopen('img.txt');
isize = 128;
Ah = fscanf(fidh,'%g %g',[1 inf]);
disp('text file read done');
fclose(fidh);
S1h = vec2mat(Ah, isize, isize);
Sh = transpose(S1h);
Jh=uint8(Sh);
disp('img is ready');