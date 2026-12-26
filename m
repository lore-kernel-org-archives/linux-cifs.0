Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798246481;
	b=houESR0Tdciq+58pL2oFd4p2gzAnmvsjmSfzrCiCzZwD1Zv0H88Jdqpv7gL7T455jRY/
	 zu5Kmiehwv/LjkarXQgo9u88qJ3KwDcc1TDGkboril0+ytGwP/M3gfooptZ+Nm7nsb75q
	 75+bKLl5QlyMvGlrrT+HI465kBHvQlJJBESCDvxXe9kApglKxMD9YQuNQXO2FBDPYQel9
	 ez+fT6dJVT5TA91xBVQjciRWz/HPQnMhwfTvSGy/z5BOJa3lS2Ndll930HSdNL63yxgBx
	 GooUYUft+e08hjzV17dwJystdLoJOiu3iCVtAtclRQ7A+314Qgxgl19pBsbXTNYMrCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798246481;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XsviXGUghzbEJhDPZzxVQJFx3weN12Y02E2bhiahV8I=;
	b=Rbior7f0W+vSYNfv0PeFaPdi2Zh7i2POHwGeVA6GyiKEX7qt+zrEjQf9DZCbZ8I9/gmX
	 CfurcgJ2s4Q06f3+Ag55e4ndZF6nB6eUA5P+NI50sz+oqokeojVXL9OUq3JoB2znJ7iDi
	 +hPQpTg65vhPdwCpXZW7R/sreYhzSzXyNaq2SgQRAI12H25L0sjoy+WB97sz3aT81z99K
	 bknGv1zspBghFlLWj1fp3EwgH2uPNYr5Gp9crjPJ3Er5i9PE3dObadgc8mcvzXMhoCLDg
	 tyjXgh2BwBlLB4xtUoKQhY+thXbfzy4s/jJJBchh7Lz6i4my20kgmrXYovRIbzl5c/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H0SHY6wi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF0AB606A31A
	for <linux-cifs@vger.kernel.org>; Sat, 26 Dec 2026 00:54:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H0SHY6wi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D8C31F000D9;
	Sat, 26 Dec 2026 00:54:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798246480;
	bh=XsviXGUghzbEJhDPZzxVQJFx3weN12Y02E2bhiahV8I=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=H0SHY6wiprqNtUoUIniSvh4RWtzaOJPGrZ89qj1sW0WX+DTTZYBSsNmwqXCz45dNi
	 36/cyWnRZkwGXqZHqpFjbuDjnCuIXy3IBDgMT+n28Z16NalNOiuuqmV/N3BfYTSwuJ
	 riLHYIRnl6nLZlBbCG+tzNyjxNr+xfSk+Adik8ivomfvFq7/xLOySSDrMk48AmP0yI
	 dy/2SRvLFEIbDuG8arZFMncS4wTjIExiDRyBI1aiainrJ8D/Ciugrha9SViKOvgxXV
	 WjER1KJ7pbqEUljjwL++4O9gG8Z1pZrLdxIvQtRciM2uQrXxAbOUPsSxX0hik+788a
	 cRpqLsCeerDMg==
Message-ID: <sashiko-outbox-288574@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 3/3] ksmbd: support SMB2 quotas through mountd
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namjae Jeon" <linkinjeon@kernel.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261226003701.96383-3-linkinjeon@kernel.org>
References: <20261226003701.96383-1-linkinjeon@kernel.org>
 <20261226003701.96383-3-linkinjeon@kernel.org>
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
Date: Sat, 26 Dec 2026 00:54:40 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ksmbd: ksmbd_ipc_quota_probe() caches waited -ETIMEDOUT
  share-wide
- [Medium] ksmbd: FS_ATTRIBUTE_INFORMATION swallows quota probe cancel
  and shutdown
- [Medium] ksmbd: wake_up_all() stampede on permission errors in
  ksmbd_ipc_quota_probe()
--

commit d5187cf804abd9d71291b8609cc3fd86976a231b
Author: Namjae Jeon <linkinjeon@kernel.org>

