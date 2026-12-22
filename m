Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940724;
	b=4DizUFA2CWCQHG9Mf4IdpiYdRPmRwHUEPwbeFh4QqqrwO/2P915h6agL26tm1S6g4t0t
	 ZFCRInIbz2wA6exxR77nzYQs8DU46qD+oawlY9vWlxm+GumbeGLFsBkwAMWSye7RXG5Gj
	 cdz6giIv9HEBlE13BjbPEEh9NlPdx/XSYiqJn8soTO3ZzBL4C20xWoTgYy6BeBJZbV0Mt
	 bWQ4dSlACXdRhBDZ33tK71G2dKZDkbCg8TOqKzalzZNeWKIkq+tEZwmJiXd9ifTJA0azd
	 T3C4UqPj3Y6cMKQMOXH+e2cXrVm3jRNSAddybMqx4FPAgkkqnNid5U1ciOYmOkpYQPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940724;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=q/Okb04/Ctd6AC+EO5EDj/MTaByd/OJzWOarmoZKjeg=;
	b=YolGCYXPiauZfk/xNBwcuZcwPqntgyjzFx8dIkRVMN39aBHsorn3i9LDyIG0VON9y3jv
	 YSIU+KCLtCvvI53U3nnvQWGdSsK+NALlRcCzfecVdZ9U1L3t8sDiUre2jQh+GfSan5N2L
	 5XUEPea/3i6twD7RaMB18kBZRLr2lSJxKuhJtvlMXAxNY10m/j7fDLZZiiOJGMelpzZh1
	 VKFtoU17X7nscJWNN+xqzkiPXZNUY29LBb4DR8d+eeY7Kb2AqWfsUTpmYSjralE5nGojU
	 EUUb2Y4yGNEQrgrvi3TJkuJOuVOr9tbTChJUZ6n1bENGpJHTHeJ51i47vocO947bXRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SwDj6Swq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27068606A31A
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 11:58:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SwDj6Swq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98EE91F000D9;
	Tue, 22 Dec 2026 11:58:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797940723;
	bh=q/Okb04/Ctd6AC+EO5EDj/MTaByd/OJzWOarmoZKjeg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SwDj6SwqD44QnUVWcznv6c6No6z+wIaurfBUt3U8115M2sF9POhU4Eeq2mR4ozUfM
	 FS4Njmv61MgodWxoDHmwX1OnsTDuVp9c47gau2LSoRDXgrq/FttQFDfOh02LjpG5hj
	 uacuH5jzCTPOH9sxWtLwytsqi4mSPCIxUbaBFeRPcDBKe6OGKXlEcwrP+EoAjRsH8S
	 +kc7Z4qpeWje7WxhDAlQE3vM4X6bkuCFF0s6QTlmI4boof1ztjR5QPcAleB40aLWjo
	 AJLdoaDMMIBKEVyn+PjJMLZ8Wi9MXdplsXUMkhm1JQN61E++bZk6GAvNCpP63PvwV9
	 QZfljTuJgjBoA==
Message-ID: <sashiko-outbox-284234@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ksmbd: check the DACL for the access an overwrite needs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hasan Flayyih Abdullah" <fleyah33x@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261222114810.817-1-fleyah33x@gmail.com>
References: <20261222114810.817-1-fleyah33x@gmail.com>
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
Date: Tue, 22 Dec 2026 11:58:43 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ksmbd: split smb_check_perm_dacl() calls in smb2_open() allow
  DACL TOCTOU
- [Medium] ksmbd: smb2_open() duplicates smb_check_perm_dacl() on common
  overwrites
--

commit fad308ba2670e05df45b9b36938eb5cc200c99bb
Author: Hasan Flayyih Abdullah <fleyah33x@gmail.com>

ksmbd: check the DACL for the access an overwrite needs

This commit adds a DACL permission check for FILE_WRITE_DATA in
smb2_open() when overwriting or superseding an existing file, without
granting that right on the resulting handle.

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index 7539955cc294c..a5995fe585ae6 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c
> @@ -5253,6 +5253,23 @@ int smb2_open(struct ksmbd_work *work)
>  		goto err_out;
>  	}
> =20
> +	/*
> +	 * An overwrite needs FILE_WRITE_DATA even if the client did not ask
> +	 * for it (MS-FSA 2.1.5.1.2). So does a supersede here, which ksmbd
> +	 * implements by truncating, although MS-FSA requires DELETE for it.
> +	 * The handle does not get the extra right.
> +	 */
> +	if (!stream_name && file_present && overwrite) {
> +		__le32 needed =3D FILE_WRITE_DATA_LE;
> +
> +		rc =3D smb_check_perm_dacl(conn, &path, &needed, needed,
> +					 sess->user->uid,
> +					 ksmbd_user_authenticated(sess->user),
> +					 false);
> +		if (rc)
> +			goto err_out;
> +	}

[Severity: Medium]
Can this extra smb_check_perm_dacl() call be skipped when daccess
already includes FILE_WRITE_DATA_LE?

Each smb_check_perm_dacl() call invokes ksmbd_vfs_get_sd_xattr() without
caching, repeating VFS xattr lookups, allocations, NDR decode/encode,
POSIX ACL queries, and sha256() hashing on every overwrite or supersede.

When daccess already has FILE_WRITE_DATA_LE without
FILE_MAXIMAL_ACCESS_LE and FILE_DELETE_ON_CLOSE_LE is unset, the call
below already enforces FILE_WRITE_DATA_LE.  Gating this check or reusing
one loaded struct ksmbd_sd would avoid doubling that work.

> =20
>  	if (file_present && !(req->CreateOptions & FILE_DELETE_ON_CLOSE_LE)) {
>  		rc =3D smb_check_perm_dacl(conn, &path, &daccess,
>  					 req->DesiredAccess,

[Severity: Medium]
Does splitting the DACL check into two smb_check_perm_dacl() calls
introduce a TOCTOU race with concurrent set_info_sec()?

Neither smb2_open() nor set_info_sec() keeps the stored security
descriptor consistent across both calls, so each reads XATTR_NAME_SD
separately.  If set_info_sec() swaps the DACL from D1 (allows write,
denies read) to D2 (denies write, allows read):

CPU0                                  CPU1
smb2_open() [OVERWRITE, READ_DATA]
  smb_check_perm_dacl(WRITE_DATA)
    reads D1 -> allowed
                                      set_info_sec()
                                        ksmbd_vfs_remove_sd_xattrs()
                                        ksmbd_vfs_set_sd_xattr(D2)
  smb_check_perm_dacl(READ_DATA)
    reads D2 -> allowed
  ...
  smb2_create_truncate()  <-- truncates without a single authorizing DACL

Neither D1 nor D2 permits an overwrite open with FILE_READ_DATA, yet the
open succeeds and truncates the file.  Evaluating both the overwrite
right and daccess against one loaded struct ksmbd_sd snapshot would
close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222114810.817-=
1-fleyah33x@gmail.com?part=3D1
