function charfb(b)
  local i=1;
  local fs="";
  for i=1,#b,1 do
    fs=fs..string.char(b[i]);
  end
  return fs;
end

function inbytes(u)
  if u<128 then
    return {u};
  elseif u<2048 then
    local ft={192,128};
    ft[2]=ft[2]|(u&63);
    u=u>>6;
    ft[1]=ft[1]|(u&31);
    return ft;
  elseif u<65536 then
    local ft={224,128,128};
    ft[3]=ft[3]|(u&63);
    u=u>>6;
    ft[2]=ft[2]|(u&63);
    u=u>>6;
    ft[1]=ft[1]|(u&31);
    return ft;
  else
    local ft={240,128,128,128};
    ft[4]=ft[4]|(u&63);
    u=u>>6;
    ft[3]=ft[3]|(u&63);
    u=u>>6;
    ft[2]=ft[2]|(u&63);
    u=u>>6;
    ft[1]=ft[1]|(u&15);
    return ft;
  end
end

function uunicode(c)
  return charfb(inbytes(c));
end