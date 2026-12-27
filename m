Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798415618;
	b=4rVT4BhQeQj6xmLMBAXEGz54X6Gkw42XBgL/JYJI0Sc1oABf0/eSHd5bZ9Vs7ma8y5pP
	 eP6RF+/brb6ReDd5V1wNrX6F0lmbAg7bNizWFuAZ4EJMe9W5Ka/jNW71ZtDiViKLmXDde
	 e6kXmVYS/IX2RUFmrSHXRmHYXLQai2aSyiMnl1mE4nFRHRY3WhxIBbmSFeXiprTr6A/AP
	 UdAgx6iwwZyhudtjkmkGjcLOuOVWwto0kwnZw8LGtSboxJdI5rsk2Z1mydpgkhndaPmDc
	 7QTpcghNWTByegVE+jOIfjgVb46p84MlZ15N0n/UmfKDfKnKwSUG7dFfr/uygesVvyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798415618;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JL9D+AS4gaEqw3x75YMefj+9ne+THaxLMdjCqB+Sais=;
	b=5mvYEObDbVQy4D0N/Jwv8ylA4TXKLrTHcSdDwCeWgACCMIEmLb0Cw78lqRvhkLN5MoYT
	 EAz/QEwlm0Csnwx1FdQDVaVDsCbDPhImO7lOTRK/1H8/jxAUudKo/SAsr0YjbvK0Dgvb9
	 7sT2FS/2J3uDU3nQyGAh9G+RqutoLpWN+H7F6U7yYHuz3ybqHrCShZ+yfhy59bGVfh6K0
	 hBfTgIabimCAtj3TNXPibzqfNv4Si5XEKjhPONC93md0tp7yzt5AwvezzUnuJKK/WpUlX
	 Ih3LoVcdS10HYSxXL4Bl+wwKZqgm8xAK5tZyfXgQet1PX2Ym2PUKuFqW2LfGtNSg4mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="O9VK/5YF";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18058606A31F
	for <linux-cifs@vger.kernel.org>; Sun, 27 Dec 2026 23:53:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O9VK/5YF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5F181F000D9;
	Sun, 27 Dec 2026 23:53:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798415617;
	bh=JL9D+AS4gaEqw3x75YMefj+9ne+THaxLMdjCqB+Sais=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=O9VK/5YFyxbVs9zT9R/4rdYRFK6MqjJXlTP5d1vENs3JRk/ayTtqWYFWPoCkwP5Bi
	 FJyrB4uFF3glNJsBjwT2vyddQjMK3N8Nr0lH8SbbL4SIZpihorQW9GmEKKq9H+z8Yc
	 kRWtJ00pvL4W+Zt2l42Az5fwur+969NbqaGVojrzNHYek0vtonceKiVtqpxGhYxKi9
	 f29P4ZrKmN8mJylGl0gliVs5zzETyZFxAybOKDnIcGiL2J0j2Tc5HagYhBGEgun/oa
	 FsV1uZcjE8SOqDCGGbgnt8rR1nq8jULBThNMTGoqB8AaABL1vyWUE9eX/PYxL8dOt0
	 KauYYP6TDDAcQ==
Message-ID: <sashiko-outbox-289892@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] smb: client: fix data races in STATS2 per-command
 timing fields
Reply-To: sashiko-reviews@lists.linux.dev
To: "Frank Sorenson" <sorenson@redhat.com>, linux-cifs@vger.kernel.org
In-Reply-To: <20261227234531.1875259-1-sorenson@redhat.com>
References: <20261227234531.1875259-1-sorenson@redhat.com>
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
Date: Sun, 27 Dec 2026 23:53:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] smb: client: u32 truncation and U32_MAX sentinel collision in
  __release_mid()
--

commit 1cd2c31abdff4af64c1ed8f17f10fd1f3dc91168
Author: Frank Sorenson <sorenson@redhat.com>

smb: client: fix data races in STATS2 per-command timing fields

This commit converts server->time_per_cmd[] to atomic64_t and updates
server->slowest_cmd[] and server->fastest_cmd[] with try_cmpxchg_relaxed()
loops in __release_mid(), using U32_MAX as the uninitialized sentinel for
fastest_cmd[].

Link: https://lore.kernel.org/linux-cifs/20261226202046.268131-1-sorenson@r=
edhat.com
Link: https://lore.kernel.org/linux-cifs/sashiko-outbox-289233@kernel.org/r=
aw

> diff --git a/fs/smb/client/transport.c b/fs/smb/client/transport.c
> index ea1f4fe42ee5e..638b9f210ef4c 100644
> --- a/fs/smb/client/transport.c
> +++ b/fs/smb/client/transport.c
> @@ -65,17 +65,23 @@ void __release_mid(struct TCP_Server_Info *server, st=
ruct mid_q_entry *midEntry)
>  	roundtrip_time =3D now - midEntry->when_alloc;
> =20
>  	if (smb_cmd < NUMBER_OF_SMB2_COMMANDS) {
> -		if (atomic_read(&server->num_cmds[smb_cmd]) =3D=3D 0) {
> -			server->slowest_cmd[smb_cmd] =3D roundtrip_time;
> -			server->fastest_cmd[smb_cmd] =3D roundtrip_time;
> -		} else {
> -			if (server->slowest_cmd[smb_cmd] < roundtrip_time)
> -				server->slowest_cmd[smb_cmd] =3D roundtrip_time;
> -			else if (server->fastest_cmd[smb_cmd] > roundtrip_time)
> -				server->fastest_cmd[smb_cmd] =3D roundtrip_time;
> -		}
> +		u32 old;
> +
> +		old =3D READ_ONCE(server->slowest_cmd[smb_cmd]);
> +		while (old < roundtrip_time &&
> +		       !try_cmpxchg_relaxed(&server->slowest_cmd[smb_cmd],
> +		       &old, roundtrip_time))
> +			;
> +
> +		old =3D READ_ONCE(server->fastest_cmd[smb_cmd]);
> +		while (old > roundtrip_time &&
> +		       !try_cmpxchg_relaxed(&server->fastest_cmd[smb_cmd],
> +		       &old, roundtrip_time))
> +			;

[Severity: Low]
Can an unsigned long roundtrip_time of U32_MAX or more truncate
slowest_cmd[] and leave fastest_cmd[] stuck at the U32_MAX sentinel?

On 64-bit kernels, roundtrip_time is 64-bit while old and slowest_cmd[]
are 32-bit.  When roundtrip_time > U32_MAX, old < roundtrip_time is
always true and try_cmpxchg_relaxed() narrows roundtrip_time to 32 bits,
overwriting slowest_cmd[smb_cmd] downward with the wrapped remainder.

For fastest_cmd[], roundtrip_time >=3D U32_MAX never satisfies
old > roundtrip_time against the U32_MAX sentinel, so
cifs_stats_proc_show() keeps reporting Fastest as 0.  An idle
SMB2_CHANGE_NOTIFY request can stay in flight for U32_MAX jiffies.

Clamping roundtrip_time to U32_MAX for slowest_cmd[] and U32_MAX - 1 for
fastest_cmd[] before the loops avoids both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227234531.1875=
259-1-sorenson@redhat.com?part=3D1
