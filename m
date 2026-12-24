Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078743;
	b=yDX0SQBotn+YpnJfIGUnQOShEg0+6yWmhfPFPQeeIT6s0NmD/S5NJt6R11cVUBF+2nzQ
	 bQlmtPedn2hgX3l4SeuvnOZYghiS+X626j2+tg4d2/CCjKwwubA5GUcvpUtuOcxdhGDl4
	 TLpjwC5CS+ryU6tzCrv/dTQ/IFCoCydXH3yMYcFaagGF0/yRuG4VCnFAfbgNOp7GmYO2e
	 i4sYn8ZJbcQSbj4L4cpLWoXzjXmBQQcNyeRQq4VaslM4hthlHLc2p42Ot2TgJuP8a/FmC
	 QDnH1vUXfcE58s0wo+r6EgeCyAVOkrAVWZX/nevbaZ9yFX50RK3kv/I6IwSqGfZTv8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078743;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iRxCMXjb8eGpXDNheFPa2fsgPdK5LH5SEvVilpLoWto=;
	b=rjv8/pTx1sVzMN3DDNf4n1dm9rZW7VkinfckSotiyg7jAZGrp23OQeeoEYFFJh8j7mjB
	 BBAqWJlf6ieNqgTjmL2Lcqv+tSeuih8eHtKUfLgBoc1JHvLFiPm/ga3Pdc+FewTFqUFj/
	 /kGFy6pfpB2tv05tbtDcQmAb9jSMwYSekgOqfaGywfn9ycSvn9dlbGm4MMMGSzBz6O5Za
	 K023YhU08pUxy5/qIerD/b6cD/SMTbpXKknBRFSvdLKXNsCV1PP0cX5hhXCKxemyNYqWC
	 mfJKIpKmA2iwj3psOZ8K7hb82jB6ZyIam+LipFtZr928QiQrjwlYpLwaFOLNVt9JH0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JFSzyhpy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0CAD606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 02:19:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JFSzyhpy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 746A01F000DC
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 02:19:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798078742;
	bh=iRxCMXjb8eGpXDNheFPa2fsgPdK5LH5SEvVilpLoWto=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=JFSzyhpy34rtIZSBjNJUXhkNDnG76WgHySh7ySPFKWxJq9X/c8qOxKA64B5RlLvQQ
	 OkilVvBD2Nj81ag5J74lIvl6etDwAlUUgE9JBigT3tHPC7IIb+1v8H1OAvri3HlOIF
	 9l6IFLaY87TqnFtUENk/BoiwQVw+cYZ4Vq4iW3FFGZQmAY2NomfA8meCi+5OnmlMte
	 lzKATLiT/mITiaae+KVWYK7iuVXgeEGRfhs0gQ4Gdc+QwqsIRDN4+klx0CY0Nv4lEB
	 MbPjwputH+uop4siacz6PAE4RPyxk5FMOROWo+gZa4V3/5pfm9/3ZVy0YBV+bE3tad
	 YIOxoahy9Ld5g==
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c599d98db65so318883066b.1
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 18:19:02 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEwka2gRbSP+mRm88dxgU831c+LEIkPCxP6pl6ERnNRCbjCbaUwjE+aB+d/no9MdmnMnSERZJhZI9v+@vger.kernel.org
X-Gm-Message-State: AB4q+uGkY32jMTHCFWHnHTMx6kkhI5zpiXf0IDxRp/443CO31zEYz6cY
	eiUGJI/ickHVhgM2WUx+IPbr2nOoUAepbD6GyIHHDRZ4ezyy5cpumt5W2tx1Yr1z/BaelzUWeJd
	J3g4In9Fat/Kjdbb2pVAdlV8ISABi99c=
X-Received: by 2002:a17:907:7296:b0:c59:890d:92d4 with SMTP id
 a640c23a62f3a-c59ea802023mr500307166b.9.1798078741075; Wed, 23 Dec 2026
 18:19:01 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223161437.2826668-1-zong.carry@gmail.com>
In-Reply-To: <20261223161437.2826668-1-zong.carry@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Thu, 24 Dec 2026 11:18:49 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_nE8Nym5PtOUEBiMJeZiMvJhZrHhZYokp+y3Fm-4hEWA@mail.gmail.com>
X-Gm-Features: Aa3M54o60FXKtWqd4SdAuFRLVngf7YUYu695g3We2iiD4dHtKx7V8eVjgzt9QK8
Message-ID: <CAKYAXd_nE8Nym5PtOUEBiMJeZiMvJhZrHhZYokp+y3Fm-4hEWA@mail.gmail.com>
Subject: Re: [PATCH] ksmbd: do not break caller's own write oplock or lease
To: Zong Cao <zong.carry@gmail.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 1:14=E2=80=AFAM Zong Cao <zong.carry@gmail.com> wro=
te:
>
> Unlike __smb_break_all_levII_oplock(), which skips any lease matching
> the requesting open's (ClientGUID, lease_key),
> smb_break_all_write_oplock() calls oplock_break() on the first
> oplock_info in fp->f_ci->m_op_list whenever it is at batch or
> exclusive level, without checking whether it belongs to fp itself or
> shares fp's lease.
>
> When a client holds a write lease across more than one open on the same
> file (for example, a second open with a different access mode, so
> ci->op_count > 1) and caches a byte-range lock, a conflicting open from
> another client triggers a lease break.  Before sending the Lease Break
> Acknowledgment, the Linux SMB client pushes its cached mandatory locks
> via SMB2_LOCK (cifs_oplock_break() -> smb2_push_mandatory_locks() ->
> smb2_lockv()).  ksmbd's smb2_lock() sees op_count > 1, calls
> smb_break_all_oplock(work, fp) -> smb_break_all_write_oplock(), hits
> the client's own pending lease break, and blocks in
> oplock_break_pending() for the full 35-second OPLOCK_WAIT_TIME waiting
> for the acknowledgment that the client cannot send until SMB2_LOCK
> completes.
>
> Reproduced on v7.4-rc5+ (d14d00a5fea1, KASAN, no out-of-tree modules
> loaded, with runtime-disabled local tracing hooks) with a Linux SMB3
> client and ksmbd server:
>
>   Client (kworker/0:1+cifsoplockd):
>    wait_for_response+0x1bd/0x330
>    compound_send_recv+0x13a1/0x2d90
>    cifs_send_recv+0x47/0x60
>    smb2_lockv+0x993/0x1a20
>    smb2_push_mandatory_locks+0x683/0xa90
>    cifs_oplock_break+0xccf/0x15c0
>
>   Server (kworker/0:2+ksmbd-io):
>    oplock_break_pending+0x1ec/0x650
>    oplock_break+0x2a5/0x15e0
>    smb_break_all_oplock+0x250/0x3d0
>    smb2_lock+0x33f9/0x5180
>
> Skip breaking brk_opinfo in smb_break_all_write_oplock() when it is the
> requesting file's own oplock_info or shares the same (ClientGUID,
> lease_key), matching __smb_break_all_levII_oplock().  The comparison
> is done under ci->m_lock, which compare_guid_key() requires for
> reading opinfo->conn.  Open-time truncation callers (where
> fp->f_opinfo is still NULL) are unaffected.
>
> Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zong Cao <zong.carry@gmail.com>
Applied it to #ksmbd-for-next.
Thanks!
