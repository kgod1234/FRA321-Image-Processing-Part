clc; clear; close all;

original_img = [5,3,1,0,1,0,2,1,0,5,1,5,0,1,2,4,2,6,2,1,6,2,0,1,5];
N = length(original_img);
L_bits = 3; 
L_levels = 2^L_bits;

% Calculate Histogram 
bin_edges = 0:L_levels-1;
nk = histcounts(original_img, [bin_edges, L_levels]); 

% Probability Density Function
pdf = nk / N;

% Calculate CDF & Mapping
cdf = cumsum(pdf);

% Transformation Function
new_levels = round((L_levels - 1) * cdf);

% Apply Mapping to create New Image ---
equalized_img = new_levels(original_img + 1);

% Visualization (Plotting)
figure('Name', 'Histogram Equalization Step-by-Step', 'Color', 'w', 'Position', [100, 100, 1000, 600]);

% Original Histogram
subplot(2, 3, 1);
bar(bin_edges, pdf, 'FaceColor', [0.2 0.4 0.8]);
title('1. Original PDF');
xlabel('Intensity Level (r_k)');
ylabel('Probability (p_k)');
grid on;
axis([-0.5 7.5 0 0.5]);

% CDF (Cumulative Distribution Function)
subplot(2, 3, 2);
stem(bin_edges, cdf, 'LineWidth', 2, 'Color', [0.8 0.4 0.2]);
hold on;
plot(bin_edges, cdf, '--r');
title('2. CDF (S_k)');
xlabel('Intensity Level (r_k)');
ylabel('Cumulative Prob.');
grid on;
axis([-0.5 7.5 0 1.1]);

% Transfer Function (Mapping)
subplot(2, 3, 3);
stairs(bin_edges, new_levels, 'LineWidth', 2, 'Color', 'k');
title('3. Transfer Function (T(r))');
xlabel('Input Level (r_k)');
ylabel('Output Level (s_k)');
grid on;
axis([-0.5 7.5 -0.5 7.5]);

% New Histogram (Equalized PDF)
nk_new = histcounts(equalized_img, [bin_edges, L_levels]);
pdf_new = nk_new / N;

subplot(2, 3, 4);
bar(bin_edges, pdf_new, 'FaceColor', [0.2 0.8 0.4]);
title('4. Equalized PDF');
xlabel('Intensity Level (s_k)');
ylabel('Probability');
grid on;
axis([-0.5 7.5 0 0.5]);

% Compare Images (Visualization)
img_matrix_old = reshape(original_img, [5, 5])';
img_matrix_new = reshape(equalized_img, [5, 5])';

subplot(2, 3, 5);
imagesc(img_matrix_old);
colormap(gray(L_levels));
title('Original Image (5x5)');
axis off; colorbar; caxis([0 7]);

subplot(2, 3, 6);
imagesc(img_matrix_new);
colormap(gray(L_levels));
title('Equalized Image (5x5)');
axis off; colorbar; caxis([0 7]);

% Display Result in Command Window ---
disp('--------------------------------------------------');
disp('  r_k |  n_k |  PDF   |  CDF   | Calculated | s_k ');
disp('--------------------------------------------------');
for i = 1:L_levels
    r_k = i-1;
    fprintf('   %d  |   %d  |  %.2f  |  %.2f  |    %.2f    |  %d\n', ...
        r_k, nk(i), pdf(i), cdf(i), (L_levels-1)*cdf(i), new_levels(i));
end
disp('--------------------------------------------------');
matrix_original = reshape(original_img, [5, 5])';
matrix_equalized = reshape(equalized_img, [5, 5])';
disp('Final Image Values:');
disp(equalized_img);
disp('1. Original Image Matrix');
disp(matrix_original);

disp('----------------------------------------');

disp('2. Equalized Image Matrix');
disp(matrix_equalized);