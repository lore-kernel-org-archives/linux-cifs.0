Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798763901;
	b=Lc0SyNQZowP6K5KZ5gR6RA+/2dLJ5+njN0hpz2TDzwDsOWCHJhUqukhQCX+lmeVhCYpQ
	 vhlIuZIgWCx/m4V4dG0CtLRLGZXx+nGjMRwWxhK97arhIXeonz5MuDtYE3pI8lwFCdN3j
	 Zw/2P7x3a2Ut29Eby5jxLCd5ms5RVGgJ4OHMvx4r/vo42fm+uIRBtT7tMZp0ZwVd4e+7m
	 5l1i4L/LJTiK7vp6zFFVseRQwF5cRpxpkBDtcrbfat0HCP05bAHdUYS/SyvCrVzThEVSE
	 riyHDqugzLH5qiwyCQlCQWoQ1r32iMQoXs/gRWS5sHGlmCdtoQ5Zjh0AwOjo5Z0r7Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798763901;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Rk8ahfcZO57qoTnWTh6/05NAxYbrSKxjLNjGrZ9tzok=;
	b=kVfgYYv9DwSeu/0gHbFkqTcA9vIPb1c15S9POBDsSe2+mFS48AAK4rwuGmLDVVDRPNQv
	 B0v5iMwnWXo6UbFhO0dwvfRcy8njQ5OJVD3axmrv7cF1DQsWEWsd1eoGX6X4uRgimR35+
	 mmQ2k5GtyICcc6yqeT6k3Db0+mwWNYHUndgGoK3aTVjDau0vzoKqQxz83FV516tsdBSNW
	 N5bBspTIFviRxBg+iwEXhIiMSUHB8+rgKpsRhBD1LJeTQA5Wrl7XC8HAvarkCKUVxVmw2
	 3xKqYg2VxTkY2gZdGyaC0dreZqEaTgoyqFSZylVfurxefKbLg6PQ4QaLzO9k4UYgPmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HjuLXTPf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24C10606A31F
	for <linux-cifs@vger.kernel.org>; Fri,  1 Jan 2027 00:38:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HjuLXTPf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B9491F000C4;
	Fri,  1 Jan 2027 00:38:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798763900;
	bh=Rk8ahfcZO57qoTnWTh6/05NAxYbrSKxjLNjGrZ9tzok=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HjuLXTPfUa0bRqDVipbQ1gYzymME0GcC6KYhYHiQl31RNC/HvKlkAu+npZfQr3Nhh
	 HOWyCl1ZsEWPif7WjleWPXAU1qCj+KbGYbQ/S67Fl01sUfcaQiyMoRijgALqP09NC6
	 F1itMugZflbjrW6zyMdFglppnS2rRgi2fd5KsyPCIriJj3JiNbfwW2aJhTavtQtVvb
	 ZBewng2zViJPpbClT+EtvMK59j9fp7cvpA+UcgbWROAlReFx8ftJcT3Y7lw4aOpk9B
	 bMvxS6asmBSAmyRO/29jI4RhxLMAjRwykhjJJg9jeu1aaigI9/Q3Qfrg2/QSmsakhU
	 KVz8C4JF4ePRA==
Message-ID: <sashiko-outbox-294395@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] smb: client: fail SMB1 writes that report more bytes
 than were sent
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?T3JrdW4gRW1pbiBTYXLEsQ==?= <sariorkunemin@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20270101-smb1-write-overlarge-v1-1-f09de1c00fca@gmail.com>
References: <20270101-smb1-write-overlarge-v1-1-f09de1c00fca@gmail.com>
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
Date: Fri, 01 Jan 2027 00:38:20 +0000

> cifs_writev_callback() masks the byte count of a WRITE response with
> 0xFFFF if it is larger than the request, for old OS/2 servers, and then
> returns it as the result.  The count can still be larger than the
> request after the mask, for example 0x8002 for a 5-byte write.
>=20
> cifs_write_subrequest_terminated() uses that result to work out the end
> of the write, so the remote file size and i_blocks, and for direct
> writes the zero point, are moved past the data that was sent.  netfs then=
 hits the "Subreq excess
> write" WARN and clamps the result, but only after that.  A malicious or
> broken SMB1 server can do this with any write.
>=20
> Commit f834c81f108f ("smb: client: do not let the server grow a write
> subrequest") fixed the same count in smb2_writev_callback().  Fail the
> SMB1 write with -EIO in the same way.
>=20
> Fixes: 3ee1a1fc3981 ("cifs: Cut over to using netfslib")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Orkun Emin Sar=C4=B1 <sariorkunemin@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101-smb1-write=
-overlarge-v1-1-f09de1c00fca@gmail.com?part=3D1
