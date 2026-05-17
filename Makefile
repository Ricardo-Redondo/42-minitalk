CLIENT = client
SERVER = server

CC = cc
CFLAGS = -Wall -Wextra -Werror
INCLUDES = -Iincludes

FT_PRINTF_DIR = ft_printf
FT_PRINTF = $(FT_PRINTF_DIR)/libftprintf.a

SRCS_DIR = srcs/
OBJS_DIR = objs

CLIENT_SRCS = client.c utils.c
SERVER_SRCS = server.c utils.c

CLIENT_BONUS_SRCS = client_bonus.c utils.c
SERVER_BONUS_SRCS = server_bonus.c

CLIENT_OBJS = ${addprefix ${OBJS_DIR}/, ${CLIENT_SRCS:.c=.o}}
SERVER_OBJS = ${addprefix ${OBJS_DIR}/, ${SERVER_SRCS:.c=.o}}

CLIENT_BONUS_OBJS = ${addprefix ${OBJS_DIR}/, ${CLIENT_BONUS_SRCS:.c=.o}}
SERVER_BONUS_OBJS = ${addprefix ${OBJS_DIR}/, ${SERVER_BONUS_SRCS:.c=.o}}

# ===== RULES =====

all:  $(SERVER) $(CLIENT)
	@clear
	@printf "$$HEADER\n"

$(CLIENT): $(CLIENT_OBJS) $(FT_PRINTF)
	@$(CC) $(CFLAGS) -o $(CLIENT) $(CLIENT_OBJS) -L$(FT_PRINTF_DIR) -lftprintf

$(SERVER): $(SERVER_OBJS) $(FT_PRINTF)
	@$(CC) $(CFLAGS) -o $(SERVER) $(SERVER_OBJS) -L$(FT_PRINTF_DIR) -lftprintf

$(OBJS_DIR)/%.o: $(SRCS_DIR)%.c
	@mkdir -p $(OBJS_DIR)
	@$(CC) $(CFLAGS) $(INCLUDES) -c $< -o $@

$(FT_PRINTF):
	@make -s -C $(FT_PRINTF_DIR)

client_bonus: $(CLIENT_BONUS_OBJS) $(FT_PRINTF)
	@$(CC) $(CFLAGS) -o $(CLIENT) $(CLIENT_BONUS_OBJS) -L$(FT_PRINTF_DIR) -lftprintf

server_bonus: $(SERVER_BONUS_OBJS) $(FT_PRINTF)
	@$(CC) $(CFLAGS) -o $(SERVER) $(SERVER_BONUS_OBJS) -L$(FT_PRINTF_DIR) -lftprintf

bonus: server_bonus client_bonus
	@clear
	@printf "$$HEADER_B\n"

clean:
	@rm -rf $(OBJS_DIR)
	@make -s -C $(FT_PRINTF_DIR) clean

fclean: clean
	@rm -f $(SERVER)
	@rm -f $(CLIENT)
	@rm -rf $(OBJS_DIR)
	@make -s -C $(FT_PRINTF_DIR) fclean

re:
	@$(MAKE) -s fclean
	@$(MAKE) -s all

rebonus:
	@$(MAKE) -s fclean
	@$(MAKE) -s bonus

.PHONY: all server_bonus client_bonus bonus clean fclean re rebonus

define HEADER
╔════════════════════════════════╗
║       MINITALK  COMPILED       ║
╚════════════════════════════════╝
endef
export HEADER

define HEADER_B
╔════════════════════════════════╗
║        MINITALK  BONUS         ║
║            COMPILED            ║
╚════════════════════════════════╝
endef
export HEADER_B