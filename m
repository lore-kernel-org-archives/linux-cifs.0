Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510478;
	b=rUhNODHbGtkyNOg9EdPTFdBM4hc1X6bvL6o9NNxK2wMBdvM0K1HVVM0FT3HoPpVDZ9gw
	 CiWycTZIceL/s0Ndq8lMLh8/SI2oBKf6LqBHSYYjyqkrm0E1b8fde9hVBWmGppft8zJJo
	 XIFo5HkLJWxHpIUFk60FQ1f2tCPw5yaUkr1QEsMl2zuy7K6BLPOCkC6fEeRO5QntLPrh6
	 OAisYUuGF0M5ghcZWlne9O5BUbcndbS9mQZFeUDhOPt5dC32e5tWRgk1q8sacLxyFDBj7
	 zf6XbXAGtaZMou93fYNxR3IvxMv7SYYgHWM17UiOpyENdEovl7+h/BsAQGIRn/+PgkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510478;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=p6qLSiWqB12xCMs5ToM+EZW7jMhriMBDnUQH3M6u0oM=;
	b=zc8ob2ewnC9DsOTu/7YHKzIucfMNrOiGiX5P35SUCsF+6Hrkq1OscYNdSPkwtKcKFgBz
	 5epA5XcdebeK7IFksHWVN0cPgTMn9PSV6fQ3uXgBz31bv2fk7DelaRrGfw7UmEWDbcnt3
	 k54xHK7E5ZGiVCtznM7IdsSJcLGDvsAA6g76oJefNEnfKvEJILIvP75IoLbS3qNcSK76e
	 g6EM9Hvav+wCmbv0hihqJupBtNQjo59cneRCz/GA5HYxvkq6C921FjFKDKHQXIZkb/UtM
	 n5udM6XkWbHPBYmYo0Tjs+v5UONFS9ib+2gATqEbTb0mH+Pi1SwQoBEYCSnUzTCVH8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BUHkSuxV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5998D606A323
	for <linux-cifs@vger.kernel.org>; Thu, 17 Dec 2026 12:27:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BUHkSuxV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 240511F00936;
	Thu, 17 Dec 2026 12:27:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797510478;
	bh=p6qLSiWqB12xCMs5ToM+EZW7jMhriMBDnUQH3M6u0oM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=BUHkSuxV9xjjWZJtii5UiifOSziWKbtbBST9AV3HbZat7J4TNTfNAkeNpfF+k1k4y
	 slB5mc/rprnjN6AV53fA+qii1rtnTKlWnp1yRgpN22c2fyzRPOxKsuAMPD5XAbvRNi
	 ujh2B9x82bhjePiBapH9pSjaoI9A0SraRpxv7AovVxtsQeuoGNzLd7g5tMFWi487CU
	 WkHoDdyCiOs+CxRfrOqNgLGWMtXBprFfEZOLYF3afwPC1b5xMG3j0dC694fwZ8qN5g
	 5gPTFiFECWd/t6CUrWev3EbvAqEWWpcsd/w1jSJM625HEqlpQIfMNiUHEilxWpU5Tv
	 VDoT1iRKktYjA==
Message-ID: <sashiko-outbox-275219@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 3/3] ksmbd: support SMB2 quotas through mountd
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namjae Jeon" <linkinjeon@kernel.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261217120935.302329-3-linkinjeon@kernel.org>
References: <20261217120935.302329-1-linkinjeon@kernel.org>
 <20261217120935.302329-3-linkinjeon@kernel.org>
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
Date: Thu, 17 Dec 2026 12:27:57 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ksmbd: smb2_open_quota() rejects valid create options,
  contexts, and leases
- [Medium] ksmbd: uncached quota probe errors cause wake_up_all() convoy
--

commit 45592c67738b335fcb895934c869a24b48b4c91a
Author: Namjae Jeon <linkinjeon@kernel.org>

ksmbd: support SMB2 quotas through mountd

This commit adds SMB2 user quota query, enumeration, and limit update suppo=
rt
through ksmbd.mountd over Generic Netlink, including per-share quota probe
caching and batched IPC commands.

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index 8174a7ae82645..78b72ba2be5f3 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c

[ ... ]

> @@ -4246,6 +4263,21 @@ static struct create_context **smb2_create_context=
_slot(struct smb2_open_context
>  	return NULL;
>  }
> =20
> +static int smb2_quota_context_error(struct smb2_open_contexts *ctx,
> +				    struct create_context **slot, u32 len)
> +{
> +	/* Only MxAc accepts an optional timestamp. */
> +	if (slot =3D=3D &ctx->mxac)
> +		return ctx->mxac || (len && len !=3D sizeof(__le64)) ? -EINVAL : 0;
> +	if (slot =3D=3D &ctx->qfid)
> +		return ctx->qfid || len ? -EINVAL : 0;
> +
> +	/* FILE_OPEN ignores initial attributes on the quota file. */
> +	if (slot =3D=3D &ctx->ea || slot =3D=3D &ctx->sd || slot =3D=3D &ctx->a=
lloc)
> +		return 0;
> +	return -EOPNOTSUPP;
> +}

[ ... ]

