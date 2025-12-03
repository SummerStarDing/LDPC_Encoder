function [H,D_inv] = getH(H_path, sub_matrix_size_H, matrix_size)
    H_stander = load(H_path);
    H = zeros(matrix_size(1)*sub_matrix_size_H,...
        matrix_size(2)*sub_matrix_size_H);
    D = zeros(matrix_size(1)*sub_matrix_size_H,...
        matrix_size(1)*sub_matrix_size_H);
    [A,~] = size(H_stander);
    if(A ~= matrix_size(1)*matrix_size(2))
        error('Error: matrix_size is wrong');
    end
    H_cell = cell(1,A);
    for sub_num = 1:A
    H_sub_matrix = zeros(sub_matrix_size_H, sub_matrix_size_H);
    H_one_position = H_stander(sub_num, :) + 1; % 该子矩阵首行的1元素位置
    H_sub_matrix(1, H_one_position) = 1; % 该子矩阵的首行数据
    for i = 2:sub_matrix_size_H % 由首行数据循环移位得到整个子矩阵
        H_sub_matrix(i, :) ...
            = [H_sub_matrix(i-1, end), H_sub_matrix(i-1, 1:end-1)];
    end
    H_cell{sub_num} = H_sub_matrix;
    end
    for i = 1:matrix_size(1)
        for j = 1:matrix_size(2)
            H((i-1)*sub_matrix_size_H+1:i*sub_matrix_size_H,...
                (j-1)*sub_matrix_size_H+1:j*sub_matrix_size_H) = ...
                cell2mat(H_cell((i-1)*matrix_size(2)+j));
            if(j>matrix_size(2)-matrix_size(1))
                c = j-matrix_size(2)+matrix_size(1);
                D((i-1)*sub_matrix_size_H+1:i*sub_matrix_size_H,...
                    (c-1)*sub_matrix_size_H+1:c*sub_matrix_size_H) = ...
                    cell2mat(H_cell((i-1)*matrix_size(2)+j));
            end
        end
    end
    r1 = rank(H);
    r2 = rank(D);
    if(r1 ~= r2 || r2 ~= matrix_size(1)*sub_matrix_size_H)
        error('Error: rank(H)=%d is not equal with rank(D)=%d',r1,r2);
    end
    D_inv = inv(gf(D));
end



% % 定义H矩阵(CCSDS 131.1-O-1)
% H_path = "H.txt";
% % sub_matrix_size_H = [511 511];
% % 
% % % 生成完整的H矩阵
% % H_stander = load(H_path);
% % H = zeros(1022, 8176);
% % H_cell = cell(1,32); % 每个cell是一个循环子矩阵
% % for sub_num = 1:32
% %     H_sub_matrix = zeros(sub_matrix_size_H(1), sub_matrix_size_H(2));
% %     H_one_position = H_stander(sub_num, :) + 1; % 该子矩阵首行的1元素位置
% %     H_sub_matrix(1, H_one_position) = 1; % 该子矩阵的首行数据
% %     for i = 2:sub_matrix_size_H(1) % 由首行数据循环移位得到整个子矩阵
% %         H_sub_matrix(i, :) = [H_sub_matrix(i-1, end), H_sub_matrix(i-1, 1:end-1)];
% %     end
% %     H_cell{sub_num} = H_sub_matrix;
% % end
% % H(1:511, :) = cell2mat(H_cell(1:16));
% % H(512:1022, :) = cell2mat(H_cell(17:32));
% %        
% % H_D1 = cell2mat(H_cell(15:16));
% % H_D2 = cell2mat(H_cell(31:32));
% % H_D = [H_D1;H_D2];
% % r1 = rank(H);
% % r2 = rank(H_D);
% % % D_inv = inv(gf(H_D));