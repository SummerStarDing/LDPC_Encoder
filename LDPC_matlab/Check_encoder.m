clc
clear
close all

H_path = 'H.txt';
sub_matrix_size = 511;
matrix_size_H = [2 16];
matrix_size_G = [14 16];
block_length = matrix_size_G(1)*sub_matrix_size;
R = matrix_size_G(1)/matrix_size_G(2);
%%
% [H, D_inv]= getH(H_path,sub_matrix_size,matrix_size_H);
load getH.mat D_inv H
% [G, G_generator] = getG(H,D_inv,sub_matrix_size,matrix_size_G);
load getG.mat G_generator G

%%
% p = mod(G(1,:),2);
p = zeros(1,8176);
for i = [512+90:512+99]
    p = mod(G(i,:) + p,2);
end
% p = Encoder(G_generator,sub_matrix_size,matrix_size_G,data);

p = p(7155:end);
% p1 = p(1:511);
% p2 = p(512:end);
% p1 = [0,p1];
% p2 = [0,p2];
p = [p,0,0];
p = reshape(p,[4 256]);

p1 = p(1,:)*8 + p(2,:)*4 + p(3,:)*2 + p(4,:);

p1 = (dec2hex(p1))';


% p = mod(G(1,:),2);
% % for i = [1,511+90:511+99]
% %     p = mod(G(i,:) + p,2);
% % end
% 
% p = p(7155:end);
% p1 = [p,0,0];
% p1 = reshape(p1,[4 256]);
% p1 = p1(1,:)*8 + p1(2,:)*4 + p1(3,:)*2 + p1(4,:);
% p11 = (dec2hex(p1))';



% data = randi([0 1],1,7154);
% s = reshape([0,0,data],[4 1789]);
% s = s(1,:)*8 + s(2,:)*4 + s(3,:)*2 + s(4,:);
% s = (dec2hex(s))';
% 
% p = mod(data*G,2);
% p = p(7155:8176);
% t = reshape([0,0,p],[4 256]);
% t = t(1,:)*8 + t(2,:)*4 + t(3,:)*2 + t(4,:);
% t = (dec2hex(t))';









