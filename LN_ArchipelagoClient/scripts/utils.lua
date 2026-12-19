Utils = {}

SCRIPT_PATH = debug.getinfo(1, "S").source:sub(2)
SCRIPT_DIR = SCRIPT_PATH:match("(.*/)")

function Utils.GetFilePath(file_name)
    local file_path = SCRIPT_DIR .. "data/" .. file_name
    print("File path is : ", file_path)
    return file_path
end

function Utils.OpenFile(file_name, open_mode)
    local file, err = io.open(file_name, open_mode)
    if file then
        return file
    else
        print("Could not open file : ", file_name)
        print("Error : ", err)
    end
end

return Utils