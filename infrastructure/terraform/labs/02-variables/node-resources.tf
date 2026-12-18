resource "terraform_data" "node" {
  for_each = local.nodes_by_name

  input = each.value
}
