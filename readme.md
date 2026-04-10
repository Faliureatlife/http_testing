
# Environment #
    The file `Caddyfile` is what is used to control the http server that is running inside of the docker container. Dockerfile is the file that controls the docker image. In order to change between http/1.1 and http/2 change which Caddyfile copy is currently commented out in the Dockerfile. 


## Running ##
    The caddy server will want to use http/1.1 by default, so long as you are communicating on port 80, it will stick to that. In the case that you want to be extra sure that http/1.1 is being used, you can remove `h2` from line 3 in Caddyfile. Otherwise to communicate over http/2 you will need to be on port 443

## Docker Commands ##
    In order to regenerate the docker image with changes you will need to run `docker build -t <container_name> .`
    The most simple docker command to run will be `docker run -p <your_port>:<80/443> <container_name>`. This will run the docker container on localhost:<your_port>, binding to port <80/443> of the container. 
    In addition to the prior run command the docker container can be resource-throttles using one of several triggers:
    - `-m` in order to specify allowed memory
    - `--cpus=<value>` in order to specify the number of CPU cores to use
    - `--cpu-quota` in order to throttle the amount of time the container is allowed on a CPU

    In order to throttle to a specific speed we do `docker run --cpu-quota <(target_freq / max_core_freq) * cpu-period>`
    i.e. if we have a 5Ghz CPU, want to run at 1Ghz, and the base cpu-period of 100000 μs, then we would use --cpu-quota 20000


### Addendum ###
    In order to check the current version of http that is being used, run the command `curl --head -k <http/https>/localhost:<port>` and look at the first line
    
    It is convention that http is on port 80, and https is on port 443 

    https is used for http/2 and http is used for http/1.1 in this test
