function main()
    % Inputs
    prompt = {'Lower bound:', 'Upper bound:'};
    dlgtitle = 'Co-primes finder';
    dims = [1 35];
    default = {'2', '64'};
    
    answer = inputdlg(prompt, dlgtitle, dims, default);
    
    if isempty(answer)
        return
    end
    
    % Strings to numbers
    start_range = str2double(answer{1});
    end_range = str2double(answer{2});
    
    % Main function
    [result_array, length_coprimes, binary_representation] = copvector(start_range, end_range);
    
    % Generating the output file
    %%current_time = datestr(now, 'yyyy-mm-dd_HH-MM-SS');
    %%filename = sprintf('coprimes_result_%s.txt', current_time);
    filename = sprintf('coprimes_result_%d_%d.txt', start_range, end_range);

    % Open file to record
    fid = fopen(filename, 'w');
    
    % Recording
    fprintf(fid, 'Range: from %d to %d\n\n', start_range, end_range);
    fprintf(fid, 'The number of co-primes in the set is %d\n', length_coprimes);
    fprintf(fid, 'The dynamic range is %d bits \n\n', binary_representation);
    fprintf(fid, 'The set of co-primes:\n');
    
    % 10 numbers per line
    numbers_per_line = 10;
    for i = 1:length(result_array)
        fprintf(fid, '%6d', result_array(i));
        if mod(i, numbers_per_line) == 0
            fprintf(fid, '\n');
        end
    end
    
    % Closing the file
    fclose(fid);
    
    % Information window
    msgbox(sprintf('saved to:\n%s', filename));
end