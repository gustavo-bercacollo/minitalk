/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   client.c                                           :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: gbercaco <gbercaco@student.42.fr>          +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2025/09/18 18:29:08 by gbercaco          #+#    #+#             */
/*   Updated: 2025/09/27 23:35:10 by gbercaco         ###   ########.fr       */
/*                                                                            */
/* ************************************************************************** */

#include "minitalk.h"

static int	g_ack = 0;

void	ack_handler(int sig)
{
	(void)sig;
	g_ack = 1;
}

void	send_char(pid_t server_pid, char c)
{
	int	bit;

	bit = 128; //10000000
	while (bit > 0)
	{
		if (c & bit)
			kill(server_pid, SIGUSR1);
		else
			kill(server_pid, SIGUSR2);
		while (!g_ack)
			;
		g_ack = 0;
		bit >>= 1;
	}
}

int	main(int argc, char **argv)
{
	pid_t	server_pid;
	char	*msg;
	int		i;

	if (argc != 3)
	{
		printf("Use: %s <PID server> <mensage>\n", argv[0]);
		return (1);
	}
	signal(SIGUSR1, ack_handler);
	server_pid = atoi(argv[1]);
	msg = argv[2];
	i = 0;
	while (msg[i] != '\0')
	{
		send_char(server_pid, msg[i]);
		i++;
	}
	return (0);
}
