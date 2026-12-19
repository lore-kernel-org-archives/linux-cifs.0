Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797663183;
	b=5UlVOc2sGaGicOYDTAVR0/t7KUDdXsDdPvfDniAx9n0uuDoHWyiNwqhvvbtA+Xx+mdpL
	 iL36BeXftFS5IiNUNaYN1vEjgfAJ/yLsPryqPiFBppaPFmAM1tS8Xo+kGU0ce09qeadT7
	 4sHdsj8ltDblKmQlz9zERtoSjDaCsR+kOy8saR1/nTAdmGKSUqsxZz1QjnjrJ5yge+FoN
	 GCIjWJIHXg8KLQpnLeHvYjKPVXTWT+SonsnvzGy1JVc4LrnRqlEJxdNPKc2LqbNUvOTJz
	 tchyO8Kfj2NAVDESOCic3kGA5itYUbVsb77bpWRLkEeITV8xcHJOlJO73bCz3KTGzbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797663183;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EKb8i0sjMkYxC6UA5R+FeE6VN7DPU50Cy0H6hS0AgtA=;
	b=jOLM3q6rN3/l3md6+xvnWN6umLer9BVeuxEFphb6krR272omqXOgIpxJuZc5FvlO+Qe+
	 TZ8quo/pVGyHsxaKl1F0RkbYgjerEdYBd9imsuWpSQTKjMavsBaMHDB6NziqEKWh522xQ
	 K1Ez4Zy/AiFrtuhUK1oCKwh3t7B14arNjeWNstN9c43S1M7LWrNuMyS/q9Iy9VpLGNuye
	 zryxnPvQe2Q1x/o90L6Zf5qYR1PNqM69x1wOgcG9id2nzl4vDut/FYC6cCsS5mAre+jkC
	 xXuU6xaG97CAVTbvdOKlbja40EAtE0yswVIwhV2/CT1+MwjoDE0c0e10Z1rKycDT8xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GIJFYv5c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09805606A32D
	for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 06:53:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GIJFYv5c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A16B71F000D9;
	Sat, 19 Dec 2026 06:53:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797663182;
	bh=EKb8i0sjMkYxC6UA5R+FeE6VN7DPU50Cy0H6hS0AgtA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GIJFYv5ctnIqsN+uMYA3VhXqtAsQ+JQUBkOw4Yvco5RX+2laMaykRRT8joLLvKB3d
	 1Oc0MwClXjYXOsBdzWQ0ZCRd5n/DRElEip1gqlI6UwZLPEa2+aYIzKi5eV8bKsj2G9
	 SExVbOrcZRUFC2c/tUdx3a/df+PvGQ4IrL+tOA1rVRLk2Qdqyi5NdF10bq/d7/XDNc
	 OiZj9bX2GOlOf/baZLTnAzb/ok/ZeTweR9pvf0HDp+27ySgDJPhlXYmtSUfnVkZzp4
	 bTwJU516dUymlUV93eY/bnVGiGZ7ecmy+yJIyavaA0yLFc4SC1SfMG4cf6Mmt1TchK
	 ST6j24UTCLNDg==
Message-ID: <sashiko-outbox-279149@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 12/17] smb/server: bound normalized name replies
 by OutputBufferLength
Reply-To: sashiko-reviews@lists.linux.dev
To: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261219063408.660226-13-chenxiaosong@chenxiaosong.com>
References: <20261219063408.660226-1-chenxiaosong@chenxiaosong.com>
 <20261219063408.660226-13-chenxiaosong@chenxiaosong.com>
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
Date: Sat, 19 Dec 2026 06:53:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] smb/server: stale STATUS_BUFFER_OVERFLOW on compound copy
  failure
- [Medium] smb/server: compound normalized name bound falls through to
  max_trans_size
--

commit b0b1b6b2819614ad74b105d04d1b2e6b91f38215
Author: ChenXiaoSong <chenxiaosong@kylinos.cn>

smb/server: bound normalized name replies by OutputBufferLength

