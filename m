Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331618;
	b=xuojBq8eMFdSrQmAuyUMvxoGcBTYTRIoIEOWkzakZvWmw7Jupms2CM2WqbhfTVCsQM52
	 eI7PFW+BtN6zaCU/3U6Dz3cSrC5pqTZWVBPKrzE77ovPYJK+JmK7nA0gtx69GPQviKYcN
	 6Gu2R7YA1QVLQEso1OIN14BgUhPfmuZfSgUOv2QuzKJyIuOGZz0W+b0Cu+/9W8kUZ6bVW
	 wMq7Dlrnpk3oh1NLI1RdqPc0HUjZ2L5jQkAMVe3aMLaFH1M4iUysUMeej2qroU8irdWq8
	 uGsIyRYXQbyib+xJ6RtSzYb8eLBxyXcWOtuD8E8/UzcR27u68ukgoIqrFOTiLwDKHbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331618;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=88Lcdm55fxV6OVmUgBWcN6JswhIOYLK8rl9qovaySVc=;
	b=wT8wPmWdTcuKK8R/fDTr/bUFEb6MaxvNuwDJ8j8Xrb9dtNvm7RJ38Y5mbg4hYHtyqNgp
	 bIsi3QbYr9SkS+y6XeLgxHPNS3Kx5Mx93TsGjSBEKl+a4JanVCTcBtjFJZ4XMavtva9nk
	 TNisgp54WYCWp+G3yvp/qExHpj/rafdgtm7VQFRpz9ksICCAArDGJL4xsp1a8XTtYDfmj
	 hGBsDepNjmOIqREb+yN8WkbppQ3Q/yB59cYnE81z2wFRnYfuecSlw2XHcIFAFjRF4ACpR
	 mqFN54H+g25d8X2g2JiKISMv9B+RkIO5ysqFpkTqYlmM265Wepo9MmRDCy0gswRnssQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ekBKSTVx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72C59606A31D
	for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 10:46:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ekBKSTVx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 116F51F01807
	for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 10:46:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797331618;
	bh=88Lcdm55fxV6OVmUgBWcN6JswhIOYLK8rl9qovaySVc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ekBKSTVxIjnAY2AW1MtJnpccy8F5TaephfXNu5jF8WO+9UyDjtJU/Kl77jD/6reYh
	 X/94IixLInsFcWAQHDYfTJLHlusNoFP3QlnyXUKJfdzJuBmD67CM4i7CmCOD4J2hWQ
	 wqMD2VkpjwDKbkyfG6RDE7KHPl2ZvhRmHhRXfpDltJgCNfTj5gPpDv9Grxrprvi/5W
	 T1DZdJMt+VBwMkaw94+trDD8Ta3mZR3jynE3bGmcGze7FJNiPp3daqlh0TLgl9JRg1
	 gD+YrNN2XQvKBT2tf3P1jIEHthzvDjCueBrWbqq73lMvOuNkyz5mka9R1vHosowmgA
	 Tpy+1CVFxs1Sg==
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c516a574bffso106707166b.3
        for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 02:46:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGp+/21teVcyL5SeNuQ8lU46nY7GQ4E+PGIw8i9Ueekij7dW4N5zwKPyzlC6PkqMxisCg+ugeztA0pT@vger.kernel.org
X-Gm-Message-State: APuU4Z8RVbEd3k+LKbU4j3d49bzVGvw51eOWyHBGOtK4d/do5ns7h6VS
	/QUNZUf9dIXwA27y1oJUFJU+4hUoxCLm7VlPvEMS29rwNrNjY8ZeDBlKWFg0C3tTVe0l00lxUM2
	/73kqgj2QkRZQVR+8LWbJh5y7AlR/yEg=
X-Received: by 2002:a17:907:3d87:b0:c55:44b5:8cac with SMTP id
 a640c23a62f3a-c55f397dcfdmr660370966b.15.1797331616717; Tue, 15 Dec 2026
 02:46:56 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214115554.1001459-1-shawnq1@163.com>
In-Reply-To: <20261214115554.1001459-1-shawnq1@163.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Tue, 15 Dec 2026 19:46:43 +0900
X-Gmail-Original-Message-ID: <CAKYAXd96gjB_RtM-0cApSZh+THZs+SCuUegmvRd8oM_znO4=eQ@mail.gmail.com>
X-Gm-Features: Aa3M54qPnLyOyKMrkgtXFnkOaoqsAgRyLCDGMoKNajHrkFvdqs8QZuu0Bwo9_0E
Message-ID: <CAKYAXd96gjB_RtM-0cApSZh+THZs+SCuUegmvRd8oM_znO4=eQ@mail.gmail.com>
Subject: Re: [PATCH] smb: server: enforce max_connections for SMB Direct
To: Shawn Shao <shawnq1@163.com>
Cc: pc@manguebit.org, senozhatsky@chromium.org, tom@talpey.com, 
	chenxiaosong@chenxiaosong.com, metze@samba.org, linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> @@ -277,6 +279,24 @@ void ksmbd_conn_free(struct ksmbd_conn *conn)
>         ksmbd_conn_put(conn);
>  }
>
> +bool ksmbd_conn_limit_acquire(void)
> +{
> +       int active = atomic_inc_return(&active_num_conn);
> +       unsigned int limit = READ_ONCE(server_conf.max_connections);
> +
> +       if (limit && active > limit) {
> +               atomic_dec(&active_num_conn);
There is a small race window between atomic_inc_return() and
atomic_dec() that can cause new connection attempt to fail even when a
slot is available.

> +               return false;
> +       }
> +
> +       return true;
