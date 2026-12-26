Problems faced:
1. Setting up GitHub account and signing in was a starting challenge faced
2. When creating volume the port was already occupied so i removed that and ran it again
3. I mistyped Dockerfile and it was having error and error, then i checked the Dockerfile mistakely a i has been inserted

Question and answer:

Q1. Difference between image and a container
	Docker image is a set of instructions that contains all the necessary dependencies and code to build our application.

	Docker container is a running instance created from image by getting the instructions from the docker file and executing it.

Q2. Explain why using the latest tag in production is risky.
	Because it uses the latest version always and the deployment configuration can be changed when the latest version is pulled

Q3. Compare named volumes and bind mounts.
	Named volumes are managed by docker and it uses dockers storage location to store the data. Bind mounts are managed by users that can be stored in any folder in our computer.
