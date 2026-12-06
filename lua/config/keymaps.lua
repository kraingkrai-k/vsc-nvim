-- Keymaps with environment-specific implementations (LazyVim standard)

if vim.g.vscode then
  -- ===== VS CODE =====
  -- Same keys as standalone, mapped to VS Code commands.
  -- Save stays on VS Code's own Cmd/Ctrl+S: vscode-neovim doesn't send <C-s> to Neovim by default.
  local vscode = require("vscode")
  local function map(lhs, command, desc)
    vim.keymap.set("n", lhs, function() vscode.action(command) end, { desc = desc })
  end

  -- Buffers (editors)
  map("<leader>bd", "workbench.action.closeActiveEditor", "Delete buffer")
  map("[b", "workbench.action.previousEditor", "Prev buffer")
  map("]b", "workbench.action.nextEditor", "Next buffer")

  -- Windows (editor groups)
  map("<leader>|", "workbench.action.splitEditorRight", "Split vertical")
  map("<leader>-", "workbench.action.splitEditorDown", "Split horizontal")
  map("<leader>wd", "workbench.action.closeActiveEditor", "Close window")
  map("<C-h>", "workbench.action.focusLeftGroup", "Focus left")
  map("<C-l>", "workbench.action.focusRightGroup", "Focus right")
  map("<C-j>", "workbench.action.focusBelowGroup", "Focus below")
  map("<C-k>", "workbench.action.focusAboveGroup", "Focus above")

  -- Find
  map("<leader><leader>", "workbench.action.quickOpen", "Find files")
  map("<leader>ff", "workbench.action.quickOpen", "Find files")
  map("<leader>fg", "workbench.action.findInFiles", "Live grep")
  map("<leader>fb", "workbench.action.showAllEditors", "Buffers")
  map("<leader>fr", "workbench.action.openRecent", "Recent")
  map("<leader>fp", "projectManager.listProjects", "Projects") -- Project Manager extension
  map("<leader>e", "workbench.view.explorer", "Explorer")
  map("<leader>ss", "workbench.action.gotoSymbol", "Go to symbol (file)")
  map("<leader>sS", "workbench.action.showAllSymbols", "Go to symbol (project)")

  -- Code
  map("<leader>cr", "editor.action.rename", "Rename")
  map("<leader>ca", "editor.action.quickFix", "Code action")
  map("<leader>cf", "editor.action.formatDocument", "Format")
  map("<leader>cd", "editor.action.showHover", "Line diagnostics")
  map("]d", "editor.action.marker.next", "Next diagnostic")
  map("[d", "editor.action.marker.prev", "Prev diagnostic")

  -- Git
  vim.keymap.set("n", "<leader>gg", function()
    vscode.action("workbench.view.scm")
    vscode.action("workbench.action.focusActiveEditorGroup") -- keep focus in the editor
  end, { desc = "Git (SCM)" })
  map("<leader>gd", "git.openChange", "Git diff")
  map("<leader>gb", "gitlens.toggleFileBlame", "Git blame") -- GitLens extension
  map("]h", "workbench.action.editor.nextChange", "Next hunk")
  map("[h", "workbench.action.editor.previousChange", "Prev hunk")
  map("<leader>ghs", "git.stageSelectedRanges", "Stage hunk")
  map("<leader>ghr", "git.revertSelectedRanges", "Reset hunk")
  map("<leader>ghp", "editor.action.dirtydiff.next", "Preview hunk")

  -- UI
  map("<leader>uz", "workbench.action.toggleZenMode", "Zen mode")
