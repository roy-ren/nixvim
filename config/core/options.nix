{
  # 行号
  opts.number = true;
  opts.relativenumber = true;
  opts.termguicolors = true;

  # 缩进
  opts.tabstop = 2;
  opts.shiftwidth = 2;
  opts.expandtab = true;
  opts.softtabstop = 2;

  # 窗口边框（如果 nightly 版本支持）
  opts.winborder = "single";

  # 更新时间
  opts.updatetime = 250;

  # 搜索大小写
  opts.ignorecase = true;
  opts.smartcase = true;

  # 光标行
  opts.cursorline = true;
  opts.cursorlineopt = "both";

  # 滚动偏移
  opts.scrolloff = 10;

  # 显示空白字符
  opts.list = true;
  # opts.listchars = { tab = "» ", trail = "·", nbsp = "␣" } # 添加

  # 确认保存
  opts.confirm = true;

  # 隐藏波浪号
  opts.fillchars = "eob: ,fold:─,vert:│";

  # 鼠标支持;
  # opts.mouse = "a";

  # 禁用模式显示
  opts.showmode = false;

  # 代码折叠
  # opts.foldmethod = "manual";
  # opts.foldlevel = 99;

  # 断行缩进
  opts.breakindent = true;

  # 持久化撤销历史
  opts.undofile = true;

  # 标志列
  opts.signcolumn = "yes";

  # 映射等待时间
  opts.timeoutlen = 300;

  # 窗口分割行为
  opts.splitright = true;
  opts.splitbelow = true;

  # 实时替换预览
  opts.inccommand = "split";
}
