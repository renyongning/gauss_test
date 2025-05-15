# coding=utf-8
import pandas as pd 
import csv
import json
# graph = ["datagen-8_2-zf", "datagen-8_0-fb", "graph500-23", "datagen-8_3-zf", "datagen-8_1-fb", "graph500-24", "datagen-8_4-fb", ]
# graphM = ["datagen-8_3-zf", "datagen-8_1-fb", "graph500-24", "datagen-8_4-fb", ]
graph = ["datagen-7_5-fb","kgs"]
#graph = ["test"]
file = [".e", ".v"]
output = ["e", "v"]
logfile = "/home/humx/datalog.log"
for g in graph:
    inpath = "/home/humx/data/" + g
    with open(inpath + ".properties", 'r') as infile:
        for line in infile:
            if "directed" in line:
                print(line)

#vertex
for g in graph:
    inpath = "/home/humx/data/" + g
    outpath = "/home/humx/data/v_" + g
    with open(logfile, "a") as f:
        f.write(g + "\n")
    with open(inpath+file[-1], 'r') as infile, open(outpath + ".csv", 'w', newline='') as csvfile:
        writer = csv.writer(csvfile)
        writer.writerow(['id', 'properties'])
        # 遍历每一行
        for line in infile:
            # 拆分为两列（假设以空格分隔）
            columns = line.strip().split()
            columns.append("null")
            # print(columns)?
            writer.writerow(columns)
            
            

# edge
for g in graph:
    inpath = "/home/humx/data/" + g
    outpath = "/home/humx/data/e_" + g
    with open(logfile, "a") as f:
        f.write(inpath + "\n")
    flag = True
    with open(inpath + ".properties", 'r') as infile:
        for line in infile:
            if ("directed" in line) and ("false" in line):
                flag = False
                break
    batch_size = 1000000  # 每次处理的行数

    # 写入CSV文件头
    with open(outpath + "_new.csv", 'w', newline='') as csvfile:
        writer = csv.writer(csvfile)
        writer.writerow(['startid', 'startlabelid', 'endid', 'endlabelid', 'properties'])

    # 分批读取和写入
    with open(inpath+file[-2], 'r') as infile:
        batch = []
        for line_number, line in enumerate(infile, start=1):
            # 拆分为三列（假设以空格分隔）
            if g == "com-friendster" and line_number < 282000000:
                continue
            columns = line.strip().split()
            
            
            # 创建properties字典并转换为jsonb格式的字符串
            properties = {"weight": columns[-1]}
            properties_jsonb = "{{\"weight\":\"{0}\"}}".format(columns[-1])
            if len(columns) == 3:
                properties = {"weight": columns[-1]}
            else:
                properties = {"weight": "1"}

            # 使用 json.dumps() 来正确格式化 JSON 字符串
            properties_jsonb = json.dumps(properties)

            # print(properties_jsonb)
            

            # 创建正向边
            tmp = [columns[0],1, columns[1], 1, properties_jsonb]
            batch.append(tmp)

            if flag == False:
                # 创建反向边
                temp = [columns[1], 1, columns[0], 1, properties_jsonb]
            batch.append(temp)
            
            # 达到批次大小时写入CSV并清空批次
            if line_number % batch_size == 0:
                with open(logfile, "a") as f:
                    f.write(g + ' ' + str(line_number) + "\n")
                    f.write(properties_jsonb + "\n")
                with open(outpath + "_new.csv", 'a', newline='') as csvfile:
                    writer = csv.writer(csvfile)
                    writer.writerows(batch)
                batch = []
                # break

        # 写入剩余的行
        if batch:
            with open(outpath + "_new.csv", 'a', newline='') as csvfile:
                writer = csv.writer(csvfile)
                writer.writerows(batch)

with open(logfile, "a") as f:
    f.write("end\n")
