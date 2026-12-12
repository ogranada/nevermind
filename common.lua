
function scandir(directory)
    local i, t, popen = 0, {}, io.popen
    local is_windows = package.config:sub(1, 1) == '\\'
    
    -- Choose the OS-specific command to list bare file/folder names
    local cmd = is_windows 
        and ('dir "' .. directory .. '" /b') 
        or ('ls -a "' .. directory .. '"')
        
    local pfile = popen(cmd)
    if not pfile then return t end
    
    for filename in pfile:lines() do
        -- Filter out '.' and '..' on Unix systems
        if filename ~= "." and filename ~= ".." then
            i = i + 1
            t[i] = filename
        end
    end
    
    pfile:close()
    return t
end

function array_contains_item(list, target)
    for _, value in ipairs(list) do
        if value == target then
            return true
        end
    end
    return false
end

function get_script_dir()
    local str = debug.getinfo(2, "S").source:sub(2)
    return str:match("(.*[/\\])") or "./"
end

function printTable(t, indent)
  indent = indent or ""
  for k, v in pairs(t) do
    if type(v) == "table" then
      print(indent .. tostring(k) .. ": {")
      printTable(v, indent .. "  ")
      print(indent .. ": {")
    else
      print(indent .. tostring(k) .. ": " .. tostring(v))
    end
  end
end

function mergeTables(...)
  local all = {}
  local argsTable = {...}
  local cntr = 1
  for idx, tbl in ipairs(argsTable) do
    for k, v in pairs(tbl) do
      all[cntr] = v
      cntr = cntr + 1
    end
  end
  return all
end

function get_table_keys()
  local keyset={}
  local n=0
  for k,v in pairs(t) do
    n=n+1
    keyset[n]=k
  end
end

function map(mode, lhs, rhs, desc, opts)
  opts = opts or {}
  opts.desc = desc
  vim.keymap.set(mode, lhs, rhs, opts)
end

-- Llama a un picker de Telescope. `opts` puede ser una tabla o una función
-- que devuelve la tabla (necesario cuando depende del archivo actual).
function tb(name, opts)
  return function()
    local o = type(opts) == "function" and opts() or opts or {}
    require("telescope.builtin")[name](o)
  end
end

function current_dir()
  return vim.fn.expand("%:p:h")
end

return {
  printTable = printTable,
  get_table_keys = get_table_keys,
  mergeTables = mergeTables,
  kmap = kmap,
  tb = tb,
  current_dir = current_dir
}

