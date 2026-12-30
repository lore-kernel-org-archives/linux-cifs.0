Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798642004;
	b=qGFUJt/pRFarK+IDxlP6hCsHuYma2uDBfiUv7wxzxlXeKNCP3iHns4mE+tASi9p3WROu
	 gIRS0y1irdaUwePzdJv3sivU6oIS0M1/Ym6EGJAF+ioCZHxCgCFBZts0//TqfkVno6ZYz
	 UsrFMeupHjHHF5/VwvjLZPry1FQpwf1/l3chHtaTCPYNUiupPbB3DnzIOy79bcyysyL6U
	 ZvT3blXyC9u9Jw6HHuq9bH8h2mxtsKFP83bFNoJqpxLoi2t+HeqPKQz2p4tCZ6seerMQV
	 /ZE/+/OdLc+xZUzGd1ox+0qI5Zr0CovBqtQVy0eLyMp/FhkIPhORK7mnEPpobGPYOHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798642004;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rOEfuOWxfKECmHB1/TpwIjWxcLRIjIVhHwcTC/QqH8Q=;
	b=K/xoplZbMPrPl4ZmKk+zjZAHOGwvDHMEzxQ2nU9stgsuoGhbM6mTyAplXeWLdixRDltf
	 YxMIQMyEIW4krEjrMI+hUt9SNB4syMek7vkzjVtyX0oOJyDBw2MZKm1/nn99rrqRScmYj
	 dZRzC2tPkIMalDP7dFV/+tBJ7d0v29ktZXKaBUCAehRZhwQOl3KEi5DG3Oh3bA7ObXhK9
	 wBsZBKleLukIYo4XeMmfLx9chQijDy+L1rEp1iPY0EAuXS8XxtvdOqVllBPCDEs1SjRtp
	 jeifKp0Mn5qLb0R0m5ZTQIpUa7CdJpjnyDBq7SW5Kv6LAxEe+hnMzDR4VBlRx/NtXZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oOCrKVMY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA68D606A31F
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 14:46:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oOCrKVMY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6343B1F000DA;
	Wed, 30 Dec 2026 14:46:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798642004;
	bh=rOEfuOWxfKECmHB1/TpwIjWxcLRIjIVhHwcTC/QqH8Q=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=oOCrKVMY4R3jyWzO3I10x2zaQjpj/lvfuZ7kuYCaUn+G8qXgg1/XjdxxLUXJ0/eMb
	 WmP8xpRzk+J5rvmdkq8I4KnY6gi5zP4PD7NQy32vlFxdPCUkYVI5cad6/m3PcL5Ort
	 pu+DH8RiF6K2cBz4jKw72jOg3QBhsthauMyTWRo28E1M8yzaZ7wEiSMo8EkKizmAQ2
	 6d3+NJkXhgy5KUxs42Sz7sPfkk7OL/zaoAhQxXbejhBsNxGc4ZcIUcJvoG3jxDTzPT
	 +VdEHUxK0HUdB95aH02yn4KW40tfum6t3UczJUvZn6mZ9DAkWAalv2fUgjf/BV5jX1
	 ZHtE8u7RCYJvw==
Message-ID: <sashiko-outbox-292949@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [POSSIBLE BUG][PATCH RFC] smb: client: validate reparse point
 buffer length against actual response size
Reply-To: sashiko-reviews@lists.linux.dev
To: "Obedy Carcamo" <obedy89@gmail.com>, linux-cifs@vger.kernel.org
In-Reply-To: <CAFZ5jz9BODWCD6PHT2T=-FUjfZ+9fCZ5DRQeWi1_nnE6uHiKgQ@mail.gmail.com>
References: <CAFZ5jz9BODWCD6PHT2T=-FUjfZ+9fCZ5DRQeWi1_nnE6uHiKgQ@mail.gmail.com>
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
Date: Wed, 30 Dec 2026 14:46:42 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] smb: client: missing mandatory Signed-off-by trailer in commit
  message
- [Medium] smb: client: commit message and comments misstate SMB2
  reparse validation
- [Low] smb: client: smb2_get_reparse_point_buffer() clamps and returns
  OOB pointer
--

commit 7abc0c5ff0891624b4f110f2cff0b242f7bccae2
Author: Obedy Carcamo <obedy89@gmail.com>

> smb: client: validate reparse point buffer length against actual response=
 size
