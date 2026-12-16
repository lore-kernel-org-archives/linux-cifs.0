Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455833;
	b=I7V1K6AquBPO1pztdovCfgC3P1U8tYi6kSDQtGHsEFGxKCdJ0TxVoJjE286fh1lPNb58
	 n2/m9pHWdBaZavgj1t3QOuil7we4R0E757165GWpbVr+D7T0HJESeFhBqRhGsjduPqEME
	 bLlZFuf5zFPqd6uRDKOdM925nP2OGJkMD/0fXohYNK/EXTd9R94M1AWWTG4LcEaS3hNqN
	 ddni5IChq+tNH7ZNXXnNmXU21e3bzgjP4HSdtE1YWnf5mHQAFNFjnDVI7SpmgFujrPxBn
	 EttUNY1RSNdGtVqrVgYlE5H5jC6ZRmQTDKv8rUWF3NhyUza/DB5fgWoK9iSG8z3yKLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455833;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EqIhOxVLyNiZQdEUS+B8eLGaYoMEWbE6EUz+ME7+bYE=;
	b=y09DwAFwC/2wpviaH+XImKbreBgCERf4yJcRPTIiulxkvfm64B7XGcKKc3ofV5NEZVFN
	 OYySZRFAUPRwGx98iTCof5h/vn/2VjlPQwbT6Iop0PwV5c2u3AWeW/Z5WjXuHy5oYgZtE
	 emJEgVfC52acZtu/h4CM6/WGgIyQDsx5BMzGmMcvjD2e9RDtDZh/3Dh6rcaVakFdbfLSt
	 xTaMhY4CqRG9RbY8gTeDGRLs/mQoHzrXI6HpIm0RxyL+xKAFDld7SpZ3gPGrTslIf3wcL
	 PKEx6dtJVMKmDh4d1+lNuV6eoP8VR5nDDM/vwmTmuFm4HA/Sul3QQxTbKlKksl3Vizg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iPL+eevS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFF77606A321
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 21:17:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iPL+eevS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2210E1F01565;
	Wed, 16 Dec 2026 21:17:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797455833;
	bh=EqIhOxVLyNiZQdEUS+B8eLGaYoMEWbE6EUz+ME7+bYE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=iPL+eevSkXx0LczbTDb8DajVt/BZmJjquMl28ho8VZoNmbBGduUcOlYAVwY5NiKuN
	 TVe/7yP6VRpbDYkEdswnudDcSoVELCxbHwE49jEKkEbAuFci9EOw91muh3M1bOlZ8b
	 Ay5fxctGVyhCwMYRO126tX06NfE2MkvtwGIkbQ6Rk0AnN55LevminFj92t0evyRdIN
	 aVEcGvfdJEzQGZkjtzUfI429gZwpeLfofQHoU7/1EqKVpmZDLGRfghMOiihr1KcHAH
	 K8zYeCuOzd/hqftgISPcgmE2UiXTJ+bEkLXHiQCVBYtwnOOklWe6OEnPiQF0DsSlEn
	 1cKWjNTb5saEA==
Message-ID: <sashiko-outbox-273924@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 16/24] smb: client: soft mounts only wait until a
 reconnect attempt failed locally
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Metzmacher" <metze@samba.org>, linux-cifs@vger.kernel.org
In-Reply-To: <41a87170aed17b429b854e3dc651dc9aec31702c.1797453368.git.metze@samba.org>
References: <cover.1797453367.git.metze@samba.org>
 <41a87170aed17b429b854e3dc651dc9aec31702c.1797453368.git.metze@samba.org>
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
Date: Wed, 16 Dec 2026 21:17:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] smb: client: cifs_reconnect_failed() spuriously wakes
  hard-mount/IPC waiters
--

commit 50108b287ce87e677fcbb1e18694471b4a6ee3ec
Author: Stefan Metzmacher <metze@samba.org>

smb: client: soft mounts only wait until a reconnect attempt failed locally

This patch counts reconnect attempts that fail due to local errors in
server->reconnect_local_failures and wakes server->response_q so that
requests on soft mounts stop waiting instead of blocking for the full
reconnect timeout.

> diff --git a/fs/smb/client/connect.c b/fs/smb/client/connect.c
> index cd1248e1a3da4..a51fcf56d9559 100644
> --- a/fs/smb/client/connect.c
> +++ b/fs/smb/client/connect.c

[ ... ]

> +static void cifs_reconnect_failed(struct TCP_Server_Info *server, bool l=
ocal)
> +{
> +	if (!local)
> +		return;
> +
> +	/*
> +	 * Not only cifsd, SMB1 also reconnects from cifs_check_receive()
> +	 * in the context of a request.
> +	 */
> +	atomic_inc(&server->reconnect_local_failures);
> +	wake_up_all(&server->response_q);
> +}

[Severity: Low]
Can this wake all hard-mount and IPC waiters on server->response_q every 3
seconds during a local outage, even when no soft-mount waiters exist?

Both smb2_reconnect() and cifs_reconnect_tcon() call
cifs_wait_for_server_reconnect() before acquiring ses->session_mutex, so ma=
ny
tasks blocked on hard mounts or IPC shares can sleep on server->response_q =
at
once.

In reco_wait_done(), the reconnect_local_failures check requires !tcon->ret=
ry
&& !tcon->ipc, so every woken hard-mount or IPC waiter evaluates it to fals=
e,
contends on response_q.lock, and goes right back to sleep.  Tracking active
soft-mount waiters or using a separate waitqueue would avoid these wakeups.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797453367.gi=
t.metze@samba.org?part=3D16
