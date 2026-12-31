Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798729161;
	b=aHjR9ciN+/FzAvfqw8nwn7ZHjg8m/+9gUD0oiwV6nSLrR2SzmX2oRpGaLBJK8ZRFyJ8U
	 nSbqhl0iqAjsQbRPkJH452Yk50GKtBS0Hd9r+mmy3BeYYGC4QZAeRKEpeXIJ8y5Hmb8cT
	 DTvuoUPs55beCXRiHvYzys0dJM96x6D3wMnWGopNG9tHI76YdYFMya2Qt5JUGdF2rqf9E
	 EbSVnY0jFJLCmnciqS9r96oEA6l862SfjltuOiKTRn2ybnkvkGjrPm0pVpADZRAmh8Rap
	 gWRc6bJGaOwP8VMXfPDLvxhzwYM6YRBNL4P1PEuO9DU7+ODeCBuZOAaSXBFCpPRGuTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798729161;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=y4vK7mH84U4VIojqRhnmQxiL5yXHA4ffF2m9dY2KSn0=;
	b=dX3pve2nQYODXt7bBHYDS1VG3PfzWeZp4OvjO6eC+Nr4Bjx2pWoLx7oQBMeD5uddGVCn
	 jhJlAnUVyns+Bnk0Pfwflr7oec5Pk/2lQvbedb0E9DeycAMyCSwnKRJRGt2R3xKww7rPJ
	 TXs8tpiZ1UFOKY5eX7xFpDbjoNlBZmz8b3GWIPqYl0hH3v5Q7/qNklcOyRfyswVOhwDC6
	 v1Jv/+Icws+Jc+qinovWL5g6Jw8d5hcjhUFGrNC+IIdHRzSgl9HzV6WyZzyFs/A+DcgDf
	 R1rGCUTBv5951mFEONLKzDHPC/V+0ytPbBBNcIayfbw4CDyAqgjnWYA2gUOOi6Nn6EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=hRmyMoVY;
	arc=none smtp.remote-ip=185.70.43.20
Received: from mail-4320.protonmail.ch (mail-4320.protonmail.ch [185.70.43.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B150B606A684
	for <linux-cifs@vger.kernel.org>; Thu, 31 Dec 2026 14:59:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B150B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=hRmyMoVY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798729158; x=1798988358;
	bh=y4vK7mH84U4VIojqRhnmQxiL5yXHA4ffF2m9dY2KSn0=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=hRmyMoVY6L4VBG0eV755KgY7O1aTm/gFTnzVv9udBcRxLtohW4nYrRplmoLhTsiVj
	 5bXeOeT+YSV65AYWNNLegBUMHEbS36hTvpVSrNAc9xMDTmqOkJCLVeWvHUXrf3Xy4m
	 ZDTTCWVBzIledcYynmDVbYoFBtDaQg9Br30Py6rk/VmSwS+JYGv20YzvXho0PQ/74L
	 j/FKnEy0w8j6HiHbMzzuikMDshfgBN98gPNXUs482EH/1IHOGAgFc5HW0toKPQaO48
	 Zu0x1kStjs0ILmSX9gBgeQOMS0yAZ6bOpt52Tc0NG8GBAGnCkx1At+xAYjwZvyOuMM
	 VX+xfyA+7N8Xw==
Date: Thu, 31 Dec 2026 14:59:10 +0000
To: Ian Bridges <icb@fastmail.org>
From: Miroslav Cimerman <mc@raidlab.org>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, ChenXiaoSong <chenxiaosong@chenxiaosong.com>, "Christian Brauner (Microsoft)" <brauner@kernel.org>, Al Viro <viro@zeniv.linux.org.uk>, linux-cifs@vger.kernel.org
Subject: Re: [PATCH] ksmbd: make write-through opens sync their writes again
Message-ID: <UHyLAEs4xL2fA0gDFGI7L-kNI0LMeJbTf5c2_xia7liKy0qlqZKJtfUEBQJNlaF56l9dzgjrRHRW1LLf8sxDZnh2SIlbRCOnPmAn_GjP2VQ=@raidlab.org>
In-Reply-To: <20261231022715.1341409-1-icb@fastmail.org>
References: <20261230012945.2467333-1-mc@raidlab.org> <20261231022715.1341409-1-icb@fastmail.org>
Feedback-ID: 232820807:user:proton
X-Pm-Message-ID: 1162620de3eb4752178225b9ebe4f7fc8d4045ad
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Ian,

thank you for your comments and testing. I had a feeling that this
solution was too simple to not break something else :-)

Ian Bridges <icb@fastmail.org> wrote:

> A client can turn write-through off again with FileModeInformation, but
> nothing here clears O_SYNC. The server then reports write-through as off,
> and with the patch all writes on that open stay synchronous.

I will handle this in v2.

> This makes every write through the file synchronous, also those that ksmb=
d
> does internally in small pieces. I saw three effects of that:
> [...]
>=20
> As an alternative approach, could ksmbd leave f_iocb_flags alone and
> decide this for each request? smb2_write() would set writethrough also if
> fp->coption has FILE_WRITE_THROUGH_LE. Zeroing, filling holes and the cop=
y
> would sync once before the reply and return the error of that sync. That
> would cover the FileModeInformation case too, since fp->coption follows
> the client. I am just thinking aloud here and have not tested this.

Thanks for the proposal, this is a lot more clever. This should fix the
points you listed, but I would not sync in case of filling holes, as
they read zero after a power loss either way (the sparse attribute clear
waits for the writes of the zeros). Are you okay with that? Just want to
make sure before I send a v2 to save a roundtrip.

> One problem remains with either approach. This is from smb2_write():
>=20
> =09else if (rsp->hdr.Status =3D=3D 0)
> =09=09rsp->hdr.Status =3D STATUS_INVALID_HANDLE;
>=20
> There is no case for -EIO before it, so a failed sync is answered with
> STATUS_INVALID_HANDLE. This is older than the patch, but plain writes on =
a
> write-through open now get there. With cache=3Dnone the application sees
> EBADF instead of EIO. With caching the Linux client takes the handle for
> stale and sends the write again. On a hard mount write() did not return
> until the disk worked again.

I will handle this in a separate patch, which I will send in a v2 series
with the other points addressed. Will send it soon hopefully.

Thanks again for the comments,
Miroslav
