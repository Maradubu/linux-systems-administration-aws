# Exercise 01 — Linux User and Group Management

## 1. Objective

In this exercise, I configured and managed Linux user accounts, groups and directory permissions on an Amazon Linux 2023 EC2 instance hosted on AWS.

My aim was to practise common Linux systems administration tasks in a realistic cloud environment, while understanding how users, groups and permissions work together.

I worked through the following tasks:

- Inspected existing Linux accounts and groups.
- Created a dedicated administrative account.
- Configured sudo privileges.
- Created a developers group.
- Added my administrative account to the group.
- Created a shared development directory.
- Configured directory ownership and permissions.
- Verified the changes using Linux commands.

## 2. Environment

| Component | Configuration |
|---|---|
| Cloud provider | AWS |
| Compute | Amazon EC2 |
| Operating system | Amazon Linux 2023 |
| Instance type | t3.micro |
| AWS Region | eu-west-2 (London) |
| Access method | AWS Systems Manager Session Manager |
| Initial login account | ssm-user |

## 3. Inspecting existing Linux accounts

I connected to my EC2 instance through AWS Systems Manager Session Manager.

I first checked which account I was using and inspected its identity:

```bash
whoami
id
```

The session was running under `ssm-user`, with UID 1001 and GID 1001.

I then inspected the system account database:

```bash
cat /etc/passwd
```

To examine the two existing accounts individually, I used:

```bash
getent passwd ec2-user
getent passwd ssm-user
```

This helped me understand the difference between the default EC2 account and the account created for Systems Manager sessions.

## 4. Creating my administrative account

I decided to create a separate account for my Linux administration activities rather than carrying out all tasks directly as `ssm-user`.

I created `linuxadmin` with its own home directory and Bash shell:

```bash
sudo useradd -m -s /bin/bash linuxadmin
```

I verified the account:

```bash
id linuxadmin
ls -ld /home/linuxadmin
```

The account was successfully created with UID 1002.

I then assigned a password:

```bash
sudo passwd linuxadmin
```

And checked its password status:

```bash
sudo passwd -S linuxadmin
```

## 5. Configuring administrative privileges

I checked the sudo privileges available to my new account:

```bash
sudo -l -U linuxadmin
```

I then added `linuxadmin` to the `wheel` group:

```bash
sudo usermod -aG wheel linuxadmin
```

On Amazon Linux, membership of this group provides administrative privileges through sudo.

I verified the group membership:

```bash
id linuxadmin
```

To test the account in practice, I switched to it:

```bash
su - linuxadmin
```

I checked my identity and working directory:

```bash
whoami
pwd
```

Finally, I tested whether I could execute a command with elevated privileges:

```bash
sudo whoami
```

The command returned `root`, confirming that my administrative privileges were working correctly.

## 6. Creating and managing a developers group

I created a group called `developers`:

```bash
sudo groupadd developers
```

I verified that it existed:

```bash
getent group developers
```

I then added `linuxadmin` to the group:

```bash
sudo usermod -aG developers linuxadmin
```

I checked the resulting group membership:

```bash
id linuxadmin
```

The account now belonged to three groups:

- `linuxadmin` — primary group.
- `wheel` — administrative privileges.
- `developers` — development access.

## 7. Creating a shared development directory

I created a directory under `/opt` for development activities:

```bash
sudo mkdir -p /opt/development
```

I assigned ownership to `linuxadmin` and the `developers` group:

```bash
sudo chown linuxadmin:developers /opt/development
```

I inspected the directory:

```bash
ls -ld /opt/development
```

I initially observed permissions of `755`. I decided to change these to `775` so the owner and group could both write to the directory:

```bash
sudo chmod 775 /opt/development
```

I verified the result:

```bash
ls -ld /opt/development
```

The directory now had permissions of `drwxrwxr-x`.

This means the owner and members of the assigned group can read, write and access the directory, while other users can read and access it but cannot modify its contents.

**Next step:** I will configure the setgid bit, create a second test account and verify how group permissions behave when different users access the shared directory.

## 8. What I learned

Through this exercise, I gained practical experience with:

- Linux account management.
- User IDs and group IDs.
- Primary and supplementary groups.
- Administrative privileges and sudo.
- Linux directory ownership.
- File and directory permission modes.
- The relationship between users, groups and shared resources.

I also learned the importance of verifying every administrative change rather than assuming a command has produced the intended result.

## 9. Evidence

I captured the following screenshots to demonstrate the commands I executed and verify the results.

### 1. User creation
![User creation](../evidence/users-and-groups/01-user-creation.png)

### 2. Sudo privileges
![Sudo privileges](../evidence/users-and-groups/02-sudo-privileges.png)

### 3. Group management
![Group management](../evidence/users-and-groups/03-group-management.png)

### 4. Directory ownership and permissions
![Directory ownership and permissions](../evidence/users-and-groups/04-directory-ownership-and-permissions.png)
