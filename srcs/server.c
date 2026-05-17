/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   server.c                                           :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: rsao-pay <rsao-pay@student.42lisboa.com    +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2026/05/17 18:34:55 by rsao-pay          #+#    #+#             */
/*   Updated: 2026/05/17 22:26:19 by rsao-pay         ###   ########.fr       */
/*                                                                            */
/* ************************************************************************** */

#include "../includes/minitalk.h"

static void	handle_signal(int signal)
{
	static unsigned char	c;
	static int				i;

	c |= (signal == SIGUSR1);
	i++;
	if (i == 8)
	{
		if (c == '\0')
			ft_printf("\n");
		else
			ft_printf("%c", (char)c);
		c = 0;
		i = 0;
	}
	else
		c <<= 1;
}

int	main(void)
{
	pid_t	pid;

	pid = getpid();
	ft_printf("\033[2J\033[H");
	ft_printf("server pid: %d\n", pid);
	signal(SIGUSR1, &handle_signal);
	signal(SIGUSR2, &handle_signal);
	while (1)
		pause();
}
