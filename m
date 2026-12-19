Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797658548;
	b=AR3Rsn0nmxHbeG23Es/Zarmx8IhXSikaPynIdgE/SBg7gNJtUcJ+I3lsDeopFiCpS66e
	 naEcKHy8wHJvAMbTWftWRAQo5mTKA3GcKylIePNa6g9a+nLHM3y6PqxEzWJWab/lCi3PX
	 95yJmLYo2K4hDq2r5CxEdxAxwdDC1BKzjTLhzlu528IRSs5JnEBeNYJjBkb3CVk8Q/98R
	 j3qnBpH4qfJEUaz5ikHCd/P7m52hJsFhRChtDvGOHJzpZt1Dmmed0oKCYMSivC9k2Sil8
	 q5duHWafqrOmy167VAcDgFaHzXAK4dOEamoRK7FEe6g4ksdmNvMaptY1tHvj9K1mqJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797658548;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MPUCyAf1vvXkLhozzGiUdLNUeYecX/TbZx6hXqAReh8=;
	b=Tf32HllJFff+nVRg5Q9e7ds3uH6GDI0zwGD4RLl6xDSBLkUxwj5BW09F8P7p8axL5h2V
	 +taNqb896CLLg3aeRJ4b16dN6tDXWVXFTHROgrGvnr9xLmaarg8dx5V46lNjkZwt+yOEO
	 R01/AAth/QEV3bJmOKj+MbZf0FO6N7S3My9cu1SO0D2cKTgiNCT3QwCMM3O3leBKSgQHb
	 UNW3CcArObu35tK6bVx4Oo8yUi1sEbpT+qK7+W5tlVWi9hEAeSwRCRl2XKHwOcrS8jKeb
	 pg5nyt3UOcwHSBuB1pPTWq+Up0rMlK44idPZjnMOPICxn5gmbo1PNOIFAP67ZK2Vm8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Frr+bDfl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21A61606A331
	for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 05:35:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Frr+bDfl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 914AA1F000DA;
	Sat, 19 Dec 2026 05:35:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797658547;
	bh=MPUCyAf1vvXkLhozzGiUdLNUeYecX/TbZx6hXqAReh8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Frr+bDfla1bn25s0mX/YiiahfzZVik+pRCNwp3lx7WERX1gSUrwjAFcM2c1kJ7Vf7
	 Yu78pLP2EpkIJcBgyxYazeSr0LvTq6DYtT3UCZLZysRLgtaivnIYNXUyxKelvYPWN/
	 YgnwS9NjoGABUy/AyCVifuvcKI3NKooe9ta/cvL4S4WNugO4tbnvT500oe5sASQAwT
	 5GDSXJlM1ZMeWIBEe2mPIyRBFQtRRynMgaAy7O8Qhwfnl9dy1ROTeEbm1nx7uFg2qb
	 OaHntjwYrDZJne5PTncCsBOwRKzDYl9GiwaPmdESzpttCZk7flj2bj0kgZO4zbUXbU
	 q2IflK5Ha0uwg==
Message-ID: <sashiko-outbox-279045@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ksmbd: Avoid a false FORTIFY_SOURCE panic with Clang
 23
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kees Cook" <kees@kernel.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <202612182128.E5969EB378@keescook>
References: <202612182128.E5969EB378@keescook>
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
Date: Sat, 19 Dec 2026 05:35:47 +0000

> struct sd_parsed has several members of type struct sd_in, whose pointer
> has __counted_by_ptr(len). For such a pointer in a struct variable,
> Clang 23 takes the counter from the first member of that type. So in
> ksmbd_sd_decode(), it checks the read from parsed.sacl.p against
> parsed.owner.len, and three of the ksmbd_secdesc KUnit tests die with
> CONFIG_FORTIFY_SOURCE:
>=20
>   memcpy: detected buffer overflow: 48 byte read of buffer size 28
>=20
> The code is correct, and Clang 22 doesn't have this bug. Access the
> member through a pointer, for which Clang 23 uses the right counter.
>=20
> Tested on x86_64 with Clang 23.1.7: all of ksmbd's KUnit tests now pass.
>=20
> Found and fixed with an LLM's help, while testing a fix for Clang.
>=20
> Fixes: 217d4249c651 ("ksmbd: add a security descriptor decoder and encode=
r")
> Signed-off-by: Kees Cook <kees@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/202612182128.E5969E=
B378@keescook?part=3D1
