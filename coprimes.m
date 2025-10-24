%%COPRIMES
%Coprimes function defines if both numbers are co-primes or not.
%A couple (1,Y) is defined as a co-primes.
%If a couple (X,Y) is co-prime, then function returns 1,
%else it returns 0.

function coprimes_numbers=coprimes(number_1,number_2)

a = multipliers(number_1);
b = multipliers(number_2);
count = 0;

if length(a) > length(b)
    for i = 2:length(b)
        if sum(b(i) == a) ~= 0
            count = count + 1;
        end
    end
else
    for i = 2:length(a)
        if sum(a(i) == b) ~= 0
            count = count + 1;
        end
    end

end

%   OUTPUt of the result
% if count == 0 && number_1 ~= number_2 || number_1 == 1 || number_2 == 1
%      fprintf('These numbers are coprimes \n');
% elseif count ~= 0 && number_1 ~= number_2
%      fprintf('These numbers are NOT coprimes \n');
% else
%      fprintf('These numbers are equivalent \n');
% end

if count == 0 || number_1 == number_2 || number_1 == 1 || number_2 == 1
    coprimes_numbers = 1; % it is mean that the numbers are co-primes
else 
    coprimes_numbers = 0;
end
end
