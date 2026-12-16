Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397765;
	b=1V1wyvaqwWZHL4lqP0Zaz8ZNseDzkYq8BE/PPO50RVeK9ogYwQGkewJIOj61Bi6lVrOh
	 Xkz0pZUmscCfmlRKxzPV8aVB0jlhQ8JLdM66PwF5sUp4Y5MMQOi8KwYQFEsvwzNEBspla
	 L2D3eUKc7iKXcNrU3nPEMdTqfQpWgkGqChSn9SEkXRLQtX/hHc9boBnfCu+8sVIuaGRb9
	 ZdjJqBQWibIwoxijGLFcQMKKd7vZRV70m9Hr9jYPHY3KK74BnUoKPZhEe3LArHciPGkOY
	 zEpWTVDliggCs87j/WNdfcMFooWYrWOV3LPmwbdhI799FRzlL8c/pQ8a3D8x1E87taQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397765;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=v8cgqscu/iZQBO+EGA4Chdo6BESgaTxCwUkxBE3u67o=;
	b=RFwG19BD9t2NgJCMWi9+HQsxnWVHrkU5cN8OTVvPqbYY9h6U1oaCgOMLArqBgpXOr5Wi
	 eWqhVUwKuL+RMzIbwdBBxGjGX6NLstnGh1pXWhJ+9cZWJ6rubv3CHBhWUDGhhunSy2/Vz
	 9nBe8K1gFgaAk7BxNvPkCaVi0JFIXqSHNBdqKfAObIdNE7f/WDXTvlDmxFXvCKBi54fg0
	 DMPzNPPLa/u+IcL1e33WxtVVlZr35zWyTfY9OcUfuZqYFcA35SsKt8lteih+Lp95XncVU
	 A7SuqeMnDBWJNugxCIH2xqKOJhODUtnnI39Zym9ko9LmKxzprHSudKQRH3aGysaY5DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YFCSZ4M5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B982606A31F
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 05:09:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YFCSZ4M5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B70201F00936;
	Wed, 16 Dec 2026 05:09:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797397764;
	bh=v8cgqscu/iZQBO+EGA4Chdo6BESgaTxCwUkxBE3u67o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YFCSZ4M5i+c74AbPtomKIBR7/3YnGN5Ij+eXJAOIe4hrX8jHEg20yXSKuxa6gN5Kc
	 qVpBeJcLg2Jj0YSeprcnHQHA91glL0GumFVLrsI6cLvmIovKBN/cl4S2qGfeSgqFtn
	 SSptR/ZdTKgribmtBPD+sOmI3GB/gxi3EOt1+GvgSKhQpoZVMY0Xt4S5hqwJDa9xt2
	 MM4iYoTMmBpMRpQ7xRBDjEnG4131tpNU2YkFtvUJ3QW2pRkbWbU5O4z3of6m0l0UA5
	 UQwMcsPVjsPatLkv2f+CAxDsKqMWFCA/ELSjEh/5xRVZFajxcZezskmQ3od5KUPbcW
	 HF6t0ydhdYn2w==
Message-ID: <sashiko-outbox-272138@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH RESEND 01/29] smb: common: define SMB3 POSIX
 extension version tags
Reply-To: sashiko-reviews@lists.linux.dev
To: ChenXiaoSong <chen.xiaosong@linux.dev>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261216044006.VPVQLxpsST65r7VJlvhaIw2EBxgopvfRtiy2MboG_CI@z>
References: <cover.1797337087.git.tanze@kylinos.cn>
 <20261216044006.VPVQLxpsST65r7VJlvhaIw2EBxgopvfRtiy2MboG_CI@z>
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
Date: Wed, 16 Dec 2026 05:09:24 +0000

Sashiko has finished reviewing this 29-patch series:

- Patches 1-3, 7, and 14: no issues found.
- Patch 4 ("ksmbd: match SMB2 EA names by exact length"): 1 potential
  issue (1 Low)
- Patch 5 ("ksmbd: handle empty and disappearing EAs"): 1 potential
  issue (1 Medium)
- Patch 6 ("ksmbd: bound SMB2 EA name debug output"): 1 potential issue
  (1 Low)
- Patch 8 ("ksmbd: validate SMB2 EA list entry boundaries"): 1 potential
  issue (1 Low)
- Patch 9 ("ksmbd: restrict credentials for EA mutations"): 2 potential
  issues (2 Medium)
- Patch 10 ("ksmbd: set namespace-qualified EAs"): 4 potential issues (1
  Critical, 3 Medium)
- Patch 11 ("ksmbd: fetch xattr data after a zero-length size probe"): 2
  potential issues (2 Low)
- Patch 12 ("ksmbd: restrict credentials for EA queries"): 1 potential
  issue (1 Low)
- Patch 13 ("ksmbd: factor single EA response encoding"): 1 potential
  issue (1 Medium)
- Patch 15 ("ksmbd: exclude ACL xattrs from SMB2 EA queries and sets"):
  1 potential issue (1 High)
- Patch 16 ("ksmbd: validate EA lists before CREATE and SET_INFO"): 1
  potential issue (1 Medium)
- Patch 17 ("ksmbd: advertise POSIX extension v2"): 4 potential issues
  (1 Critical, 3 Medium)
- Patch 18 ("ksmbd: enforce SD permissions before modifying ACLs"): 3
  potential issues (1 High, 1 Medium, 1 Low)
- Patch 19 ("ksmbd: support Unix well-known SIDs in sid_to_id()"): 4
  potential issues (2 High, 1 Medium, 1 Low)
- Patch 20 ("ksmbd: skip zero-mask deny ACEs for the NFS mode SID"): 2
  potential issues (2 Low)
- Patch 21 ("smb: client: reuse inode leases for EA opens"): 3 potential
  issues (1 High, 2 Medium)
- Patch 22 ("smb: client: negotiate POSIX extension versions"): 10
  potential issues (1 High, 7 Medium, 2 Low)
- Patch 23 ("smb: client: reuse inode leases when listing EAs"): 1
  potential issue (1 Medium)
- Patch 24 ("smb: client: avoid batch oplocks for reentrant POSIX..."):
  5 potential issues (1 High, 4 Medium)
- Patch 25 ("smb: client: send namespace-qualified EAs"): 10 potential
  issues (5 High, 3 Medium, 2 Low)
- Patch 26 ("smb: client: reject EA values that cannot be sent"): 1
  potential issue (1 High)
- Patch 27 ("smb: client: parse namespace-qualified EAs"): 2 potential
  issues (1 High, 1 Low)
- Patch 28 ("smb: client: query named POSIX v2 EAs directly"): 1
  potential issue (1 High)
- Patch 29 ("smb: client: query POSIX inode info by open file ID"): 5
  potential issues (1 High, 3 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 4-6,
8-13, and 15-29.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216044006.VPVQ=
LxpsST65r7VJlvhaIw2EBxgopvfRtiy2MboG_CI@z
