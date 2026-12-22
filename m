Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797905573;
	b=aT+EPIcDdzX4bZuLiougCjskcIfcSLwcY4Lcd2eEG5SRhF0lsfR33F72ssatsqngNpPk
	 EfEN8BNiewr7rNBdYo3OSUBHbigYMXEzkvj+Oub9v5me2v9ocfs0pfK2gEfYDehjqLEVI
	 qnD/uqxsE7u8q2mbVN9unSqywAxqiBRpU55Mcvq1fSMuwfp05468/tlkPatvC65QKtFic
	 tPxkbaFbB3GIvF+fRRASP0m9fgBIsEBKm/Xo3B6wMpwQyFCZKKoWJ/FB9pZ9TgnlOhBzf
	 W/spoGAPTGzmydnBGcbQF+D8PGygUlsyeNNIZ/tpcGjN+6YFZsBTt2uF/8oncVv4Y1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797905573;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=f/ucYVk6F0vwisulYOCAr19EA3cU/tSyFtlq3ocscFw=;
	b=g/93qe42ngsFYh0BVXAUAzf+p7T3z0PyCmjjMkxDHZpJZoyj/XjQ4SQjUe52hohVUAWM
	 zleymjaj8OudocPlgZW2+dogQIt3wC/cqBahjY7odT3QAi84P1Z5J+WI71A11hqB4qLy+
	 Vq31J3sfnH9/G1UnJ4inXOoK7ZtvRY7wL4Wd6bMGNyZxl+Kj+toh//0walB4+Mq58El0U
	 Ss+r3psf/fzer3ao17SeKzwLgppPe+joDP3/MElgjMTF9kjzVXe5xpBRwMmw0kqwIhYYr
	 RwsvmmJ0KtQfmDgZIYX+X5ZGFily0ztg0qKhbgxnQF9rUXK9Hv/51HaXeppP1C8BP1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MJ7Ug/6s";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30CD6606A31A
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 02:12:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MJ7Ug/6s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E91621F000D9;
	Tue, 22 Dec 2026 02:12:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797905573;
	bh=f/ucYVk6F0vwisulYOCAr19EA3cU/tSyFtlq3ocscFw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MJ7Ug/6sLJnMeXzuP5Xe1/vpkkxcwdVbTgMuxDYaEZttd4T4SJk4LYQMXe6dSkt2c
	 0pEAVs3IeiefkJveGfYxZ8aFjPcYDY+6pK0xpMJlO+vMD0w7nHkFNqxHLYJB/LBmo+
	 Ofu85Rf3jX240XqdllsnrEjiHqHm36bORWBMPHYPpgI9SY/55aXgs/RioXV6jblBC5
	 TrdVU8U2f9aVNDpWv9qfMNmy3P6nfoBya/06t2wimZvy2aOZIAayEGXHSp0mxr4M6/
	 ZNCylRVao8mO6Tqnonn/WywmsujRaWwlKKXIQNh/LzCjpsjKKQPYvrTACXYAwG+V0M
	 S3v2YmOY8lWNA==
Message-ID: <sashiko-outbox-283615@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/1] ksmbd: restrict POSIX mode ACEs to actual POSIX
 open contexts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hyeonwoo So" <sid753855@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261222015909.1215-2-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
 <20261222015909.1215-1-sid753855@gmail.com>
 <20261222015909.1215-2-sid753855@gmail.com>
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
Date: Tue, 22 Dec 2026 02:12:52 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ksmbd: smb2_create_sd_buffer() rejects non-POSIX creates
  leaving orphan file
- [Low] ksmbd: Fixes trailer cites unknown commit SHA 818336c6eff7
--

commit e8c6fb7b5f0c855584ae15cc168035ea9960eafc
Author: Hyeonwoo So <sid753855@gmail.com>

