-- Turn the Markdown of the paper into the structure paper.css expects:
-- a title page, a linked table of contents, embedded diagrams and code blocks sorted by width.

local repository = 'https://github.com/GyberExperiments/cybersocium-foundation/blob/main/assets/'
local text = pandoc.utils.stringify
local months = {}
for n, names in ipairs {
  'January января', 'February февраля', 'March марта', 'April апреля', 'May мая', 'June июня', 'July июля',
  'August августа', 'September сентября', 'October октября', 'November ноября', 'December декабря',
} do
  for name in names:gmatch('%S+') do months[name] = n end
end
-- The Markdown only says "Open SVG" for these diagrams.
local captions = {
  en = {
    organizational_forms_comparison = 'Three organizational forms compared: Corporation, DAO and CSC',
    evolution_timeline = 'Six phases in the evolution of organizational forms',
    system_architecture = 'Full architecture of the GyberExperiment ecosystem',
    dao_governance_flow = 'A proposal from submission to a vote and execution',
    aic_integration = 'Applications, AiC services and the data they use',
    aic_infrastructure_layer = 'AiC infrastructure by tier',
  },
  ru = {
    organizational_forms_comparison = 'Сравнение трёх организационных форм: корпорация, DAO и CSC',
    evolution_timeline = 'Шесть фаз эволюции организационных форм',
    system_architecture = 'Полная архитектура экосистемы GyberExperiment',
    dao_governance_flow = 'Путь предложения от подачи до голосования и исполнения',
    aic_integration = 'Приложения, сервисы AiC и данные, которые они используют',
    aic_infrastructure_layer = 'Инфраструктура AiC по уровням',
  },
}

local function fail(message) error('paper.lua: ' .. message, 0) end

-- "3.4.5. Title" -> "3.4.5"; "Appendix A. Title" -> "A"
local function number_of(title)
  return title:match('^(%d[%d%.]*%a?)[%.%s]') or title:match('^Appendix (%u)%.') or title:match('^Приложение (%u)%.')
end
local function key(number) return (number:gsub('%.$', '')) end

local function figure(path, caption, lang)
  local name = path:match('([^/]+)%.svg$')
  caption = caption or captions[lang][name] or fail('no caption for ' .. path)
  local file = 'assets/diagrams/print/' .. name .. '.svg'
  local handle = io.open(pandoc.path.join { pandoc.path.directory(PANDOC_SCRIPT_FILE), '..', file })
  if not handle then fail('no print version of ' .. path) end
  handle:close()
  return pandoc.Div({
    pandoc.Plain { pandoc.Image({}, file, '', { alt = caption }) },
    pandoc.Div({ pandoc.Plain { pandoc.Link(caption, repository .. path) } }, { class = 'caption' }),
  }, { class = 'diagram ' .. name })
end

local function diagram_in(block)
  local path, caption
  block:walk {
    Link = function(link) path = link.target:match('^%.%./assets/(diagrams/.*%.svg)$') or path end,
    Image = function(image)
      local file = image.src:match('^%.%./assets/(diagrams/.*%.svg)$')
      if file then path, caption = file, text(image.caption) end
    end,
  }
  return path, caption
end

local function code_block(block)
  local widest, lines, art = 0, 0, false
  for _, mark in ipairs { '│', '┌', '┼', '├' } do art = art or block.text:find(mark, 1, true) ~= nil end
  for line in (block.text .. '\n'):gmatch('(.-)\n') do
    lines = lines + 1
    widest = math.max(widest, utf8.len(line))
  end
  local classes = pandoc.List { art and 'art' or 'listing' }
  if widest > 92 then classes:insert('wide') end
  if art or lines <= 24 then classes:insert('whole') end
  block.classes = classes
  return block
end

function Pandoc(doc)
  local blocks, headings = doc.blocks, {}
  for _, block in ipairs(blocks) do
    if block.t == 'Header' then
      local number = number_of(text(block))
      if number then headings[key(number)] = headings[key(number)] or block.identifier end
    end
  end

  -- Title page: everything up to the first rule after the details.
  local out, index, rules = {}, 1, 0
  local cover = {}
  while rules < 2 do
    local block = blocks[index]
    if block.t == 'HorizontalRule' then
      rules = rules + 1
    elseif block.t == 'Para' then
      cover[#cover + 1] = pandoc.Div({ block:walk { SoftBreak = pandoc.LineBreak } }, { class = 'details' })
      local details = text(block:walk { SoftBreak = function() return pandoc.Str '\n' end })
      local day, month, year = details:match('(%d+) (%S+) (%d%d%d%d)')
      if not months[month] then fail('unknown date in the details') end
      doc.meta['date-meta'] = ('%s-%02d-%02d'):format(year, months[month], day)
      doc.meta['author-meta'] = 'Gybernaty Research Collective'
    else
      cover[#cover + 1] = block
      if block.t == 'Header' and block.level == 1 then doc.meta.pagetitle = text(block) end
    end
    index = index + 1
  end
  out[1] = pandoc.Div(cover, { class = 'cover' })

  local in_contents = false
  for i = index, #blocks do
    local block = blocks[i]
    local path, caption = nil, nil
    if block.t == 'BlockQuote' or block.t == 'Para' then path, caption = diagram_in(block) end
    if block.t == 'Header' then in_contents = false end
    if block.t == 'Header' and (text(block) == 'Table of Contents' or text(block) == 'Содержание') then
      in_contents = true
      out[#out + 1] = block
    elseif in_contents and block.t == 'OrderedList' then
      -- Each entry becomes a link to the heading with the same number.
      local function entries(list, first)
        for position, item in ipairs(list.content) do
          local label = item[1]
          local title = text(label)
          local number = first and tostring(first + position - 1) or number_of(title)
          local target = number and headings[key(number)]
          if not target then fail('no heading for contents entry "' .. title .. '"') end
          item[1] = pandoc.Plain { pandoc.Link(label.content, '#' .. target) }
          for n = 2, #item do entries(item[n]) end
        end
      end
      entries(block, block.start)
      out[#out + 1] = pandoc.Div({ block }, { class = 'contents' })
    elseif path then
      out[#out + 1] = figure(path, caption, text(doc.meta.lang))
    elseif block.t ~= 'HorizontalRule' then
      -- Keywords for the document details.
      if block.t == 'Para' then
        local words = text(block):match('^Keywords: (.*)') or text(block):match('^Ключевые слова: (.*)')
        if words then doc.meta.keywords = words end
      end
      out[#out + 1] = block
    end
  end
  if not doc.meta.keywords then fail('no keywords') end
  out[#out] = out[#out]:walk { SoftBreak = pandoc.LineBreak }  -- the closing version and license lines
  doc.blocks = out
  return doc:walk {
    CodeBlock = code_block,
    -- Noto Serif has no "not equal" sign and builds a misplaced one from two characters.
    Str = function(str)
      if str.text == '≠' then return pandoc.Span({ str }, { class = 'symbol' }) end
    end,
  }
end
