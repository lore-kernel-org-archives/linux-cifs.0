Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099240;
	b=2zy1zxNvtdaSiqwRN+8Lo2P5fPXzc2u7AkHgbEM863ArXJ1bhSJjZ2GOwalrwda8A9MO
	 oYK43WNGJdV4dmKfATIRYyxAEFUGwPttK3fI35s1X5JDWDZV/0dDEdV4fzpbUhc2BZfZO
	 MvVsVjwo0w8+iyU804MSD6ZgnDAu+A3kHy9V4F6qGa3IjDIoCrcToOIQpW2EDPmfw14TZ
	 wRIq9MtQNr/eoQNbeDws0ojSBbv7wNFy+U/U43XWchg4YsaMTjAr+jMSn4Kat5tFGvrB/
	 J8Vx+utFZm7LN/wT8mi8MIgfVB/ZyyP8fdCgy18lGsmCoRn9eu1JjUuYVJKN8QPs4GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099240;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QWXH12p5nrSJs0k0/hOGameuWGgVleVHx4zquicoAAA=;
	b=ZUaSaNBo9+FcH1TOOsaIYGD4a5HGYesXtGDVlRDWcrOhgK8puTuq7L0z85hd8Xz1ptBm
	 0qFp8DiqrtvUGb73C95tpWM5nu/c6Kx4ZGPhwvaL1VMsl3K3SCUFR+zxXwTiGg9jzM1TU
	 +6IHU9ObHClA63MyrSxtdY4YA8w3pUF+gW+B+FFTBXlO6tPfqFMGcIS8XXcXmR3+v2bBJ
	 lkvD3c+eMATvkTzMBcQuk3k3iZDRqVRfkL4/QnHnYHIi/y9gDmVVhYZjois7xdlFG7wzL
	 eEhTjD1wzhI6W88JPhx1FUUyMX4qe30STsh5bQD0eDncJGOIoqajPyf1wpoDerfEiPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GAxoGKOa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42D80606A31A
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 18:13:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GAxoGKOa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD9D81F00936;
	Sat, 12 Dec 2026 18:13:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797099239;
	bh=QWXH12p5nrSJs0k0/hOGameuWGgVleVHx4zquicoAAA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GAxoGKOa3wkPn37m6PpRX9JO2+fcHYsZ0G5b7ZVrKzuq+a+Eh+PeJlpAnfU4qQ2SV
	 J31p/Qkyo/KLL69RAMBt6LhcCmd7d3IftQKTfpoYhAAZPnMnR4BImpPkzf0a7fDXWv
	 U3W/YIkkBXp1m1B2f+9l/3Sdqshms+wMsF7E9JuoUArSFsWo7dG9U/hqWx9In2D9x/
	 h4wXN9FvkOM+aWqD/WQfrs5Kgn5VqaIJX5YsJeHH05J5jyIm7jjxlyLjMJx2xRs72/
	 rs0n0M9qNdMOk+NF5wo9c5CX7XxpYIaknoFaPryk0rJA611I5BHRjF/0SdnHb1iyHk
	 lqw5528AI0+sw==
Message-ID: <sashiko-outbox-265862@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.6.y] smb: client: fix UAF and buffer leak in
 cifs_check_trans2() for malformed secondary T2
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Seong Hyeon" <ihopenre@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261212180623.44264-1-ihopenre@gmail.com>
References: <20261212180623.44264-1-ihopenre@gmail.com>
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
Date: Sat, 12 Dec 2026 18:13:59 +0000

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
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212180623.4426=
4-1-ihopenre@gmail.com?part=3D1
