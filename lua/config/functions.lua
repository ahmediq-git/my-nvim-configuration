-- Image/PDF preview function
function OpenInKitty()
  local file = vim.fn.expand("<cfile>") -- file under cursor
  local ext = file:match("^.+(%..+)$")
  ext = ext and ext:lower() or ""

  -- Image extensions
  local image_exts = { ".png", ".jpg", ".jpeg", ".gif", ".webp" }
  for _, e in ipairs(image_exts) do
    if e == ext then
      vim.fn.jobstart({ "kitty", "+kitten", "icat", file })
      return
    end
  end

  -- PDF
  if ext == ".pdf" then
    vim.fn.jobstart({ "zathura", file })
    return
  end

  -- Fallback: open in buffer
  vim.cmd("edit " .. file)
end
