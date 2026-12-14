Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244528;
	b=QAENNPjqYgMN7QDqifO4Y5KQNiVAnKNkm3xc5lbrJflIBNz6eniKOuBBD041vNhO7GlF
	 yY+5GG90Q8zJReflODN3A3bPP0A9q4gTjfOpKmyEWBIpKI5F0XqpJp/L65uGpfVlU6iOj
	 NG+Iy2sXAYlWa2oEvswzbnSwq48XsG4iqPsOtyFYGaBX5wU3sFqGR5FkrH6Q7yiKxFsU6
	 tPgkhyCfxTpA8zqtxvh2PSJIVywrZwXY+XGzHrHQ+YFI43HNo0/wI2TtugolrWzQwZL5M
	 0l5diECqGhVSC64u+3SDKELYxUHxEBlya1k8A1wG/gs02ccZFju94zMYJ892kdXQpGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244528;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3Uqsg3nG6uYiJEFwvXNQJPZETM4a6q/Y/cG9mDUQse4=;
	b=I0j64gJqWNQ6qQ3W2wanK2Rfvr/npXCFugdzCBE+D4NfaFx+3YRuSzVDCOPvdTB3EBl5
	 D/XBPsl6zve7YVgbmidUxOusVb1MC7HFLqQRNYKAO+0oSXcCOcIPq7IDFc/Jpwb93mMTf
	 RH3gjLYanJFz5RLkqtr8woHlsaoKFz6h7G2C1jr7EhVzvAC2kXp53Uk2m+zhw3IlrrYeb
	 nHEIXj7ft7Qfh0ozVbkB9zMIKkqNXl+SdboAERhlaQGRBs5D+4MreFm1neX8LkLQsmnMy
	 kDdtwD4Fahlhj8/BeAFbrcyt/4/30HSmvXe9T7Gl8wTUDVUy8/qGjdjRf228042TDVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lJtKU5jZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD217606A329
	for <linux-cifs@vger.kernel.org>; Mon, 14 Dec 2026 10:35:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lJtKU5jZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BE2C1F01566;
	Mon, 14 Dec 2026 10:35:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797244528;
	bh=3Uqsg3nG6uYiJEFwvXNQJPZETM4a6q/Y/cG9mDUQse4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=lJtKU5jZS9CaO+Nm+3njNi9dV8UKOSgiTR7LHnhEp1fRO16ynmzj54XL+pQz37M/g
	 z6cSijWwKj0pCmsHg/5UT1O4t7lvGRS+mg9jaF6gNRMK7Db84zDlhbaHwdUPP33jgx
	 R9ZGjXYIglKRdglVWVH8X/CriUTWR9UgqORNQ5KhJPvJO0zxkGsJatU6eQJDwm4TBN
	 evLl2zYBoI+EZgCBWGEEFNLaIC3QhkCa2gZ+BVqIO6K0gYhk3DJXXdkvLsA05JxCei
	 pEZoeCheOCuiHXs40PBntw5DRpzUChnCbqMunG6iyV9Nrd9HJXnVZgM5rGORiv75bP
	 UpApret0nzsNg==
Message-ID: <sashiko-outbox-268318@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] smb: client: clamp SMB1 reparse point buffer to the
 response length
Reply-To: sashiko-reviews@lists.linux.dev
To: "Abdifatah Suruur" <suruurism@gmail.com>, linux-cifs@vger.kernel.org
In-Reply-To: <20261214102352.73068-1-suruurism@gmail.com>
References: <20261214102352.73068-1-suruurism@gmail.com>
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
Date: Mon, 14 Dec 2026 10:35:27 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] smb: client: plen clamp misses NFS, WSL, and short native
  symlink OOB reads
- [High] smb: client: fail-open clamp and missing WordCount check allow
  49 KB OOB read
- [Low] smb: client: Fixes trailer cites 56e84c64fc25 instead of
  ed3e0a149b58
--

commit 680cfd8fffd4dfee2b8fff03b7c1c315b8845518
Author: Abdifatah Suruur <suruurism@gmail.com>

