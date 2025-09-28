# **************************************************************************** #
#                                                                              #
#                                                         :::      ::::::::    #
#    Makefile                                           :+:      :+:    :+:    #
#                                                     +:+ +:+         +:+      #
#    By: gbercaco <gbercaco@student.42.fr>          +#+  +:+       +#+         #
#                                                 +#+#+#+#+#+   +#+            #
#    Created: 2025/09/27 17:48:32 by gbercaco          #+#    #+#              #
#    Updated: 2025/09/27 17:48:33 by gbercaco         ###   ########.fr        #
#                                                                              #
# **************************************************************************** #

# Compilador e flags
CC = gcc
CFLAGS = -Wall -Wextra -Werror -Iinclude

# Executáveis
CLIENT = client
SERVER = server
CLIENT_B = client_bonus
SERVER_B = server_bonus

# Fontes
SRC_CLIENT = src/client.c
SRC_SERVER = src/server.c
SRC_CLIENT_B = bonus/client.c
SRC_SERVER_B = bonus/server.c

# =====================
# Alvos
# =====================

all: $(CLIENT) $(SERVER)

$(CLIENT):
	$(CC) $(CFLAGS) $(SRC_CLIENT) -o $(CLIENT)

$(SERVER):
	$(CC) $(CFLAGS) $(SRC_SERVER) -o $(SERVER)

bonus: $(CLIENT_B) $(SERVER_B)

$(CLIENT_B):
	$(CC) $(CFLAGS) $(SRC_CLIENT_B) -o $(CLIENT_B)

$(SERVER_B):
	$(CC) $(CFLAGS) $(SRC_SERVER_B) -o $(SERVER_B)

clean:
	rm -f $(CLIENT) $(SERVER) $(CLIENT_B) $(SERVER_B)

fclean: clean

re: fclean all
