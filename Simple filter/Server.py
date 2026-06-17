import os
import paramiko
import sys
import stat
# Declare server authentication
hostname = 'led-x3850-2.polito.it'
username = 'isa18_2024_2025'
password = 'SAMANHITLER'
port = 10038  # Specify your desired port here
remote_directory = "/home/isa18_2024_2025/saman"  # Specify the remote directory
local_directory = os.getcwd()  # Specify your local directory containing files to upload

def download_file(ssh_client, remote_file_path, local_file_path):
    try:
        # Download the file
        sftp = ssh_client.open_sftp()
        sftp.get(remote_file_path, local_file_path)
        sftp.close()
        filename = os.path.basename(local_file_path)
        print(f"Downloaded file: {filename}")
        #print(f"File downloaded successfully from {remote_file_path} to {local_file_path}")
    except FileNotFoundError:
        print(f"File: {remote_file_path} was not found on the source server.")
    except Exception as e:
        print(f"An error occurred: {str(e)}")

def download_directory_contents(ssh_client, remote_directory, local_directory):
    try:
        sftp = ssh_client.open_sftp()
        for item in sftp.listdir_attr(remote_directory):
            if stat.S_ISDIR(item.st_mode):
                # If it's a directory, download its contents recursively
                directory_name = item.filename
                # Skip directories with name "work"
                if directory_name == "work":
                    continue
                #remote_subdirectory = os.path.join(remote_directory, directory_name)
                remote_subdirectory = remote_directory + '/'+directory_name
                local_subdirectory = os.path.join(local_directory, directory_name)
                os.makedirs(local_subdirectory, exist_ok=True)
                download_directory_contents(ssh_client, remote_subdirectory, local_subdirectory)
            else:
                # If it's a file, download the file
                file_name = item.filename
                #remote_file_path = os.path.join(remote_directory, file_name)
                if file_name in ["command.log", "default.svf", "transcript", 'filenames.log', 'VHDL_file_list.f', 'synthesize.tcl', 'run_synthesizer', '.synopsys_dc.setup']:
                    continue
                remote_file_path = remote_directory + '/'+file_name
                local_file_path = os.path.join(local_directory, file_name)
                #print(local_file_path)
                download_file(ssh_client, remote_file_path, local_file_path)
        sftp.close()
    except Exception as e:
        print(f"An error occurred: {str(e)}")

def execute_remote_command(ssh_client, command, timeout=None):
    log_file = 'out.txt'  # Define the log file name here
    try:
        with open(log_file, 'w') as f:
            stdin, stdout, stderr = ssh_client.exec_command(command, timeout=None)
            # Read the output
            output = stdout.read().decode()
            error = stderr.read().decode()
            f.write(output)
            if error:
                print(f"Error occurred: {error}")
            else:
                print(output)
        # Wait for the command to finish execution
            exit_status = stdout.channel.recv_exit_status()
            if exit_status != 0:
                print(f"Command '{command}' failed with exit status {exit_status}")
                f.write(f"Command '{command}' failed with exit status {exit_status}\n")
    except Exception as e:
        print(f"An error occurred: {str(e)}")
        with open(log_file, 'a') as f:  # Append mode to not overwrite the file
            f.write(f"An error occurred: {str(e)}\n")

def upload_file(ssh_client, local_file_path, remote_file_path):
    try:
        # Upload the file
        sftp = ssh_client.open_sftp()
        sftp.put(local_file_path, remote_file_path, confirm=True)
        sftp.close()
        filename = os.path.basename(local_file_path)
        print(f"Uploaded file: {filename}")
        #print(f"File uploaded successfully from {local_file_path} to {remote_file_path}")
    except FileNotFoundError:
        print(f"File: {local_file_path} was not found on the local system.")
    except Exception as e:
        print(f"An error occurred: {str(e)}")