> smb: client: clamp SMB1 reparse point buffer to the response length
>
> cifs_get_reparse_point_buffer() takes the buffer start from the
> server-provided DataOffset and the buffer length from ByteCount.  The
> only bounds check in cifs_query_reparse_point() is that the fixed 8-byte
> reparse header fits between DataOffset and the end of the response, so a
> malicious server can set DataOffset up to 512 and ByteCount up to the
> frame length.  parse_reparse_point() then reads up to
> DataOffset + ByteCount, running past the received response and up to
> ~320 bytes past the cifs_request allocation.
>
> This is the remaining gap after commit 56e84c64fc25 ("cifs: Fix
> validation of SMB1 query reparse point response") and the subsequent
> CVE-2026-98168 fix (5f0306e731e2), which only added the 8-byte header
> bound.
>
> Clamp the length to what is actually left in the response so the parser
> cannot read beyond it.
>
> Fixes: 56e84c64fc25 ("cifs: Fix validation of SMB1 query reparse point re=
sponse")
> Cc: stable@vger.kernel.org
> Signed-off-by: Abdifatah Suruur <suruurism@gmail.com>

[Severity: Low]
Does the Fixes tag point to the right commit?  Commit 56e84c64fc25
("cifs: Fix validation of SMB1 query reparse point response") only
changed request parameters and added SetupCount/ReturnedDataLen checks
in fs/smb/client/cifssmb.c.

Using io->ByteCount as the reparse buffer length was introduced by
ed3e0a149b58 ("smb: client: implement ->query_reparse_point() for SMB1")
(and the ByteCount check in cifssmb.c by 8a3c4e44c243 ("cifs: get rid of
dup length check in parse_reparse_point()")).  Should this instead be:

  Fixes: ed3e0a149b58 ("smb: client: implement ->query_reparse_point() for =
SMB1")

> diff --git a/fs/smb/client/smb1ops.c b/fs/smb/client/smb1ops.c
> index c0d0eb0cdd2c5..f525725f1015b 100644
> --- a/fs/smb/client/smb1ops.c
> +++ b/fs/smb/client/smb1ops.c
> @@ -1256,9 +1256,18 @@ static struct reparse_data_buffer *cifs_get_repars=
e_point_buffer(const struct kv
>  								 u32 *plen)
>  {
>  	TRANSACT_IOCTL_RSP *io =3D rsp_iov->iov_base;
> -	*plen =3D le16_to_cpu(io->ByteCount);
> -	return (struct reparse_data_buffer *)((__u8 *)&io->hdr.Protocol +
> -					      le32_to_cpu(io->DataOffset));
> +	u32 offset =3D le32_to_cpu(io->DataOffset);
> +	u32 len =3D le16_to_cpu(io->ByteCount);
> +
> +	/*
> +	 * ByteCount covers the data area including any padding, so it can be
> +	 * larger than what is left after DataOffset in the received response.
> +	 * Clamp it so the reparse parser cannot read beyond the response.
> +	 */
> +	if (offset < rsp_iov->iov_len && len > rsp_iov->iov_len - offset)
> +		len =3D rsp_iov->iov_len - offset;

[Severity: High]
What happens here if offset >=3D rsp_iov->iov_len?  Without an else branch
setting len =3D 0, the clamp is skipped and *plen stays at the raw
server-supplied io->ByteCount (up to 65535) while the returned pointer
already lies past rsp_iov->iov_len.

This is reachable because cifs_query_reparse_point() never checks
io_rsp->hdr.WordCount =3D=3D 19.  With WordCount =3D 0 and get_bcc() =3D 26=
0,
SendReceive() sets io_rsp_len to 295, while cifs_query_reparse_point()
computes end from &io_rsp->ByteCount as io_rsp + 333.

Because DataOffset and io_rsp->ByteCount now fall in the payload,
DataOffset =3D 300 and ByteCount =3D 65535 pass validation, bypass this
clamp, and let parse_reparse_native_symlink() read ~49 KB past the
cifs_request slab object.

Validating io_rsp->hdr.WordCount =3D=3D 19 in cifs_query_reparse_point() and
setting len =3D 0 when offset >=3D rsp_iov->iov_len would close this.

> +	*plen =3D len;
> +	return (struct reparse_data_buffer *)((__u8 *)&io->hdr.Protocol + offse=
t);

[Severity: High]
Does clamping *plen here stop NFS, WSL, or short native symlink reparse
points from reading past the response?

parse_reparse_point() does not pass plen to parse_reparse_nfs() or
parse_reparse_wsl_symlink(), and posix_reparse_to_fattr() ignores it.
They trust buf->ReparseDataLength, which cifs_query_reparse_point()
checks against io_rsp->ByteCount rather than DataCount and end - start:

fs/smb/client/cifssmb.c:cifs_query_reparse_point() {
	...
	data_count =3D le16_to_cpu(io_rsp->ByteCount);
	buf =3D (struct reparse_data_buffer *)start;
	len =3D sizeof(*buf);
	if (data_count < len ||
	    data_count < le16_to_cpu(buf->ReparseDataLength) + len) {
	...
}

Because ByteCount includes up to 512 bytes of pre-data padding before
DataOffset, a malicious server can still make ReparseDataLength extend
up to ~319 bytes past the cifs_request slab allocation and leak kernel
heap memory into symlink_target.

Even for IO_REPARSE_TAG_SYMLINK, parse_reparse_native_symlink() reads
SubstituteNameOffset and SubstituteNameLength (bytes 8..11) before
checking plen, reading up to 4 bytes past the response when end - start
is 8..11 bytes.

Checking sizeof(*buf) + le16_to_cpu(buf->ReparseDataLength) <=3D data_count
against io_rsp->DataCount (bounded by end - start) in
cifs_query_reparse_point() would fix the underlying validation gap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214102352.7306=
8-1-suruurism@gmail.com?part=3D1
