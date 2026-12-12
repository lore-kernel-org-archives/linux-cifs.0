Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099810;
	b=ssOgB2KafAFSLCjxSyo+7Od3Nj1oLR2xYLC5tFw+AowI6+XIa2kdZGopLIiNhniaAq8+
	 HV7dIrg6ngWiOvGxbwyupD2S/yssSO7NSXsEr1e+J17Wr0JRe/M5xuWZHOlu05jHt0bLI
	 DtGR5teH354vTr3Qh11Wcy+792dRfX9/G5jsUCCGs03PK6TbQ5b5xCFW7wX7XQ8t+l7X1
	 RPv/Yg+IgLIL+/W+cE44qJ/tIJoT40g0Gjvxc7FcFAU/588ipBnIJJ/U7g0bxlBy84mer
	 xjsnXvcDtP0Xjiorn4btAG+iS27ci2pTSxIQb0UIBWz4KjyCqb7De7Qs8rLcOQwXRlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099810;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dWVtAZ9xIYaLfYU5dQePSwjkjXOr1U8j/Csa+0afPyI=;
	b=PrDWGyLI0D07mvpm87znrdC7wzHyhrxqieoDsIals0neEWhQ1KEbRl7H2zrUSibUXj/c
	 P1Ba3iCr/LwueXAdoJM/IkEf4K9aMT5HwnE6cirnbgrW3Wl1UK9RmoCOvOO4papFsd49N
	 rFuStednjLiQdPCj3boC9BfKZc6NJz7gtTT3VAqv5PB7tiFkG8HOTC2Zni1cyNWmYbsDt
	 VQ2B5ujKD2AX+GwMEr9T/EJfjMq8yv46+7b8iO/b027uJAQWeqZm0b/ByytA1m3eW7imt
	 Onid/a1lX0iMOxULvVXIEd00QQ6TbJg9iISDJevtVO/Mnkc+oXV1I9WzG9aWXpR8tNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N3sEE+UE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7E7C606A31D
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 18:23:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N3sEE+UE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 432D41F01562;
	Sat, 12 Dec 2026 18:23:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797099810;
	bh=dWVtAZ9xIYaLfYU5dQePSwjkjXOr1U8j/Csa+0afPyI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N3sEE+UEMxX7H3upGKXw4ls335A7tGVe4snblAcO2rTG7GWOyq5Y4v1+gYvRHapxU
	 aRmBZ4/67S38jEFGNPnkurFZDjVjszThxuhvh++X8VoGkc04xpq3vIJVzk7KBCDOcT
	 x9jM/mnVdjkMMRJcLiUYiNH6vVwvo0DLkSCwCPBVch1Fkb2iAI8AUPsOPIL1FgM/YL
	 /FW0/BW0yNuC2aoegOaCqks4CqzDlZoxBy4+R8chON5lqou/jxz6wN8iwFOiOvpHuz
	 +XqlnaQ5wcE2AsP8BcYpfzC/yvI+8/4MlHQmx/NlKM87CrU7vme9umDePLIbLhmeqi
	 5goaLPADDJSvw==
Message-ID: <sashiko-outbox-265871@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.12.y] smb: client: fix UAF and buffer leak in
 cifs_check_trans2() for malformed secondary T2
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Seong Hyeon" <ihopenre@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261212181712.59062-1-ihopenre@gmail.com>
References: <20261212181712.59062-1-ihopenre@gmail.com>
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
Date: Sat, 12 Dec 2026 18:23:29 +0000

> From: Frank Sorenson <sorenson@redhat.com>
>=20
> commit 730d0bb19507b9e19c2fe5343109ac618e2fbce5 upstream.
>=20
> When a valid primary TRANSACT2 response has been received (mid->resp_buf
> set, mid->multiRsp true) and a subsequent secondary response causes
> cifs_check_trans2() to return false -- either because the SMB header is
> invalid (malformed !=3D 0) or because check2ndT2() rejects the PDU --
> handle_mid() overwrites mid->resp_buf with the new buffer (leaking the
> primary buffer) and, because mid->multiRsp is set, skips the
> server->smallbuf/bigbuf NULL-out.  When the user thread frees
> mid->resp_buf, server->smallbuf or server->bigbuf is left dangling; the
> demux thread reuses it for the next packet, resulting in a use-after-free.
>=20
> Combine both early-exit conditions and, when mid->multiRsp is already
> set, abort the pending transaction inline: set multiEnd, call
> dequeue_mid() with malformed=3Dtrue, and return true so handle_mid() exits
> without touching mid->resp_buf or the server buffer pointers.
>=20
> Fixes: 316cf94a910f ("CIFS: Move trans2 processing to ops struct")
> Cc: stable@vger.kernel.org # cifs_check_trans2() is in smb1ops.c on kerne=
ls < 7.0
> Signed-off-by: Frank Sorenson <sorenson@redhat.com>
> Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
> Signed-off-by: Paulo Alcantara <pc@manguebit.org>
> [ Backport: cifs_check_trans2() lives in smb1ops.c before the SMB1 split,=
 and dequeue_mid() takes (mid, malformed). ]
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212181712.5906=
2-1-ihopenre@gmail.com?part=3D1
