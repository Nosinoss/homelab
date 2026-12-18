# Unbound + Pi-hole Home Network Setup

An easy setup for running **Unbound** and **Pi-hole** on your home network.

## Getting Started

Make the init script executable and run it. Docker will download all the images and start the containers:

```bash
chmod +x init.sh
./init.sh
```

## Verifying the Startup

Check that everything started smoothly by looking at the container logs:

```bash
docker logs <container name>
```

## Checking Unbound and Pi-hole

Open the Pi-hole admin page in your browser to confirm it's up and running:

```
http://<your machine's IP address>/admin
```

If the page doesn't load, double-check the logs for both containers:

```bash
docker logs unbound
docker logs pihole
```

Lastly change your router to use pihole as the DNS server, this can be done by going to http://<your router's IP address> and setting the ip of the DNS resolver to the machine running unbound + pihole.
