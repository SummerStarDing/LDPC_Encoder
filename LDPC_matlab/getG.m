function [G,G_generator] = getG(H, D_inv, sub_matrix_size_G, matrix_size)
    G_cell = cell(matrix_size(1), matrix_size(2)-matrix_size(1));
    G_generator = cell(matrix_size(1), matrix_size(2)-matrix_size(1));
    G_sub_matrix = zeros(sub_matrix_size_G, sub_matrix_size_G);
    for i = 1:matrix_size(1)
        z = (D_inv * gf(H(:,sub_matrix_size_G*(i-1)+1)))'; 
        for j = 1:matrix_size(2)-matrix_size(1)
            G_sub_matrix(1,:) = ...
                z.x(sub_matrix_size_G*(j-1)+1:sub_matrix_size_G*j);
            G_generator{i,j} = G_sub_matrix(1,:);
            for k = 2:sub_matrix_size_G % 由首行数据循环移位得到整个子矩阵
                G_sub_matrix(k, :) = [G_sub_matrix(k-1, end), G_sub_matrix(k-1, 1:end-1)];
            end
            G_cell{i,j} = G_sub_matrix;
        end
    end
    G_p = cell2mat(G_cell);
    G = [eye(7154,7154),G_p];
end


% G_cell = cell(14,2);
% g_cell = cell(14,2);
% G_sub_matrix = zeros(511,511);
% for i = 1:14
%     z = (D_inv * gf(H(:,511*(i-1)+1)))'; 
%     G_sub_matrix(1,:) = z.x(1:511);
%     for j = 2:511 % 由首行数据循环移位得到整个子矩阵
%         G_sub_matrix(j, :) = [G_sub_matrix(j-1, end), G_sub_matrix(j-1, 1:end-1)];
%     end
%     G_cell{i,1} = G_sub_matrix;
% 
%     G_sub_matrix(1,:) = z.x(512:1022);
%     for j = 2:511 % 由首行数据循环移位得到整个子矩阵
%         G_sub_matrix(j, :) = [G_sub_matrix(j-1, end), G_sub_matrix(j-1, 1:end-1)];
%     end
%     G_cell{i,2} = G_sub_matrix;
%     g_cell{i,1} = z.x(1:511);
%     g_cell{i,2} = z.x(512:1022);
% end
% G_p = cell2mat(G_cell);
% G = [eye(7154,7154),G_p];