Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798043719;
	b=xeqPzpM3Yq+ydfxnCercgyPEn60zM/N8wg5jLilsfOMDZHKfvZR4paB5uZ/agTAD1Xh/
	 8CzkkPXtmQB1wJ2dLlUohzkig6APsJGPV0E6s1egA8SgrhPkU7pZOkd8GsS4A1o812mCK
	 gIYPJ9r8jB7M3asr+w/26EMZ2EoLhqk3xQJgPgLFzzR7G1YN99fs1LhGczEspP1FdSz8C
	 rVw+3P1mvFPltg0Ga0RDfP6VDg4irlbwR9Dt6orM4La8rWxKsHjG9FhZPjQZ0JmDhiVwQ
	 YwPjomr85Jkh+BYR765Df9rO2J8M/0POWZ0A2AmDORXg1ImKP6kmDcG647reAWF4elg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043719;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XV2PiUulgtFwM9wyKzm3Sc6f7d9Ak9gaLQP9S/e3aYQ=;
	b=MtlxDQlo1hMRnkIeK3n2DFHVDgBSfEN9qm6XibHb8zTs6GUcQSTpbatxtMfIIFD6B4iu
	 LRHPfBZRWWpQLa4bGQ15aeyDEgZWpuez1xEav6NUggk2poqDPyevB4I8kO4MrEMeuFEpi
	 wPWX6G0vx1xROGsniiBWsu9YYcPwFMANspEi9v4oxxdxyqDtHB5vFitf7AzVpm0z76JuX
	 drvdMnLGIa8aET2QlTqHu95sMwaUfNNYOkDT5zON+6yVLbSbGOEL1gb6mdItvTSjyHQzX
	 HPiZdQkPC+rluj0lOrQRc/wG0GTnkaN4rt0ot1gbRyYMqJLPAemqdLnX6vI4XPHovxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OgB5Q7LO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2B65606A333
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 16:35:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OgB5Q7LO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 307A31F000DB;
	Wed, 23 Dec 2026 16:35:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798043719;
	bh=XV2PiUulgtFwM9wyKzm3Sc6f7d9Ak9gaLQP9S/e3aYQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OgB5Q7LOHTjeOWLTtRkcl0l2StBoEAC2c+fHCRXU4gyUmEm1uQ3ZbXR1IBNW39/jc
	 mvVnvccWJg5Y26GJnOcMWFt2eVBbYA+Ia1x/De/9iMLwgDSM79Vw3a1tDdwQzzf2aj
	 MxNrpt2bYXtVGE1Ohk48G2DGK+9gGXQQ697Az55ME2bG7zf2xy2S2BHxX045ski5mX
	 ZVfK4fk92luTzXMrtGYKqwmIvsCUcOtT2DB45nqjISTSVksYUKjbHmOF8idp48pzTY
	 OnppadI7oG/ine3p0YDHofqpdEoWV6tjXru/gDztwbNcPuYhDoXnA737lWP+fZgcnD
	 JaJFR4PT5e6Cg==
Message-ID: <sashiko-outbox-286413@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] smb: client: do not add duplicate cached byte-range
 locks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zong Cao" <zong.carry@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261223161450.2826810-1-zong.carry@gmail.com>
References: <20261223161450.2826810-1-zong.carry@gmail.com>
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
Date: Wed, 23 Dec 2026 16:35:18 +0000

> When cinode->can_cache_brlcks is set, cifs_lock_add_if() appends a new
> cifsLockInfo entry to cfile->llist->locks whenever
> cifs_find_lock_conflict() returns false, without checking whether the
> same owner already holds an identical lock on that handle.
>=20
> Repeating the same lock request on the same range, such as taking the
> same F_RDLCK range twice, or the same F_OFD_SETLK F_WRLCK range twice
> on one open file description, therefore accumulates duplicate
> cifsLockInfo entries in cfile->llist->locks, even though the VFS lock
> table coalesces them into a single lock.  When a lease break later
> flushes cached locks via smb2_push_mand_fdlocks(), all duplicate
> entries are packed into a single SMB2_LOCK request:
>=20
> - For duplicate exclusive OFD locks, a server that follows the MS-FSA
>   lock rules refuses the second exclusive element and fails the
> [ ... ]
> drop another owner's lock.
>=20
> Fixes: 85160e03a79e ("CIFS: Implement caching mechanism for mandatory brl=
ocks")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zong Cao <zong.carry@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223161450.2826=
810-1-zong.carry@gmail.com?part=3D1
