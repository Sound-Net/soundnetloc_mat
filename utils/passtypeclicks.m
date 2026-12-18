function  pass = passtypeclicks(dataunit, type, minamp, timelims)
%PASSTYPECLICKS function handle to import on clicks with a specific species
%code. If two arguments are passed will also filter on amplitude.

if nargin>2
    wave = dataunit.wave(:,1);
    amp = 20*log10(max(wave) - min(wave));

    if amp<minamp
        pass = 0;
        return;
    end
end


if nargin>3
    if ~(dataunit.date>=timelims(1) && dataunit.date<timelims(2))
        pass = 0;
        return
    end
end



if (dataunit.type==type)
    pass = 1;
    return
end

pass = 0;
end

