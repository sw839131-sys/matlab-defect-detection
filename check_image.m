load("model.mat")
[file,path] = uigetfile('*.png');
I = imresize(imread(fullfile(path,file)),[224 224]);
bad = classify(detector,I);
map = anomalyMap(detector,I);
figure
imshow(anomalyMapOverlay(I,map,MapRange=[0 3]))
if bad
    title("DEFECT")
else
    title("GOOD")
end
[~,folder] = fileparts(fileparts(fullfile(path,file)));
exportgraphics(gcf, folder + "_" + file)
