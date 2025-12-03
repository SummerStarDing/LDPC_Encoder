function [data_encode] = Encoder(G_generator,sub_matrix_size,matrix_size_G,data)
% data: size = [1 matrix_size_G(1)*sub_matrix_size]
    data_encode = data;
    data = reshape(data,[sub_matrix_size matrix_size_G(1)]);
    p = zeros(matrix_size_G(2)-matrix_size_G(1),sub_matrix_size);
    for i = 1:matrix_size_G(2)-matrix_size_G(1)
        for j = 1:matrix_size_G(1)
            g = G_generator{j,i};
            for k = 1:sub_matrix_size
                p(i,:) = xor(p(i,:) , double(data(k,j)*g));
                g = [g(end),g(1:sub_matrix_size-1)];
            end
        end
        data_encode = [data_encode p(i,:)];
    end
end



% clc
% clear
% close all
% 
% load getG.mat
% fnum = 100;
% flen = 7154;
% flen_2 = 8176;
% data = randi([0 1],fnum,flen);
% 
% 
% % encode
% data_ldpc = zeros(fnum,flen_2);
% for i = 1:fnum
%     a = data(i,:);
%     data_ldpc(i,1:flen) = a;
%     a = reshape(a,[511 14]);
%     p = zeros(2,511);
%     for j = 1:2
%         for k = 1:14
%             g = g_cell{k,j};
%             for l = 1:511    
%                 p(j,:) = xor(p(j,:) , double(a(l,k)*g));
%                 g = [g(end),g(1:510)];
%             end
%         end
%     end
%     data_ldpc(i,flen+1:end) = [p(1,:),p(2,:)];
%     disp(i)
% end
% 
% pl = mod(data * G,2);
% w = pl == data_ldpc;
% 
% 
% save('data_ldpc_100.mat','data_ldpc','data');