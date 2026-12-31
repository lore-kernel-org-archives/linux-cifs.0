Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798676407;
	b=fPUD/YPADg4+AmN4KsEE0sclOoecX/FiaaFYAhC1n4OiooGnkIlUCXoEj672+75WYzBy
	 z9t9PNxlJ8V+X6++2XvdOyJ/Tn1RsEcUJniDcS8Fj4zmWhxHN7DQyQx2t9y78YiSNMw01
	 DbOtFK67UDRPSl4Q4cGq6HnjhnPM7vrWxbm/J9KQ2jrBGOIYWM7xGjku3XcryGm7oqeSG
	 O5+WKwhGZ6wRW2EuJF7quBM95BwRHwqoWc4/1uaLoEPqmgwrtsMXuWMNmI+RWGjLU/v96
	 7rpyFBWvtXzOPVtse0eb0hs0ku6mgvBeFZA44Xrexi2eg7cJGoFntZkb8lcfm3sYNzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798676407;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=e3L8TS7BHN7TCMg9yIwKulpBduArsD8dEkS9lHIr574=;
	b=ajftsms9VSNyvRS7EHHbHhGQI8xEaIexoxgc21NUIePva3OxX2qZhN567Ta/AASDYjWD
	 dIcN69NANXZl+P7D7GYJLl+kMmTS9eszMBVjNmW3zCTl/9lBn7mN8uQVeffLSNcNiJu+t
	 qdsTzi2r0LZFQPCl9ETf2NkIfogiLuaXoowh5/fIA4Rr8md6OtVSaV9E/huO+Zq5em9kl
	 kCbJLJmTSmEyRVXjOo5cG1izcPDgG5YARwr9RelR/pnIIBBEyE//A87jGoAf85aJtV/uU
	 qRXLBMWEn09NEqqlNYO40BY37w1UOS6pZyLqP8W/fWvVaqrcTkS4bMCFERqbfR3Smsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TrohCaNe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E79B606A31F
	for <linux-cifs@vger.kernel.org>; Thu, 31 Dec 2026 00:20:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TrohCaNe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 475C81F000E7
	for <linux-cifs@vger.kernel.org>; Thu, 31 Dec 2026 00:20:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798676407;
	bh=e3L8TS7BHN7TCMg9yIwKulpBduArsD8dEkS9lHIr574=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=TrohCaNekh0/ori7li3gU3JF7J6B9/ZVhwe15KG/ZbHZl9bOAqkcacYoHnU0ieMWI
	 716gQcgm328XmR9FzDh+AOHNbKxQg5mVLKdREHGQQtC/T4Ju1V4mPWl4xMUiDo+sGl
	 7R3OikYdCzjd73ip1Ejc2ZCx7YbZTSaR7d6NjzWHRsBPl39IW1geDsIYw6umtZTWOY
	 r0CsxQJ48ZaeaJ0giTf5KSvSxbOtq/iHsa20FXCvK/OYysldgJ6X/4tVvQeefR5Whg
	 GyEFrqcVjoA2ebmPALZ2oxTq96EcmQDbbVgY+KYXC5EKfFmm8U8pIrUsHJeAovqFGy
	 un8iXA73rT7wg==
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso8806381a12.2
        for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 16:20:07 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE50AMJnqHpJq/RNaB/nYWHFxYOZwwO4t0GD2VID9WWja6RZC+xS77lgHwmFs3mJyiW2eHpo8RIeduf@vger.kernel.org
X-Gm-Message-State: AB4q+uHkYWTs7rRdxe5ovChWCBpLXsq6XB7o2snk6XZIH3aVmlE7WgPA
	S3xQJ021pVXMrZP9S22nKYR7lqFF/ahqx4PvlNtkdNSUgO7D6ew5+4uA11z2ig9/E7QM4pMVhfv
	7yAZZni3i3wv5Ym/QoYDl0iSmxZfLWlE=
X-Received: by 2002:a17:907:3e84:b0:c52:5d38:c205 with SMTP id
 a640c23a62f3a-c59ea82c1b6mr1530346366b.35.1798676405959; Wed, 30 Dec 2026
 16:20:05 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230205823.870844-1-icb@fastmail.org>
In-Reply-To: <20261230205823.870844-1-icb@fastmail.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Thu, 31 Dec 2026 09:19:53 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9LW1w1TUB7-ttVzFA+gQQhN23Fted4FWphLRK8UmYJMQ@mail.gmail.com>
X-Gm-Features: Aa3M54qsgBBXfK_7yivpGXbqAGYjLzPyAOszszCQf7DJKvMX3VCcA12Np44PtYw
Message-ID: <CAKYAXd9LW1w1TUB7-ttVzFA+gQQhN23Fted4FWphLRK8UmYJMQ@mail.gmail.com>
Subject: Re: [PATCH v2] ksmbd: report whether a named stream was created
To: Ian Bridges <icb@fastmail.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 31, 2026 at 5:58=E2=80=AFAM Ian Bridges <icb@fastmail.org> wrot=
e:
>
> The CreateAction in the response to an SMB2 CREATE tells the client wheth=
er
> the file or stream was opened, created, overwritten or superseded. For a
> named stream, smb2_open() always sets it to FILE_CREATED, even if the
> stream already existed and was only opened. A client cannot tell from the
> response whether it got a new stream or an existing one.
>
> Only set FILE_CREATED if this open has created the stream. Otherwise the
> stream existed, and the action follows from the disposition that the clie=
nt
> asked for (MS-FSA 2.1.5.1.2). Do not use the action that is already set f=
or
> the file. It is FILE_CREATED if this open has created the file, but anoth=
er
> client can have created the stream since then.
>
> An AFP_AfpInfo stream that ksmbd synthesizes for a client that opens it i=
s
> reported as opened, because the client did not create it.
>
> This only corrects what is reported. An existing stream still keeps its
> data if it is overwritten or superseded, which is a separate problem.
>
> Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ian Bridges <icb@fastmail.org>
Applied it to #ksmbd-for-next.
Thanks!