> ksmbd: restrict POSIX mode ACEs to actual POSIX open contexts
>
> smb2_create_sd_buffer() unconditionally passes posix_open=3Dtrue to
> set_info_sec(), which allows any authenticated SMB2 client to set
> SUID/SGID/sticky bits on newly created files via the SD_BUFFER create
> context, even without negotiating POSIX extensions.
>
> When posix_open is true, set_info_sec() applies the full 07777 mask
> (including S_ISUID/S_ISGID/S_ISVTX) from NFS mode ACEs. This should
> only be allowed when POSIX extensions are genuinely active.
>
> Thread the actual posix_ctxt from the POSIX extensions negotiation
> through smb2_create_sd_buffer() to set_info_sec(), so the 07777 mask
> is used only when the client has negotiated POSIX extensions.
>
> Tested on ksmbd-for-next at kernel.org
> (commit 14be9d75aaad ("ksmbd: do not overwrite a delivered ipc response")=
).
>
> Cc: stable@vger.kernel.org
> Fixes: 818336c6eff7 ("ksmbd: apply POSIX mode ACEs in security updates")
> Signed-off-by: Hyeonwoo So <sid753855@gmail.com>

[Severity: Low]
The Fixes tag cites 818336c6eff7 ("ksmbd: apply POSIX mode ACEs in security
updates"), which cannot be resolved in the repository.  Should this be:

  Fixes: cb19d0ef4513 ("ksmbd: apply POSIX mode ACEs in security updates")

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index 7539955cc294c..9a3f673200cbd 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c
> @@ -4128,7 +4128,8 @@ static int smb2_creat(struct ksmbd_work *work,
> =20
>  static int smb2_create_sd_buffer(struct ksmbd_work *work,
>  				 struct smb2_create_req *req,
> -				 const struct path *path)
> +				 const struct path *path,
> +				 bool posix_open)
>  {
>  	struct create_context *context;
>  	struct smb_ntsd *pntsd;
> @@ -4148,7 +4149,7 @@ static int smb2_create_sd_buffer(struct ksmbd_work =
*work,
>  	/* parse_sec_desc() refuses a length shorter than the SD header */
>  	pntsd =3D smb2_context_data(context);
>  	return set_info_sec(work->conn, work->tcon, path, pntsd,
> -			    le32_to_cpu(context->DataLength), true, true, true);
> +			    le32_to_cpu(context->DataLength), true, posix_open, true);
>  }
> =20
>  static int ksmbd_acls_fattr(struct smb_fattr *fattr,
> @@ -5480,7 +5481,7 @@ int smb2_open(struct ksmbd_work *work)
>  		if (posix_acl_rc)
>  			ksmbd_debug(SMB, "inherit posix acl failed : %d\n", posix_acl_rc);
> =20
> -		rc =3D smb2_create_sd_buffer(work, req, &path);
> +		rc =3D smb2_create_sd_buffer(work, req, &path, posix_ctxt);
>  		if (rc && rc !=3D -ENOENT)
>  			goto err_out;

[Severity: Medium]
Does passing posix_ctxt here reject non-POSIX creates with -EOPNOTSUPP after
the file has already been created on disk?

When a create request without SMB2_CREATE_TAG_POSIX carries an
SMB2_CREATE_SD_BUFFER with an ACCESS_ALLOWED NFS mode ACE (even without
special bits), parse_dacl() sets fattr->cf_posix_mode =3D true, and
set_info_sec() fails immediately rather than masking to 0777:

fs/smb/server/smbacl.c:set_info_sec() {
    ...
	if (fattr.cf_posix_mode && !posix_open) {
		rc =3D -EOPNOTSUPP;
		goto out;
	}
    ...
}

Because smb2_creat() already created the inode before smb2_create_sd_buffer=
()
runs, err_out returns STATUS_NOT_SUPPORTED without unlinking it.  That leav=
es
an orphaned file or directory with default permissions and no DACL xattr, so
subsequent FILE_CREATE retries fail with STATUS_OBJECT_NAME_COLLISION.

This also contradicts the commit message, which describes falling back to t=
he
0777 mask when POSIX extensions are not negotiated, whereas posix_ctxt chec=
ks
only whether the individual create request carries SMB2_CREATE_TAG_POSIX.

Either mask cf_mode to 0777 on non-POSIX creates in set_info_sec(), or
validate the SD context before smb2_creat() (or unlink on failure) and upda=
te
the commit message accordingly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222015909.1215=
-1-sid753855@gmail.com?part=3D1
