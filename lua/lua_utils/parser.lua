AssocT={
  KV=function(k,v)
    return {key=k,val=v};
  end,
  
  build=function()
    local a={sov={}};
    
    function a:add(k,v)
      local i=1;
      while self.sov[i]~=nil do
        if self.sov[i].key==k then
          return;
        end
        i=i+1;
      end
      
      table.insert(self.sov,AssocT.KV(k,v));
    end
    
    function a:set(k,v)
      local i=1;
      while self.sov[i]~=nil do
        if self.sov[i].key==k then
          self.sov[i].val=v;return;
        end
        i=i+1;
      end
      
      table.insert(self.sov,AssocT.KV(k,v));
    end
    
    function a:get(k)
      local i=1;
      while self.sov[i]~=nil do
        if self.sov[i].key==k then
          return self.sov[i].val;
        end
        i=i+1;
      end
    end
    
    function a:remove(k)
      local i=1;
      while self.sov[i]~=nil do
        if self.sov[i].key==k then
          table.remove(self.sov,i);return;
        end
        i=i+1;
      end
    end
    
    return a;
  end,
  
  isat=function(a)
    return a.sov~=nil;
  end
};

function char_type(c)
    local b=string.byte(c,1);

    if b==nil then
        return false;
    end

    if b>=65 and b<=90 then
        return "u";
    elseif b>=97 and b<=122 then
        return "l";
    elseif b>=48 and b<=57 then
        return "n";
    elseif b==10 or b==9 or b==8 or b==32 then
        return "w";
    elseif b>=33 and b<=127 then
        return "s";
    elseif b<=31 then
        return "p";
    end
    return "o";
end

function parse(a)
    while char_type(a.pt)=="w"do
        a.pt=string.sub(a.pt,2);
    end

    if char_type(a.pt)=="n"then
        local final="";
        while char_type(a.pt)=="n" or string.sub(a.pt,1,1)=="."do
            final=final..string.sub(a.pt,1,1);
            a.pt=string.sub(a.pt,2);
        end
        return tonumber(final);
    elseif string.sub(a.pt,1,1)=="t"then
      if string.sub(a.pt,1,4)=="true"then
        a.pt=string.sub(a.pt,5);
        return true;
      end
    elseif string.sub(a.pt,1,1)=="f"then
      if string.sub(a.pt,1,5)=="false"then
        a.pt=string.sub(a.pt,6);
        return false;
      end
    elseif string.sub(a.pt,1,1)=="n"then
      if string.sub(a.pt,1,4)=="null"then
        a.pt=string.sub(a.pt,5);
        return nil;
      end
    elseif string.sub(a.pt,1,1)=="\""then
        local final="";
        a.pt=string.sub(a.pt,2);
        while string.sub(a.pt,1,1)~="\""do
            if string.sub(a.pt,1,1)=="\\"then
                a.pt=string.sub(a.pt,2);
            end
            final=final..string.sub(a.pt,1,1);
            a.pt=string.sub(a.pt,2);
        end
        a.pt=string.sub(a.pt,2);
        return final;
    elseif string.sub(a.pt,1,1)=="["then
        local final={};
        a.pt=string.sub(a.pt,2);
        while string.sub(a.pt,1,1)~="]"do
          table.insert(final,parse(a));
          while string.sub(a.pt,1,1)~="," and string.sub(a.pt,1,1)~="]"do
            a.pt=string.sub(a.pt,2);
          end
          
          if string.sub(a.pt,1,1)==","then
            a.pt=string.sub(a.pt,2);
          end
        end
        
        a.pt=string.sub(a.pt,2);
        return final;
    elseif string.sub(a.pt,1,1)=="{"then
      local final=AssocT.build();
      a.pt=string.sub(a.pt,2);
       while string.sub(a.pt,1,1)~="}"do
         local key=parse(a);
         while string.sub(a.pt,1,1)~=":"do
            a.pt=string.sub(a.pt,2);
         end
        a.pt=string.sub(a.pt,2);
        
        local value=parse(a);
        final:add(key,value);
        
        while string.sub(a.pt,1,1)~="," and string.sub(a.pt,1,1)~="}"do
            a.pt=string.sub(a.pt,2);
        end
        
        if string.sub(a.pt,1,1)==","then
            a.pt=string.sub(a.pt,2);
          end
       end
      return final;
    end
end


function display(a,f)
  if f==nil then
    f=io.write;
  end
    if type(a)=="table"then
      if AssocT.isat(a)then
        f("{\n");
        for i=1,#a.sov,1 do
            display(a.sov[i].key,f);f(":");
            display(a.sov[i].val,f);
            if a.sov[i+1]~=nil then
              f(",\n");
            end
        end
        f("\n}");
      else
        f("[");
        for i=1,#a,1 do
            display(a[i],f);
            if a[i+1]~=nil then
              f(",");
            end
        end
        f("]");
      end
    elseif type(a)=="boolean"then
        if a then
          f("true");
        else
          f("false");
        end
    elseif type(a)=="string"then
      f('"'..a..'"');
    elseif type(a)=="nil"then
      f('null');
    else
        f(a);
    end
end