>
> Hello,
>
> I'd like to report what I believe is an out-of-bounds read in the
> SMB2/3 client, in fs/smb/client/reparse.c, when parsing a server's
> response to a reparse point query (FSCTL_GET_REPARSE_POINT).
>
> =3D=3D=3D Important note on how this report was produced =3D=3D=3D
>
> This analysis was done with the assistance of an AI model (Claude, by
> Anthropic), not by a human kernel engineer reviewing this as part of
> their regular work. I'm stating this explicitly because:
>
> - The reasoning about the kernel code and the data-flow analysis were
> done by the model.
> - The bug reproduction WAS done concretely: the real functions from
> reparse.c (smb2_get_reparse_point_buffer, parse_reparse_nfs) were
> copied unmodified into a userspace harness, with a memory page marked
> PROT_NONE immediately after the simulated response buffer. The program
> crashes (SIGSEGV) exactly at the read described below, which gives
> reasonable confidence that the bug's logic is real and not a
> misreading of the code.
> - The patch DOES compile cleanly (make fs/smb/client/reparse.o,
> including with W=3D1 for extra warnings), with no new warnings compared
> to the unpatched file.
> - It was NOT tested against a real booted kernel, nor against a real
> SMB server or a real mount. There is no confirmation via fuzzing
> (syzkaller), a production environment, or a second human reviewer yet.
>
> In short: I have reasonable confidence that the underlying logic issue
> is real (the code does trust server-controlled fields without
> validating them against the actual response size, and I reproduced
> that), but I don't have full certainty that the proposed patch is the
> ideal fix, or that I'm not missing some SMB2 protocol nuance or
> another code path that would invalidate the analysis. I'd appreciate
> it being reviewed with the usual skepticism before considering
> applying anything.
>
> =3D=3D=3D The problem =3D=3D=3D
>
> When the client queries a reparse point,
> smb2_get_reparse_point_buffer() takes OutputOffset and OutputCount
> directly from the server's response (struct smb2_ioctl_rsp) without
> validating them against rsp_iov->iov_len (the bytes actually
> received):
>
>     struct reparse_data_buffer *smb2_get_reparse_point_buffer(const
> struct kvec *rsp_iov, u32 *plen)
>     {
>         struct smb2_ioctl_rsp *io =3D rsp_iov->iov_base;
>         *plen =3D le32_to_cpu(io->OutputCount);
>         return (struct reparse_data_buffer *)((u8 *)io +
> le32_to_cpu(io->OutputOffset));
>     }
>
> smb2_check_message() explicitly skips the generic length-mismatch
> check for SMB2_IOCTL ('OutputOffset and OutputLength are optional, so
> might be 0'), so there's no other validation anywhere along the path.
>
> In addition, parse_reparse_nfs() and parse_reparse_wsl_symlink() use
> ReparseDataLength (another server-controlled field, inside the buffer
> itself) to decide how many bytes to read from DataBuffer/Target,
> without ever comparing it against the length actually received.
>
> This means a malicious or compromised server can advertise, for
> example, OutputCount=3D65535 and ReparseDataLength=3D2000 while only
> having sent 128 real bytes, and the client will read those ~2000 bytes
> of a symlink that never actually arrived.
>
> I note that the commit that fixed this for the old SMB1 path (from
> December 14, which clamps the buffer in cifs_get_reparse_point_buffer
> in smb1ops.c) describes this exact class of problem in its own commit
> message, but the fix never touched the SMB2/3 path, which is the one
> used by default today.
>
> =3D=3D=3D Impact =3D=3D=3D
>
> - Out-of-bounds read triggerable by a malicious SMB2/3 server, during
> an operation as common as stat/lstat/listing a directory that contains
> a reparse point.
> - Depending on what's in adjacent memory: leak of kernel memory to
> userspace (the extra bytes end up in the symlink target string,
> readable via readlink()), or an oops/panic if the read lands on an
> unmapped page.
> - No special privileges required on the client side; the threat model
> is the usual one for CIFS/SMB: mounting or connecting to a server that
> isn't fully trusted (public network, compromised NAS, MITM without SMB
> signing enabled).
> - Not remote code execution.
>
> =3D=3D=3D Reproduction (userspace) =3D=3D=3D
>
> Simulated real response buffer: 128 bytes (exactly sizeof(struct
> smb2_ioctl_rsp) + the reparse_nfs_data_buffer header), followed by a
> PROT_NONE page.
>
> Output:
>
>     sizeof(smb2_ioctl_rsp) =3D 112
>     Real response received over the network: 128 bytes
>     smb2_get_reparse_point_buffer() returns plen =3D 65535 (not checked
> against iov_len)
>     parse_reparse_nfs: about to read 1992 bytes from buf->DataBuffer
> (offset +16)
>     Segmentation fault
>
> =3D=3D=3D Proposed patch (RFC, not tested on a real kernel) =3D=3D=3D
>
> Full diff attached. Summary of changes in fs/smb/client/reparse.c:
>
> 1. smb2_get_reparse_point_buffer(): clamps OutputOffset/OutputCount
> against rsp_iov->iov_len, using the same size_add() pattern already
> used in smb2ops.c for a similar case, and the same approach
> cifs_get_reparse_point_buffer() in smb1ops.c has used since December
> 14.
>
> 2. parse_reparse_point(): adds a check that the fixed 8-byte header
> (ReparseTag+ReparseDataLength+Reserved) actually fits within plen
> before reading it. This protects both the SMB1 and SMB2 paths in a
> single place.
>
> 3. parse_reparse_nfs() and parse_reparse_wsl_symlink(): now receive
> plen and validate ReparseDataLength against it before reading
> DataBuffer/Target.
>
> A new entry (smb_eio_trace_reparse_too_short) is also added to trace.h
> for the new error case.
>
> Compiled with: make defconfig && make olddefconfig (with
> CONFIG_CIFS=3Dm) && make fs/smb/client/reparse.o, and repeated with W=3D1.
> No new warnings or errors compared to the unpatched file.
>
> =3D=3D=3D What's still missing =3D=3D=3D
>
> - Human review of the patch logic (especially whether offsetof/sizeof
> on the packed structs behave exactly the same in the kernel as in my
> userspace reproduction).
> - Testing against a real kernel, via syzkaller or a modified SMB2
> server that sends the malicious response described above.
> - Confirmation of whether this warrants a Cc: stable@vger.kernel.org
> and a Fixes: tag (I wasn't able to reliably identify the original
> commit that introduced smb2_get_reparse_point_buffer without
> additional tooling).
>
> If this has already been reported or fixed in some tree I didn't
> check, I apologize for the noise.
>
> Thanks for your time,
> Obedy Carcamo