else
  -- ===== STANDALONE =====

  -- File operations
  vim.keymap.set({ "n", "i", "x", "s" }, "<C-s>", "<cmd>w<cr><esc>", { desc = "Save" })

  -- Buffer management
  -- Snacks.bufdelete: ลบ buffer โดยไม่ปิด window/ไม่ทำ layout เพี้ยน, ถามก่อนถ้ายังไม่ save (LazyVim standard)
  vim.keymap.set("n", "<leader>bd", function() Snacks.bufdelete() end, { desc = "Delete buffer" })
  -- [b / ]b เป็น default ของ Neovim แล้ว
  vim.keymap.set("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Prev buffer" })
  vim.keymap.set("n", "<S-l>", "<cmd>bnext<cr>", { desc = "Next buffer" })
  vim.keymap.set("n", "<leader>bo", function() Snacks.bufdelete.other() end, { desc = "Delete other buffers" })

  -- Window management (LazyVim standard)
  -- กด split ขณะอยู่ใน nvim-tree → tree ถูก clone เป็นสองอัน → ย้ายไป window โค้ดก่อนค่อย split
  local function split(cmd)
    return function()
      if vim.bo.filetype == "NvimTree" then
        vim.cmd.wincmd("p")
        if vim.bo.filetype == "NvimTree" then
          for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
            if vim.bo[vim.api.nvim_win_get_buf(win)].filetype ~= "NvimTree" then
              vim.api.nvim_set_current_win(win)
              break
            end
          end
        end
      end
      vim.cmd.wincmd(cmd)
    end
  end
  vim.keymap.set("n", "<leader>|", split("v"), { desc = "Split vertical" })
  vim.keymap.set("n", "<leader>-", split("s"), { desc = "Split horizontal" })
  vim.keymap.set("n", "<leader>wd", "<C-w>c", { desc = "Delete window" }) -- c: ไม่ปิด nvim ถ้าเป็น window สุดท้าย

  -- Window navigation
  vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Go to left window" })
  vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Go to right window" })
  vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Go to lower window" })
  vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Go to upper window" })

  -- Better up/down (LazyVim standard)
  vim.keymap.set({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })
  vim.keymap.set({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })

  -- Move lines (LazyVim standard, รับ count: 3<A-j>)
  vim.keymap.set("n", "<A-j>", "<cmd>execute 'move .+' . v:count1<cr>==", { desc = "Move down" })
  vim.keymap.set("n", "<A-k>", "<cmd>execute 'move .-' . (v:count1 + 1)<cr>==", { desc = "Move up" })
  vim.keymap.set("i", "<A-j>", "<esc><cmd>m .+1<cr>==gi", { desc = "Move down" })
  vim.keymap.set("i", "<A-k>", "<esc><cmd>m .-2<cr>==gi", { desc = "Move up" })
  vim.keymap.set("x", "<A-j>", ":<C-u>execute \"'<,'>move '>+\" . v:count1<cr>gv=gv", { desc = "Move down" })
  vim.keymap.set("x", "<A-k>", ":<C-u>execute \"'<,'>move '<-\" . (v:count1 + 1)<cr>gv=gv", { desc = "Move up" })

  -- Diagnostics: ]d / [d เป็น default ของ Neovim 0.11 แล้ว

  -- Quit all & Lazy (LazyVim standard)
  vim.keymap.set("n", "<leader>qq", "<cmd>qa<cr>", { desc = "Quit all" })
  vim.keymap.set("n", "<leader>l", "<cmd>Lazy<cr>", { desc = "Lazy" })

  -- n/N: ไปข้างหน้า/ถอยหลังเสมอ ไม่ว่าจะค้นด้วย / หรือ ? (LazyVim standard)
  -- zv (เปิด fold) เฉพาะ normal: ใน operator-pending `cn` จะพิมพ์ "zv" ลงไฟล์
  vim.keymap.set("n", "n", "'Nn'[v:searchforward].'zv'", { expr = true, desc = "Next search result" })
  vim.keymap.set({ "x", "o" }, "n", "'Nn'[v:searchforward]", { expr = true, desc = "Next search result" })
  vim.keymap.set("n", "N", "'nN'[v:searchforward].'zv'", { expr = true, desc = "Prev search result" })
  vim.keymap.set({ "x", "o" }, "N", "'nN'[v:searchforward]", { expr = true, desc = "Prev search result" })

  -- โหลดไฟล์ใหม่เมื่อถูกแก้จากข้างนอก (Claude tab อื่น, git checkout) ตอนกลับมาที่ nvim — LazyVim checktime
  vim.api.nvim_create_autocmd({ "FocusGained", "TermClose", "TermLeave" }, {
    group = vim.api.nvim_create_augroup("UserChecktime", {}),
    callback = function()
      if vim.o.buftype ~= "nofile" then vim.cmd("checktime") end
    end,
  })

  -- กด q ปิดหน้าต่างชั่วคราว (blame, help, quickfix, ...) — LazyVim close_with_q
  vim.api.nvim_create_autocmd("FileType", {
    group = vim.api.nvim_create_augroup("UserCloseWithQ", {}),
    pattern = {
      "checkhealth", "gitsigns-blame", "grug-far", "help", "lspinfo",
      "neotest-output", "neotest-output-panel", "neotest-summary", "qf",
    },
    callback = function(ev)
      vim.bo[ev.buf].buflisted = false
      vim.schedule(function()
        vim.keymap.set("n", "q", function()
          vim.cmd("close")
          pcall(vim.api.nvim_buf_delete, ev.buf, { force = true })
        end, { buf = ev.buf, silent = true, desc = "Quit buffer" })
      end)
    end,
  })
end

-- ===== Common keymaps (both environments) =====

vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear hlsearch" })

-- Exit insert mode without reaching for Esc (home row friendly)
vim.keymap.set("i", "jk", "<Esc>", { desc = "Exit insert mode" })

-- "x" ไม่ใช่ "v": "v" รวม select mode ด้วย → พิมพ์ < > ใน snippet placeholder แล้วกลายเป็น indent
vim.keymap.set("x", "<", "<gv", { desc = "Indent left and reselect" })
vim.keymap.set("x", ">", ">gv", { desc = "Indent right and reselect" })
