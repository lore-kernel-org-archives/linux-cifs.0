Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516969;
	b=HLLxSoentebBDJerMQApJlwsUzo578l6cJkgKbAb2eHkOUiL6qeg/TFrIlD9LJ8wgi/Q
	 rq5pErSnN5yl8lEgfcyxfOhF0mmT055/z/uTCjB6NDSqsRhN27urAdprnu6CsUh3jiGSR
	 iD5GVRTJ3AnTq1tCkACzNbQrTen/kjQvqoAp/D/f4DACDRBK/kJEehln+lMhRB95n6EmW
	 FLYG+xO3BBrNlD1/ywYBI8iu5fJBmli3xtdovKOZ6rkbNVQVnitHX0woIJvUksJWcws6x
	 H90FSAqwsrDAlpQKiRixfP/bK76XabiYBJ1gAi4Fb2wSNHEMfTrKsCIi0u4/S2+6Dvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516969;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fNTFfkoB2+fAOH8M5d3nRQrd2MElYqjQ/A3sivSoSFY=;
	b=uFmP8A+GxJSoolOyUbcPI3eOxO9L5a8VFkkWJ9owWkutss5rKqx1losDtFPmtWAWQkaO
	 kYY2/36jykiwE5NGF7vBcaNKj6wGqBUDIWLl/+KNmc4RV/mRv8khW2Ve0IM1tQm98OprO
	 G5w8+IQsAu1R2UsJVMd9YDZbb+x8Wmwdn3hp9do95WKvAWs6sVub9W7Q2+UJbdaEHEUD+
	 XceVr44WVISaDx4DOdqK/wsi5tBotF5m5MMQgxxkKijeVsghdP9gvgPSEd5YE6BzLzMIi
	 YLqMho4EvWIP1PtcCRlCu2ZgCZyvceuJ/iI985EBZp9OZPPt/NeERYcc6OO8q5lKQaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TkOQPc44;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7A83606A323
	for <linux-cifs@vger.kernel.org>; Thu, 17 Dec 2026 14:16:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TkOQPc44
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A06C1F00936;
	Thu, 17 Dec 2026 14:16:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516969;
	bh=fNTFfkoB2+fAOH8M5d3nRQrd2MElYqjQ/A3sivSoSFY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=TkOQPc44X1ksZqRhcVvem2DBWD07o7ork/4ipd1il68qUx/EYoPgti4YnnWsSh3mG
	 VzFxHFGepKYS8cfmO61YCFpOJMTGUDsrisDRj8VPdk4MeTzjMFHEdIIr9+8remaEXc
	 JDtB0Y25qQqGoVyHupaufGCI/WJm5QZWJnm9xlJD7gUCn3i/N7VWbFhqyh3x3wK8Yh
	 tQ7vz59CRbyLiV4Iz8yV6Op0SSQxcsIcLX3s3wEaadR50qvF0o6tCvWmye+URJucSi
	 9MWY40fr77fRX9UGeTcfsFc67ZuJcjwk99mkSIekdTHQJiKj2Wd3eOlrDEFmGbuQtM
	 9Sw3Y0AYCkcgw==
Message-ID: <sashiko-outbox-275462@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 1/3] ksmbd: use file credentials for writes and copy
 operations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namjae Jeon" <linkinjeon@kernel.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261217140223.337686-1-linkinjeon@kernel.org>
References: <20261217140223.337686-1-linkinjeon@kernel.org>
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
Date: Thu, 17 Dec 2026 14:16:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ksmbd: smb2_ioctl() masks EDQUOT and runs copy fallback on
  duplicate extents
--

commit 2b411d2cf4e6f2007ab9e17258f5899321e26f45
Author: Namjae Jeon <linkinjeon@kernel.org>

ksmbd: use file credentials for writes and copy operations

This commit drops CAP_SYS_RESOURCE from non-root filesystem credentials,
uses the open file's credentials for writes, write-through syncs,
copychunk, and duplicate extents, and maps -EDQUOT to
STATUS_QUOTA_EXCEEDED across create, write, set-info, and copy paths.

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index da42fab68feb1..6fbe3a3301ac8 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c

[ ... ]

> @@ -12867,6 +12879,7 @@ int smb2_ioctl(struct ksmbd_work *work)
>  			goto dup_ext_out;
>  		}
> =20
> +		saved_cred =3D override_creds(fp_out->filp->f_cred);
>  		cloned =3D vfs_clone_file_range(fp_in->filp, src_off,
>  					      fp_out->filp, dst_off, length, 0);
>  		if (cloned !=3D length) {
> @@ -12880,6 +12893,7 @@ int smb2_ioctl(struct ksmbd_work *work)
>  					ret =3D -EINVAL;
>  			}
>  		}
> +		revert_creds(saved_cred);
> =20
>  dup_ext_out:
>  		ksmbd_fd_put(work, fp_in);
> @@ -12908,6 +12922,8 @@ int smb2_ioctl(struct ksmbd_work *work)
>  		rsp->hdr.Status =3D STATUS_NOT_SUPPORTED;
>  	else if (ret =3D=3D -ENOSPC)
>  		rsp->hdr.Status =3D STATUS_BUFFER_TOO_SMALL;
> +	else if (ret =3D=3D -EDQUOT)
> +		rsp->hdr.Status =3D STATUS_QUOTA_EXCEEDED;
>  	else if (!chseq_err && (ret < 0 || rsp->hdr.Status =3D=3D 0))
>  		rsp->hdr.Status =3D STATUS_INVALID_PARAMETER;

[Severity: Medium]
Can this fallback path mask -EDQUOT as STATUS_INVALID_PARAMETER and trigger
unnecessary physical copies when a user hits a quota limit?

When vfs_clone_file_range() returns -EDQUOT on a reflink filesystem such as
XFS, the unconditional "if (cloned !=3D length)" check discards the error a=
nd
falls back to vfs_copy_file_range().  That calls do_splice_direct(), which
physically copies from fp_in to fp_out up to the remaining quota.

If the remaining quota is nonzero but smaller than length,
splice_direct_to_actor() returns the positive partial byte count instead of
-EDQUOT.  This happens both via the fallback above and on non-reflink
filesystems such as ext4.

Because smb2_ioctl() calls vfs_copy_file_range() only once and maps any
non-negative short return to ret =3D -EINVAL, the new ret =3D=3D -EDQUOT br=
anch
is bypassed and the client receives STATUS_INVALID_PARAMETER with fp_out
partially written.

Skipping the copy fallback when vfs_clone_file_range() returns -EDQUOT and
looping vfs_copy_file_range() on positive short returns so the next call
surfaces -EDQUOT would avoid both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217140223.3376=
86-1-linkinjeon@kernel.org?part=3D1
