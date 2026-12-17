function copy(a)
    if type(a)=="table"then
        local t={};

        for i in next,a do
            t[i]=copy(a[i]);
        end

        return t;
    else
        return a;
    end
end

function bitxor(a,b)
    return (((~a)&b)|(a&(~b)));
end

function split(str,sep,empty)
    if empty==nil then
        empty=false;
    end

    local res={};
    while string.find(str,sep)~=nil do
        local start,finish=string.find(str,sep);
        local toadd=string.sub(str,1,start-1);
        if (string.len(toadd)==0)==(empty) then
            table.insert(res,toadd);
        end
        str=string.sub(str,start+1);
    end

    if (string.len(str)==0)==(empty)then
        table.insert(res,str);
    end
    return res;
end