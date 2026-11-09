
function print_tbl(s) 
  if type(s) ~= "table" then
    print("Not table");
    return;
  end  
  print("printing table...") 
  for k,v in pairs(s) do
    print("k,v => ",k,v)
    print("type(k,v) = ("..type(k) .. ", " ..type(v) ..")")

  --  if type(v) == "function" then
  --     v();
  --  end
  end
end 

function print_tbl2(s) 
  if type(s) ~= "table" then
    print("Not table");
    return;
  end  
  print("printing table...") 
  for k,v in ipairs(s) do
    print("k,v => ",k,v)
    print("type(k,v) = ("..type(k) .. ", " ..type(v) ..")")

  --  if type(v) == "function" then
  --     v();
  --  end
  end
end 