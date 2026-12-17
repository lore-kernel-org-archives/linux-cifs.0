Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514525;
	b=lDfL0ewM3IQDUt19f3mQVzemcSiL4bL6Kchk3TIUAoO4c72cJJzrIdTBuwb8MNgGPyJc
	 ea68awC1zXcIcOJRfEKnVpoCIM9LSdvq2joeW+uT3SLiSOQIvH208JybftJTNeIjg3lca
	 tr33SORIdUJydC04Xudnpkx8CAmb7YQEkwLOZL1r0/LNWyXsPTDMqj/5NYFUXmvKNWNU+
	 6+IU1+9TG5bTrnSOe3kGsYSTC/084U3PRq5POYLDrIWJHZnGAepRHDkoq+qriSXawLe0C
	 GCb+JJj4w9Uzdnv1VlDu4JAEf/3CBAytlmkZ/eVIWgm3GFt+KcLbfaZnTiWyFP1wKtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514525;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=11dGrubHh5HoDAD11YwSLjoiKkJvaFElLsaDimt3juo=;
	b=1luxFIkKWAastb+gpFBVMBgTH8KeL4MfMARZOybm4dBR3u6faiDbzTttCnloFJGltciJ
	 Do7XMrcR+Nhe2gvFm94LykYhYjLg8U+rvyt2DDuWMvBE8vhqpjuv9CEyfiQue8FZZPOkJ
	 d5RQPoKR0X3rlsYdPbGbs7ILUwemjSpB1a43It1zUicuf3eNgoUeY8Le+nTQFzd2GgYZq
	 iK94EGEv43V9IaHtfAsfZg3gCW9XNzBtz58MQRV8kZHDGcrJUnjUlcK8hgkT3XTPtso1J
	 aFlqDIyRE2GspYTqqyURedBh44oFk0vvPkhlruYTPxItiALEiTUwXBUeR7BPOVvztTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lzHd5S1f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A35BB606A323
	for <linux-cifs@vger.kernel.org>; Thu, 17 Dec 2026 13:35:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lzHd5S1f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C82A1F00936;
	Thu, 17 Dec 2026 13:35:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514525;
	bh=11dGrubHh5HoDAD11YwSLjoiKkJvaFElLsaDimt3juo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lzHd5S1fX8fkptmnwMw5JipCXaP8ZSFlo2tD+agoTdSjuCkYLXLdF+KJHpYphQ6Qa
	 jzCAZ8hGoEMvHK66w/KPfYyzaIQlFIu35Wk/c3KsqNqtdKA/6zA06M24l7vm39pycP
	 5Ds5+QNBjAuEg2p5kRVPUv6wzkD8VRRrxs19q1DpMEdxXhv5PynchSoK9KViudQy0J
	 0+G1eNVpoN9JBbRBeKZ/xbHbanaJAyLaVvhBOKE16tTH8joCK/AKcE+e1gOgsc1PTo
	 JJDH7PlK5M3aPpr78+jpIctjDepw5a3OcVI9xusDsDw4giDdjSt9+yrMx7R9jntY3j
	 s4LRweqtkXxvQ==
Message-ID: <sashiko-outbox-275369@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] ksmbd: drain the control work before tearing
 down the server at unload
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261217130357.2740874-2-sashal@kernel.org>
References: <20261217130357.2740874-1-sashal@kernel.org>
 <20261217130357.2740874-2-sashal@kernel.org>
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
Date: Thu, 17 Dec 2026 13:35:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ksmbd: draining ksmbd_ctrl_wq at unload can still spawn
  detached conn kthreads
--

commit c575e32df7c2a4e96cc97cf668b1cf011f31487f
Author: Sasha Levin <sashal@kernel.org>

ksmbd: drain the control work before tearing down the server at unload

This commit moves ksmbd control work onto a dedicated ordered workqueue,
unregisters the netlink family before cancelling the IPC heartbeat timer,
and drains the control workqueue before stopping transports during module
unload.

> diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
> index 2c4936f4a9d8f..33ab8bab18cb5 100644
> --- a/fs/smb/server/server.c
> +++ b/fs/smb/server/server.c

[ ... ]

> @@ -800,6 +801,8 @@ static int ksmbd_server_shutdown(void)
> =20
>  	class_unregister(&ksmbd_control_class);
>  	ksmbd_ipc_release();
> +	/* Run the control work queued before the heartbeat was cancelled. */
> +	destroy_workqueue(ksmbd_ctrl_wq);
>  	ksmbd_conn_transport_destroy();
>  	/*
>  	 * ksmbd_conn_transport_destroy() calls delete_proc_clients() and destr=
oys

[Severity: Medium]
Can draining ksmbd_ctrl_wq here still leave a detached
ksmbd_conn_handler_loop() kthread running past module unload?

If an INIT work passed its server_conf.state check before
ksmbd_server_shutdown() set SERVER_STATE_SHUTTING_DOWN,
server_ctrl_handle_init() brings up the TCP listener while
destroy_workqueue(ksmbd_ctrl_wq) drains.

If a client connects before ksmbd_conn_transport_destroy() runs,
ksmbd_tcp_new_connection() spawns a detached ksmbd_conn_handler_loop()
kthread whose __module_get(THIS_MODULE) no longer blocks unload after
try_stop_module().

rmmod (ksmbd_server_exit)         ksmbd_conn_handler_loop
...
ksmbd_conn_transport_destroy()
  stop_sessions()
    /* waits for conn_list */
                                  t->ops->disconnect(t)
                                    ...
                                    ksmbd_conn_free()
                                      hash_del(&conn->hlist)
  /* conn_list is now empty */
ksmbd_conn_wq_destroy()
  ksmbd_conn_wq =3D NULL
free_module()
                                      ksmbd_conn_put(conn)
                                        queue_work(ksmbd_conn_wq, ...)
                                          <-- NULL pointer dereference

stop_sessions() only waits for conn_list to empty, which happens at
hash_del(&conn->hlist) before ksmbd_conn_put() queues release_work and
before the kthread returns.

Once ksmbd_conn_wq_destroy() clears ksmbd_conn_wq and free_module()
unmaps the module, resuming the kthread hits a NULL pointer dereference
in queue_work() or executes freed module text.

Waiting for ksmbd_conn_handler_loop() threads to exit in stop_sessions(),
or preventing server_ctrl_handle_init() from starting listeners during
unload, would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217130357.2740=
874-1-sashal@kernel.org?part=3D2
