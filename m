Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396757;
	b=jqGN1OJlLyHAQL4iP3mVYJA7ICboRe+F97uxsC+NX5U7n29pIdkPeT6uD9B+bpBNfYVi
	 ZLLte7PySbfllEw1TNhIRkz+J8gV4Lxd4PMgEEmDMVI6wxVfvlWFX/93GO07oKlvULvD+
	 pbw6TJBJLAiuCDMUib+owkqDiz5sadaX3gwh7hlo0FFKM96BqgFKzaBdUCG1yl+jb6HqH
	 7YGoiWsoKjQaWfmkcrnhGJEu7fUD1YFJNNB6sl8foj+ZGL4wo66hfryQYSL3w1/StVdM/
	 N74POG8OiN1wjdZ/kIAyRJOd+nrCs/DDkpOfNXC2ydWl6sB75YEUxX+E4PDW8Ejf7TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396757;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bO6MEm+Qfhkt6GaxURvh5lvuk9ReMJ1sqsW1HCU6y9o=;
	b=H+Obl9k9mJtrNTrv9i3k24EK/ptAu7nFiP5a28k8DKqxTppWliIksevEHWx2JOCE8gZE
	 NI7TDcEcq9tksYBTa3CVT8QT4i36dza3wvrijhISK1JZHa9BviWlDDVdYNVWWKfpwUADw
	 TApCf4zdJScAPqqvu/U60G6+KyiwR2znPDF2DBK5TpTDeCOfiROAzx1gbyhvACpeVsPS6
	 GNUBy3egPumOyHH79X9Bo/AuEQa3KuIlfJhQNep7DVHQaLiqDtsK1hUmAh1hbNYf7NPDU
	 vNfZU8sQZojTWNzlSd7rV1OrkS65Qtf1IRKmwWpmoF772AI87fBS4++ZtbtU1QIAO9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nZi0pph6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DB1D606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:52:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nZi0pph6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9EB71F00936;
	Wed, 16 Dec 2026 04:52:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797396756;
	bh=bO6MEm+Qfhkt6GaxURvh5lvuk9ReMJ1sqsW1HCU6y9o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nZi0pph6RZEwwrJcUHKdOZYzEZcoNN6Ty7a3nOnr1oQ4n9wwDoRg0jmffydKgcqeU
	 IsCeTzZ2v27srRd/31BLQO41OQIo0gYD1qjwiOOG2vYfDeBjkWUlIE7OevDBWY+guG
	 +TnFoG7bL9xsSoOK9Gk93mckkNNVpNufss2IA6nhZpS8TImQJaDxUgTpERK3RJBSY0
	 Ouk6VAJSCzPd2LHH0U5TmjLiBDKdRhTGYl1sUOfxR+YWvzp5vad4w6yM2TqkMDErrh
	 KyPK4fnItjydkJoYJTI5n73pfgCte6eEuzQKHZVFXhOlishij+lN0iI2RgoksKYI//
	 TiCq3wJoqHKYA==
Message-ID: <sashiko-outbox-272107@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH RESEND 13/29] ksmbd: factor single EA response
 encoding
Reply-To: sashiko-reviews@lists.linux.dev
To: ChenXiaoSong <chen.xiaosong@linux.dev>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261216044018.YxSREeWWyCdjO2d0jCsujokteCs7s7TnFztYmDB1HnI@z>
References: <cover.1797337087.git.tanze@kylinos.cn>
 <20261216044018.YxSREeWWyCdjO2d0jCsujokteCs7s7TnFztYmDB1HnI@z>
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
Date: Wed, 16 Dec 2026 04:52:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ksmbd: smb2_append_ea() maps oversized xattr values to
  -ENOSPC
--

commit 90596f525875023be944080e4e78c973a5ebab5a
Author: Ze Tan <tanze@kylinos.cn>

ksmbd: factor single EA response encoding

This commit factors single EA encoding out of smb2_get_ea() into
smb2_append_ea(), adding alignment padding only between complete records
and mapping EA query errors through smb2_set_ea_err_status().

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index 973d225f80834..694ff55a37fe7 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c

[ ... ]

> +static int smb2_append_ea(const struct path *path, char *xattr_name,
> +			  const char *name, size_t name_len, bool allow_empty,
> +			  struct smb2_ea_info *entry, size_t available)
> +{
> +	char *value __free(kfree) =3D NULL;
> +	int value_len;
> +	size_t len;
> +
> +	value_len =3D ksmbd_vfs_getxattr(mnt_idmap(path->mnt), path->dentry,
> +				      xattr_name, &value);
> +	if (value_len < 0)
> +		return value_len;
> +	if (!value_len && !allow_empty)
> +		return -ENODATA;
> +
> +	len =3D sizeof(*entry) + name_len + 1 + value_len;
> +	if (value_len > U16_MAX || len > available)
> +		return -ENOSPC;

[Severity: Medium]
Should value_len > U16_MAX return a distinct error instead of -ENOSPC?

Linux permits xattr values up to XATTR_SIZE_MAX (65536 bytes), which
exceeds the 16-bit EaValueLength field in struct smb2_ea_info.  No
output buffer size can represent such an attribute.

In smb2_get_ea(), -ENOSPC is handled as output buffer exhaustion, so a
65536-byte xattr returns STATUS_BUFFER_OVERFLOW (truncating remaining
EAs) if earlier records were encoded, or STATUS_BUFFER_TOO_SMALL if it
is the first entry.

Returning -E2BIG for value_len > U16_MAX and mapping it to
STATUS_EA_TOO_LARGE in smb2_set_ea_err_status() would avoid misleading
clients into retrying with a larger buffer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216044006.VPVQ=
LxpsST65r7VJlvhaIw2EBxgopvfRtiy2MboG_CI@z?part=3D13
