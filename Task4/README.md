# Task4 - Kubernetes RBAC Roles

Kubernetes Role-Based Access Control (RBAC) configuration with 6 predefined roles.

## Roles

| Role | Permissions | Target Group |
|------|-------------|--------------|
| security | secrets (read), cluster-wide read | Security team |
| devops | namespace read/write | DevOps engineers |
| developer | namespace read | Developers |
| support | namespace read | Support |
| banalyst | namespace read | Business Analysts |
| product | namespace read | Product Owners |

## Scripts

### create-users.sh
Creates users for all 6 roles defined in `yaml/roles/`.

### create-roles.sh
Creates ClusterRoles for all 6 roles using YAML definitions in `yaml/roles/`.

### bind-roles.sh
Binds roles to Kubernetes groups via ClusterRoleBindings (security, devops) and RoleBindings (developer, support, banalyst, product).

## NAMESPACE Environment Variable

The `bind-roles.sh` script uses the `NAMESPACE` environment variable to determine where RoleBindings are created.

```bash
# Default namespace
./bind-roles.sh

# Custom namespace
NAMESPACE=my-namespace ./bind-roles.sh
```

If not set, defaults to `default`.

## Usage

```bash
# 1. Create roles
./create-users.sh

# 2. Create roles
./create-roles.sh

# 3. Bind roles to groups
./bind-roles.sh
```

## Testing

See `TESTING.md` for kubectl auth can-i commands to verify permissions.
