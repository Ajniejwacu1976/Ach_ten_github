function Set(s,cf,xtf)
  if s==nil then
    s={};
  else
    
  end
  if cf==nil then
    cf=function(a,b)return a==b;end;
  end
  if xtf==nil then
    xtf=function(a)return a;end;
  end
  
  local tc={};
  
  local i=1;
  while s[i]~=nil do
    table.insert(tc,xtf(s[i]));
    i=i+1;
  end
  
  local a={
    set=tc,
    tcf=cf,
    txtf=xtf};
  
  function a:rem_dup()
    local i=1;
    while self.set[i]~=nil do
      local j=i+1;
      while self.set[j]~=nil do
        if self.tcf(self.set[i],self.set[j]) then
          table.remove(self.set,j);
        else
          j=j+1;
        end
      end
      i=i+1;
    end
  end

  a:rem_dup();
  
  function a:add(e)
    for i=1,#self.set,1 do
      if self.tcf(self.set[i],e) then
        return;
      end
    end
    
    table.insert(self.set,e);
  end
  
  function a:contains(e)
    for i=1,#self.set,1 do
      if self.tcf(self.set[i],e)then
        return true;
      end
    end
    return false;
  end
  
  function a:remove(e)
    local i=1;
    while self.set[i]~=nil do
      if self.tcf(self.set[i],e) then
        table.remove(self.set,i);
      else
        i=i+1;
      end
    end
  end
  
  function a:intersect(s)
    local res=Set(self.set,self.tcf,self.txtf);
    
    for i=1,#s.set,1 do
      res:add(s.set[i]);
    end
    
    return res;
  end
  
  function a:diff(s)
    local res=Set(self.set,self.tcf,self.txtf);
    
    for i=1,#s.set,1 do
      res:remove(s.set[i]);
    end
    
    return res;
  end
  
  function a:union(s)
    local res=Set({},self.tcf,self.txtf);
    
    for i=1,#self.set,1 do
      local j=1;
      for j=1,#s.set,1 do
          if self.tcf(self.set[i],s.set[j]) then
            res:add(self.set[i]);
          end
      end
    end
    
    return res;
  end
  
  function a:exclude(s)
    local outer=Set(self.set,self.tcf,self.txtf);
    local inner=Set(self.set,self.tcf,self.txtf);

    outer=outer:intersect(Set(s.set));
    inner=inner:union(Set(s.set));
    
    return outer:diff(inner);
  end
  
  function a:is_subset(s)
    for i=1,#s.set,1 do
      if not self:contains(s.set[i])then
        return false;
      end
    end
    return true;
  end
  
  function a:equal(s)
    return self:is_subset(s)and s:is_subset(self); 
  end
  
  function a:all_subsets(sets)
    if sets==nil then
      sets=true;
    end
    
    function next_c(t)
      for i=1,#t,1 do
        if t[i]then
          t[i]=false;
        else
          t[i]=true;return true;
        end

      end
      return false;
    end
    
    local combs={};
    
    for i=1,#self.set,1 do
      table.insert(combs,false);
    end
    
    local final={};
    
    repeat
      i=1;
      local toadd;
      
      if sets then
        toadd=Set({},self.tcf,self.txtf);
      else
        toadd={};
      end
      
      for i=1,#combs,1 do
        if combs[i]then
          if sets then
            toadd:add(self.set[i]);
          else
            table.insert(toadd,self.set[i]);
          end
        end
      end
      
      table.insert(final,toadd);
    until not next_c(combs);
    return final;
  end
  
  function a:get_all()
    local res={};
    
    for i=1,#self.set,1 do
      table.insert(res,self.txtf(self.set[i]));
    end
    
    return res;
  end
  
  function a:disp()
    for i=1,#self.set,1 do
      io.write(self.set[i].." ");
    end
  end
  
  function a:map(f)
    for i=1,#self.set,1 do
      local res=f(self.set[i]);
      if res~=nil then
        self.set[i]=res;
      end
    end
    
    self:rem_dup();
  end
  
  function a:count_where(f)
    local res=0;
    for i=1,#self.set,1 do
      if f(self.set[i]) then
        res=res+1;
      end
    end
    
    return res;
  end
  
  return a;
end