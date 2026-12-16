# Go

- Books
    - Learning Go | 2nd Edition
    - Efficient Go | 2022
    - Concurrency in Go | 2017
    - Distributed Services with Go | 2021

# Using Jupyter Notebooks with Go

- Get docker to run it and get url and credential info

```
docker pull janpfeifer/gonb_jupyterlab:latest
docker run -it ^
  --name gonb ^
  -p 127.0.0.1:8888:8888 ^
  -v "C:\Dev\Portfolio\Technical\Go\autostart.sh:/autostart.sh:ro" ^
  janpfeifer/gonb_jupyterlab:latest
```

- In jupyter, in the kernel selection use existing server and paste the url
 and credential info generated.

> **Note**:  api key varies, so you need to provide updated api key each time.

# Links

- https://go.dev/doc/