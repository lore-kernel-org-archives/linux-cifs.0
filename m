Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985713;
	b=pmRfUPDDJge/ir7Yz5bakDg7J4x5ah/uQoBHiE1rxqcUJbks34sEkOVvzy8xasSv7Cvw
	 msqsc9jMHrm+onffAnDExBmDlaoKVfH86Qfp4G8Imb1WnW+EoJRJ/nM5Kd/Q4eOUZ2wRx
	 ErV9CfY09BXlUXDx+5uOe2QXlGWP2wddIuSXFebpdIZ+4eQj9W0hO46NAvNegbWsW9Y5D
	 wh4Y/w1Uwu0ChUGMZNDV8oDcOk6DVyPx2gQQj1ELiCOpgQ2tAeYYDwonJFFs3z5mu0hcy
	 RbHhgRuJy6R2W/Oi91aox/9o7DcBcgMKZCQs9zNNwinS38ujwvBn5gt4AtTwqOuVq3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985713;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=e+5iOdJapw5Zde2+UeYtZ6K0W2wFxZbt8CGe1G7pICs=;
	b=Q1/0nEraR3BYD8aUwzadpXV8YcXDOsqaq+KJ135/boc+wUxnt5M9sJt+PShtGH6EZT3c
	 /19qdEnhPV5adFzJ+JTenqDXLixXUUL5GDEIin8CV82yL23EP8mQo2VjWCt0GRTYsQpck
	 beKX+vc7ZU2deCJKPPySMYSSIfmLSXaByktmfNeyTy98wlQnGodRw9ajf9Y8Cu4sngxL7
	 3QUi0N8v6Xghtwhc0jbNz2LbEibpAckqKonlkZBICMfSadQ45irixOeGcp1e+otbxsAJx
	 mHjZK3NPVf5gUTwOoCIxFMGgyL+t1mBHv1EFicAANdq1/QIe/fYOBhM/dEobNpvRUfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y4n7JQcN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80772606A31A
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 00:28:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y4n7JQcN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 270A91F000D9
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 00:28:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797985713;
	bh=e+5iOdJapw5Zde2+UeYtZ6K0W2wFxZbt8CGe1G7pICs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Y4n7JQcN1q373NmoeFXgldVpjS08vl46/fp9EJmWdWVdsWqlz3YWXq7MaU8dNnOa1
	 tTF3eDCzO6W8yQMbjc+td+cfh8n8tLIRAslqpzTdai5o+GHcU1KcjkhyoVJiIc9hxZ
	 fh0h+/4dU+vXJwvY2YgkfQ/DgHGZW+zg/EGQGQg/H+XmuXga4pRlCTyBQaxBb7bzJD
	 e+DnmSrvpzK5Q4lsGDQ6UM2YwXamU+sVbXXVbNVAdojXtyQC3C1w5qW+o/7IUvSAtF
	 bQk8TAR77fu4Nxsbd+pOL/Nm8+eKYLsqcFql6IRF3caOEF9S6eJnE3220/t+YJuuKJ
	 0ldX4Qb7zsPzw==
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so1477313a12.1
        for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 16:28:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHvlrrZD0dXHzR9HNi+mv3wysG7npnb5P8Uv7Gs7WufC7R/P8CEatHYCS8pe/FUq6lMcwqY/da/ta1P@vger.kernel.org
X-Gm-Message-State: AB4q+uH/EEN18No0ZRFPALzsRW58+1t0qZwdluwpy/zBkBRft14AphZ7
	d4fWYJH1iTEYODkjaZnpArybdkObokUQ2ZQaP4EXCUPGXhgSuiu1MTpl1s7Qb9pkTRlRItIUGHl
	QCdyqdf+3m7w4/K+IIke0MwRQbKCKQxU=
X-Received: by 2002:a05:6402:4007:b0:6ba:56e9:2980 with SMTP id
 4fb4d7f45d1cf-6d2ff8cc5efmr2217173a12.23.1797985711838; Tue, 22 Dec 2026
 16:28:31 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222160137.540-1-fleyah33x@gmail.com>
In-Reply-To: <20261222160137.540-1-fleyah33x@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Wed, 23 Dec 2026 09:28:19 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8L=ZOnmtRr+-CdLa2FN0=ZDMjJG2zLGuRwqyZ5wQdcvw@mail.gmail.com>
X-Gm-Features: Aa3M54qbHozhF9ayI4BlqpnKX8fNmlmGIMT1vg2HeIqogwO-5Dn2LNdAuhsDeXE
Message-ID: <CAKYAXd8L=ZOnmtRr+-CdLa2FN0=ZDMjJG2zLGuRwqyZ5wQdcvw@mail.gmail.com>
Subject: Re: [PATCH v8 1/2] ksmbd: count group ACEs in DACL order for MAXIMUM_ALLOWED
To: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, Ian Bridges <icb@fastmail.org>, 
	linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Hasan,

Where is 2/2 patch ? It seems the Sashiko's review isn't working
because 2/2 patch is missing.

Thanks.
