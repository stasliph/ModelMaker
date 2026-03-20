function res = Calculate_Model_Coeffs(Data,X_nms,ModelTerms,Y_nms)

%this function expects a Data stuct with fields corresponding to contents
%of X and Y.


for i1 = 1:length(X_nms)
    eval(['X',num2str(i1),' = Data.(X_nms{i1});']);
end

Y = Data.(Y_nms{1});


for i1 = 1:length(ModelTerms)
    M{i1} = eval(ModelTerms{i1});
end


% construct the A Matrix
for i1 = 1:length(ModelTerms)
    for i2 = 1:length(ModelTerms)
        A(i1,i2) = sum(M{i1} .* M{i2});
    end
end

% construct the B Matrix
for i1 = 1:length(ModelTerms)
    B(i1,1) = sum ( Y.* M{i1});
end

res = A\B;


end