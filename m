Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008711;
	b=SoW1DCOQbRkvgSJQnj7ZQ8JY4i2Nw3Z+rNRYAMP1wxvgJF+9rYVvvrWM/tCt/aSp/wEx
	 zM8StE3pRsLhEqAxnVcn/7YD/x0S3pJtJ8IVE12Vrdui0XYBTTtXPg7nOUigz5dbt+Gvx
	 IJXKfao7+UlNH6BxKGiG23NrSKu+ZDZ9Gce1rhWdtz7P78QlqGG3AfIrfeDWQiXgjGt6b
	 5A7NwSD4c2DvzNyro4WJiB8mV6h0N5zVglwtns+ObPspGdsktk87ZiBCPQgG94LAkkjxm
	 OgmzRdIATuzGevys//MmsjyTwmcGOiGFdY66OGVyGNWs+mxq9vzWXQvwfedJhugvsUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008711;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nlq5ycD0hSV2gAprGwhdR3xewYUP60mrAEmlqUEnogo=;
	b=Ef8HsnI7WlP/NzfO8IHUx1P/0WtQbYHaUpRMHY8FK4istp7Uzb18JDHI+GYx2nG+jbMK
	 dwcdZoSFac0Uvuo0rYaMLGT6oTwoFm30c3DM9LCxu253aTEF8KWbNM61bouvt3nEwkqgd
	 Yp1Cwykax/2ykiSHcb4TAs6ZIvwcfEB7g18kdw8HFa8ymFBQ/Od6lTadM/qtThEqktQeN
	 GvKGBdeUrOLOzIVmU4SUKiuCn2yiUzfO91aLA0KbBX8ldrF4lJ2G4UrStnd9/2WP1TWM3
	 vIZrqJkd6VgCJxnYehQS8kISyUlMEHsG8a2mQ0PemNKNGWskuRP9PbeaiV4pqAJuFkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="EAOz1/3E";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 777FF606A325
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 17:05:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EAOz1/3E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2665D1F01563;
	Fri, 11 Dec 2026 17:05:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797008711;
	bh=nlq5ycD0hSV2gAprGwhdR3xewYUP60mrAEmlqUEnogo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=EAOz1/3EnNOnRxaSAAHNDPmHUeNCHJSUepCh+tFMRDlkUGNeEF4hnZ1XEHdfMZHBf
	 6wv5rGaTUtqUsej5NzwS10bHny2oXG5EBzOWmjq6VD5AdQgsIS60Z9jV9E1YC0EksO
	 FQ3tnIWGjfSHSAC0iYdiPrXICtlbgmpI5nLtxO8d/lSKYkTgBLDUN8D5Q4GIn63A6m
	 441qkN+UE2EKpsSloDLJ6a2g4vIiG38kMcx26SAIEXEmq4bnDKZVKBlJpT8Yc9z69K
	 /HNrNbuVeMPWOYtDNZM0Ibqc8ErUcp7oiaasUFYZJBVbuVZg8wF6qmZvsXh4uuSoEk
	 X3gCa3cS9Do9g==
Message-ID: <sashiko-outbox-264053@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 10/10] smb: client: don't drop own exclusive lock
 when testing for conflicts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paulo Alcantara" <pc@manguebit.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261211162743.1077989-11-pc@manguebit.org>
References: <20261211162743.1077989-1-pc@manguebit.org>
 <20261211162743.1077989-11-pc@manguebit.org>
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
Date: Fri, 11 Dec 2026 17:05:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] smb: excl_lock_same_range() skips server probe for unpushed
  locks
--

commit 0c07c2d0ba8e2f61ba649761c284167699268812
Author: Paulo Alcantara <pc@manguebit.org>

smb: client: don't drop own exclusive lock when testing for conflicts

This commit skips the server lock probe in cifs_lock_test() and reports
F_UNLCK when the file handle already holds an exclusive lock on the exact
same range, preventing the probe from releasing the handle's own lock on
the server.

> diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
> index c03a11544a61f..68780cdfad069 100644
> --- a/fs/smb/client/file.c
> +++ b/fs/smb/client/file.c
> @@ -2253,6 +2253,19 @@ cifs_find_lock_conflict(struct cifsFileInfo *cfile=
, __u64 offset, __u64 length,
>  	return rc;
>  }
> =20
> +static bool excl_lock_same_range(struct cifsFileInfo *cfile, __u64 offse=
t,
> +				 __u64 length, __u32 shared_type)
> +{
> +	struct cifsLockInfo *li;
> +
> +	list_for_each_entry(li, &cfile->llist->locks, llist) {
> +		if (li->offset =3D=3D offset && li->length =3D=3D length &&
> +		    !(li->type & shared_type))
> +			return true;
> +	}
> +	return false;
> +}

[Severity: Medium]
Should excl_lock_same_range() check li->on_server before skipping the
server probe?

Locks cached by cifs_lock_add_if() while cinode->can_cache_brlcks is true
start with li->on_server set to false.  If cifs_push_locks() later fails
to push them to the server, it still clears cinode->can_cache_brlcks,
leaving those locks in cfile->llist->locks with li->on_server false.

In that state the server does not hold our exclusive lock, so another SMB
client can hold a conflicting lock on the range.  Skipping the probe
causes F_GETLK and F_OFD_GETLK to report F_UNLCK and hide that remote
conflict.

Note that cifs_relock_file() sets li->on_server via push_mand_locks()
while holding only down_read_nested(&cinode->lock_sem), so reading
li->on_server here under down_read(&cinode->lock_sem) would also need
synchronization against concurrent relocks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211162743.1077=
989-1-pc@manguebit.org?part=3D10
