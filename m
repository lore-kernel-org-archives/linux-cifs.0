Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798481468;
	b=YHdwjjJnwsC2K9uGDdS3H9p8en4iutq1xnAh7my/HY5jKTWyMCTpfwPQTVYCvL0azKhV
	 2SpUlOT7SZsc7DSggE5i6vSzT6dFYj2wvQYae/CpZarB4JI3BQgcc0qRQtOUgi0l7Apdz
	 fUn10DPKDUudV0UXDm6IwCg1eR3iVDWqplN75Cyo0hPJt2L3XmhdlknCuKPuEmgZ+1F4T
	 VKfF7Ow9RHFCR+7wZzsichuZpK58kQor3l4YxqFIecENx+DXUFj4tVcHLhQvdLqDfhl7y
	 zefUvqdunkj/rMJSUl8XFTM4mYHYr7oKeUCqeqllEix0OenXcaUPfHLQkLkzp068MJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798481468;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1gmtWGx2f9uVgvTyAiSZINGTihy3VUPBAqDGSX9TIAM=;
	b=fy3eYiN6DU+w5WiEiso4DYoJdj7EqknQjNZS8qgo7OgBLRpAc1rWBS/nRysFklgGqzyA
	 CCf8T23Vft+8wfxwH4nQYDFXfA3pzopG/Qrgn4PEKeW23MyjrvYKPh43cKf4BaYuHoVD/
	 ri/hw6dhDNu5hiWsrpWbj2zNyJnNPzSL07GepLa5JGsDm1gM1Q4vpApETsIYwDW7LEtXz
	 hJPAeb0VhjdSFJvd8Bkt+b7UyGYuUY6drFtcDSqKhc19A43g/gyW1W8ncpji0gkig7fH0
	 yLmLCP/G/tubNdq5DOK7U3wJTk+ZTdAqdcLJ0sdVh3sKsE3W7OFqylqVPzTkl5P6nAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VPJeZL4Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B20BF606A335
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 18:11:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VPJeZL4Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 317E21F000D9;
	Mon, 28 Dec 2026 18:11:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798481468;
	bh=1gmtWGx2f9uVgvTyAiSZINGTihy3VUPBAqDGSX9TIAM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VPJeZL4ZmLnYZ0QoiZt9PaM/wBr8FAcdNHm13zyOP5jDtumZ+MSp15BaBnNGMQS0M
	 FO+NeVR9CMDFnihe+OefiG/DhyC75uSgyNdwDxz4JiU4REqiFDaWPJVB+Jz8KjpqRg
	 N645R0pzt9CtkI/keK+i42XHXszf1cfGYWyDWhMY1bLppRx4dxcRHeW5gH7i77Hylf
	 wAeTX2FbFwRt0MvyJHvDhLZcoaqeyRbE+gi7868jfwG39I1RVcwIkJKtneymYDVj/n
	 ItbbF7RAbQ03BaZoOtkWuWnaiG9Abtjrmp8ZZZi2WWtOoJYdC75KeIm6MfNN9X+4EV
	 RYwu7q4iD+w5Q==
Message-ID: <sashiko-outbox-290704@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] smb: client: drop setuid and setgid when creating
 files
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladislav Lesnichenko" <lesnichenko.study@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261228175908.462730-4-lesnichenko.study@gmail.com>
References: <20261228175908.462730-1-lesnichenko.study@gmail.com>
 <20261228175908.462730-4-lesnichenko.study@gmail.com>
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
Date: Mon, 28 Dec 2026 18:11:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] smb: client: __cifs_do_create() checks CAP_FSETID instead of
  CAP_FOWNER
--

commit e98c1da47b70c0401f4abffaec21a02b42d38426
Author: Vladislav Lesnichenko <lesnichenko.study@gmail.com>

smb: client: drop setuid and setgid when creating files

This commit strips S_ISUID and S_ISGID from the creation mode in
__cifs_do_create() when the mount does not use noperm and the caller lacks
CAP_FSETID.

> diff --git a/fs/smb/client/dir.c b/fs/smb/client/dir.c
> index 7633551c4efa3..02e2aa166d728 100644
> --- a/fs/smb/client/dir.c
> +++ b/fs/smb/client/dir.c
> @@ -221,6 +221,15 @@ static int __cifs_do_create(struct inode *dir, struc=
t dentry *direntry,
>  	if (tcon->ses->server->oplocks)
>  		*oplock =3D REQ_OPLOCK;
> =20
> +	/*
> +	 * The owner of the new file is up to the server and the mount options,
> +	 * it need not be the caller. Don't let the caller create a setuid or
> +	 * setgid file for somebody else. An owner can still use chmod().
> +	 */
> +	if (!(sbflags & CIFS_MOUNT_NO_PERM) &&
> +	    (mode & (S_ISUID | S_ISGID)) && !capable(CAP_FSETID))
> +		mode &=3D ~(S_ISUID | S_ISGID);

[Severity: High]
Should __cifs_do_create() check CAP_FOWNER instead of only CAP_FSETID?

In setattr_prepare(), setting mode bits on a file owned by another user
requires CAP_FOWNER via inode_owner_or_capable(), whereas CAP_FSETID only
allows keeping S_ISGID when not in the file's group or preserving
S_ISUID/S_ISGID on write.

A non-root process with only CAP_FSETID can create a root-owned 04755 file
via open(O_CREAT), write an executable without setattr_should_drop_suidgid()
clearing S_ISUID, and execve() it to gain EUID 0.  Conversely, a caller with
only CAP_FOWNER loses S_ISUID at create time even though chmod() allows it.

To match chmod() when neither owner nor group is known before creation,
S_ISUID | S_ISGID should be stripped unless capable(CAP_FOWNER), and S_ISGID
should additionally be stripped unless capable(CAP_FSETID).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228175908.4627=
30-1-lesnichenko.study@gmail.com?part=3D3
