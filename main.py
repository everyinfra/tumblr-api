"""Tumblr API 示例（Tumblr API in Python）。

  python main.py tag photography --out tag.csv      # 标签帖子 / tag posts
  python main.py blog "<博客短名>"                  # 博客资料 / blog profile
  python main.py posts "<博客短名>" --out posts.csv # 博客帖子 / blog posts
"""
import argparse

from everyinfra import fetch, report


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = p.add_subparsers(dest="cmd", required=True)
    t = sub.add_parser("tag", help="标签下的帖子 / posts under a tag")
    t.add_argument("tag")
    b = sub.add_parser("blog", help="博客资料 / blog profile")
    b.add_argument("username")
    po = sub.add_parser("posts", help="博客的帖子 / a blog's posts")
    po.add_argument("username")
    for x in (t, b, po):
        x.add_argument("--out", help="存成 .csv 或 .json / write .csv or .json")
    a = p.parse_args()

    if a.cmd == "tag":
        rows, charged = fetch("tag", {"tag": a.tag})
    elif a.cmd == "blog":
        rows, charged = fetch("profile", {"username": a.username})
    else:
        rows, charged = fetch("user_posts", {"username": a.username})
    report(rows, charged, a.out)


if __name__ == "__main__":
    main()
