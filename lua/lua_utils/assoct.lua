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