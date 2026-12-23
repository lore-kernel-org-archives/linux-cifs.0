Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798043079;
	b=afHsugU7iqMWFWK6jupF7MT+qMHb3OOIiOSO5Sx0Id7l3lFhoDYyAm3MX/6g1gAwKWxD
	 l6yCXKFjZ/XI3oQFsT3kudlTPlVyfkM3l1VzmdZd4UR5zjX7YFZE8cKiGA8Xr5aF/7kNM
	 q3zO/R6ZMGEtaNf9s8lnbEmFb+IrghhdkKmAPj1NKqxBjiprfD8cP8zdyA0OgTWJ/6tAr
	 FFSZxFn9TIKiGEspErFcoO7MBQxt0+FN2duyILhKE8rw7f0cXDGbvOJ2EZZCIYS9Pj725
	 WiQ6oCh3MMVRMBhiE64qBAmSs+JjLF4r9dL2g/xPoVK6usgmKkWVVs8fjz0dwslrfYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043079;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=s6/y1cQg40s590OFTYJNbVGLruMfM/nMBUvKNFV4p+M=;
	b=dkGHmSRe+q3QGaCTo+Bl0ktd8oATTCn4ZnksikuQtHCgU02JzO/0sa9BLTe7iyT9W3vI
	 Hpty0iLVxCuLOsRZqq6A4mv4I1NJdYFApVxmY7vie9w7glffLCxWCZ28uWPb/ZqjbxhLK
	 Z7TXFLofm2VaXYB2i8QcuxrZ/1AUbvqBABkt4uc+We/O1K1pplDtKb2DV6YSHlp9znrwZ
	 HNL4SdSNIb8IS+Rviq7yOKsVIKkCRwDh8rbaCaIYVYoK740JnCDil2tXtmHXNtXW37uyd
	 CkWYcHUqnkc05fmlNlRUc78/nXj25WYDHizDQuQK/tUNxarFH7PaB7rTtwJQUCJ0dzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aeeelgu1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C834606A31A
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 16:24:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aeeelgu1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87DAE1F000D9;
	Wed, 23 Dec 2026 16:24:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798043078;
	bh=s6/y1cQg40s590OFTYJNbVGLruMfM/nMBUvKNFV4p+M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Aeeelgu1yWDPT1QiiM41M+iVidlqhlbbly4K8kjQj4ZDISrnvv1/TJljeZrzE70bh
	 lKMyJWhZ510dHbCHsgzPZ1OUPeyed48Fixqc2zqrpZG+wgdA9KSK9Dj+qrELwVfuHo
	 9YJX8nmbH2PQlbG++UPvXuQkuLvcNk6He3UlGoIFIBSDF8KNh3fEKFBJfmEpjMae9p
	 6zULx5Z3wQV1MPRsRy+umZ7Pzc/uc3WRX2x+MsLluhQIZvSybaR6Ek3gv4F8XBYY9U
	 jxYL1N/zyn8mJG8rSXyuVIPDXJ/qv8J/NOBn7DRSEgqCldVIO4gVVzBGKl0RrnQvCt
	 Tdku3HoJxInlA==
Message-ID: <sashiko-outbox-286386@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ksmbd: do not break caller's own write oplock or lease
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zong Cao" <zong.carry@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261223161437.2826668-1-zong.carry@gmail.com>
References: <20261223161437.2826668-1-zong.carry@gmail.com>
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
Date: Wed, 23 Dec 2026 16:24:38 +0000

> Unlike __smb_break_all_levII_oplock(), which skips any lease matching
> the requesting open's (ClientGUID, lease_key),
> smb_break_all_write_oplock() calls oplock_break() on the first
> oplock_info in fp->f_ci->m_op_list whenever it is at batch or
> exclusive level, without checking whether it belongs to fp itself or
> shares fp's lease.
>=20
> When a client holds a write lease across more than one open on the same
> file (for example, a second open with a different access mode, so
> ci->op_count > 1) and caches a byte-range lock, a conflicting open from
> another client triggers a lease break.  Before sending the Lease Break
> Acknowledgment, the Linux SMB client pushes its cached mandatory locks
> via SMB2_LOCK (cifs_oplock_break() -> smb2_push_mandatory_locks() ->
> smb2_lockv()).  ksmbd's smb2_lock() sees op_count > 1, calls
> smb_break_all_oplock(work, fp) -> smb_break_all_write_oplock(), hits
> [ ... ]
> fp->f_opinfo is still NULL) are unaffected.
>=20
> Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zong Cao <zong.carry@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223161437.2826=
668-1-zong.carry@gmail.com?part=3D1
