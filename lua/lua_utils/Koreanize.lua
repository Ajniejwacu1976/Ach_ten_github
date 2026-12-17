dofile("lua_utils/charunicode.lua");

KOREAN={
  is_vowel=function(s)
    s=string.lower(s);
    if s=="a"or a=="ae"or s=="ya"or s=="yae"
    or s=="eo"or s=="e"or s=="yeo"or s=="ye"
    or s=="o"or s=="yo"
    or s=="wa"or s=="wae"or s=="oe"
    or s=="u"or s=="yu"
    or s=="weo"or s=="we"or s=="wi"
    or s=="eu"or s=="ui"or s=="i"
    or s=="w"or s=="y"then
      return true;
    end
    return false;
  end,
  is_cons=function(s)
    s=string.lower(s);
    if s=="c"
    
    or s=="g"or s=="kk"or s=="n"or s=="d"
    or s=="tt"or s=="l"or s=="r"or s=="m"
    or s=="b"or s=="pp"or s=="s"or s=="ss"
    or s=="ng"or s=="j"or s=="jj"or s=="ch"
    or s=="k"or s=="t"or s=="p"or s=="h"
    
    or s=="gs"or s=="nj"or s=="nh"or s=="lg"
    or s=="lm"or s=="lb"or s=="ls"or s=="lt"
    or s=="lp"or s=="lh"or s=="bs"then
      return true;
    end
  end,
  end_c=function(s)
    s=string.lower(s);
    if s==""then
      return 0;
    elseif s=="g"then
      return 1;
    elseif s=="kk"then
      return 2;
    elseif s=="gs"then
      return 3;
    elseif s=="n"then
      return 4;
    elseif s=="nj"then
      return 5;
    elseif s=="nh"then
      return 6;
    elseif s=="d"then
      return 7;
    elseif s=="l"then
      return 8;
    elseif s=="lg"then
      return 9;
    elseif s=="lm"then
      return 10;
    elseif s=="lb"then
      return 11;
    elseif s=="ls"then
      return 12;
    elseif s=="lt"then
      return 13;
    elseif s=="lp"then
      return 14;
    elseif s=="lh"then
      return 15;
    elseif s=="m"then
      return 16;
    elseif s=="b"then
      return 17;
    elseif s=="bs"then
      return 18;
    elseif s=="s"then
      return 19;
    elseif s=="ss"then
      return 20;
    elseif s=="ng"then
      return 21;
    elseif s=="j"then
      return 22;
    elseif s=="ch"then
      return 23;
    elseif s=="k"then
      return 24;
    elseif s=="t"then
      return 25;
    elseif s=="p"then
      return 26;
    elseif s=="h"then
      return 27;
    end
  end,
  v_c=function(s)
    s=string.lower(s);
    if s=="a"then
      return 0;
    elseif s=="ae"then
      return 1;
    elseif s=="ya"then
      return 2;
    elseif s=="yae"then
      return 3;
    elseif s=="eo"then
      return 4;
    elseif s=="e"then
      return 5;
    elseif s=="yeo"then
      return 6;
    elseif s=="ye"then
      return 7;
    elseif s=="o"then
      return 8;
    elseif s=="wa"then
      return 9;
    elseif s=="wae"then
      return 10;
    elseif s=="oe"then
      return 11;
    elseif s=="yo"then
      return 12;
    elseif s=="u"then
      return 13;
    elseif s=="weo"then
      return 14;
    elseif s=="we"then
      return 15;
    elseif s=="wi"then
      return 16;
    elseif s=="yu"then
      return 17;
    elseif s=="eu"then
      return 18;
    elseif s=="ui"then
      return 19;
    elseif s=="i"then
      return 20;
    end
  end,
  start_c=function(s)
    s=string.lower(s);
    if s=="g"then
      return 0;
    elseif s=="kk"then
      return 1;
    elseif s=="n"then
      return 2;
    elseif s=="d"then
      return 3;
    elseif s=="tt"then
      return 4;
    elseif s=="r"then
      return 5;
    elseif s=="m"then
      return 6;
    elseif s=="b"then
      return 7;
    elseif s=="pp"then
      return 8;
    elseif s=="s"then
      return 9;
    elseif s=="ss"then
      return 10;
    elseif s==""then
      return 11;
    elseif s=="j"then
      return 12;
    elseif s=="jj"then
      return 13;
    elseif s=="ch"then
      return 14;
    elseif s=="k"then
      return 15;
    elseif s=="t"then
      return 16;
    elseif s=="p"then
      return 17;
    elseif s=="h"then
      return 18;
    end
  end
};

function koreanize(s)

  function new_char(hset)
    local rawcode=KOREAN.end_c(hset[3])
    +28*KOREAN.v_c(hset[2])
    +588*KOREAN.start_c(hset[1]);
    
    return uunicode(rawcode+0xAC00);
  end
  local fs="";
  local nocell=1;
  local toadd={"","",""};
  local to_modify=true;
  local to_force_add=0;
  for i=1,string.len(s),1 do
    if string.sub(s,i,i)=="["then
      to_modify=false;
      fs=fs..new_char(toadd);
      toadd={"","",""};
      nocell=1;
    end

    if (not to_modify) and (to_force_add==0) and (string.sub(s,i,i)=="\\")then
      to_force_add=1;
    elseif to_force_add==1 then
      fs=fs..string.sub(s,i,i);
      to_force_add=2;
    end

    if to_modify then
      if KOREAN.is_vowel(string.sub(s,i,i))then
        if nocell==1 then
          nocell=2;
        elseif nocell==3 then
          fs=fs..new_char(toadd);
          toadd={"","",""};
          nocell=2;
        end
      else
        if toadd[2]==""then
          nocell=1;
        else
          nocell=3;
        end
      end
      
      if nocell==3 then
        if not KOREAN.is_cons(toadd[3]..string.sub(s,i,i))then
          fs=fs..new_char(toadd);
          toadd={"","",""};
          nocell=1;
        end
      end
      if string.sub(s,i,i)~="'"then
        toadd[nocell]=toadd[nocell]..string.sub(s,i,i);
      end
    elseif not to_modify then
      if to_force_add==0 then
        if string.sub(s,i,i)=="]" then
          to_modify=true;
        elseif string.sub(s,i,i)~="[" then
          fs=fs..string.sub(s,i,i);
        end
      end
    end

    if to_force_add==2 then
      to_force_add=0;
    end
  end
  
  if toadd[2]~=""then
    fs=fs..new_char(toadd);
  end
  
  return fs;
end