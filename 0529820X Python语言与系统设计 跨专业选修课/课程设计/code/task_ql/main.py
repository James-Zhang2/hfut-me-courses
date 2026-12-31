import json
import os
from requests import get
from datetime import datetime


'''
青龙面板版本，返回 str 以备推送
'''
def get_hitokoto() -> str:
    try:
        url = "https://v1.hitokoto.cn/?c=a"
        res = get(url, timeout=3).json()
        return f"{res['hitokoto']}  ———— {res['from']}\n\n"
    except Exception as e:
        print(f"一言获取失败: {e}")
        return ""


def get_path() -> str:
    folder = os.path.dirname(os.path.abspath(__file__))  # 相对路径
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

    def ql_run(self) -> None:
        pending_task = [t for t in self.task if not t["is_done"]]  # 正在处理的任务
        if not pending_task:
            print("没有待办任务，跳过推送。")
            return
        ima = datetime.now().strftime('%Y/%m/%d %H:%M:%S')  # 现在时间
        """
        调用青龙面板的 API 进行推送，在 content 中直接合并 每日一言 和 任务 内容
        """
        QLAPI.systemNotify({"title": "每日任务提醒😋", "content": get_hitokoto() + '\n\n'.join([f"{'PENDING🥺' if ima < t['due_time'] else 'END😋'} | {t['content']} | {t['due_time']}" for t in pending_task])})
        print("推送成功！")

if __name__ == "__main__":
    manager = TaskManager()
    manager.ql_run()