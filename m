Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437288;
	b=QYZmfjChYUWiXs49wifX6AhTZXhU+oe9w13VU53s/F+dslFEw3T8g0SvONnbybXZZ9zE
	 WY7NHfYqzDpGsVJfLNd5dN/JEtu26dmGlgv/8fRdNlF/IBmhSi93+wmAkmc+47jwcvE6E
	 ZuVvySchZ3H6p/kiavHKo0LmQGO62rICjvlJnVXnBo2L44CCf8fC2Y6aEBanbBVjzSR1A
	 9noIgwFEG176317zxh+3jyuIFsE07JNWrefemO1iSF1i8g7jOLYfPcf+gfT9eIr8q6994
	 3YazrLbaZA1soIddiwWPb1wAoB2wLaOlxzxo0c/3gmfJ+mY6XPY5n8W5GkCLMcs+Hsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437288;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=P3piyjg+GtwfrLWGAfbbSfuhAzI0B+AvSXPU8Wfa+a0=;
	b=C2GLw9YY0BDrlrGXSaCkDq3jEJj2S8k4JrN1nA/hidqqo2YCT4wgMOmIk3b8PI5ZDdlA
	 EWTyhNaOeoiewyDyv44dOwvUTaAufAwtlrnEUVmGb91MQpJkdvLR6tQvULbT2xkFwlNv8
	 AOvlyL7njZJOF4+ayVLAnmO/EP0jowfyllIykRuCl7g/2DXJfyo5f7CoZf/Dcl+HVN2bY
	 yCMk4F8Vm+JjJYfpeT5K151Dyriy3yx0Jlvn4mB/6dWo2iUBtWbG6Vl8ZlnXk2cbAPYcJ
	 Nem/PNLmih1Jy9+rNFueJLphkPXNPynBqPT9XDM1rmCTpRDQ7doiQmYyd/j/dwNWKLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=elR3ywLZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0DE8606A329
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 16:08:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=elR3ywLZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FF721F00936;
	Wed, 16 Dec 2026 16:08:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797437287;
	bh=P3piyjg+GtwfrLWGAfbbSfuhAzI0B+AvSXPU8Wfa+a0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=elR3ywLZNGtdPOXzaYLynA0rxTcSPCu7ivPuziJ/t29didgMul/VWMSZZV3yuIEcy
	 Yl8U6OnrpUtb0H3NksnMm5W383TxBtj1ELopnmhwpUXG56dT1blDz6ieWyzipeNLpg
	 hcPuAmihFmdvupbVW5IcejA7NQ/a4f2XgiAbVI3Y4sGNc+X11fME/cXh+19QD44QQs
	 g0JPqp2us8nvqjMlp6krc3auND3taKlLP/+LTbxK/Vsf7KxiYP09/nkS/rIkxj7Mo4
	 Tkza0FWCubZyQF8aaL4cI5aM53llEaB1qsa/kLShL1hYkb5H4hFu+Z99YwV+u+wdP8
	 NlRGZJWeY+Jrw==
Message-ID: <sashiko-outbox-273417@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] ksmbd: drain the control work before tearing down
 the server at unload
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261216155404.897670-2-sashal@kernel.org>
References: <20261216155404.897670-1-sashal@kernel.org>
 <20261216155404.897670-2-sashal@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 16:08:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ksmbd: draining ksmbd_ctrl_wq clobbers shutdown state and
  starts listeners
--

commit 646e577558f43923eb2b8234ff27bd32bc76c9d5
Author: Sasha Levin <sashal@kernel.org>

ksmbd: drain the control work before tearing down the server at unload

This commit moves ksmbd control work onto a dedicated ordered workqueue,
unregisters the netlink family before cancelling the heartbeat timer, and
drains the control workqueue during module shutdown before tearing down
the transports.

> diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
> index b55fe69177f78..6d8c89e50eabf 100644
> --- a/fs/smb/server/server.c
> +++ b/fs/smb/server/server.c

[ ... ]

> @@ -792,6 +793,8 @@ static int ksmbd_server_shutdown(void)
> =20
>  	class_unregister(&ksmbd_control_class);
>  	ksmbd_ipc_release();
> +	/* Run the control work queued before the heartbeat was cancelled. */
> +	destroy_workqueue(ksmbd_ctrl_wq);
>  	ksmbd_conn_transport_destroy();

[Severity: Medium]
Can draining ksmbd_ctrl_wq overwrite server_conf.state and start listeners
while the module is unloading?

Neither server_ctrl_handle_work() nor its handlers check for
SERVER_STATE_SHUTTING_DOWN.  Draining a queued SERVER_CTRL_TYPE_INIT item
calls ksmbd_conn_transport_init() and sets server_conf.state to
SERVER_STATE_RUNNING, which ksmbd_server_shutdown() never restores.

A client connecting before ksmbd_conn_transport_destroy() passes
ksmbd_conn_alive() and runs ksmbd_conn_handler_loop().  On disconnect,
ksmbd_conn_free() unlinks conn from conn_list before the handler returns,
letting stop_sessions() and rmmod unmap module text underneath it.

Leaving server_conf.state as SERVER_STATE_RUNNING also keeps
ksmbd_session_expiration_worker() active across teardown until
ksmbd_conn_wq_destroy() runs in ksmbd_server_exit().

Similarly, a queued SERVER_CTRL_TYPE_RESET item running before
genl_unregister_family() calls server_conf_init(), setting
server_conf.state back to SERVER_STATE_STARTING_UP and re-enabling
ksmbd_server_configurable() during shutdown.

Setting SERVER_STATE_SHUTTING_DOWN under ctrl_lock in
ksmbd_server_shutdown() and skipping init or reset in
server_ctrl_handle_work() when shutting down would keep the shutdown state
sticky and avoid starting listeners during unload.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216155404.8976=
70-1-sashal@kernel.org?part=3D2
