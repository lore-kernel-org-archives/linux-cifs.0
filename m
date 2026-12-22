Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935378;
	b=DngM4GoyzlSEbaPEwkWiGmofYvZX7Aw7Otfq7m8kaLndKd+cdQ8RSbUhIJz3REc/PxVP
	 4M82Y8D/kv5NK8ptOPb+h667OC2BbW7E9yhezRIrsfvq5Oh9ZQgzLdf6ATvQeigKpQZHv
	 Im4Rfrv7I0paErM87pErfc+qtebbDjaMSYqBzPImh9Iv4g+BEaIxDYV+cYLTmsCS463Mw
	 W543SXJ7sR1gvfl+OBUA3fwTB6R6Vu7VLVSDugnzUf5pqgCeRkwMzpr3X3/6rz+wND+Hj
	 d2W+rSYDFueAglgvO3+AXouLZFi8Z7c+nj1WLThYIq9Bg2M9UgUd/4QzypGv7TTkgyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935378;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=z9xIRpN+GhDh/7XBtL6QDgoHikrnj9wmumjP+a++nBI=;
	b=m83XKULShKqBn+YzU1Nla87stGTrZ+5fHWjdeBUCWFw5Qp3cD7XwyrURGBjIcQ6ogsLg
	 CBBdpPaZFnrKwYtQDBJ2Bb7o1kVIEYv/0oWkX691GX7lq2s1akZ11Vg6qc1Ie4p3GNOCS
	 UG5B2YaV2sOebUSlh8Gpkb6ZRZ6dAOEbQQlIrrbtSFkJe7+ixth+NYqQqlFrbu2LQbwYf
	 g120jTXqEhUlALT7TVRdJ0GGy6tELsBd0QoDs99WIeCVYFGYOV841xPYCYXQn7/GUgWxZ
	 JcaRKR7EjFx+nZJ88FTkGuIdnS0pbZc4t6ukRNvEQO4bVUyxRMg6CdlntuCD3Q0Sd0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZUwYLN5P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CC97606A333
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 10:29:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZUwYLN5P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB8F81F000D9;
	Tue, 22 Dec 2026 10:29:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797935377;
	bh=z9xIRpN+GhDh/7XBtL6QDgoHikrnj9wmumjP+a++nBI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZUwYLN5PUEmAgfMicTazSYN9bbkKyfC30zUuaJwAT2KQpCD3QFM8KCkKpFj3/ztsj
	 pn0J2i112pijyt5JmrNaf5urw4c2mE4ue/iC8+7Krcpy8qCeMDuLgxULSUdVH8TSMv
	 uFejMVXPFnURORS72I0gGIzYg/4L/bBJE37995iZCbt96T2fS0GmjHH/aaRryYbjIy
	 I5a4BnMNPONYWzwAOuFdC48jtINQ0vVHZE8MSB02NLf706xmnmjUNCTTmorZ6mFyC6
	 JAsCsSBcLMCOA+/2+QTlHuc8X0ofiLZyXFi9KjoKlsMF3qS4EmY/6297WmkPz2SoFE
	 W56fKuBpV9+hQ==
Message-ID: <sashiko-outbox-284132@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ksmbd: check veto files when creating a hard link
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hasan Flayyih Abdullah" <fleyah33x@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261222102030.2001-1-fleyah33x@gmail.com>
References: <20261222102030.2001-1-fleyah33x@gmail.com>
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
Date: Tue, 22 Dec 2026 10:29:37 +0000

> smb2_open() and smb2_rename() refuse a name that matches the share's
> "veto files" list, but smb2_create_link() does not check the new name.
>=20
> On a share with "veto files" set, a client with write access can
> therefore create a hard link with a vetoed name, or replace an existing
> vetoed file where the file system permissions allow it. The returned
> error can also tell the client whether a vetoed file exists.
>=20
> Refuse a vetoed link name with -ENOENT, as smb2_rename() does.
>=20
> Found, and the fix and this changelog written, with an AI coding
> assistant (Claude). Tested in QEMU over SMB3 with and without the patch.
>=20
> Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
> Signed-off-by: Hasan Flayyih Abdullah <fleyah33x@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222102030.2001=
-1-fleyah33x@gmail.com?part=3D1
