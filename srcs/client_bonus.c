/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   client_bonus.c                                     :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: rsao-pay <rsao-pay@student.42lisboa.com    +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2026/05/17 18:34:32 by rsao-pay          #+#    #+#             */
/*   Updated: 2026/05/17 22:26:24 by rsao-pay         ###   ########.fr       */
/*                                                                            */
/* ************************************************************************** */

#include "../includes/minitalk_bonus.h"

static void	send_signal(pid_t pid, char *msg)
{
	int				i;
	int				j;
	unsigned char	c;

	i = 0;
	while (msg[i])
	{
		j = 8;
		c = msg[i];
		while (j > 0)
		{
			j--;
			c = msg[i] >> j;
			if (c % 2 == 1)
				kill(pid, SIGUSR1);
			else
				kill(pid, SIGUSR2);
			usleep(420);
		}
		i++;
	}
}

static void	handle_signal(int signal)
{
	(void)signal; // idk what to put here, i dont want to print anything
}

int	main(int argc, char **argv)
{
	pid_t	pid;

	signal(SIGUSR1, &handle_signal);
	signal(SIGUSR2, &handle_signal);
	if (argc == 3)
	{
		if (!ft_isnum(argv[1]))
			usage();
		pid = ft_atoi(argv[1]);
		send_signal(pid, argv[2]);
		send_signal(pid, "\0");
	}
	else
		usage();
	return (0);
}
