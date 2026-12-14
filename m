Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244561;
	b=WjuPOPE76Ap37+NNyfQg3KoiaqJINPnFyAhQbd2pdj5iQPYo4qWhofwtoytRNP6HDM7i
	 YZioGvWx5JHEExdEcbavvBbLidjNMcopsIhC+BqqNcyt7VypPV95EeFv1UhBC7S1p8W0Q
	 EI7Fghe2FN9YecWmkEpmtHqfZQsNAThoP3VJWRmuLMkvkF/Z36AcEzmKfQRrE/QORp3c3
	 bMjCnVO+Mt4FfCiupe+VTVh8tMXjSse+0DtXlUvwhBJyYDntLvs22rRoBE5s4VBqD87Wl
	 1zm0hhZhiqZSqlo8bVcTHh0GAK9Otd83xE/LvK1Izp/7WAAudJvDKdok5/jE+WevkrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244561;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YZ94q/9JXfF4zyIXDsgJyCQ7dQ6BDEtoF+au9RWNtFg=;
	b=y8fm6BqFyV6E3LHirwWRWmgRTlFrxHH+E0+cWrKV7TtvGSgYtGo/KS57OB0YgBEA2qeq
	 gIZi/lFxhdnxW3gfaZA2iUMAGddo+sbCcLyPCSx4YS1rpTmX24j32TSUGucIVJ5fDz4zb
	 2oNH0WUIZSAVzZA6FE+LkWWM2P4WN/D20Zj0HehJ/Ee4MJw6Tg/yu13LEUZkybWTawWuy
	 lO1UoHtZ+W5MHjKLUXiSdBGFnDC/4UCPVigSYeStGf6jF4dAMBFmgDHZM7dc5HuXVHAfW
	 Ufaad+Jn/wKZghuhxwUimPZFkN0SB5/ES/oMLV1mVog1qVUMpS1JW2KdJ3HRIdoxfpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jWv/pyrH";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51791606A327
	for <linux-cifs@vger.kernel.org>; Mon, 14 Dec 2026 10:36:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jWv/pyrH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E7991F00936;
	Mon, 14 Dec 2026 10:36:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797244560;
	bh=YZ94q/9JXfF4zyIXDsgJyCQ7dQ6BDEtoF+au9RWNtFg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=jWv/pyrHORo9wm/IHEYkxgP+tBqBk6cAF1roycOSFwRRAtdgX+5z1PoDVzpAL4F+B
	 2c5aJDoDO7ht0ApKtZ5/p7ACLHaebbjLC1CzjPejnC0gWaBOm/3bGfZYD67fKtjsLB
	 MzBlBkai5CPQ3KMLKjBU6D6Ytbo2zKBJT2tPKbHbPGsSMhOUMfJe7xXSI4G5e6ywJO
	 wjcwU/qdCyTdG4AilG2HDf1kycd77iuXCeTdgWXiN9OFoSP6K2fz/B0QSmGwtRKuWm
	 qSoqLQ9uD5K3QPuTTIKvn5NCDRcAC4dYem77c+lTerMq1NKgVpirFMO2sy/4qJQ4Gp
	 I8RY3DOyQ5NkQ==
Message-ID: <sashiko-outbox-268319@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] smb: client: bound SMB1 TRANS2 data area in Unix
 symlink query
Reply-To: sashiko-reviews@lists.linux.dev
To: "Abdifatah Suruur" <suruurism@gmail.com>, linux-cifs@vger.kernel.org
In-Reply-To: <20261214102352.73068-2-suruurism@gmail.com>
References: <20261214102352.73068-1-suruurism@gmail.com>
 <20261214102352.73068-2-suruurism@gmail.com>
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
Date: Mon, 14 Dec 2026 10:36:00 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] smb: client: duplicate TRANS2 bounds check in
  CIFSSMBUnixQuerySymLink()
