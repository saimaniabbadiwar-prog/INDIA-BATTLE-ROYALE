extends Node

const PORT = 24567
const MAX_PLAYERS = 16

var peer = ENetMultiplayerPeer.new()

func host_game():
    var error = peer.create_server(PORT, MAX_PLAYERS)

    if error == OK:
        multiplayer.multiplayer_peer = peer
        print("Server started")
    else:
        print("Server error: ", error)

func join_game(ip_address):
    var error = peer.create_client(ip_address, PORT)

    if error == OK:
        multiplayer.multiplayer_peer = peer
        print("Connecting to server")
    else:
        print("Connection error: ", error)

func disconnect_game():
    multiplayer.multiplayer_peer = null
    print("Disconnected")
