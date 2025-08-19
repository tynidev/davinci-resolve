: fr = comp:GetPrefs("Comp.FrameFormat.Rate"); 
start = 4387; 
reltime = time - start; 
secs = floor((reltime/fr)%60); 
mins = floor((reltime/fr)/60); 
return iif(time<start, Text("00:00"), Text(string.format("%02d", mins) .. ":" .. string.format("%02d", secs) ))

: first = 0;
half = 21440; 
second = 22949;
full = 86536;
fr = comp:GetPrefs("Comp.FrameFormat.Rate");
start_offset = ((22*60) + (55)) * fr;
if time < first then
    return Text("00:00");
elseif time >= first and time < half then
    reltime = time - first + start_offset; 
    secs = floor((reltime/fr)%60); 
    mins = floor((reltime/fr)/60); 
    return Text(string.format("%02d", mins) .. ":" .. string.format("%02d", secs) );
elseif time >= half and time < second then
    return Text("HALF");
elseif time >= second and time < full then
    reltime = (time - second) + (half - first) + start_offset; 
    secs = floor((reltime/fr)%60); 
    mins = floor((reltime/fr)/60); 
    return Text(string.format("%02d", mins) .. ":" .. string.format("%02d", secs) );
else
    reltime = (full - second) + (half - first) + start_offset; 
    secs = floor((reltime/fr)%60); 
    mins = floor((reltime/fr)/60); 
    return Text(string.format("%02d", mins) .. ":" .. string.format("%02d", secs) );
end

manager = resolve:GetProjectManager();
project = manager:GetCurrentProject();
timeline = project:GetCurrentTimeline();
markers = timeline:GetMarkers();

first = 0;
half = 0; 
second = 0;
full = 0;
fr = comp:GetPrefs("Comp.FrameFormat.Rate");

for frame, marker in pairs(markers) do
    if marker['name'] == '1st Half' then first = frame;
    elseif marker['name'] == 'Half Time' then half = frame;
    elseif marker['name'] == '2nd Half' then second = frame;
    elseif marker['name'] == 'Full Time' then full = frame;
    end
end