- [Low] smb: client: CIFSSMBUnixQuerySymLink() returns -EINVAL instead
  of smb_EIO2()
--

commit 00cc866d04493ceb3a5b25a869233848e2e53cf7
Author: Abdifatah Suruur <suruurism@gmail.com>

smb: client: bound SMB1 TRANS2 data area in Unix symlink query

This commit checks that the server-supplied TRANS2 DataOffset and
DataCount in CIFSSMBUnixQuerySymLink() fit within the response length
computed by smbCalcSize() before passing the buffer to
cifs_strndup_from_utf16().

> diff --git a/fs/smb/client/cifssmb.c b/fs/smb/client/cifssmb.c
> index 3905e76a2f64c..28181b0f005d9 100644
> --- a/fs/smb/client/cifssmb.c
> +++ b/fs/smb/client/cifssmb.c
> @@ -2964,20 +2964,28 @@ CIFSSMBUnixQuerySymLink(const unsigned int xid, s=
truct cifs_tcon *tcon,
>  		else {
>  			bool is_unicode;
>  			u16 count =3D le16_to_cpu(pSMBr->t2.DataCount);
> +			u16 data_offset =3D le16_to_cpu(pSMBr->t2.DataOffset);
> +			unsigned int rsp_len =3D smbCalcSize(&pSMBr->hdr);
> =20
> -			data_start =3D ((char *) &pSMBr->hdr.Protocol) +
> -					   le16_to_cpu(pSMBr->t2.DataOffset);
> +			data_start =3D ((char *) &pSMBr->hdr.Protocol) + data_offset;
> =20
> -			if (pSMBr->hdr.Flags2 & SMBFLG2_UNICODE)
> -				is_unicode =3D true;
> -			else
> -				is_unicode =3D false;
> -
> -			/* BB FIXME investigate remapping reserved chars here */
> -			*symlinkinfo =3D cifs_strndup_from_utf16(data_start,
> -					count, is_unicode, nls_codepage);
> -			if (!*symlinkinfo)
> -				rc =3D -ENOMEM;
> +			if (data_offset > rsp_len ||
> +			    count > rsp_len - data_offset) {

[Severity: Low]
Could this bounds check live in validate_t2() instead of being duplicated
in CIFSSMBUnixQuerySymLink()?

validate_t2() is shared by all SMB1 TRANS2 response parsers in cifssmb.c,
and already checks that parameter and data offsets stay within 1024 and
that ParameterCount + DataCount fits in BCC.  Repeating the smbCalcSize()
check per caller duplicates the checks in CIFSSMBPosixLock(),
CIFSFindFirst(), and CIFSFindNext() while leaving other TRANS2 callers
unprotected.

Bounding DataOffset + DataCount against smbCalcSize(&pSMB->hdr) inside
validate_t2() (guarded on DataCount > 0 if empty-data responses can carry
arbitrary offsets) would protect all TRANS2 callers at once and route
CIFSSMBUnixQuerySymLink() through its existing smb_EIO2() path.

> +				cifs_dbg(VFS, "%s: data area offset %u count %u past response length=
 %u\n",
> +					 __func__, data_offset, count, rsp_len);
> +				rc =3D -EINVAL;

[Severity: Low]
Should this return -EIO via smb_EIO2() instead of logging with
cifs_dbg(VFS, ...) and returning -EINVAL?

Earlier in CIFSSMBUnixQuerySymLink(), validate_t2() failures and short
BCC responses are mapped to -EIO with smb_EIO2().  CIFSSMBPosixLock(),
cited in the commit message, also uses smb_EIO2() for the same bounds
check.

Returning -EINVAL here bypasses smb3_eio tracepoint accounting and
propagates through cifs_query_symlink() -> cifs_get_unix_fattr() ->
cifs_get_inode_info_unix() to VFS callers, reporting a malformed server
response as an invalid argument rather than an I/O error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214102352.7306=
8-1-suruurism@gmail.com?part=3D2
