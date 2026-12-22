-- Quarto filter: expand the named blocks in the four pages into static HTML.
local papers = dofile("_data/papers.lua")
local talks = dofile("_data/talks.lua")
local courses = dofile("_data/courses.lua")
local byId = {}
for _, p in ipairs(papers) do byId[p.id] = p end

local people = {
  ["Mauro Maggioni"] = "https://mauromaggioni.duckdns.org/",
  ["Mateo Díaz"] = "https://mateodd25.github.io/",
  ["Benjamin Grimmer"] = "https://www.ams.jhu.edu/~grimmer/",
  ["Rui Gao"] = "https://rgao32.github.io/index.html",
  ["Shuang Li"] = "https://shuangli01.github.io/index.html",
  ["Luhao Zhang"] = "https://luhao-zhang.github.io/",
  ["George Kevrekidis"] = "https://scholar.google.com/citations?hl=en&user=rynRUuQAAAAJ&view_op=list_works&sortby=pubdate"
}

local function esc(s)
  return (s:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"):gsub('"', "&quot;"))
end

local function link(url, text, class)
  if not url then return esc(text) end
  local attr = class and (' class="' .. class .. '"') or ''
  return '<a href="' .. esc(url) .. '"' .. attr .. '>' .. esc(text) .. '</a>'
end

local function collaborators(s)
  s = esc(s)
  for name, url in pairs(people) do
    s = s:gsub(name, function() return link(url, name) end)
  end
  return s
end

local function heading(p, title, year)
  local date = year and ('<span class="paper-year"> (' .. year .. ')</span>') or ""
  return '<div class="heading"><h3>' .. link(p and p.url, title) .. date .. '</h3>' ..
    (p and link(p.url, p.source, "external") or "") .. '</div>'
end

local function pipeline(home)
  local rows = {}
  for _, p in ipairs(papers) do
    local side = '<span class="topic">' .. esc(p.topic) .. '</span>'
    if home and p.art then
      side = '<img src="files/design/art/' .. esc(p.art) .. '.svg" alt="">'
    end
    table.insert(rows, '<article class="paper">' .. side .. '<div>' .. heading(p, p.title, p.year) ..
      '<p class="byline">with ' .. collaborators(p.authors) .. ' <span>·</span> ' .. esc(p.status) ..
      '</p><p>' .. esc(home and p.home or p.question) .. '</p></div></article>')
  end
  return table.concat(rows, "\n")
end

local function event(e)
  return '<div class="event"><span class="date">' .. esc(e[1]) .. '</span><span class="venue">' ..
    link(e.url, e[2]) .. '</span><span class="place">' .. link(e.url, e[3]) .. '</span>' ..
    (e.note and '<em>' .. collaborators(e.note) .. '</em>' or '') .. '</div>'
end

local function featured(e, p, title)
  local date = esc(e[1]):gsub(", (%d%d%d%d)$", " <span>%1</span>")
  local a, b = e[2], e[3]
  if e.locationFirst then a, b = b, a end
  return '<article class="featured"><div class="date">' .. date .. '</div><div><h3>' ..
    link(e.url, a) .. ' <span>' .. link(e.url, b) .. '</span></h3><p>' ..
    link(p and p.url, title) .. '</p></div></article>'
end

local function schedule(groups, home)
  local rows = {}
  for _, group in ipairs(groups) do
    local p = group.paper and assert(byId[group.paper], "Unknown paper: " .. group.paper)
    local title = group.title or p.title
    if not home then table.insert(rows, '<article>' .. heading(p, title)) end
    for _, e in ipairs(group.events) do
      table.insert(rows, home and featured(e, p, title) or event(e))
    end
    if not home then table.insert(rows, '</article>') end
  end
  return table.concat(rows, "\n")
end

local function tables()
  local rows = {}
  for _, school in ipairs(courses) do
    local id = school.university:lower():gsub(" ", "-")
    table.insert(rows, '<h3 id="' .. id .. '">' .. esc(school.university) .. '</h3>' ..
      '<table aria-labelledby="' .. id .. '"><thead><tr><th scope="col">Term</th>' ..
      '<th scope="col">Course</th><th scope="col">Instructor</th></tr></thead><tbody>')
    for _, r in ipairs(school.rows) do
      local note = r[4] and '<em>' .. esc(r[4]) .. '</em>' or ''
      table.insert(rows, '<tr><td>' .. esc(r[1]) .. '</td><td><strong>' .. esc(r[2]) ..
        '</strong>' .. note .. '</td><td>' .. esc(r[3]) .. '</td></tr>')
    end
    table.insert(rows, '</tbody></table>')
  end
  return table.concat(rows, "\n")
end

function Pandoc(doc)
  local home = doc.meta.home == true
  return doc:walk({Div = function(div)
    local name = div.classes[1]
    local html
    if name == "papers" then html = pipeline(home)
    elseif name == "upcoming" or name == "past" then html = schedule(talks[name], home)
    elseif name == "assistantships" then html = tables()
    elseif name == "venues" then
      local rows = {}
      for _, e in ipairs(talks.venues) do table.insert(rows, event(e)) end
      html = table.concat(rows, "\n")
    end
    if html then return pandoc.RawBlock("html", html) end
  end})
end
