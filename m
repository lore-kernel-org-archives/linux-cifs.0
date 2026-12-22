Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942835;
	b=cRL59boa7resBMVfFF/IDmBfg/u8eKe/a92OxH8q8bCQ904aIsSyZH+K2ZDi6g+ZxuNa
	 H4XioF+AuDHur5ad7Fc//5LCvCX4JO2gUIxaxojAsuYMEF6RwJ7s96BZwI9f3ceMKvRwt
	 SxwXXtoGPHI3CzbaMGCd4NEaKC+7JcPaShPphWBlWZKsQjczMn8ITqvCF/fwl+FZeNUG3
	 bYrokH4hOq8wyEOiEck8SXXmOypPW2xb1Vw0+4CmapwypAW2+h9+oTd/xqN5j/PAYOVmW
	 nY+h5EK4yz8kGdL0yTqu4s377iv0H2b/G2F2Qcezg/gQPePCPgzv4xowtJs4jf++uBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942835;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2z4xBDeGlwtzkotz843NkVa5Ey9A92FbYGC91l+zPfM=;
	b=YBxbBVGMIMKxoF8yGswPCHfI5Y3RwjxoDwJ2Yv05KtugArD7i/Jbs44UT7Y4B1ZqiM0H
	 4DPmhYLUEHstnlVmqbnEwRB1OBC9ga38cIRGGf0H6miAfn3W38y6wLAuk2fVyIyDbKqZI
	 0zRacZvQ3WF4KO8DB4qk9CYBgpQ6B1wugz+6+43bIaCG3BwXtCVurvgFRe8eJ5MyCLkO9
	 V1VaRsFRMil6m2kGNqh5flX5d4uB88/wjpsy1Kd/kEKM09RJcWPo3YnDl6t9+u72Wqvk4
	 rP8yGmG1pxE51dSD7wasX0A9AZ/VboFiafMmyNj5DZMV90rxQsQQq9l9LA9H2DAzf3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OzeJHZaZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FCD160A2628
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 12:33:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OzeJHZaZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA3491F000DB;
	Tue, 22 Dec 2026 12:33:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797942835;
	bh=2z4xBDeGlwtzkotz843NkVa5Ey9A92FbYGC91l+zPfM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OzeJHZaZgz8rRR2V7FFyqKa5PJjFzcZVjh34Lc9/ZcoULPA/8la8y3GpcC3QcDoZM
	 x30xWS7jBeHafr7Xs+LLHVz9Pyn/GXNE5Vg0CNFHg5ARq2hT3D92vXbS9W0XJUto6T
	 EdU+cM8FMSUyks2DZKV01zr5/sqITzjEFfBYBtT2PED25cSTQAXNtnz+gePssVVmR1
	 +QV6F6hZtkOTstdCbvs7wo+n09Dawl355rl7l0h/YREsH7OqkNmJbl/MU7l7D2hX3f
	 pV8Zi8T1F/JUBvF/LeDhvD4unaVZglXVBUqDkadlHtVBcOdFeDvZncDKxlpbg2Z93W
	 +UChTfb1xBPcw==
Message-ID: <sashiko-outbox-284265@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ksmbd: check the DACL for the access an overwrite
 needs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hasan Flayyih Abdullah" <fleyah33x@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261222122317.2692-1-fleyah33x@gmail.com>
References: <20261222122317.2692-1-fleyah33x@gmail.com>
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
Date: Tue, 22 Dec 2026 12:33:54 +0000

> smb2_open() checks the stored DACL only for the access the client asks
> for. FILE_OVERWRITE, FILE_OVERWRITE_IF and FILE_SUPERSEDE also empty the
> file, but the disposition is not part of that check. The caller's right
> to write is then checked only by vfs_truncate(), which uses the file mode
> and POSIX ACL. They can allow writing where the DACL does not.
>=20
> For example, the DACL can deny a Unix group FILE_WRITE_DATA and then
> allow Everyone full access. A member of that group is refused an open
> for FILE_WRITE_DATA, but an open for FILE_READ_DATA with FILE_OVERWRITE
> succeeds and empties the file.
>=20
> MS-FSA 2.1.5.1.2 requires FILE_WRITE_DATA for an overwrite, in addition
> to the requested access. Check both against the same copy of the DACL, so
> that a change of the DACL during the open cannot satisfy one check with
> the old DACL and the other with the new one. Do not add the right to the
> returned handle.
>=20
> MS-FSA requires DELETE for a supersede instead. Checking that would not
> help: for an open, smb_check_perm_dacl() adds DELETE for any caller that
> an ACE for its own SID, Everyone or Authenticated Users matches. ksmbd
> implements a supersede by truncating the file, and the sharing checks
> already count it as a write, so require FILE_WRITE_DATA for it too.
>=20
> Found, and the fix and this changelog written, with an AI coding
> assistant (Claude). Tested in QEMU over SMB3 with and without the patch.
>=20
> Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
> Signed-off-by: Hasan Flayyih Abdullah <fleyah33x@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222122317.2692=
-1-fleyah33x@gmail.com?part=3D1
