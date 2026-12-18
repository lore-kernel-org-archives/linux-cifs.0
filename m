Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580202;
	b=t40jKkdGN5lf0QvQGl9hJIMGfJT0EImJ3dgzYQmTuMa834vxIZjCINE9n2+YnvqfJTn1
	 7M0av45zAxeOKG4LkZGh+2zEIjxb6xpQmIqR1UkvxVrmJdxFBqfhtmdDiGHCSR6YEVJnB
	 jlWdp1lGr0kBSGM03PWu0BntOv1rEaeWPcB1l9XZynclxI6YgSILeBcDXD8C9gnkxhnVf
	 QTFlV5Njna93uS6OUiiKbzJMUpfJuo9LaarHMmPL1bqUky7VXkwa7eyu6H0tVoBYXijif
	 N1wNuQG+01UCcoH2a2XCuo3JHdwpGmKP4VGyX3xyPS8Z7n235UZZSdhbERVBn2Cpj9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580202;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bYwOLuiDUynheCnsDhChH16v3u8GXbJpt56m59psfAk=;
	b=kwtJpynx8SYgM83IbteWhuua0/RtaUtL1xzR1iWuLbySH8cwOJEB4oqHSScZjGKPu4nZ
	 noUZKeLnvVHqmZnLKhmuCfL1KrPd08i3yrZCDl7OFJ4jSfWr1WEvLGokGx8amwAaUhZYv
	 tcT04ultfnOTevSmfSkc3Iv+68z28X7UJH5baALdSCsYN98IsK1qVV9ZSraPERqfjDGDc
	 MlC4NZjQOKVypQ5kmIWYk57IPb69ycfdTzP3m/VY/lyaGTwjbD+MTJZQ6MCR7DZm30kDH
	 HDQ12NUYj227B/wB6xhfLTQYUzAZVVXkIzwySkAcBOHp8uG0PSx2ZXsRH+7SoLIOXPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DUjriqLv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21E33606A32D
	for <linux-cifs@vger.kernel.org>; Fri, 18 Dec 2026 07:50:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DUjriqLv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1C4F1F000D9;
	Fri, 18 Dec 2026 07:50:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797580201;
	bh=bYwOLuiDUynheCnsDhChH16v3u8GXbJpt56m59psfAk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=DUjriqLvElIg+T+C5xptHKApRxDggJgp2Boxxjxx3myQy/GGujmQQFPtn9jRHRLLv
	 RFFEIfdQlmq2+qAz3bRD/uBjjN58TH+WZZJOEfz5a5CNK8nonYqWIoxHT5Hmk5CfmP
	 2/qT9zyQ7Q+16iwopO/MgptATz2twyUg8nQveqf031eoV6+dsTCrF5GZJWAlm62qms
	 5el7dh60cbrY1KwXhdw7BMNXkl+45gDIWQmmgVJUbXd3PqEw3XMMsMIWdgOVkjalxb
	 x1TzJnXLBQMI9E8zsXyvAxKjvnuLr08Kq3ZPwKRCX5fvvJ0Tz1GQbfz5EL621XVQya
	 3vHwDG53oNlVA==
Message-ID: <sashiko-outbox-276949@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] cifs: propagate DACL validation errors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Shao" <shawnq1@163.com>, linux-cifs@vger.kernel.org
In-Reply-To: <20261218074236.141045-1-shawnq1@163.com>
References: <20261218074236.141045-1-shawnq1@163.com>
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
Date: Fri, 18 Dec 2026 07:50:01 +0000

> cifs: propagate DACL validation errors
>=20
> parse_dacl() validates a server-supplied DACL, but returns void when
> validation fails. parse_sec_desc() therefore reports success with the
> mount-derived default mode still in cf_mode. On a cifsacl mount this can
> make a malformed server ACL broaden local access; the reproduced case lets
> uid 1000 read a file whose valid DACL maps to mode 0600.
>=20
> Return validation and allocation failures from parse_dacl() and propagate
> them through parse_sec_desc(), so malformed metadata is rejected instead =
of
> being treated as a successfully parsed permission set.
>=20
> Fixes: 0a8cf165566b ("smb: client: validate the whole DACL before rewriti=
ng it in cifsacl")
> Signed-off-by: Shawn Shao <shawnq1@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218074236.1410=
45-1-shawnq1@163.com?part=3D1
