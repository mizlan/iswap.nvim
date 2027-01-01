-- Run from the repository root with nvim --headless -u NONE -l scripts/help.lua
local readme = vim.fn.readfile('README.md')
local lines = {
  '*iswap.txt*    Select, swap and move syntax tree elements',
  '',
  'For installation instructions, see README.md.',
  'Regenerate this file with: nvim --headless -u NONE -l scripts/help.lua',
  '',
}
local section
local code = false
for _, line in ipairs(readme) do
  local heading = line:match('^## (.+)$')
  if heading then
    section = heading
    if section == 'usage' or section == 'configuration' then
      table.insert(lines, string.rep('=', 78))
      local tag = section == 'usage' and '*iswap* *iswap-usage*' or '*iswap-configuration*'
      table.insert(lines, section:upper() .. '    ' .. tag)
    end
  elseif section == 'usage' or section == 'configuration' then
    if line:match('^```') then
      code = not code
      table.insert(lines, code and '>lua' or '<')
      if not code and section == 'configuration' then break end
    elseif code then
      table.insert(lines, line == '' and '' or '  ' .. line)
    else
      line = line:gsub(' See the gif above for example usage%.', '')
      table.insert(lines, (line:gsub('`(:%w+)`', '*%1*'):gsub('`', '')))
    end
  end
end
assert(section == 'configuration' and not code, 'Expected the README configuration example')
table.insert(lines, '')
table.insert(lines, 'vim:tw=78:ts=8:noet:ft=help:norl:')
vim.fn.writefile(lines, 'doc/iswap.txt')
