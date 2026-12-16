Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419084;
	b=MO29hRvW+qe3ZtlwmXTpJV22SUQjA31u5v4YsSa3YJZutdjTHp4jTZVvotbFoFuIzFyF
	 5+yflINFGFPza3owEa7l5Mdkk5WKsMoE4Qo8uShXRgfaDYRo260tn/rLfNUZ3DRZlrqN5
	 fBpYp/YY39Yfftiu2g/OskVEje5TZdJ3Me7THcW30cLTDr40DdQ6i9WnCJSLbV70tPE8o
	 DlqBTKr2HfKPM+eERmA8hqpPiHhb8Lsu/6cdfjAkisLHmspjOe3vsSbYONdTvtEZSEGQF
	 X+86xHXBBhPHuWBUsFLenM4pFDTOW0v9LqPPr2kINnlnjgHNPuR2UtieNcX4ykyhV8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419084;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RgWIC7Y7V5ot8knjEYpcoBurxxeGWkvDDAjoyo7efhk=;
	b=J2Ro8Y+jyaAevQX5/5zOluS8NJFwk8EFgDbPHuYX1ezOxz/joW9Z3QV9A9q5Zd9BImI5
	 yQIeVvSfIXIjjQpXhOvvzG4PIO6ihe3YJzkBoOVV9TTf2goFGRpMKjFT96xO0tG9xLqVQ
	 lU6Ih0UMXsOc7dBnyold7ll7sluQhnZpKTRCVS8TaxXJVo4ZuScXOws8Hx8m8SYBVwHoP
	 MBoBv7m0Faxumbm4HhLANV6Xtx6IVKz3ymFiAna9Coyp7yCcTw4yIH78hfnokNX7HYf8U
	 mwVvA5c3HmauZtRF6FPGSS9UPIdKCnA4yk7LY3NrRFKf2FU0kpWirN85oP62xL1K2ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nLx8eHwH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D122606A31F
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 11:04:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nLx8eHwH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2D191F00936;
	Wed, 16 Dec 2026 11:04:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797419084;
	bh=RgWIC7Y7V5ot8knjEYpcoBurxxeGWkvDDAjoyo7efhk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=nLx8eHwHqUHeCeYoNQIyCMK5eEbqWjBD4lpDTb9txfySQgELh2jrcvQ69HWsLdqN5
	 ius22gJm4ltjQMztwNwt6vHVwtXcXomZ2Jzwwrge/qUqMIvjY/g27AHOBcRtdyINnn
	 xvml7orzshF6jT0X/tlfv6STI2LTkETdiRWFf4avw9QwHLaukuzU4JMzaukZqMI/IZ
	 Vq7q50+W/S7o5KIww0klEIqOrEnkGBIe8XyK2amfKfqP4yeXSJGCdfzlzjfFh4Pt4i
	 3RmrtaT0XLakUwQY62q+4UOPg1nWXBlvTsE4DhaCWKQUctc/aZ6TF0fCGrOQDYu1qy
	 qv03iLIgO1rEA==
Message-ID: <sashiko-outbox-272837@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 15/23] smb: client: soft mounts only wait until a
 reconnect attempt failed locally
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Metzmacher" <metze@samba.org>, linux-cifs@vger.kernel.org
In-Reply-To: <8e0119c1b50be16f267e97c58425f6d4e544922c.1797416283.git.metze@samba.org>
References: <cover.1797416283.git.metze@samba.org>
 <8e0119c1b50be16f267e97c58425f6d4e544922c.1797416283.git.metze@samba.org>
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
Date: Wed, 16 Dec 2026 11:04:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] smb: client: cifs_reconnect_failed() spuriously wakes
  hard-mount/IPC waiters
--

commit 80209161c628979ee257ae85fae7d46204cd0e9c
Author: Stefan Metzmacher <metze@samba.org>

smb: client: soft mounts only wait until a reconnect attempt failed locally

This commit counts reconnect attempts that fail due to local network errors
in server->reconnect_local_failures and wakes server->response_q so soft
mounts stop waiting once a local reconnect failure occurs.

> diff --git a/fs/smb/client/connect.c b/fs/smb/client/connect.c
> index 6a8350e29e6ea..8fae41ee0c089 100644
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
Does this wake_up_all() on server->response_q spuriously wake hard-mount and
IPC waiters every 3 seconds during a local outage?

Both smb2_reconnect() and cifs_reconnect_tcon() wait on server->response_q
before taking ses->session_mutex, so all tasks blocked on a hard mount or
IPC share sleep there together.

Because reco_wait_done() returns false when tcon->retry or tcon->ipc is set,
every 3-second local failure wakes them all to contend on response_q.lock
only to re-sleep, even when no soft-mount waiter is present.

Tracking active soft-mount waiters or using a separate waitqueue would avoid
waking hard-mount and IPC waiters unnecessarily.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797416283.gi=
t.metze@samba.org?part=3D15
