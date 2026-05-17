# **************************************************************************** #
#                                                                              #
#                                                         :::      ::::::::    #
#    Makefile                                           :+:      :+:    :+:    #
#                                                     +:+ +:+         +:+      #
#    By: rsao-pay <rsao-pay@student.42lisboa.com    +#+  +:+       +#+         #
#                                                 +#+#+#+#+#+   +#+            #
#    Created: 2025/11/07 16:35:35 by rsao-pay          #+#    #+#              #
#    Updated: 2026/05/17 21:25:59 by rsao-pay         ###   ########.fr        #
#                                                                              #
# **************************************************************************** #

NAME 		= libftprintf.a

SRC 		= ft_printf.c ft_utils.c ft_utils_2.c

OBJS 		= ${SRC:.c=.o}

CC 			= cc
RM 			= rm -f
CFLAGS 		= -Wall -Wextra -Werror -I.

%.o: %.c
	@${CC} ${CFLAGS} -c $< -o $@

${NAME}: ${OBJS}
	@ar rcs ${NAME} ${OBJS}

all: ${NAME}

clean:
	@${RM} ${OBJS}

fclean: clean
	@${RM} ${NAME}

re: fclean all

.PHONY: all clean fclean re