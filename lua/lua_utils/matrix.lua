function Matrix(pm)
  if type(pm)~="table"then
    print("Invalid data type: table expected, got "..type(pm));
  end
  local a={m={}};
  
  local i=1;
  while pm[i]~=nil do
    if type(pm[i])~="table"then
      print("Invalid data type: table expected, got "..type(pm[i]));
    end
    table.insert(a.m,{});
    local j=1;
    while pm[i][j]~=nil do
      if type(pm[i][j])~="number"then
        print("Invalid data type: number expected, got "..type(pm[j]));
      end
      table.insert(a.m[i],pm[i][j]);
      j=j+1;
    end
    i=i+1;
  end
  
  function a:no_cols()
    local i=1;
    while self.m[1][i]~=nil do
      i=i+1;
    end
    return i-1;
  end
  
  function a:no_rows()
    local i=1;
    while self.m[i]~=nil do
      i=i+1;
    end
    return i-1;
  end
  
  function a:rem_col(w)
    local i=1;
    while self.m[i]~=nil do
      table.remove(self.m[i],w);
      i=i+1;
    end
  end
  
  function a:rem_row(w)
    table.remove(self.m,w);
  end
  
  function a:equal(b)
    if self:no_rows()~=b:no_rows()or
    self:no_cols()~=b:no_cols()then
      return false;
    end
    
    for i=1,self:no_rows(),1 do
      for j=1,self:no_cols(),1 do
        if self.m[i][j]~=b.m[i][j]then
          return false;
        end
      end
    end
  
    return true;
  end
  
  function a:add(b)
    if self:no_rows()~=b:no_rows()or
    self:no_cols()~=b:no_cols()then
      print("Addition impossible: dimensions of these matrices aren't equal.")
      return nil;
    end
    
    local final=Matrix(self.m);
    
    for i=1,self:no_rows(),1 do
      for j=1,self:no_cols(),1 do
        final.m[i][j]=final.m[i][j]+b.m[i][j];
      end
    end
    
    return final;
  end
  
  function a:mult_bt_sc(s)
    local final=Matrix(self.m);
    
    for i=1,self:no_rows(),1 do
      for j=1,self:no_cols(),1 do
        final.m[i][j]=final.m[i][j]*s;
      end
    end
    
    return final;
  end
  
  function a:mult_bt_m(b)
    if self:no_cols()~=b:no_rows()then
      print("Multiplication impossible: dimensions of these matrices aren't equal.")
      return nil;
    end
    local final=Matrix({});
    
    for i=1,self:no_rows(),1 do
      table.insert(final.m,{});
      for j=1,b:no_cols(),1 do
        table.insert(final.m[i],0);
      end
    end
    
    for i=1,self:no_rows(),1 do
      for j=1,b:no_cols(),1 do
        
        for k=1,self:no_cols(),1 do
          final.m[i][j]=final.m[i][j]
          +self.m[i][k]*b.m[k][j];
        end
        
      end
    end
    
    return final;
  end
  
  function a:transpose()
    local final={};
    
    for i=1,self:no_cols(),1 do
      table.insert(final,{});
      for j=1,self:no_rows(),1 do
        table.insert(final[i],self.m[j][i]);
      end
    end
    
    return Matrix(final);
  end
  
  function a:det()
    if self:no_rows()~=self:no_cols() then
      print("This is not a square matrix.");
    end
    
    if self:no_cols()==1 then
      return self.m[1][1];
    end
    
    local sum=0;
    local mpl=1;
    for i=1,self:no_rows(),1 do
      local newm=Matrix(self.m);
      newm:rem_row(1);
      newm:rem_col(i);
      sum=sum+mpl*self.m[1][i]*newm:det();
      mpl=-mpl;
    end
    return sum;
  end
  
  function a:disp()
    for i=1,#self.m,1 do
      local j=1;
      for j=1,#self.m[i],1 do
        io.write(self.m[i][j].." ");
      end
      print();
    end
  end
  return a;
end
