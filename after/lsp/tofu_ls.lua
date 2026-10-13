-- Exclude Terraform filetypes to avoid attaching both servers.
return { filetypes = { "opentofu", "opentofu-vars" } }
