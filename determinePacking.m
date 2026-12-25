function [data, NRsbLeftUnpacked, IndRsbLeftUnpacked, TrimLoss] = determinePacking(RB, allItems)

% Ignore Value of the items
RSBIgnorVal = allItems(:,[1 2]);
RSB = reshape(RSBIgnorVal',1,numel(RSBIgnorVal));
nItems = size(RSBIgnorVal, 1);

%% Get input ready
% allTiles = [70 80 30 20 50 20 10 60 40 20 30 50 20 30];
allTiles = horzcat(RB, RSB);
args = sprintf(' %d', allTiles);

%% Run the Guillotine Packing Algorithm
% !2DRBP 70 80 30 20 50 20 10 60 40 20 30 50 20 30
% On Windows this runs 2DRBP.exe from the current folder. On Linux and macOS
% it runs 2DRBP, built from packer/, in the same folder as this file.
repoDir = fileparts(mfilename('fullpath'));
if ~ispc && exist(fullfile(repoDir, '2DRBP'), 'file')
    packerCmd = ['"' fullfile(repoDir, '2DRBP') '"' args];
else
    packerCmd = ['2DRBP' args];
end
[status,cmdout] = system(packerCmd);
data=str2num(cmdout); %#ok<ST2NM>

%% Check that the packer ran and returned one placement per request
if status ~= 0 || (~isempty(cmdout) && isempty(data)) || ...
        (~isempty(data) && size(data, 2) ~= 4) || size(data, 1) ~= nItems
    error('determinePacking:packerFailed', ...
        ['The packer 2DRBP did not return a valid packing (exit status %d).\n' ...
         'Output: %s\n' ...
         'On Windows, run this from the repository folder. On Linux or macOS, ' ...
         'build it with: g++ -std=c++11 -O2 packer/2DRBP.cpp packer/GuillotineBinPack.cpp packer/Rect.cpp -o 2DRBP'], ...
        status, strtrim(cmdout));
end

%% Determine efficacy of packing
BinArea = prod(RB);
idx = all(data == -1, 2);
data(idx, :) = [];
rectUnpacked=nonzeros([1:numel(idx)]'.*idx);
NRsbLeftUnpacked = num2str(numel(rectUnpacked));
IndRsbLeftUnpacked = num2str(rectUnpacked');
RSBIgnorVal(rectUnpacked,:)=[];
dim = 2; AreaPacked = sum(prod(RSBIgnorVal,dim));
TrimLoss = (BinArea - AreaPacked)/BinArea;
% fprintf('Trim Loss: %s\n', num2str(TrimLoss));
% fprintf('#RSBs left unpacked: %s\n', NRsbLeftUnpacked);
% fprintf('Index of RSBs left unpacked: %s\n', IndRsbLeftUnpacked);


end
