function [result_array, length_coprimes, binary_representation]=copvector(X,Y)

a = (X:Y);
temp_array(1:length(a)) = 1;
i = 1;

for q = fliplr(X:Y)
    temp_mult = multipliers(q);
    length_multipliers = length(multipliers(q));
    if temp_mult(2) == q || length_multipliers == 2
        temp_array(Y-q+1) = q;
        a(q-X+1) = 1;
        for j = 1:i
           if coprimes(temp_array(j),temp_array(i)) ~= 1       
               temp_array(Y-q+1) = 1;
           end
       a(q-X+1) = 1;    
       end      
    end
    i = i + 1; 
end

for q = fliplr(X:Y)
    if rem(temp_array(Y-q+1),2) == 0
        for q = fliplr(X:Y)
            if rem(a(q-X+1),2) == 0
                a(q-X+1) = 1;
            end    
        end
    end
end

k_1 = 1;
temp_array_2 = 1;
for i = 1:length(temp_array)
    if temp_array(i) ~= 1
        temp_array_2(k_1) = temp_array(i);
        k_1 = k_1 + 1;
    end
end

k_2 = 1;
a_2 = 1;
for i = 1:length(a)
    if a(i) ~= 1
       a_2(k_2) = a(i);
       k_2 = k_2 + 1;
    end
end
a_2 = fliplr(a_2);
q = 1;
c =1;
while( c <= length(a_2))
    if coprimes(a_2(q),a_2(c)) == 0 && length(multipliers(a_2(q))) > length(multipliers(a_2(c)))
        a_2(c) = 1;
        q = q + 1;
    elseif coprimes(a_2(q),a_2(c)) == 0 && length(multipliers(a_2(q))) < length(multipliers(a_2(c)))
        a_2(q) = 1;
    elseif coprimes(a_2(q),a_2(c)) == 0 && length(multipliers(a_2(q))) == length(multipliers(a_2(c)))
        if prod(multipliers(a_2(q))) > prod(multipliers(a_2(c)))
            a_2(c) = 1;
        else
            a_2(q) = 1;
            q = q + 1;
        end
    end
    c = c + 1;
    if c == length(a_2) + 1 && q < length(a_2)
        q = q + 1;
        c = 1;
    elseif c == length(a_2) + 1 || q == length(a_2) + 1
        break;
    end  
end

k_3 = 1;
temp_array_3 = 1;
for i = 1:length(a_2)
    if a_2(i) ~= 1
        temp_array_3(k_3) = a_2(i);
        k_3 = k_3 + 1;
    end
end

for i = 1:length(temp_array_3)
   for i_2 = 1:length(temp_array_2)
       temp_array_4 = 1;
       z = 1;
       if coprimes(temp_array_3(i),temp_array_2(i_2)) ~= 1        
           for k = 1:length(temp_array_2)-i_2+1
               if coprimes(temp_array_3(i),temp_array_2(i_2+k-1)) ~= 1
                   temp_array_4(z) = temp_array_2(i_2+k-1);
                   z = z + 1;
               end
           end
           g = 1;
           if prod(temp_array_4) < temp_array_3(i)
               for k = 1:length(temp_array_2)-i_2+1
                   if coprimes(temp_array_3(i),temp_array_2(i_2+k-1)) ~= 1
                        temp_array_2(i_2+k-1) = 1;
                   end
               end
               temp_array_2(length(temp_array_2) + 1) = temp_array_3(i);
           end
       break;    
       end
   end
   if prod(temp_array_4) < temp_array_3(i) && temp_array_2(length(temp_array_2)) ~= temp_array_3(i)
       temp_array_2(length(temp_array_2) + 1) = temp_array_3(i);
   end
end  

temp_array_5 = 1;
index = 1;
for count = 1:length(temp_array_2)
    if temp_array_2(count) ~= 1
        temp_array_5(index) = temp_array_2(count);
        index = index + 1;
    end
end

result_array = fliplr(sort(temp_array_5));
length_coprimes = length(sort(temp_array_5));

% Эта часть остается без изменений до вычисления result_array и length_coprimes

product = 1;
product_array = 1;
count = 1;
bit_threshold = 1000;

for i = 1:length(result_array);
    if length(dec2bin(product)) < bit_threshold && i < length(result_array) && length(dec2bin(result_array(i))) < bit_threshold
        product = result_array(i) * product;
        if length(dec2bin(product)) > bit_threshold
            product_array(count) = length(dec2bin(product));
            count = count + 1;
            product = 1;
        end
    elseif length(dec2bin(product)) > bit_threshold && length(dec2bin(result_array(i))) < bit_threshold && i < length(result_array)
        product_array(count) = length(dec2bin(product));
        count = count + 1;
        product = 1;
        product = result_array(i) * product;
    elseif i == length(result_array)
        product_array(count) = length(dec2bin(product * result_array(i)));
    elseif length(dec2bin(result_array(i))) > bit_threshold
        product_array(count) = length(dec2bin(result_array(i)));
        count = count + 1;
        product = 1;
    end
end

temp_binary_representation = sum(product_array);

binary_representation = temp_binary_representation;  % Значение по умолчанию
for i = 1:100
    if temp_binary_representation > bit_threshold * (i - 1) && temp_binary_representation < bit_threshold * i
        binary_representation = temp_binary_representation - i + 1;
        break;
    end
end