[Severity: High]
This patch is missing a Signed-off-by trailer certifying the Developer
Certificate of Origin, which is required before it can be applied.

> diff --git a/fs/smb/client/reparse.c b/fs/smb/client/reparse.c
> index 3a27773186ae4..f2e405bb5d942 100644
> --- a/fs/smb/client/reparse.c
> +++ b/fs/smb/client/reparse.c

[ ... ]

> @@ -1139,9 +1179,27 @@ struct reparse_data_buffer *smb2_get_reparse_point=
_buffer(const struct kvec *rsp
>  							  u32 *plen)
>  {
>  	struct smb2_ioctl_rsp *io =3D rsp_iov->iov_base;
> -	*plen =3D le32_to_cpu(io->OutputCount);
> -	return (struct reparse_data_buffer *)((u8 *)io +
> -					      le32_to_cpu(io->OutputOffset));
> +	u32 offs =3D le32_to_cpu(io->OutputOffset);
> +	u32 len =3D le32_to_cpu(io->OutputCount);
> +
> +	/*
> +	 * OutputOffset and OutputCount come straight from the server and are
> +	 * not validated anywhere else: see the "OutputOffset and OutputLength
> +	 * are optional" comment in smb2_check_message(), which deliberately
> +	 * skips the generic data-area-length check for SMB2_IOCTL responses.
> +	 * A malicious or compromised server can set them to describe data it
> +	 * never actually sent, and parse_reparse_point() (and the per-tag
> +	 * parsers it calls) would then read past the end of rsp_iov. Clamp
> +	 * here, exactly as cifs_get_reparse_point_buffer() does for SMB1.
> +	 */

[Severity: Medium]
Are the commit message and this comment accurate in claiming that
OutputOffset and OutputCount are unvalidated and allow a live SMB2/3
out-of-bounds read?

In fs/smb/client/smb2misc.c:smb2_check_message(), the early return only
triggers when command =3D=3D SMB2_IOCTL_HE && calc_len =3D=3D 0, which never
occurs because __smb2_calc_size() starts len at StructureSize +
StructureSize2 (113 bytes).  For the 128-byte example with
OutputCount=3D65535, smb2_check_message() already rejects the PDU.

Even for malformed values zeroed by smb2_get_data_area_len(), every
SMB2/3 reparse response goes through smb2_compound_op() ->
reparse_buf_ptr() in fs/smb/client/smb2inode.c, which already checks
OutputOffset + OutputCount <=3D iov_len, OutputCount >=3D sizeof(*buf), and
OutputCount >=3D ReparseDataLength + sizeof(*buf) before setting
idata->reparse.tag.  When that fails, reparse_info_to_fattr() never
calls smb2_get_reparse_point_buffer() or parse_reparse_point().

On SMB1, cifs_query_reparse_point() enforces the same header and
ReparseDataLength bounds before setting *tag.  The userspace harness
only crashed because it bypassed smb2_check_message() and
reparse_buf_ptr().  Framing this as a remotely triggerable memory
disclosure could mislead maintainers and stable triage; the commit
message and comments should describe it as defense-in-depth hardening.

> +	if (offs > rsp_iov->iov_len) {
> +		*plen =3D 0;
> +	} else if (size_add(offs, len) > rsp_iov->iov_len) {
> +		*plen =3D rsp_iov->iov_len - offs;
> +	} else {
> +		*plen =3D len;
> +	}
> +	return (struct reparse_data_buffer *)((u8 *)io + offs);
>  }

[Severity: Low]
When offs > rsp_iov->iov_len, doesn't this still compute and return an
out-of-bounds pointer ((u8 *)io + offs) up to 4 GiB past the buffer
instead of returning NULL?

Also, unlike SMB1 where ByteCount covers padding before DataOffset, SMB2
OutputCount strictly measures the output buffer from OutputOffset, so
clamping *plen silently accepts truncated responses instead of rejecting
them as reparse_buf_ptr() does.  Finally, neither this function nor
reparse_buf_ptr() checks offs < sizeof(struct smb2_ioctl_rsp), so a
response with OutputOffset =3D 0 can alias the SMB2 header itself.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/CAFZ5jz9BODWCD6PHT2=
T=3D-FUjfZ+9fCZ5DRQeWi1_nnE6uHiKgQ@mail.gmail.com?part=3D1
