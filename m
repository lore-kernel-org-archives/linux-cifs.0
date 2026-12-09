Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818004;
	b=wI+e5i2rJNw/UCC8V77CJ2585AM2h6MQ0sFLKGTQLaqUHHHaxxC4VW2fw6/LCpG2YAIC
	 xTXDbHPbq+7Mo/Xu7N9KFfx0rzUa2x4L4WujuBZk33vNROb/yHpN7Epf5F+/VqMWL0Mmd
	 PCcJfz0AiVYuF8dPsvXNq4I0maPOWTlEMfp5nNr7+St1Yv7hf7jAudlc8hh2WFndzo340
	 8iANk9cFM34MWSVx6uqsI1ehb8cBTowdkRE5D1u+0p8HFatDd7ra062UjLHSWfrhMcjf1
	 zHmhi4/AQ7Fk1D5hlo6cDwYukmQqPX5zemt7oFkMRRC44AQAqD34YvYJyhG3i9ubCTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818004;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=PsN5gXmWVvEC8VYPeaHciJWUpspMeh/sYk0fr8dhBgw=;
	b=yuZicrVpCSN27zXM7pZJnA5pMVvloMoU8yUPp6ForXYy3VvrC1ANbjvDGuFnFrNkYifw
	 5CRVI9otDlGSjqHHxnyVH6Dq4bO/XU+DfoKyJ/aD4w3wYkhaOStaRsY4j6oQsr9u84I3N
	 y4e2gl/JPLQjj07WLUDg2E23zXJoRGKimdVALEGPrxZGjsF1SCxoJMJ5Lp3pzRMMkMb7s
	 kMB5DUmdevFBuoJBDrUC5+vZTz7ZVXdI+XhNyWlN1FxVQpKShu1UAuwdLdBoGVziZXluj
	 9a6OsQ60Ns4kqLJvYu0jMFzSil6VQchXYbfKWbQW6sZF3i9rgj/TG5VufS6oCdklr5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NqYO6XUx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5366F606A31D
	for <linux-cifs@vger.kernel.org>; Wed,  9 Dec 2026 12:06:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NqYO6XUx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8DA51F0092B
	for <linux-cifs@vger.kernel.org>; Wed,  9 Dec 2026 12:06:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796818003;
	bh=PsN5gXmWVvEC8VYPeaHciJWUpspMeh/sYk0fr8dhBgw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=NqYO6XUxkzAsW4ictCTzM6PsjnKJizHU0dAfqwXbT2E6rBGmrCy35pqgmm3mOckx5
	 M0xTERQhEJbZe3++lNhh3OryIBwqz0Juyj1+9CHSi0Ovau3OGmyjE8DajDttWvWMTz
	 H6oxLRA8kSaEJrtwmwvARFg1ubBYmlLjaHejb/dT/QAB5x8jbs01JO8jpg/9T9MZ6O
	 Z7vkyrdpqgXVCktV1vjC58ikUuSmysHv2mAz+8/hrOMlxAzLxTl4pLEuQg0Y8PUw2H
	 xk0jPOiPaT+y08G6Ecfq4AAtJ6Bti8VZkH5iHp/jwtE35E+ZceUpFVi7K1cOu6opN3
	 hlOGTViesaFyw==
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6bc0eb8c77dso784873a12.3
        for <linux-cifs@vger.kernel.org>; Wed, 09 Dec 2026 04:06:43 -0800 (PST)
X-Gm-Message-State: AB4q+uFdJVTmp7r5gv069XgToKVs0eoN0D2yKksjMGx4M1WlROm1zr10
	I60jXfrNOybqEwxHDGIzikNk8cXk8qZeT1FYucKSsU4p2jsKI6GRcN6c0TNuVpIbKD7xX43M25t
	RrFno7ZTXl1ILekLJr9hL0N644R2RTJ0=
X-Received: by 2002:a05:6402:2806:b0:6ba:9b7c:d897 with SMTP id
 4fb4d7f45d1cf-6be65fdee4amr1457784a12.33.1796818002585; Wed, 09 Dec 2026
 04:06:42 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209070135.4131681-1-huiwen.he@linux.dev>
In-Reply-To: <20261209070135.4131681-1-huiwen.he@linux.dev>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Wed, 9 Dec 2026 21:06:29 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_OOnN6m8ks8BgeLUEwf3Gz1dPZt3FoJg9GHVokO+Qm+w@mail.gmail.com>
X-Gm-Features: Aa3M54rh9Qc5kvn1--iNa2AWTrugef0nRJd-p8MkId4KWD9K20ffZPMZ8aLxpTY
Message-ID: <CAKYAXd_OOnN6m8ks8BgeLUEwf3Gz1dPZt3FoJg9GHVokO+Qm+w@mail.gmail.com>
Subject: Re: [PATCH v2 0/3] ksmbd: use smaller reply buffers for metadata operations
To: Huiwen He <huiwen.he@linux.dev>
Cc: linux-cifs@vger.kernel.org, senozhatsky@chromium.org, tom@talpey.com, 
	chenxiaosong@chenxiaosong.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

n Wed, Dec 9, 2026 at 4:01=E2=80=AFPM Huiwen He <huiwen.he@linux.dev> wrote=
:
>
> From: Huiwen He <hehuiwen@kylinos.cn>
>
> This series reduces reply buffer allocations for common SMB metadata
> operations.
>
> Since v1 [1], patch 3 also caps the space reserved for POSIX query data
> in compound replies at the client's OutputBufferLength, as suggested by
> ChenXiaoSong.
>
> [1] https://lore.kernel.org/linux-cifs/20261208070059.3814645-1-huiwen.he=
@linux.dev/
>
> Thanks,
> Huiwen
>
> Huiwen He (3):
>   ksmbd: return long pathnames in standalone POSIX file queries
>   ksmbd: shrink reply buffers for CREATE, SET_INFO and CLOSE compounds
>   ksmbd: shrink reply buffers for FILE_ALL_INFORMATION and POSIX queries
Applied them to #ksmbd-for-next.
Thanks!
