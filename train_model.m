rng(1)
resize = @(I) imresize(I,[224 224]);
train = imageDatastore("bottle/train/good");
detector = patchCoreAnomalyDetector(Backbone="resnet18");
detector = trainPatchCoreAnomalyDetector( ...
    transform(train,resize), detector);

all = imageDatastore("bottle/test", ...
    IncludeSubfolders=true, LabelSource="foldernames");
rng(1)
[cal,test] = splitEachLabel(all,0.5,"randomized");

% Threshold: midpoint between good and defect scores (calibration set)
s = predict(detector, transform(cal,resize));
s = s(:);
calBad = cal.Labels ~= "good";
detector.Threshold = (max(s(~calBad)) + min(s(calBad)))/2;

% Evaluation on the other half
scores = predict(detector, transform(test,resize));
actual = test.Labels ~= "good";
pred = scores(:) > detector.Threshold;
accuracy = mean(pred == actual(:))
r = rocmetrics(actual(:), scores(:), true);
AUC = r.AUC
figure
confusionchart(actual(:), pred)
exportgraphics(gcf,"confusion_after.png")
save("model.mat","detector")
