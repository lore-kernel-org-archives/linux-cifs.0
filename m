Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797459197;
	b=hPFPbQq9Sp1hksrMuLt2WShbL46wykEVwpvsSLza014b1FXkyByIOaGkRpAwdF/xi2xg
	 wOdCzgMJBDYw2/Ef6FPc4K/cHu7ECmVZsQZo9LxcCd1gs6nNzSv2HVL3zt3C/c4FJpbSZ
	 vRdNGvHLNqzt05yrixd5wjOT+UIN0fAUgY3lSkaJgfigNWH83inyDLIqfhRc8Xz0vdt0W
	 WFMAs+c2urtLOFtXd2oYXjjR/W0/0RmWxCVqFJVLLNNomY6fccko9yBfmA/njTTsmJMAQ
	 bupAyWEuuUVXSk6lfFermXXsiPPzkhPOXkR/n9NDpcQi2r/N9A1zdBtuJ/h1KXGmNXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797459197;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=a7yDvazZtTkryPoRPXwPi2twI7GeVz7z/++HXSOzAkU=;
	b=Hd15Z+G9A9wwlZ9B4eNIPxKlCLfTbuxRJxbshWiwz2WOFAVm5+ZQuiAxFq2s5kFQ0eq9
	 J9w9rk/i6DVKNgKxFGgGyrJ/qKAjdjVSB3AaUawE8Ma3e6rtmIzQFUkrxZp4/nJaLxGkM
	 fqRT8DSuJy6i2tTJYL8e5xBbRBvu3LnG/mN3ssjIyzDwAeREjKpchchp4MCjmLONCAmMN
	 nBK9fFF1Sx72WZ7kmJvAwO/1dn77HCPSEF5GZThPISPGWkWFWnc1svbVsGM8bplfR5AP3
	 waVGq4u3n0n6B555mVu464B+ELBaEG+b3dwP1JYHmI0DYaoDLfT0xaw8trBqaXcwS8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eW+KJ46M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9997B606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 22:13:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eW+KJ46M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62DE91F00936;
	Wed, 16 Dec 2026 22:13:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797459197;
	bh=a7yDvazZtTkryPoRPXwPi2twI7GeVz7z/++HXSOzAkU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eW+KJ46M9AA40LI0D9bX3fW7WvWYI8KOFmC+ULjFTbyX5uoSEOQy4p1Ja2udFQ/5O
	 tnk278piNXNjVD3r5XXz1TQxg4DOK4TiEX4ismZfihOotxs5rWVVYLOw/ycQzLR2CZ
	 mSCZFZzC24CGKg82sivQEQyQs5W2zFjGAg+U0tF9SvFLZX5EAalOM4eKFGuiPVc7eo
	 yY7HigchVgupzA27WvT2Pe6lwdK6gSmr8kdO4ZXkrTKFmNN0P7Ouh9awStdve0TOH/
	 TJfuFByO0q5eVheJO8pDEFq48wFGzKuy//ASTtJoAhblhAXlHitCMNz1fZTJAWgbKK
	 50ExbmOx1rLwA==
Message-ID: <sashiko-outbox-274104@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 00/24] smb: client: don't sleep through reconnects
 and umount
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Metzmacher" <metze@samba.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <cover.1797453367.git.metze@samba.org>
References: <cover.1797453367.git.metze@samba.org>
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
Date: Wed, 16 Dec 2026 22:13:17 +0000

Sashiko has finished reviewing this 24-patch series:

- Patches 1-9, 11, 13, 14, 17, 18, 20, and 22-24: no issues found.
- Patch 10 ("smb: client: wait for pending mids instead of sleepi..."):
  1 potential issue (1 Low)
- Patch 12 ("smb: client: add cifs_server_wait_for_exit_ms()"): 1
  potential issue (1 Low)
- Patch 15 ("smb: client: let SMB Direct connections use the srca..."):
  1 potential issue (1 Medium)
- Patch 16 ("smb: client: soft mounts only wait until a reconnect..."):
  1 potential issue (1 Low)
- Patch 19 ("smb: client: don't sleep between server close retrie..."):
  1 potential issue (1 Medium)
- Patch 21 ("smb: client: don't let compound_send_recv() clean up..."):
  1 potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 10, 12,
15, 16, 19, and 21.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797453367.gi=
t.metze@samba.org
