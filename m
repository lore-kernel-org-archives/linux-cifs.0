Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799105;
	b=cbVtQYLO+wBVOyrzsR8sR3rvGTbVC8iDqZCi9NuVUwPZiJQxAxbpP0XVYO5VkcowNsbs
	 rqdzxmy2Zx418G/U2Sj73hl6oiBbnSAT5xe3rP5isRif5ItGI9FCYwNaPA+m6+LfSHm/y
	 tAIuYJe9/q6mhoyq/0I5xdekwBcs6wb/sLn8Jm4pKsbxYd34yiDQW0GRm819Vw4ZnPiGm
	 6B5ZMN5TOqD/A6ZPN9yvpOp6+c39J13LKr6FSvmgIJbs821kQFwZ64h7eZ/ZOTg9nGzV3
	 7B4UoJTlBAh9FXjnnIn6Jey8/ksk/ArY0mj0LKa9CBYSVn/cgamo5Tw7Hz2xfsm9hiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799105;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lQ3oaHSUnaQGJFDb0+ZkU0vBV7ZTDc9JJ+p41JpMLyQ=;
	b=1+j2MI+1Xje67N//4o5FiE9Q68mRV2Rq0xcgEahfbAa9087y7H6ys9mqlfnjqPQeMPrv
	 G4aMxGxqn5zZTG06v3Jo+ig9/zQBJ9UxQJnkkz8X6wT4Z9/DNSXMthxwT5FpLqEFmeXoW
	 DeE2fxRe9rIVPDqe6EPqcHT/u8qXBae1p5Fy/BvcDMSGAQgSVXjKQc+lF90YAUSIZo7io
	 sbmm1gh1xl6Dk0tRmfsqIv5euJ+7E1CvJJkSSwV37xhy+w6SDOFcAIfX7jMdY7bP0MU0r
	 +xC0Kb7ilUz0bPlTVJvD4+86EvSlEMOlOCqqJ8m0+42PIMVTKfh22jqr6TWjCXQ8zBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EOho3Dfm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9197E606A31D
	for <linux-cifs@vger.kernel.org>; Wed,  9 Dec 2026 06:51:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EOho3Dfm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F3F41F00936;
	Wed,  9 Dec 2026 06:51:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796799105;
	bh=lQ3oaHSUnaQGJFDb0+ZkU0vBV7ZTDc9JJ+p41JpMLyQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EOho3Dfm+royQLWHCNBEuO4QHE7Bh/xa82QJ2AQrjfp1XkshbzEpc6B4MpDqMow/g
	 TZcUCWzpOU+bcaVbAySwlPIALF5D5oXyr6YkzM4PuNGxzjW7itpON8V71qqFDGgQAy
	 FUPsklQQuOQ/uwJ+MwvR2oGE6qi2UuLtkDPFcONKm7TPgcYTEmV0P8e6LV9XUdxiyd
	 ekqbpKuX/YUG9K94GcixQeSikJoI9jkPpja/WwY6MvmVEZQRJ3d9iSd58e3iIuFZaK
	 V8VIeCI5MJa7Nf8acpAlecjmBcEoLzBUrak8uXL7uc7Rel5czloJz1Tn+FWPq23YFt
	 XYwU7b70qHSfw==
Message-ID: <sashiko-outbox-258170@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ksmbd: fix deadlock between startup_lock and
 ipc_timer_work
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bin Luo" <luob87709@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261209063912.372-1-luob87709@gmail.com>
References: <20261209063912.372-1-luob87709@gmail.com>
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
Date: Wed, 09 Dec 2026 06:51:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ksmbd: __ipc_heartbeat() queues stale reset after
  ksmbd_ipc_soft_reset()
--

commit 36e96709abe53573f6d2d8005eafcda4ce518de9
Author: Bin Luo <luob87709@gmail.com>

ksmbd: fix deadlock between startup_lock and ipc_timer_work

This commit moves cancel_delayed_work_sync(&ipc_timer_work) outside
startup_lock in ksmbd_ipc_soft_reset() and transitions server_conf.state to
SERVER_STATE_RESETTING before releasing the lock.

> diff --git a/fs/smb/server/transport_ipc.c b/fs/smb/server/transport_ipc.c
> index 0539afddbd0b8..640003ec200bd 100644
> --- a/fs/smb/server/transport_ipc.c
> +++ b/fs/smb/server/transport_ipc.c
> @@ -1040,9 +1040,11 @@ void ksmbd_ipc_release(void)
>  void ksmbd_ipc_soft_reset(void)
>  {
>  	mutex_lock(&startup_lock);
> +	if (ksmbd_server_configurable())
> +		WRITE_ONCE(server_conf.state, SERVER_STATE_RESETTING);
>  	ksmbd_tools_pid =3D 0;
> -	cancel_delayed_work_sync(&ipc_timer_work);
>  	mutex_unlock(&startup_lock);
> +	cancel_delayed_work_sync(&ipc_timer_work);
>  }

[Severity: Medium]
Can an in-flight __ipc_heartbeat() now queue a stale SERVER_CTRL_TYPE_RESET
work item while ksmbd_ipc_soft_reset() waits in cancel_delayed_work_sync()?

CPU0                              CPU1
----                              ----
                                  ipc_timer_heartbeat()
                                    __ipc_heartbeat()
                                      ksmbd_server_running() -> true
server_ctrl_handle_reset()
  ksmbd_ipc_soft_reset()
    mutex_lock(&startup_lock)
    state =3D SERVER_STATE_RESETTING
    ksmbd_tools_pid =3D 0
    mutex_unlock(&startup_lock)
    cancel_delayed_work_sync(...)
                                      ksmbd_ipc_heartbeat_request()
                                        ipc_msg_send() -> -EINVAL
                                      mutex_lock(&startup_lock)
                                      ...
                                      mutex_unlock(&startup_lock)
                                      return -EINVAL
                                    server_queue_ctrl_reset_work()
                                      <-- queues stale reset
  server_conf_init()

Once ksmbd_ipc_soft_reset() zeroes ksmbd_tools_pid and drops startup_lock,
ipc_msg_send() fails with -EINVAL.  __ipc_heartbeat() acquires startup_lock
without re-checking ksmbd_server_running(), logs a spurious timeout error,
and returns -EINVAL so ipc_timer_heartbeat() queues a duplicate reset.

server_ctrl_handle_reset() then finishes and restores
SERVER_STATE_STARTING_UP with that stale SERVER_CTRL_TYPE_RESET still
pending on system_long_wq.

If ksmbd.mountd restarts before it runs, the stale reset can run
server_conf_free() ahead of SERVER_CTRL_TYPE_INIT, leaving the server
running with ksmbd_netbios_name() =3D=3D NULL and causing a NULL pointer
dereference in ksmbd_build_ntlmssp_challenge_blob() on an NTLMSSP Negotiate.

Re-checking ksmbd_server_running() under startup_lock in __ipc_heartbeat()
and returning 0 when the server is no longer running would close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209063912.372-=
1-luob87709@gmail.com?part=3D1