This commit bounds response buffer allocations for
FILE_NORMALIZED_NAME_INFORMATION queries in smb2_query_info_rsp_bound()
and encodes long normalized names into a separate kvec via
smb2_encode_query_name(), keeping them inline for compound replies.

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index 0a6b95f994ff1..641e51d574179 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c
> @@ -1087,12 +1087,14 @@ static size_t smb2_query_info_rsp_bound(const str=
uct smb_version_values *vals,
>  		/* POSIX info checks the output limit before copying the name. */
>  		return hdr_len + min_t(size_t, SMB311_POSIX_QINFO_FIXED_SIZE + path_le=
n,
>  				       le32_to_cpu(req->OutputBufferLength));
> +	case FILE_NORMALIZED_NAME_INFORMATION:
> +		if (!compound)
> +			return min_payload;
> +		fallthrough;
>  	case FILE_FULL_EA_INFORMATION:
>  	case FILE_STREAM_INFORMATION:
>  		return hdr_len + min(le32_to_cpu(req->OutputBufferLength),
>  				     vals->max_trans_size);
> -	case FILE_NORMALIZED_NAME_INFORMATION:
> -		return 0;
>  	default:
>  		return compound ? 0 : min_payload;
>  	}

[Severity: Medium]
Should compound FILE_NORMALIZED_NAME_INFORMATION cap the bound at the
maximum normalized name length instead of falling through to
vals->max_trans_size?

Unlike EAs and stream listings, a normalized name reply only holds
sizeof(struct smb2_file_name_info) plus a PATH_MAX pathname and an optional
XATTR_NAME_MAX stream name (under 9 KiB in UTF-16).

When a compound client passes a large OutputBufferLength, falling through
to vals->max_trans_size (4 MiB on SMB3) still triggers multi-megabyte
vmalloc allocations, whereas SMB_FIND_FILE_POSIX_INFO right above caps its
bound using path_len.

[ ... ]

> @@ -8480,6 +8516,9 @@ static int smb2_get_info_file(struct ksmbd_work *wo=
rk,
>  			break;
>  		}
>  		rc =3D buffer_check_err(req_output_len, fixed_len, rsp);
> +		/* A truncated reply still reports the full FileNameLength. */
> +		if (!rc && name_iov.iov_base && output_len > req_output_len)
> +			name_iov.iov_len -=3D output_len - req_output_len;
>  	}
>  	ksmbd_fd_put(work, fp);
> =20
> @@ -8489,12 +8528,25 @@ static int smb2_get_info_file(struct ksmbd_work *=
work,
> =20
>  		/* OutputBufferLength includes the pathname carried in name_iov. */
>  		inline_len -=3D name_iov.iov_len;
> +		if (name_iov.iov_len &&
> +		    (work->next_smb2_rcv_hdr_off || req->hdr.NextCommand)) {
> +			/* Keep the truncated name inline for compound padding. */
> +			int avail =3D smb2_resp_buf_len(work, sizeof(*rsp) + inline_len);
> +
> +			if (avail < 0 || name_iov.iov_len > avail) {
> +				kfree(name_iov.iov_base);
> +				return -EINVAL;
> +			}

[Severity: Medium]
Can this error return leave STATUS_BUFFER_OVERFLOW in rsp->hdr.Status?

When buffer_check_err() truncates a compound reply that spilled to
name_iov, it sets rsp->hdr.Status to STATUS_BUFFER_OVERFLOW and returns 0.
If earlier compound responses left too little room in work->response_buf,
this branch returns -EINVAL without clearing rsp->hdr.Status.

In smb2_query_info(), the error path skips assigning
STATUS_INVALID_PARAMETER when rsp->hdr.Status is already non-zero:

fs/smb/server/smb2pdu.c:smb2_query_info() {
    ...
	else if (rc =3D=3D -EINVAL && rsp->hdr.Status =3D=3D 0)
		rsp->hdr.Status =3D STATUS_INVALID_PARAMETER;
	else if (rsp->hdr.Status =3D=3D 0)
		rsp->hdr.Status =3D STATUS_INVALID_INFO_CLASS;
	smb2_set_err_rsp(work);
    ...
}

As a result, the server sends an empty 9-byte SMB2 error response with
STATUS_BUFFER_OVERFLOW instead of STATUS_INVALID_PARAMETER, violating
MS-SMB2 for QUERY_INFO.  Clearing rsp->hdr.Status before returning -EINVAL
would let smb2_query_info() report STATUS_INVALID_PARAMETER.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219063408.6602=
26-1-chenxiaosong@chenxiaosong.com?part=3D12
