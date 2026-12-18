FROM luuk7/cs16-deathmatch:1.0

WORKDIR /home/hlds_user/hlds

# Configurações do Gun Game
COPY --chown=1000:1000 gungame-files/cstrike/ /home/hlds_user/hlds/cstrike/
RUN rm -f /home/hlds_user/hlds/cstrike/addons/amxmodx/plugins/ReDeathmatch.amxx \
          /home/hlds_user/hlds/cstrike/addons/amxmodx/plugins/redm_spawns.amxx

# Porta exclusiva do Gun Game
EXPOSE 27017/udp
EXPOSE 27017/tcp

# Inicialização na porta 27017
CMD ["bash", "-c", "./hlds_run -game ${MOD} $([ '$MOD' = 'cstrike' ] && echo '-bots' || echo '') -bots +ip 0.0.0.0 -port 27017 +map $(grep -oE '^\\s*(\\w+)' ./${MOD}/mapcycle.txt | head -n 1 | xargs)"]