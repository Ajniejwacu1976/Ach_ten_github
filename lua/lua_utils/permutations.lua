function next_perm(a,b,e)
  if b==nil then
    b=1;
  end
  
  if e==nil then
    e=#a;
  end
  
  if e-b<1 then
    return false;
  end
  
  local j=e-1;
  local result=true;
  
  while a[j]>=a[j+1] do
    j=j-1;
    
    if j==b-1 then
      result=false;
      break;
    end
  end
  
  if result then
    local m=e;
  
    while not(a[j]<a[m])do
      m=m-1;
    end
  
    a[m],a[j]=a[j],a[m];
  end
  
  j=j+1;
  
  while j<e do
    
    a[e],a[j]=a[j],a[e];
    j=j+1;
    e=e-1;
  end
  
  return result;
end