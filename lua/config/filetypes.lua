vim.filetype.add({
  extension = {
    jbuilder = "ruby",
    tofu = "opentofu",
    tofuvars = "opentofu-vars",
  },
  filename = {
    ["Caddyfile"] = "caddy",
    ["docker-compose.yml"] = "yaml.docker-compose",
    ["docker-compose.yaml"] = "yaml.docker-compose",
    ["compose.yml"] = "yaml.docker-compose",
    ["compose.yaml"] = "yaml.docker-compose",
  },
})
