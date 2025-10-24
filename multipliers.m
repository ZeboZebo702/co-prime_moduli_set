%%MULTIPLIERS 
%This application finds all multipliers of a number.
%For example, for 1024 mutipliers are {1,2,1024}.
%
%As well as it counts the number of the multipliers.
%For 1024 are 3 multipliers.
%
%It calculates multipliers for a number in the range from -(2^31)+1 to
%(2^31)-1.

function coprime_multipliers=multipliers(number)

temp_number = abs(number);
i = 2;
l = 1;
b(1) = 1;

%i is always 2 here
while(i < temp_number)
    for i = 2:temp_number
        if rem(temp_number,i) == 0 && b(l) == 1 
            l = l + 1;
            b(l) = i;
            break;
        elseif rem(temp_number,i) == 0 && sum(i <= b) == 0 && prod(rem(b,i)) ~= 0
            w = 1;
            for k = 2:l
                if rem(i,b(k)) ~= 0
                    w = w + 1;
                end
            end
            if w == length(b)
                l = l + 1;
                b(l) = i;
            end
        end
    end
i = 2;
temp_number = temp_number / b(l);
end

if length(b) == 1 && b ~= 1
    b(2) = abs(number);
    elseif length(b) == 1 && number == 2
    b(2) = 2;   
end

%the printing of the set of coprimes and the number of it 
%is commented
%
% fprintf('The set of co-prime multipliers for %d: ',number);
% for q = 1:l
%     if q < l
%         fprintf('%d,',b(q));
%     elseif number == 2
%         fprintf ('1,2 \n');
%     else
%         fprintf('%d \n',b(q));
%         
%     end
% end
% fprintf('Number of positive prime multipliers of %d is %d\n',number,length(b));
coprime_multipliers = b;
end