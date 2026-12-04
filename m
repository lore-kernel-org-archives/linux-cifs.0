Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796353301;
	b=xRSWGnhY+4QkHi/1lJX0o5dsUbkIG+Eti0CUdtL5+YutpQiVpqLL4qFClGEcRT/tUjaG
	 QtNAamEhMqRUkR3HgYp+xjhFVwQ3QSJlTwyqrBf1iXMCNuGNvWxTXufTt6k8+NppT00FD
	 hAA1KOsJ85mX04Ht04ow8r+5smQK51wJ3PNQWIA3WuUGDPmU1Z+DI4apphipSMy/oXEVl
	 ze0BjV9Fi+27DI0ymNU/wlUy9ZEwflcccY52anx5QU0/eRwc7fHbevfW0jcvP1I87qrsv
	 IAgA1H3ZDVyQosb2QfBMjDkOtGopZwuP0Il4bhdLUUoInt2OsbCcRXGRSLsVu3WNnOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796353301;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=6bKQ5AvOQQLPMHg8L9O/vnIUgY9AzHYoFGLPPWtN558=;
	b=sAsFxb8ni5Hn+QXpWf7NldYPzuuaKxkYsLrEPTv+1VvrqlfL5vNrWOdHkbo4JfFWJLZ3
	 C+YmcAMTNsYRrchW2mb8k+LrA8boO4Mykb66AO/QijTulDOOFqzi8FfDMNJ5y1q7vqP2R
	 2Q2ZOt9lt/Au2V48FHjwtaqTErjvKHdMQw8fV+ovlSZUQP+UrrNGUXg37hyZch668ca2Z
	 g/Wa6YZbSJt+NloxzJl6/28az3pb2k34tjGTFw41IYk8zUpLT7f/+vDbg+P4MDLp9jw2A
	 AQZGSdzFxMac2YTeJbe2XAWBAZanOCzTbsjc/9n/UjV+nNJkQKR/EcHU4qd/U81tXYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kLUs5OhB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2B44606A32C
	for <linux-cifs@vger.kernel.org>; Fri,  4 Dec 2026 03:01:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kLUs5OhB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9351F1F000C2
	for <linux-cifs@vger.kernel.org>; Fri,  4 Dec 2026 03:01:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796353300;
	bh=6bKQ5AvOQQLPMHg8L9O/vnIUgY9AzHYoFGLPPWtN558=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=kLUs5OhBAbtJhlU0RFIgVazlzSytE9bh/PH9yyQlN2+38SLUJANXGLBUBSF1NxGJT
	 3Dfv9uj7BlNS/XXitxvfVGflS0qayh37jIkTypvD4+ob74w2ChqL3YAaQDnLZacGbk
	 CzrNfP1JsO4EcLRtQywQ6/8hacX4iHrDdF1pFj9y79I/R8DFVmdjyPcU4Qt9AiAy3o
	 6Z553HXBsa5bL+D07Ycyr82y3YY5RYxdWWi1yuovhjC6vqJZlHcoCQFzZVcEV5QsnW
	 yqUvMUH5i/7/swww8HWbPdih0nGlDf4CTPyf/TYrG+AHlWcm9cMjvfRdaKJyGQXwqo
	 pL9OS7Q4iJAZg==
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c4d581da0aaso71234066b.2
        for <linux-cifs@vger.kernel.org>; Thu, 03 Dec 2026 19:01:40 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErERP2nsEMrKhvmUwutgdAyiKyq/cuw6p79eaVVpzORUqLgE0jbir9VwoqB/Q1QNFeWzp3hzvyJctckh@vger.kernel.org
X-Gm-Message-State: APuU4Z+2wc4vaMqqLwnb0+uGZaGqPQaUQ1tdFrTD/Hpu77NvXQK3qmpb
	mVGph2+XDzUZCnh72kJCCSMAzQpYu6iOzEo3umxxK8e+65cOiIj90AKCsJCk2FzrMA+BDY8VgwK
	LE+3Eqq7YvYjU2jP6mN1wOA1cGPZpTzE=
X-Received: by 2002:a17:907:8b90:b0:c49:c76f:dad4 with SMTP id
 a640c23a62f3a-c5262470b42mr32251666b.31.1796353299353; Thu, 03 Dec 2026
 19:01:39 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-ksmbd-conn-state-rsp-v2-1-055ed29234dd@aclaesson.com>
In-Reply-To: <20261202-ksmbd-conn-state-rsp-v2-1-055ed29234dd@aclaesson.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 4 Dec 2026 12:01:27 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-7F-JLOWLVYPaJe0ZKhkKoyvprTA-agJ=dzkQ_51ukzA@mail.gmail.com>
X-Gm-Features: Aa3M54qrpv4LIm0whX-Cw-N16ufhd5XR89yQ6kioObotqYpnf8RhVb0Q_wIh3Do
Message-ID: <CAKYAXd-7F-JLOWLVYPaJe0ZKhkKoyvprTA-agJ=dzkQ_51ukzA@mail.gmail.com>
Subject: Re: [PATCH v2] ksmbd: build a response when the connection state
 stops a request
To: andreas@aclaesson.com
Cc: ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-kernel@vger.kernel.org, 
	linux-cifs@vger.kernel.org, Ian Bridges <icb@fastmail.org>, Tom Talpey <tom@talpey.com>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>
Content-Type: text/plain; charset="UTF-8"

> @@ -179,7 +177,7 @@ static int __process_request(struct ksmbd_work *work, struct ksmbd_conn *conn,
>         int ret;
>
>         if (check_conn_state(work))
> -               return SERVER_HANDLER_CONTINUE;
> +               return SERVER_HANDLER_ABORT;
Could we return credits already granted to earlier commands without
charging this unverified command? And could we validate the request
before signing this error response, or avoid sending it if it cannot
be authenticated?
