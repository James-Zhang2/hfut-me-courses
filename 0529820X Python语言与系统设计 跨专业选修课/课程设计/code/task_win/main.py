import json
import os
from time import sleep
from requests import get
from datetime import datetime

'''
本地版本，直接 print 到 命令行
'''
def get_hitokoto() -> None:
    try:
        url = "https://v1.hitokoto.cn/?c=a"
        res = get(url, timeout=3).json()
        print(f"\n{res['hitokoto']}  ———— {res['from']}\n")
    except Exception as e:
        print(f"一言获取失败: {e}")


def get_path() -> str:
    folder = r"B:\docker\qinglong\data\scripts\task"  # WebDAV 挂载的 青龙面板 docker 内 脚本文件夹 绝对路径
    if not os.path.exists(folder):
        try:
            os.makedirs(folder)
        except Exception as e:
            print(e)
    return os.path.join(folder, "tasks.json")


class TaskManager:
    def __init__(self) -> None:
        self.file_path = get_path()
        self.task = self.load_task()

    def load_task(self) -> list:
        if not os.path.exists(self.file_path):
            return []
        try:
            with open(self.file_path, 'r', encoding='utf-8') as f:
                return json.load(f)
        except Exception as e:
            print(f"❌ ERROR: {e}")
            return []

    def save_task(self) -> None:
        with open(self.file_path, 'w', encoding='utf-8') as f:
            json.dump(self.task, f, ensure_ascii=False, indent=4)

    def add_task(self) -> None:
        print("\n新增任务\n")
        content = input("任务内容: ")
        time_str = input("截止日期 (%Y/%m/%d %H:%M:%S，回车默认今天 23:59:59): ")

        if not time_str:
            time_str = datetime.now().replace(hour=23, minute=59, second=59).strftime('%Y/%m/%d %H:%M:%S')

        new_id = 1 if not self.task else max(t['id'] for t in self.task) + 1

        task = {
            'id': new_id,
            'content': content,
            'due_time': time_str,
            'is_done': False,
            'create_time': datetime.now().strftime('%Y/%m/%d %H:%M:%S')
        }
        self.task.append(task)
        self.save_task()
        print("✅ 任务已添加！")

    def list_task(self, show_all=True) -> int:  # show_all: 是否显示已完成的任务
        print(f"\nID\t\t状态\t\t截止日期\t\t\t\t\t\t内容\n")
        sorted_task = sorted(self.task, key=lambda x: (x['is_done'], x['due_time']))

        count = 0
        for t in sorted_task:
            if not show_all and t['is_done']:
                continue

            status_icon = "✅" if t['is_done'] else "⬜"
            print(f"{t['id']}\t\t{status_icon}\t\t{t['due_time']}\t\t\t{t['content']}\n")
            count += 1

        if count:
            print(f"查找到 {count} 条任务\n")
        else:
            print("无符合条件的任务\n")

        return count

    def comp_task(self) -> None:
        if not self.list_task(show_all=False):  # 只有未完成的才会需要标记
            return
        try:
            t_id = int(input("输入要标记完成的任务ID: "))
            for t in self.task:
                if t['id'] == t_id:
                    t['is_done'] = True
                    self.save_task()
                    print("✅ 已标记为完成")
                    return
            print("❌ 未找到该ID")
        except Exception as e:
            print(f"❌ ERROR: {e}")

    def del_task(self) -> None:
        self.list_task()
        try:
            t_id = int(input("输入要删除的任务ID: \n"))
            initial_len = len(self.task)
            self.task = [t for t in self.task if t['id'] != t_id]
            if len(self.task) < initial_len:
                self.save_task()
                print("🗑️ 任务已删除")
            else:
                print("❌ 未找到该ID")
        except Exception as e:
            print(f"❌ ERROR: {e}")

    def win_run(self) -> None:
        print("\n任务管理系统\n")
        print("1. 查询任务")
        print("2. 新增任务")
        print("3. 完成任务")
        print("4. 删除任务")
        print("5. 退出")

        choice = input("\n请选择: \n")

        if choice == '1':
            self.list_task()
        elif choice == '2':
            self.add_task()
        elif choice == '3':
            self.comp_task()
        elif choice == '4':
            self.del_task()
        elif choice == '5':
            exit()
        else:
            print("❌ 输入不合法")


if __name__ == "__main__":
    get_hitokoto()
    sleep(5)
    manager = TaskManager()
    while True:
        manager.win_run()
        sleep(5)