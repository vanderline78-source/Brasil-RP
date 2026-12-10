#include <open.mp>

#define COLOR_WHITE 0xFFFFFFFF
#define COLOR_GREEN 0x33CC66FF
#define COLOR_RED 0xE74C3CFF
#define COLOR_BLUE 0x3498DBFF
#define COLOR_YELLOW 0xF1C40FFF

#define SPAWN_X  -1985.4
#define SPAWN_Y    138.2
#define SPAWN_Z     27.7
#define SPAWN_A    270.0

main() {}

public OnGameModeInit()
{
    SetGameModeText("GTA Brasil RP | San Fierro");
    ShowNameTags(true);
    ShowPlayerMarkers(PLAYER_MARKERS_MODE_GLOBAL);
    SetWorldTime(12);
    SetWeather(10);
    UsePlayerPedAnims();

    AddPlayerClass(男, SPAWN_X, SPAWN_Y, SPAWN_Z, SPAWN_A, 0, 0, 0, 0, 0, 0);
    print("[GTA Brasil RP] Modo de jogo iniciado.");
    return 1;
}

public OnPlayerConnect(playerid)
{
    SendClientMessage(playerid, COLOR_BLUE, "========================================");
    SendClientMessage(playerid, COLOR_WHITE, "Bem-vindo ao GTA Brasil RP!");
    SendClientMessage(playerid, COLOR_WHITE, "Cidade inicial: San Fierro.");
    SendClientMessage(playerid, COLOR_YELLOW, "Digite /ajuda para conhecer os comandos.");
    SendClientMessage(playerid, COLOR_BLUE, "========================================");
    return 1;
}

public OnPlayerSpawn(playerid)
{
    SetPlayerPos(playerid, SPAWN_X, SPAWN_Y, SPAWN_Z);
    SetPlayerFacingAngle(playerid, SPAWN_A);
    SetCameraBehindPlayer(playerid);
    SendClientMessage(playerid, COLOR_GREEN, "Voce chegou a San Fierro. Bom roleplay!");
    return 1;
}

public OnPlayerCommandText(playerid, cmdtext[])
{
    if (!strcmp(cmdtext, "/ajuda", true))
    {
        SendClientMessage(playerid, COLOR_BLUE, "--- GTA Brasil RP | Ajuda ---");
        SendClientMessage(playerid, COLOR_WHITE, "/identidade - consultar sua identificacao temporaria");
        SendClientMessage(playerid, COLOR_WHITE, "/regras - ver as regras basicas");
        SendClientMessage(playerid, COLOR_WHITE, "/ajuda - mostrar esta lista");
        return 1;
    }

    if (!strcmp(cmdtext, "/identidade", true))
    {
        new message[96];
        format(message, sizeof(message), "Sua identificacao de sessao: ID %d. Cadastro persistente ainda sera implementado.", playerid);
        SendClientMessage(playerid, COLOR_YELLOW, message);
        return 1;
    }

    if (!strcmp(cmdtext, "/regras", true))
    {
        SendClientMessage(playerid, COLOR_BLUE, "--- Regras basicas ---");
        SendClientMessage(playerid, COLOR_WHITE, "1. Respeite todos os jogadores.");
        SendClientMessage(playerid, COLOR_WHITE, "2. Proibido usar cheats, exploits ou mods que deem vantagem.");
        SendClientMessage(playerid, COLOR_WHITE, "3. Evite metagaming e powergaming.");
        SendClientMessage(playerid, COLOR_WHITE, "4. Siga as orientacoes da equipe.");
        return 1;
    }

    return 0;
}