ksmbd: support SMB2 quotas through mountd

This commit adds SMB2 user quota queries, enumeration, volume quota state
queries, and limit updates via ksmbd.mountd over Generic Netlink.

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index 0226d09a48df9..f282fe8bbcb1c 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c

[ ... ]

> @@ -8549,6 +8741,8 @@ static int smb2_get_info_filesystem(struct ksmbd_wo=
rk *work,
>  		if (!(fa.fsx_xflags & FS_XFLAG_CASENONPRESERVING))
>  			attrs |=3D FILE_CASE_PRESERVED_NAMES;
> =20
> +		if (!ksmbd_ipc_quota_probe(work))
> +			attrs |=3D FILE_VOLUME_QUOTAS;
>  		info->Attributes =3D cpu_to_le32(attrs);
>  		info->Attributes |=3D cpu_to_le32(server_conf.share_fake_fscaps);

[Severity: Medium]
Should FS_ATTRIBUTE_INFORMATION propagate -ECANCELED and -ESHUTDOWN from
ksmbd_ipc_quota_probe() instead of ignoring the error?

If a client cancels the request (or the connection enters
KSMBD_SESS_NEED_RECONNECT) while the quota probe is in flight, this path
still completes with STATUS_SUCCESS and FILE_VOLUME_QUOTAS cleared, which
clients may cache as quotas being unsupported.  Propagating those errors
also needs smb2_query_info() to map -ECANCELED and -ESHUTDOWN for
FS_ATTRIBUTE_INFORMATION so they do not fall through to
STATUS_INVALID_INFO_CLASS.

[ ... ]

> diff --git a/fs/smb/server/transport_ipc.c b/fs/smb/server/transport_ipc.c
> index c108828262381..14a341974c152 100644
> --- a/fs/smb/server/transport_ipc.c
> +++ b/fs/smb/server/transport_ipc.c

[ ... ]

> +		/* A waiter may have sent its probe with little time left. */
> +		if (!ret || ret =3D=3D -EOPNOTSUPP || ret =3D=3D -ENOSYS ||
> +		    ret =3D=3D -ESRCH || (ret =3D=3D -ETIMEDOUT && !waited))
> +			cache_timeout =3D QUOTA_PROBE_CACHE_TIMEOUT;
> +		else if (quota_probe_error_cacheable(ret))
> +			cache_timeout =3D QUOTA_PROBE_RETRY_TIMEOUT;

[Severity: Medium]
Can a waited -ETIMEDOUT still be cached share-wide here in
ksmbd_ipc_quota_probe()?

When ret is -ETIMEDOUT and waited is true, execution skips the
QUOTA_PROBE_CACHE_TIMEOUT branch and falls into
quota_probe_error_cacheable(ret), which omits -ETIMEDOUT and returns true.
That caches the timeout in share->quota_probe_status for
QUOTA_PROBE_RETRY_TIMEOUT and wakes all waiters to fail with
STATUS_IO_TIMEOUT instead of letting a waiter with a fresh deadline retry.

[ ... ]

> +	if (cache_timeout)
> +		wake_up_all(&share->quota_probe_wait);
> +	else
> +		wake_up_interruptible(&share->quota_probe_wait);

[Severity: Medium]
Does wake_up_all() cause a wakeup stampede on share->quota_probe_wait when
mountd returns -EACCES or -EPERM?

Cached -EACCES and -EPERM results only apply to the same session and tree
connection, yet quota_probe_error_cacheable() sets a non-zero cache_timeout
for them.  With N concurrent sessions on a share (for example after mountd
reconnects and earlier sessions are unknown to the new daemon), each
failing probe wakes all remaining waiters from other sessions, causing
O(N^2) wakeups and contention on share->quota_probe_lock.  Waking a single
waiter for -EACCES/-EPERM would also need a waiter that consumes a
same_connection cached error to relay a wakeup before returning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226003701.9638=
3-1-linkinjeon@kernel.org?part=3D3
