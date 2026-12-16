Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437376;
	b=edFjYahflpj6wM5pU4ySTUnybffwy2nZ3lefM31e0JAJuuk24CjXgkAK2aZWjrTbJT8r
	 TacJGFY1VT8RDUPRcYeeC4paHq9WDXMfjkSePyDa6ELQUjLh99p6LKASPsiY1yFbM9wvM
	 ZDXhr5biIrY/SrOaYOXnm/Foyu6SDUx/UUwJ3gobIj30WhOLCx3Zyt8IkmDegY5+EqnHz
	 lg2j5pUWQ3M0Y155A0FnBGD+kQKFXuPFI7R6LnlIiG91ZyS8UGKzi1aeY8KXLOiX9LmUR
	 Vr7O3454LuKvXgSuWgkEZn7LJJa1QaZA5ykXmICUks0lt+NOdqCVa0C/KEVdkh3E3Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437376;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bb+rBpdc14PAo9bahK4lgYt/krwv9Y5bFZQUrL9F6yM=;
	b=G+C4iYKPoq/d0gnurY8HyB/hCzgk+XD/O5bNEj2F1V31PZCo2ugqir6Dr/jF0eDN3wud
	 BPA/qogGB3jG4Eqg8xwWmWUQEhEOrYYU2dIM6OUYSRutCTlsP41rV//3w2v+qGui1KbFX
	 Npa0qDBYGjkx62KBebN7QToH4o98akjcuU9/fSUIyYn6botdZep27hsPMVRh1DjpbD4+a
	 nJNPm36IfoPE7Di4hYXzVu8LTJNJVMh4gNV/SAiHdKTCzQvMwM98qXX55mo3Y3KJc5Wgv
	 8iuVh7CbTfdJWo5mKR31fNEUTnRD8xtLhG48KX9qmBvBciSISsElmV70xQSySJWyrSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="joPj/G5L";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C519A606A324
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 16:09:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=joPj/G5L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DC191F01565;
	Wed, 16 Dec 2026 16:09:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797437376;
	bh=bb+rBpdc14PAo9bahK4lgYt/krwv9Y5bFZQUrL9F6yM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=joPj/G5L2PCmfuJfdeaKxTPn1UFtyseEyXMl0JxpuCbbTKHwnCe3mQWoVJqIcnCVT
	 FwUYprhF3TAxm0yIonHKQCyAPZztQECzPfjbGHKsw8hYVTGuuSKvXc3XWmSt/Y+gQ5
	 dt4vHGcpTaVtGjjGeUjhqvjwIfTXCUy4/jDFsksZ32M1N9zSeg1wIehkCm6gZr7Zzp
	 LAEfhtb+U01XRrYV9SqJ8RnzvL97WpYdPAItdAO1b6KQ5OP0/t2LC6RRO0MgKTRjkI
	 g2xoS+lKERxeczk9fjp7bHahFhykmR0pTuoiKjys0hFZNeEbkzZM5NRHGYINxRgq4S
	 P7bpudsV8R8vw==
Message-ID: <sashiko-outbox-273422@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] ksmbd: destroy the request workqueues after the
 transports are stopped
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261216155404.897670-1-sashal@kernel.org>
References: <20261216155404.897670-1-sashal@kernel.org>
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
Date: Wed, 16 Dec 2026 16:09:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ksmbd: request workers can call ipc_msg_send() after
  genl_unregister_family()
--

commit aa4bd7dcb1a2c0cf8611dc742115496d89eaa9ca
Author: Sasha Levin <sashal@kernel.org>

ksmbd: destroy the request workqueues after the transports are stopped

This commit moves ksmbd_workqueue_destroy() in ksmbd_server_shutdown() to r=
un
after ksmbd_ipc_release(), ksmbd_conn_transport_destroy(), and
ksmbd_proc_cleanup().

> diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
> index b3d22883d8396..b55fe69177f78 100644
> --- a/fs/smb/server/server.c
> +++ b/fs/smb/server/server.c
> @@ -791,7 +791,6 @@ static int ksmbd_server_shutdown(void)
>  	WRITE_ONCE(server_conf.state, SERVER_STATE_SHUTTING_DOWN);
> =20
>  	class_unregister(&ksmbd_control_class);
> -	ksmbd_workqueue_destroy();
>  	ksmbd_ipc_release();
>  	ksmbd_conn_transport_destroy();
>  	/*
> @@ -800,6 +799,7 @@ static int ksmbd_server_shutdown(void)
>  	 * Keep the procfs tree alive until these entries have been removed.
>  	 */
>  	ksmbd_proc_cleanup();
> +	ksmbd_workqueue_destroy();

[Severity: Low]
Can in-flight request workers now call ipc_msg_send() after
ksmbd_ipc_release() unregisters ksmbd_genl_family?

Before this change, ksmbd_workqueue_destroy() drained handle_ksmbd_work()
before genl_unregister_family(&ksmbd_genl_family).  With the workqueues
destroyed later, ksmbd_ipc_release() leaves ksmbd_tools_pid non-zero and do=
es
not wake waiters in ipc_msg_table:

rmmod                            kworker
ksmbd_server_shutdown()
  ksmbd_ipc_release()
    genl_unregister_family(...)
                                 handle_ksmbd_work()
                                   ...
                                     ipc_msg_send()
                                       genlmsg_unicast(...)
                                         <-- unregistered family ID
                                     wait_event_interruptible_timeout(...)
  ksmbd_conn_transport_destroy()
    stop_sessions()              <-- stalled for 2s on conn->r_count

If a worker calls an IPC helper such as ksmbd_ipc_login_request() while
ksmbd.mountd is still running, ipc_msg_send() emits a unicast netlink messa=
ge
with the unregistered family ID, and ipc_msg_send_request() blocks for
IPC_WAIT_TIMEOUT (2 seconds) waiting for a reply that can never arrive.

Clearing ksmbd_tools_pid in ksmbd_ipc_release() (as ksmbd_ipc_soft_reset()
does) and waking pending ipc_msg_table waiters would avoid both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216155404.8976=
70-1-sashal@kernel.org?part=3D1
