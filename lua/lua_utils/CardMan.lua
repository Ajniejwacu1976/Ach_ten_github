CardMan={
  build=function(v,s,h)
    if v==nil or s==nil then
      print("Warning! No value or suit given!");
    end
    if h==nil then
      h=true;
    end
    
    if v>15 then
      print("Invalid value!");
    end
    
    if s~=CardMan.S_S and s~=CardMan.S_H and
    s~=CardMan.S_C and s~=CardMan.S_D then
      print("Invalid suit!");
    end
    
    local a={cd=v|s};
    if h then
      a.cd=a.cd|CardMan.GET_HIDDEN;
    end
    
    function a:get_value()
      return self.cd&CardMan.GET_VALUE;
    end
    
    function a:get_suit()
      return self.cd&CardMan.GET_SUIT;
    end
    
    function a:is_hidden()
      return (self.cd&CardMan.GET_HIDDEN)==CardMan.GET_HIDDEN;
    end
    
    function a:hide()
      self.cd=self.cd|CardMan.GET_HIDDEN;
    end
    
    function a:reveal()
      self.cd=self.cd&(~CardMan.GET_HIDDEN);
    end
    
    function a:disp()
      if self:is_hidden() then
        io.write("==");return;
      end
      
      local val=self.cd&CardMan.GET_VALUE;
      
      if val==0 then
        io.write("..");return;
      elseif val==1 then
        io.write("A");
      elseif val==2 then
        io.write("2");
      elseif val==3 then
        io.write("3");
      elseif val==4 then
        io.write("4");
      elseif val==5 then
        io.write("5");
      elseif val==6 then
        io.write("6");
      elseif val==7 then
        io.write("7");
      elseif val==8 then
        io.write("8");
      elseif val==9 then
        io.write("9");
      elseif val==10 then
        io.write("%");
      elseif val==11 then
        io.write("J");
      elseif val==12 then
        io.write("Q");
      elseif val==13 then
        io.write("K");
      elseif val==14 then
        io.write("[]");return;
      elseif val==15 then
        io.write("**");return;
      end
      
      local suit=self.cd&CardMan.GET_SUIT;
      
      if suit==CardMan.S_S then
        io.write("S");
      elseif suit==CardMan.S_H then
        io.write("H");
      elseif suit==CardMan.S_C then
        io.write("C");
      elseif suit==CardMan.S_D then
        io.write("D");
      end
    end
    
    return a;
  end,
  
  equal=function(a,b)
    return (a.cd&63)==(b.cd&63);
  end,
  
  get_deck=function(hidden)
    if hidden==nil then
      hidden=true;
    end
    local final={};
    local suits={CardMan.S_S,CardMan.S_H,CardMan.S_C,CardMan.S_D};
    for i=1,4,1 do
      for j=1,13,1 do
        table.insert(final,CardMan.build(j,suits[i],hidden));
      end
    end
    return final;
  end,
  
  GET_VALUE=15,
  V_NO=0,
  V_A=1,
  V_2=2,
  V_3=3,
  V_4=4,
  V_5=5,
  V_6=6,
  V_7=7,
  V_8=8,
  V_9=9,
  V_10=10,
  V_J=11,
  V_Q=12,
  V_K=13,
  V_HOLDER=14,
  V_JOKER=15,
  
  GET_SUIT=48,
  S_S=0,
  S_H=16,
  S_C=32,
  S_D=48,
  
  GET_HIDDEN=64
};