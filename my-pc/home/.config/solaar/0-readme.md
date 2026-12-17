- `config.yaml` sirve al principio, pero no se mantiene.  
```shell 
$ dotlink link my-pc/home/.config/solaar/config.yaml 
$ solaar 
... 
$ dotlink release my-pc/home/.config/solaar/config.yaml
``` 
Esto es porque define las configuracines de los dispositivos, eg mouse, pero 
al mismo tiempo es un archivo vivo que cambia mucho de una PC a otra.  

- `rules.yaml` sí se mantiene: 
```shell 
$ dotlink link my-pc/home/.config/solaar/rules.yaml 
```
