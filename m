Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182249;
	b=Ha3Y8bdvIJq3LEWyyo89N6KY8GaT0qMpULgVwzjS27ThBPh/pOFhr+d3ChJsmv4kpj5T
	 HgCEo1SmVIgHTafSIfWOjnghMmFewKxuNP7ajrd7iSQT08i1z2VUrSuE/QLqiWVdOW/OD
	 eqCvT2DlowKtae+59xHH1N74WSP9LhqXnidArNpsETdWfKp9Qr7DTAvUasyYjAHDlwwkE
	 JyqGUoz9fHY+ioHSpkvk9gCwtSnRRM03zl3Ifj+ZBxlY8WBb1RO/HZSTq6pTX865oIytb
	 HJ4tWcw+YljgdPDYaslmJfKqH4QI5ZBarMkennq5TzFHRVq+KHEWz4WXYqblVE03Iig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182249;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oI0hbSMb8jMTTHx4wbfISs/VUrybmYeW1cCzd+LqWOU=;
	b=ZaRbzuifwSSkuh9TSGoUAimWE3HPQLZb8sb9EU5pGZhBTwCwpYQK64Uzxucy+KwXQnmi
	 2UY0gh6f49ABcymvsdDmVpPkGf6O+4FVOtKT4xgSkHdeK8Vcpg/0TuGPehJgVfwiGPgja
	 ILx8RQjjO5eb++tzGUevs2cax52Z4BrEPUeSc0M9dIooI9CqMWU3612dbScsVjv5gspak
	 qZ5NpiJV6rbRWnf2/GLNUHM5llBR4POMEdZNP9zvIkrfy0Aa3aMqAtExJgNPLnm3phnas
	 gc/Drxpcr9JON6C5f8C0H1TFdjVXBY66k9mJZ7VUhgppuLK21Ej8QFTKup/Wmgnzh1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hE/yS0+S";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BADC1606A6A6
	for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 17:17:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hE/yS0+S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 401AF1F00936;
	Sun, 13 Dec 2026 17:17:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797182249;
	bh=oI0hbSMb8jMTTHx4wbfISs/VUrybmYeW1cCzd+LqWOU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hE/yS0+SfvWXB4qEx4iOPLdrqVb7tyhT2XROinb//saXcUwLCJqkI+E7GTZCW2Bta
	 wcTd1xa4DYZONdV+d1/xvMi87KbQjVQ89mVkmp4Sgzj1kbWpdaezkZtNFJpEWyEGdk
	 fW79DrWp1jziAJkV7Nd/31BDeWXiyquamCgJapnxqvgItlJkKEEw45qzKUBRSJzxsu
	 m4ISJciREcsg975M+/j1AxedJ5pECySvUIaQCfrObeCiPIsErbIRo94AaoCimUNM5Z
	 3kObO3f55v3J1OxnRhlEymL+Rxz9XaRTOiLrXuuOLsxfy9Agjz22DT/ocaDE3ziLuN
	 m1KTxAdUxWzDA==
Message-ID: <sashiko-outbox-267050@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] smb: client: bound encrypted transform length to the
 received PDU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Shao" <shawnq1@163.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261213170412.632111-1-shawnq1@163.com>
References: <20261213170412.632111-1-shawnq1@163.com>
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
Date: Sun, 13 Dec 2026 17:17:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] smb: client: Fixes trailer cites wrong introducing commit
  c42a6abe3012
--

commit 44019e841285dc8252a9de2eaadd212064f1b46f
Author: Shawn Shao <shawnq1@163.com>

> smb: client: bound encrypted transform length to the received PDU
>
> The SMB client derives an encrypted transform PDU length from
> OriginalMessageSize. In cifs_demultiplex_thread(), smb2_next_header() runs
> while server->pdu_size still holds the received RFC1002 length. The caller
> then replaces server->pdu_size with the advertised transform length before
> smb3_receive_transform() checks it, so that later check does not bound the
> advertised length against the received frame.
>
> For a large encrypted READ response, receive_encrypted_read() uses this l=
ength
> to allocate a folio queue before validating the AEAD tag. A short frame c=
an
> therefore trigger a very large allocation. Reject a transform length larg=
er
> than the received PDU in smb2_next_header(), before returning it to the c=
aller.
>
> Fixes: c42a6abe3012 ("CIFS: Add capability to decrypt big read responses")
> Signed-off-by: Shawn Shao <shawnq1@163.com>

[Severity: Low]
Does the Fixes tag cite the right introducing commit?

In c42a6abe3012 ("CIFS: Add capability to decrypt big read responses"),
smb3_receive_transform() still bounded OriginalMessageSize against
get_rfc1002_length(buf) before dispatching to receive_encrypted_read().

The bug was introduced by 8ce79ec359ad ("cifs: update multiplex loop to
handle compounded responses"), which added smb2_next_header() without
checking server->pdu_size and made cifs_demultiplex_thread() overwrite
server->pdu_size with next_offset before calling receive_transform().

Should this be updated to:

  Fixes: 8ce79ec359ad ("cifs: update multiplex loop to handle compounded re=
sponses")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213170412.6321=
11-1-shawnq1@163.com?part=3D1