def upload_directory_contents(ssh_client, local_directory, remote_directory):
    try:
        # Read excluded folder names from the exclude_list.txt file
        with open("exclude_list.txt", "r") as f:
            excluded_folders = f.read().splitlines()
        sftp = ssh_client.open_sftp()
        for item in os.listdir(local_directory):
            item_path = os.path.join(local_directory, item)
            if os.path.isdir(item_path):
                # If it's a directory, upload its contents recursively
                remote_subdirectory = f"{remote_directory}/{item}"
                if '.git' not in item_path and item not in excluded_folders:  # Skip .git folder and excluded folders
                    sftp.mkdir(remote_subdirectory)  # Create directory on remote server
                    upload_directory_contents(ssh_client, item_path, remote_subdirectory)
            else:
                # If it's a file, upload the file
                if item not in ['Uploader.py', 'Downloader.py', 'out.txt', 'Server.py', '.gitignore','exclude_list.txt']:
                    remote_file_path = f"{remote_directory}/{item}"
                    upload_file(ssh_client, item_path, remote_file_path)
        sftp.close()
    except Exception as e:
        print(f"An error occurred: {str(e)}")

if len(sys.argv) < 2:
    print("Usage: python script.py [all|specific_file]")
    sys.exit(1)

# Parse command-line arguments
argument1 = sys.argv[1]
argument2 = sys.argv[2] if len(sys.argv) > 2 else ""
SSH_Client = paramiko.SSHClient()
SSH_Client.set_missing_host_key_policy(paramiko.AutoAddPolicy())

try:
    # Connect to the server
    SSH_Client.connect(hostname=hostname, port=port, username=username, password=password, look_for_keys=False)
    print("SSH connection established successfully!")
    if argument1 == 'upload':
        directories = remote_directory.split("/")[-2:]  # Get the last two elements after splitting by "/"
        #print(directories)
        result = directories[1]  # Join the last two elements back with "/"
        #print(result)
        execute_remote_command(SSH_Client,f'rm -r {result}/*')
        # Upload directory contents
        upload_directory_contents(SSH_Client, local_directory, remote_directory)
    elif argument1 == 'download':
        print("not functional check syn part")
        #download_directory_contents(SSH_Client, remote_directory, local_directory)
    elif argument1 == 'sim':
        if not argument2:
            print("Error: local directory argument is missing for 'sim' or 'syn'.")
            sys.exit(1)
        else:
            directories = remote_directory.split("/")[-2:]  # Get the last two elements after splitting by "/"
            result = "/".join(directories)  # Join the last two elements back with "/"
            temp = argument2.replace('.', '', 1)
            temp = temp.replace('\\', '/')
            remote_directory = remote_directory+ temp
            result = result + temp
            upload_file(SSH_Client, argument2, remote_directory)
            execute_remote_command(SSH_Client,f'cd {"./saman/sim"};bash compile;chmod +x compile;chmod +x run')
    elif argument1 == 'syn':  
            if not argument2:
                print("Error: local directory argument is missing for 'sim' or 'syn'.")
                sys.exit(1)  
            else:
                remote_directory_org = remote_directory 
                directories = remote_directory.split("/")[-2:]  # Get the last two elements after splitting by "/"
                result = "/".join(directories)  # Join the last two elements back with "/"
                temp = argument2.replace('.', '', 1)
                temp = temp.replace('\\', '/')
                remote_directory = remote_directory+ temp
                result = result + temp
                upload_file(SSH_Client, argument2, remote_directory)
                execute_remote_command(SSH_Client,f'cd {"./saman/syn"};bash run_synthesizer;chmod +x run_synthesizer')
                remote_directory_with_syn = remote_directory_org + "/syn"
                local_directory_syn = local_directory + "/Download"
                #download_directory_contents(SSH_Client, remote_directory_with_syn, local_directory_syn)
    else:
        print("Usage: python script.py [all|specific_file]")
        sys.exit(1)            
except Exception as e:
    print(f"An error occurred: {str(e)}")
finally:
    # Close the SSH connection
    SSH_Client.close()
    print("SSH connection closed.")