> @@ -4764,6 +4799,65 @@ static int smb2_handle_app_instance_id(struct ksmb=
d_work *work,
>  	return ksmbd_close_fd_app_instance_id(work, old_fp, closed);
>  }
> =20
> +static struct file *smb2_open_quota(struct ksmbd_work *work,
> +				    struct smb2_create_req *req,
> +				    const struct smb2_open_contexts *ctx)
> +{
> +	const struct path *path =3D &work->tcon->share_conf->vfs_path;
> +	u32 off =3D le32_to_cpu(req->CreateContextsOffset);
> +	struct file *filp;
> +	int rc;
> +
> +	/* SMB2 servers must ignore synchronous I/O create options. */
> +	req->CreateOptions &=3D ~(FILE_SYNCHRONOUS_IO_ALERT_LE |
> +				FILE_SYNCHRONOUS_IO_NONALERT_LE);
> +
> +	if (!ksmbd_user_authenticated(work->sess->user) ||
> +	    test_tree_conn_flag(work->tcon, KSMBD_TREE_CONN_FLAG_GUEST_ACCOUNT))
> +		return ERR_PTR(-EACCES);
> +	if (le32_to_cpu(req->ImpersonationLevel) > le32_to_cpu(IL_DELEGATE) ||
> +	    !req->DesiredAccess || (req->DesiredAccess & ~DESIRED_ACCESS_MASK) =
||
> +	    (req->ShareAccess & ~(FILE_SHARE_READ_LE | FILE_SHARE_WRITE_LE |
> +				 FILE_SHARE_DELETE_LE)))
> +		return ERR_PTR(-EINVAL);
> +	if (req->CreateDisposition !=3D FILE_OPEN_LE ||
> +	    (req->CreateOptions & ~FILE_NON_DIRECTORY_FILE_LE) ||
> +	    (req->FileAttributes & ~FILE_ATTRIBUTE_NORMAL_LE) ||
> +	    (req->RequestedOplockLevel !=3D SMB2_OPLOCK_LEVEL_NONE &&
> +	     req->RequestedOplockLevel !=3D SMB2_OPLOCK_LEVEL_II &&
> +	     req->RequestedOplockLevel !=3D SMB2_OPLOCK_LEVEL_EXCLUSIVE &&
> +	     req->RequestedOplockLevel !=3D SMB2_OPLOCK_LEVEL_BATCH))
> +		return ERR_PTR(-EOPNOTSUPP);

[Severity: Medium]
Does smb2_open_quota() reject valid SMB2 create requests for the quota file
with STATUS_NOT_SUPPORTED?

smb2_quota_context_error() returns -EOPNOTSUPP when slot is NULL, rejecting
unrecognized create contexts that MS-SMB2 3.3.5.9 requires servers to ignor=
e.
It also rejects lease contexts, and smb2_open_quota() rejects
SMB2_OPLOCK_LEVEL_LEASE despite accepting legacy oplock levels.

smb2_open_quota() also rejects CreateOptions bits that MS-SMB2 2.2.13
requires ignoring (such as FILE_OPEN_REQUIRING_OPLOCK) and
FILE_OPEN_FOR_BACKUP_INTENT_LE used by Windows quota tools.  Finally, it
rejects non-normal FileAttributes even though FILE_OPEN ignores them.

[ ... ]

> diff --git a/fs/smb/server/transport_ipc.c b/fs/smb/server/transport_ipc.c
> index c108828262381..c0a8f24b40bac 100644
> --- a/fs/smb/server/transport_ipc.c
> +++ b/fs/smb/server/transport_ipc.c

[ ... ]

> +	req =3D ksmbd_ipc_quota_alloc(work, &share->vfs_path);
> +	if (IS_ERR(req)) {
> +		ret =3D PTR_ERR(req);
> +	} else {
> +		req->command =3D KSMBD_QUOTA_PROBE;
> +		ret =3D ksmbd_ipc_quota_request(work, req, &resp, deadline);
> +		kfree(req);
> +		/*
> +		 * A caller's permission or signal error says nothing about the
> +		 * share. Back off on a daemon timeout only if this request did
> +		 * not spend part of its budget waiting for another probe.
> +		 */
> +		cache =3D !ret || ret =3D=3D -EOPNOTSUPP || ret =3D=3D -ESRCH ||
> +			(ret =3D=3D -ETIMEDOUT && !waited);
> +	}
> +	mutex_lock(&share->quota_probe_lock);
> +	if (cache && generation =3D=3D ipc_quota_generation()) {
> +		share->quota_probe_status =3D ret;
> +		share->quota_probe_generation =3D generation;
> +		share->quota_probe_expires =3D jiffies + QUOTA_PROBE_CACHE_TIMEOUT;
> +		share->quota_probe_cached =3D true;
> +	}
> +	share->quota_probe_inflight =3D false;
> +	WRITE_ONCE(share->quota_probe_seq, share->quota_probe_seq + 1);
> +	mutex_unlock(&share->quota_probe_lock);
> +	wake_up_all(&share->quota_probe_wait);
> +	return ret;
> +}

[Severity: Medium]
Can uncached errors in ksmbd_ipc_quota_probe() trigger a wake_up_all() conv=
oy
and repeated Netlink probes on every FS_ATTRIBUTE_INFORMATION query?

do_quotactl() returns -ENOSYS on filesystems without quota ops (such as tmp=
fs
or overlayfs), yet cache omits -ENOSYS.  ksmbd_ipc_quota_alloc() also retur=
ns
-EOPNOTSUPP on idmapped mounts before cache is set, so idmapped shares never
cache the negative result either.

Because smb2_get_info_filesystem() calls ksmbd_ipc_quota_probe() on every
FS_ATTRIBUTE_INFORMATION query, concurrent queries on such shares wake all
waiters via wake_up_all(&share->quota_probe_wait).  The waiters contend on
share->quota_probe_lock and run sequential Netlink probes until the timeout.

Caching -ENOSYS, checking is_valid_mnt_idmap() upfront, and using wake_up()
when the result is not cached would avoid this convoy.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217120935.3023=
29-1-linkinjeon@kernel.org?part=3D3
