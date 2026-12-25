Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798209285;
	b=KejR/7ZIIBmh4KphYRYbWaUeG1+Qzb/6fvyc5sKJ3LYpEw0E8cr1hRW3zdzLPQ+furbl
	 eYU2yO6tvVkduPVHpd6Q8iLzf33lwR7UQli3lNoqEN8SU5EltFxogx8xLcDmKPS1jZe0g
	 v5HR0ZRSbmd42AgNjKEfvqo/FFWvjTvwEZHVkleHh6/p55SDQyodd9UQV0ymXkMwGtONO
	 uZRzt17oo5GmZpNWD6ZQI2Ue6MVepxo/jEP+n6yOuLKGMcInHD4BW1zuPRvn3uGDTPCwV
	 gJyk19oqSifW79TFqSVJtdq5y6hHdLLTPiMwlpD33Ahy7VzdDXwgN1PRQ7TUjLsblgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798209285;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XXuHQO2JN/ElTteZyhdd66E5RN2mA51XlHzkjGplKFs=;
	b=llDxfzXdf8Nt8HRtSiEQ7iZZIfjOWFqT95xzWHvJdGgH74x+5WXp0PsCQo8ICVyuUcMg
	 LRMYwhzKmHhrFRk4C5KoeZ7KDx5DaFuxNHZRjKw4AVJDLLBKJtn+2I1Og0qwC7fux21og
	 iMdnR7zTTYSTtG7z189rjc8y1Hnb9Oynusx567ZIgV4PYFVoj6AS+VpsLaXGaTGn62uLH
	 9D7xV9qFPFplgHlt8TFO/PC7Iju9kSCluFwQFr1CausoDkyIjN0SF3RpW74PBdli2u9y5
	 ow5AfvCPO/5jjyxw0ARYZhhmU+0AU3bvTzl4Y/ozf4/snGVmJt6hVLZqw3lh0INBW8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SR5XPk8y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 290C9606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 14:34:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SR5XPk8y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3D521F000DA;
	Fri, 25 Dec 2026 14:34:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798209284;
	bh=XXuHQO2JN/ElTteZyhdd66E5RN2mA51XlHzkjGplKFs=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=SR5XPk8yFiZBvAA0hdWjifN1IUcLxBCZ97c71bGwTHiYpgKxerZe/3X/EzY0plzXF
	 75hwXX8ZHFp1PW8BcqwE2wYgRMBQSt4iakJRzFou8iLZFXOHcIWIUO49gpN7MyCQzN
	 Wd4zY5gFqFBH9Nke4ytQUoNw+c0ndyhyYF9m/mg/Rb/f4JBMC9WohzaxA55qsOZ788
	 6Zz/8nE77LZYAdr64csb3aZycXjQRa7eDlclSyxziwOH5L7xXfIM0TlCtrkQl2Q0g4
	 O4YSlwBU5G+DIlxtviZ9U9gilxb/3uejgRSC+JLaPQUPN9vFzN7jh/23XUuY8vbBGx
	 4GVa4ZXHjmrjA==
Message-ID: <sashiko-outbox-288318@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 3/3] ksmbd: support SMB2 quotas through mountd
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namjae Jeon" <linkinjeon@kernel.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261225141750.55994-3-linkinjeon@kernel.org>
References: <20261225141750.55994-1-linkinjeon@kernel.org>
 <20261225141750.55994-3-linkinjeon@kernel.org>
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
Date: Fri, 25 Dec 2026 14:34:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ksmbd: uncached -EPERM/-EACCES in ksmbd_ipc_quota_probe()
  serialize IPC
--

commit 7019cc00f45bb2f2516bc71de8078a093daab0bf
Author: Namjae Jeon <linkinjeon@kernel.org>

ksmbd: support SMB2 quotas through mountd

This commit adds SMB2 user quota queries, enumeration, volume state
queries, and limit updates via ksmbd.mountd over netlink, with per-share
probe caching and per-open scan serialization.

[ ... ]

> diff --git a/fs/smb/server/transport_ipc.c b/fs/smb/server/transport_ipc.c
> index c108828262381..2ce7a3d96fb2a 100644
> --- a/fs/smb/server/transport_ipc.c
> +++ b/fs/smb/server/transport_ipc.c

[ ... ]

> +/* Keep request-specific failures out of the share's retry cache. */
> +static bool quota_probe_error_cacheable(int err)
> +{
> +	switch (err) {
> +	case -EACCES:
> +	case -EPERM:
> +	case -ECANCELED:
> +	case -ESHUTDOWN:
> +	case -EINTR:
> +	case -ERESTARTSYS:
> +	case -ETIME:	/* Deadline expired before sending. */
> +	case -ENOMEM:
> +	case -ENOSPC:	/* No free IPC handle. */
> +		return false;
> +	default:
> +		return true;
> +	}
> +}

[ ... ]

> +	} else {
> +		req->command =3D KSMBD_QUOTA_PROBE;
> +		ret =3D ksmbd_ipc_quota_request(work, req, &resp, deadline);
> +		kfree(req);
> +		/* A waiter may have sent its probe with little time left. */
> +		if (!ret || ret =3D=3D -EOPNOTSUPP || ret =3D=3D -ENOSYS ||
> +		    ret =3D=3D -ESRCH || (ret =3D=3D -ETIMEDOUT && !waited))
> +			cache_timeout =3D QUOTA_PROBE_CACHE_TIMEOUT;
> +		else if (quota_probe_error_cacheable(ret))
> +			cache_timeout =3D QUOTA_PROBE_RETRY_TIMEOUT;
> +	}

[ ... ]

> +	if (cache_timeout)
> +		wake_up_all(&share->quota_probe_wait);
> +	else
> +		wake_up_interruptible(&share->quota_probe_wait);

[Severity: Medium]
Can excluding -EPERM and -EACCES in quota_probe_error_cacheable()
serialize concurrent FS_ATTRIBUTE_INFORMATION queries into a netlink IPC
convoy?

Both errors can be persistent daemon-wide or share-wide failures: Btrfs
quota ioctls return -EPERM when ksmbd.mountd lacks CAP_SYS_ADMIN
(handle_startup_event() only checks CAP_NET_ADMIN), and
check_quotactl_permission() returns -EACCES under LSM denial.

Because smb2_get_info_filesystem() probes on every FS_ATTRIBUTE_INFORMATION
query, leaving cache_timeout at 0 skips caching and wakes only one waiter.
Concurrent queries then serialize behind share->quota_probe_inflight into
sequential netlink round-trips, risking 2-second probe timeouts under load.

Caching -EPERM and -EACCES for QUOTA_PROBE_RETRY_TIMEOUT would let
concurrent volume attribute queries share the negative result instead of
serializing on IPC.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225141750.5599=
4-1-linkinjeon@kernel.org?part=3D3
