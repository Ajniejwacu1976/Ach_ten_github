function BinTree()
  local a={f=nil};
  
  function a:add(v)
    function superadd(n,v)
      if n==nil then
        return {i=v,l=nil,r=nil};
      else
        if v<n.i then
          n.l=superadd(n.l,v);
        else
          n.r=superadd(n.r,v);
        end
        
        return n;
      end
    end
    
    self.f=superadd(self.f,v);
  end
  
  function a:fetch()
    function extract(n)
      if n.l==nil then
        return n.r,n.i;
      else
        n.l,v=extract(n.l);
        return n,v;
      end
    end
    
    self.f,v=extract(self.f);
    return v;
  end
  
  function a:is_empty()
    return self.f==nil;
  end
  
  function a:show()
    function disp(n,ind)
      if n==nil then
        print("<Empty binary tree!>");
        return;
      end
      
      if n.l~=nil then
        disp(n.l,ind+1);
      end
      
      for i=1,ind,1 do
        io.write(" ");
      end
      print(n.i);
      
      if n.r~=nil then
        disp(n.r,ind+1);
      end
    end
    disp(self.f,0);
  end
  
  return a;
end