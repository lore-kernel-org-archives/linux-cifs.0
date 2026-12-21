Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864923;
	b=DBDoC9clktp/l0pRbE3CADmwXsXlFwjzc67b/Isg0wVnQAdz1k27U0pCH1Pek1k8p2nV
	 GymD4XA4JqblL/6gWBKnL12OV87N84j+e0gngYIOnqEGFK6Z3xDf/iuvJGKJDKJ0oFT+f
	 axEjZ6/E5Oc+cbyKrvtPJznLw8jtc3vSqmkbxqpKvq6HJfO0pWQjsB9WdgQnv210oQmvr
	 N0OJZnZXfhlablZOvD4e6RUIVW3bgxKp0koP2SO8Ae0E8HQNx54CFk07Y3Lf2i12u1ffQ
	 a/kDn2GeyvRn8d/j2KRFM+Q6ZL4io2hVMMw2UXXEnnO9c6VyN4NU0BHJXTIdnUCehLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864923;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Om2IPYYjt8313pxFXRCuqgyHjD+nVZ3xXO8a71V7gVc=;
	b=ylKq6Qjly/jn1JIK0Yw3pmfq/FTzyRiIeeDzN+ZMiS88RnE2+pNhmVcyvC2jHo7uArq6
	 C8Gv84sMEIZFKoiWbBWOluarhNLtlrI/se6WlwcE0x5OPLyD5wZxoSA9KiWVV3YyMWOSn
	 W6Tp7xWi9PdjfPCqulbZXAjqJ0z2MUbBq6CDe/1XpjOQs890KnP/HlbnvStvWe018uPLb
	 YboLvO4bEJVZ00scezDupVdnY5DZlI+1DaaBDb+xgyIaUgyuvZxGynMYos/ZuCQJJQkVQ
	 OLT0kBNJJreRICqO5PjT8w8mLyaxSj9kDQNN5tU3Fu1fFgZhUNFPs0IT02hyWZQDxLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Sp3MVRy/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56619606A33F
	for <linux-cifs@vger.kernel.org>; Mon, 21 Dec 2026 14:55:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sp3MVRy/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20D311F000D9;
	Mon, 21 Dec 2026 14:55:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797864923;
	bh=Om2IPYYjt8313pxFXRCuqgyHjD+nVZ3xXO8a71V7gVc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Sp3MVRy/Xx3+m1v3Ceu4LQgqMyBgEBVwnrDFzA0FGtW96GpVLwXAmsE2XRBIYI8IN
	 md7YLFe2NX1ZhYJOispsvoxcGyWFg3FWwF5Oz7T+oihkQDfQ9ENfDPeh+KjrTX6cf7
	 HvA2Gp1QNDVYb6Awh9W1/T3201yTl4PS6oELWkF1XdBHeLK3yqqhqFFRBzr92dPYeG
	 J9XFGrjkPxUWcf1dfxKraI7eKuiChj+NO1SXL1N3teOGcXusas6wzmBk7ZdHRi3GqA
	 vJm+cG6awTgnmoA/HC2gyDk7bmRXikjLhVq0fLHyQpWbnYmeyhV0pf1BmzsrvJO2Rr
	 gzrUu5stz3NGw==
Message-ID: <sashiko-outbox-281839@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ksmbd: avoid cancelling ipc_timer_work synchronously
 under startup_lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Keqin Zhang" <2024302183046@whu.edu.cn>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <179786425054.243262.1650776070432167337@whu.edu.cn>
References: <179786425054.243262.1650776070432167337@whu.edu.cn>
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
Date: Mon, 21 Dec 2026 14:55:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ksmbd: in-flight __ipc_heartbeat() queues stale reset during
  soft reset
--

commit 775e8fcf3ce9175b27ff84269228e28e98f41f07
Author: Keqin Zhang <2024302183046@whu.edu.cn>

ksmbd: avoid cancelling ipc_timer_work synchronously under startup_lock

This commit moves cancel_delayed_work_sync(&ipc_timer_work) outside
startup_lock in ksmbd_ipc_soft_reset() after transitioning
server_conf.state to SERVER_STATE_RESETTING and clearing
ksmbd_tools_pid.

> diff --git a/fs/smb/server/transport_ipc.c b/fs/smb/server/transport_ipc.c
> index e8dfc42a1d081..f7c4851874857 100644
> --- a/fs/smb/server/transport_ipc.c
> +++ b/fs/smb/server/transport_ipc.c
> @@ -1028,9 +1028,12 @@ void ksmbd_ipc_release(void)
>  void ksmbd_ipc_soft_reset(void)
>  {
>  	mutex_lock(&startup_lock);
> +	if (ksmbd_server_configurable())
> +		WRITE_ONCE(server_conf.state, SERVER_STATE_RESETTING);
>  	ksmbd_tools_pid =3D 0;
> -	cancel_delayed_work_sync(&ipc_timer_work);
>  	mutex_unlock(&startup_lock);
> +
> +	cancel_delayed_work_sync(&ipc_timer_work);
>  }

[Severity: Medium]
Can releasing startup_lock before cancel_delayed_work_sync(&ipc_timer_work)
allow an in-flight ipc_timer_heartbeat() to queue a stale
SERVER_CTRL_TYPE_RESET work item?

CPU0                                 CPU1
                                     ipc_timer_heartbeat()
                                       __ipc_heartbeat()
                                         if (!ksmbd_server_running())
                                           /* false: still running */
kill_server_store()
  server_ctrl_handle_reset()
    ksmbd_ipc_soft_reset()
      mutex_lock(&startup_lock)
      state =3D SERVER_STATE_RESETTING
      ksmbd_tools_pid =3D 0
      mutex_unlock(&startup_lock)
                                         ksmbd_ipc_heartbeat_request()
                                           /* fails: !ksmbd_tools_pid */
                                         mutex_lock(&startup_lock)
                                         ...
                                         mutex_unlock(&startup_lock)
                                         return -EINVAL
                                       server_queue_ctrl_reset_work()
                                         <-- queues stale reset
      cancel_delayed_work_sync(...)
  state =3D SERVER_STATE_STARTING_UP

__ipc_heartbeat() does not re-check ksmbd_server_running() after taking
startup_lock, so it logs a bogus timeout error and returns -EINVAL even
when a reset is already underway.  ipc_timer_heartbeat() then queues a
stale SERVER_CTRL_TYPE_RESET that outlives cancel_delayed_work_sync().

If ksmbd.mountd restarts promptly, handle_startup_event() configures
server_conf and queues SERVER_CTRL_TYPE_INIT behind the stale reset.  The
stale reset then frees server_conf.conf[] without clearing
bind_additional_ifaces.

SERVER_CTRL_TYPE_INIT still binds port 445 via ksmbd_netdev_event() and
enters SERVER_STATE_RUNNING with a NULL ksmbd_netbios_name(), causing a
NULL pointer dereference in ntlm_negotiate() when a remote client sends
NtLmNegotiate.

Re-checking ksmbd_server_running() after acquiring startup_lock in
__ipc_heartbeat() and returning 0 when the server is no longer running
avoids queueing the stale reset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179786425054.243262=
.1650776070432167337@whu.edu.cn?part=3D1
