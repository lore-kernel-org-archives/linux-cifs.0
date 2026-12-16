Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397346;
	b=EvXwpNt6bZVGwhEdN0uuMFUkRFCZY4D6KpufiUkLbFpBRe0+kcWJrdtLA0aSwA2uj2cj
	 i/limfVeOW0KHXmR5W3YPGSbvFKzwS27OLJN/neRWa1EDMhc9UIqo4JNfUyDQtQcsUf3W
	 TZFcOvIivAUeV2I+GIhM8WPIPXHmhi+aKfLeWMhC4y4Gd2Hpb0miK390qy3CwAw01J+tl
	 Z4RbACuu9Z41vs6atMZdxD91RXJV8sgsCPxBteADUwpk3aLUwDr7I+p/f1Lo0egNF+QEX
	 W6pXfdWcgwcPmDDSjexrwm67k6teYCfRjsFsqeLyL0y9hnnlFGeHGyMDAeFRUAirP5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397346;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QIKB+cJeFMT+OIKHZqMoTnbwJfrXysV5bRKQ8139dzM=;
	b=5N7e5739le8UbFhsGLY7bILwnT31Agp13vybmcT5Kde6tPEKiGQJC1HTYDFdZGl8pfvH
	 vCnjYqz1jXKsCMWI6/MkXF7dvrHe89P9uT1uNHGTG7AyKoOGPAtCFS6tPAlVnQmepNXVB
	 wQV4RHvSCeSeAElEQud751BeiZm4ZSVOp2XRwmYIBdfdRt5o6sN7YofQvup2C8BMuQJju
	 icnHTk551mF1vc3ZpWf2hYv9xXE8pPyKqrdAj3+3vBmBnVOZepHmOcIch/6FeUuG1y142
	 JhMFnBmg/ttq1rEVMvnCRRruVus2u2axAZ1nkvu0hTwAcpt4mCuN5KBRZzrwJQwtOJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=REN+5eW7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFA96606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 05:02:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=REN+5eW7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 581731F01562;
	Wed, 16 Dec 2026 05:02:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797397346;
	bh=QIKB+cJeFMT+OIKHZqMoTnbwJfrXysV5bRKQ8139dzM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=REN+5eW7IKoMCP3Ys0EVKVhHhwfs0GktUqDtRbLwG1qk0ijGj5JtyV0a8Uzhp8DqO
	 rJr9BqpMUaiMyq9ohxy5/1pr7NBQfr7ZHaSvkxAOBRlDEj12w0x8+8Z6AQ5WE31IjR
	 LAD58IosstKg81m5HaeAE2FlgCcaX/9P3iEczgja8Bhj5o7HmbqAzQr3SzXdlL4pPZ
	 4+xfCL/nbSdG1CNWVC25xuwi3YPN7L/nMDAPflPvFcZXPedtVwEtjFruxvAlfzrJDL
	 O8eGFjo49XCVLVD0okatTqvGNPk+PoJUbOv+WQvRGokI1vNNQQhi8yuLinPm19k/JN
	 Jymh2AyCLCx1w==
Message-ID: <sashiko-outbox-272127@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH RESEND 23/29] smb: client: reuse inode leases when
 listing EAs
Reply-To: sashiko-reviews@lists.linux.dev
To: ChenXiaoSong <chen.xiaosong@linux.dev>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261216044028.z5vnq-sgb8hKXU_UBx56Wl89JVMAXru9kwXgtDskQd8@z>
References: <cover.1797337087.git.tanze@kylinos.cn>
 <20261216044028.z5vnq-sgb8hKXU_UBx56Wl89JVMAXru9kwXgtDskQd8@z>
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
Date: Wed, 16 Dec 2026 05:02:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] smb: client: missing retries/cur_sleep reset on EA non-lease
  fallback
--

commit 938469ce3c4820169fb8f79757e1943cb61c128c
Author: Ze Tan <tanze@kylinos.cn>

smb: client: reuse inode leases when listing EAs

This commit passes d_inode(direntry) to query_all_EAs() in
cifs_listxattr() so that the temporary EA open can reuse an existing
inode lease key.

> diff --git a/fs/smb/client/xattr.c b/fs/smb/client/xattr.c
> index 48d1b58a50f69..77028cca11de0 100644
> --- a/fs/smb/client/xattr.c
> +++ b/fs/smb/client/xattr.c
> @@ -423,7 +423,8 @@ ssize_t cifs_listxattr(struct dentry *direntry, char =
*data, size_t buf_size)
> =20
>  	if (pTcon->ses->server->ops->query_all_EAs)
>  		rc =3D pTcon->ses->server->ops->query_all_EAs(xid, pTcon,
> -				full_path, NULL, data, buf_size, cifs_sb, NULL);
> +				full_path, NULL, data, buf_size, cifs_sb,
> +						      d_inode(direntry));

[Severity: Medium]
Should smb2_query_info_compound() reset retries and cur_sleep to 0 on the
retry_without_lease fallback?

Passing a non-NULL inode here activates the lease-reuse fallback added in
commit "smb: client: reuse inode leases for EA opens":

fs/smb/client/smb2ops.c:smb2_query_info_compound() {
	...
	if (retry_without_lease) {
		inode =3D NULL;
		goto replay_again;
	}
}

If the initial lease-reusing open hits a replayable error (-EAGAIN) and
smb2_should_replay() bumps retries and cur_sleep, and the replayed CREATE
is then rejected with STATUS_INVALID_PARAMETER, the non-lease fallback
jumps to replay_again with stale retries and cur_sleep.

As a result, the fresh non-lease request sleeps unnecessarily via
msleep(cur_sleep), inherits the depleted retries budget (failing with
-EAGAIN once retries reaches server->retrans), and spuriously sets
oparms.replay and SMB2_FLAGS_REPLAY_OPERATION on untransmitted PDUs.

Servers enforcing SMB3 replay semantics, such as ksmbd in
smb_grant_oplock(), reject a CREATE marked with
SMB2_FLAGS_REPLAY_OPERATION with STATUS_FILE_NOT_AVAILABLE while an
existing lease break is pending.

smb2_set_ea() has the same missing reset on its retry_without_lease path,
unlike smb2_unlink() which resets both retries and cur_sleep to 0 before
retrying without a lease.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216044006.VPVQ=
LxpsST65r7VJlvhaIw2EBxgopvfRtiy2MboG_CI@z?part=3D23
