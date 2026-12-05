Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796438937;
	b=B+rNbGONcyhC+LwDoqUN+t9yLe0yqRjh2tC0vYBBu2veptNHpc4qFPgFy38N4fqfvNr2
	 oFBNnxiIFhtiIDt4uZLW28uxrZmz3uCY763Qo/Gw3eqZxcIDVetKsxiYRjkPjhsG/IhkW
	 fBRfBb4FZ7SUdMgxZ2KHCmCjJlZwBYNkKOYY9KcEfFzecUElkU75LkSVLn30fTp8ByvhN
	 xHNb6kycdsym99EhtvOQ87sQJRwYl5DmtvY4gd58/455+S8ekGQXDRMfAtQuY/gn/AbHw
	 etFyWs3v8DdIQhwxWJ2EKe0idHxC7EI2rCrYpVobncSzi7W0zi2PUNkg25fJTSUJs+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796438937;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NzIzGLJmraYcBmzowjkIvW4QA1VcpD0is42abqu1UZQ=;
	b=zwjvjDuxgpRihd7oLCUD47zUMGxwhLdqhW6qY2PlBWikuc5PouIU6L3rcIN3VYTqvzJC
	 3M5iQEOuLOg3PKqgrtrYAHxB+IJzxF8YAe6hbvYnSxomO3bsA0niLGhubT7uxqNj0DguE
	 +j/w6se8WGx+YPLfmGxXroIR77x8DCa8y+MQgqn0vfrcrjuqNaEdw+SQ57WqECiTND7WG
	 Pgh7S6+QlRIkTwKo3FWuGmYq+KjiQUVN8ZBrH4DfirjFJlf+3Nu34hQTWvpP/m/YO9XGw
	 kt/ZgW8z+0wABUSlReSIzNXdqZCZ1fhVUa1KoxNytecQQfXyU/NO/jYyeR/ivDpamug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fDr3jP3g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94020606A32D
	for <linux-cifs@vger.kernel.org>; Sat,  5 Dec 2026 02:48:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fDr3jP3g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EA341F00936
	for <linux-cifs@vger.kernel.org>; Sat,  5 Dec 2026 02:48:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796438937;
	bh=NzIzGLJmraYcBmzowjkIvW4QA1VcpD0is42abqu1UZQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=fDr3jP3gu96b0WlEQwUt+nrpSXZBDCq9cpOHwV5jiJruXuyD1AOp+0w9Cf1HN9ytN
	 W13jRhLAbspaAGy8CYN72f0XqofkI2H+KlMiDQ4TfpbjBsRmvmCnDB4pHrnkgPQxUY
	 GAMgg5Spn8tPzDPCv6J893gPUFeoIJ8h/ExNHqFR08rQO09zQKEtxqbBf6mhkY6AQc
	 n76aoasCLMusv73fC9Oa0T2cEPHBy9wBf27afnn0WHL+CVyRnr4fBSwirOls5Ce2ed
	 m3hQRuikDP9GbFf12tKupPdGjEBwYJTlrMoiMRJUJwodJwoybZLjm2LxI2XXfgXdmL
	 WLGiFM3aZuXlw==
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so1974974a12.2
        for <linux-cifs@vger.kernel.org>; Fri, 04 Dec 2026 18:48:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGH06PmDdlULHB5l/vSYOi+b86LAzV9q77ccJjtQ21wj9C+05RiJExY2BL2l5FY/J8NB9lgBgy2X0vR@vger.kernel.org
X-Gm-Message-State: AB4q+uFhCsfzdJt1hQ99Qtv4RZ9EK9MWfpVxBco4x8tTDE6kiVZ0VzAR
	KSkKHahEoeKP1VsGC0Pq0TH0JFEF/WDO0WvIU7S4b+NK0pbyoUGWCWsYWtyacvfkUnxz0uVBr+s
	Bt4N5wLs2HAbq3PjIKqRrImi8BgLxZmE=
X-Received: by 2002:a05:6402:510f:b0:6b4:2aa6:2bf7 with SMTP id
 4fb4d7f45d1cf-6bcc1f2cf42mr2403591a12.17.1796438935871; Fri, 04 Dec 2026
 18:48:55 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <ksmbd-compare-user-passkey.20261204@iiitd.ac.in>
 <20261204151451.3533017-1-piyus@iiitd.ac.in> <20261204191617.574966-1-icb@fastmail.org>
In-Reply-To: <20261204191617.574966-1-icb@fastmail.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sat, 5 Dec 2026 11:48:43 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8_4kSmG772cEe4+zBQybFza_--AkN_hT=DmL5=39pTdQ@mail.gmail.com>
X-Gm-Features: Aa3M54q-4clOj5utK_Pm0Fq_BQVZhoSurLvLlyaIQqRHd26nDHLDx-Q9Ltm47xk
Message-ID: <CAKYAXd8_4kSmG772cEe4+zBQybFza_--AkN_hT=DmL5=39pTdQ@mail.gmail.com>
Subject: Re: [PATCH] ksmbd: compare the passkey lengths in ksmbd_compare_user()
To: Ian Bridges <icb@fastmail.org>
Cc: piyus@iiitd.ac.in, linux-cifs@vger.kernel.org, senozhatsky@chromium.org, 
	tom@talpey.com, chenxiaosong@chenxiaosong.com, linux-kernel@vger.kernel.org, 
	kapil@presceralabs.ai
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 4:16=E2=80=AFAM Ian Bridges <icb@fastmail.org> wrote=
:
>
> The size check makes the compare safe for every caller, including
> ksmbd_krb5_authenticate(). destroy_previous_session() already checks
> the passkey sizes the same way before its own memcmp(). A later
> cleanup could have it call ksmbd_compare_user() instead.
>
> Reviewed-by: Ian Bridges <icb@fastmail.org>
Applied it to #ksmbd-for-next.
Thanks!
