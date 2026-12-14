#!/usr/bin/env python3
import yaml
import os
def highlight(str):
    return "\033[34m" + str + "\033[0m"
data={}
if(not os.path.exists("backup")):
    os.makedirs("backup")
else:
    print(highlight("Backuping the backup folder..."))
    if(os.path.exists("backup.old")):
        os.system("rm -rf backup.old")
    os.system("cp -rpau backup backup.old")
with open('config.yaml', 'r', encoding='utf-8') as file:
    data = yaml.load(file, Loader=yaml.FullLoader)
print(highlight("Executing some pre_scripts..."))
for value in data["pre_script"]:
    print(value)
    os.system(value)
print(highlight("Backuping groups..."))
for key,value in data["backup"].items():
    if key[0] == "-":
        continue
    temp_key=key
    if "\\" in key:
        key=key.replace("\\", "")
    print(key)
    if(os.path.exists(f"backup/{key}")):
        os.system(f"rm -rf backup/{temp_key}")
    os.makedirs(f"backup/{key}")
    if(type(value) == list):
        for one in value:
            os.system(f"cp -rpau {one} backup/{temp_key}")
    else:
        os.system(f"cp -rpau {value} backup/{temp_key}")
print(highlight("Executing some post_scripts..."))
for value in data["post_script"]:
    print(value)
    os.system(value)
