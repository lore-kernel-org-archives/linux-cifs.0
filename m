Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679733;
	b=4oPhf0IWH/1tumENyQu8gZaY9KJrs+0CH4etVHrMMDwlzRQPcBYUdb3lnIX3UHs40U6O
	 wFy2ZBboYrKqCJwJ2gx8sBrE/iiqG3pzpaB2beg6/HpS//BAGes5NKqtcNliYVjMOymzD
	 E6t8p2FySrlifDtvw1ABt8rO79NB0w4abVBMjMCIC4Jopa1IVanrJdwRFuPb4RKvJdMw+
	 6BXA0j/N5P3pIrlu7E7JYpxoyi0AOWyJHpzk5hhYbSfYkxx2jD2S6WcZWLvYHtxWk30di
	 v47BZDAcLshdFmTSjG0BY2psvb6EP2fplGJyeU4QEMkRTRrCxrJr8EtALsG9uiC7Fsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679733;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fpUxB4a//tygj5bC24wBuqwnBT6AYkeKO9LXKo0Y2XE=;
	b=Rgv25drqTA1pI265QuiZav8yQpzrYM0rpd51IlGlEde71e8IA+zcVwuxj3i0e9WOSRf0
	 0CDQylRiGh3IRq0YcByWO3mKg8WSCYp8mc6wpi8Ur7E3Fy8QvpTL7QyJT0g/Nr4EtYodn
	 w6V9HPK28inSSoWNyM95Fm7If6nARg1kBbnoxC+iIrEUu/EcZTT6URM5aj8HfiLKK2nM8
	 kIYW4T+oFIDzGbUIwVyksYvVIHHrm1vcPDDmuvYU90ua2gmlR3FytPSYR3KY5QHBEEzFC
	 6gn0kFNRVcq7M0LIVSYTnWP1VGPtF+6Ys+sbC9Xu4beUOKVGjCBD4qktAKhVslyVtMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OuGSAeIc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B5BE606A32F
	for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 11:28:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OuGSAeIc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC4481F000DD
	for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 11:28:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797679732;
	bh=fpUxB4a//tygj5bC24wBuqwnBT6AYkeKO9LXKo0Y2XE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=OuGSAeIcoo5Lht0rLJojqDzt7vHWofjJ+ZF8PpcIDWgC2dS8isHEyWrnadKv7f0x2
	 nHmMl0fJjSsIm8if8khzj6R+PCZhdLVpOmGG3I3eSEeNrdpBlIX6yxX+anEbBhXlzD
	 lvGRAmv5BCHOJxvxCEV+72uFbF/5uAxALSaPaHd+gGjiancEzAs0fQKurMsZrstGkS
	 q/e8Ub+2o6NrBGC4tjYHXd0Qy7UtPUTsxfWNVPkF1wdXgnPjKItjXzpGG7L8obN388
	 UIKMdefmD1MPAORnrVNi7rYXBd+tSki7zV1Uzm/wLBAIeTVWzG/BGB5Pi0aWtvQ4Vk
	 bfhPRn5XHBSaQ==
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so2952673a12.0
        for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 03:28:52 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE0bqGanFJIEnVeTyYQhfqGFG5KOCTiAKV1xBc6WDM8SOJtOgm5zu9U08dJ+KPyL0HQ1Nl/AHVvuNmw@vger.kernel.org
X-Gm-Message-State: AB4q+uGhsZPJHZenKtOrKlZlNuQ6XNvBM31xUWBBsstV6ZMewoMT494v
	u82xEAF7C1Bc3ikaCvfNgGDw6g93SObYYo5Fu33MZqnx+RE/wT0gBl4284GU0Vo32ykTAl5DaCz
	14l0ubL4Mjm7mhW7hG20jbecLy9RwL7o=
X-Received: by 2002:a05:6402:1f09:b0:6ba:144f:ae43 with SMTP id
 4fb4d7f45d1cf-6ce613e2e5cmr573351a12.6.1797679731493; Sat, 19 Dec 2026
 03:28:51 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218164720.3543720-1-sashal@kernel.org> <20261218164720.3543720-3-sashal@kernel.org>
In-Reply-To: <20261218164720.3543720-3-sashal@kernel.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sat, 19 Dec 2026 20:28:37 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_q8_ut=ofWxyGM9LFH4E11_YF-YCBAN5X151JDJtY1ng@mail.gmail.com>
X-Gm-Features: Aa3M54peNPHbNh4lP3kYmdjiWfixNdT-IDYXjUec87M6Q8w7c0V1vPsPdqNvTmY
Message-ID: <CAKYAXd_q8_ut=ofWxyGM9LFH4E11_YF-YCBAN5X151JDJtY1ng@mail.gmail.com>
Subject: Re: [PATCH v3 3/3] ksmbd: keep the server state at shutting down for
 the rest of the unload
To: Sasha Levin <sashal@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, Hyunchul Lee <hyc.lee@gmail.com>, 
	linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 1:47=E2=80=AFAM Sasha Levin <sashal@kernel.org> wro=
te:
>
> ksmbd_server_shutdown() stores SERVER_STATE_SHUTTING_DOWN when it
> starts, but control work can change the state until the control
> workqueue is drained: an INIT work that passed its check sets
> SERVER_STATE_RUNNING, and a RESET sets SERVER_STATE_STARTING_UP. The
> rest of the unload then runs with that state. With
> SERVER_STATE_RUNNING, connection threads keep serving requests until
> stop_sessions() shuts their sockets down.
>
> Nothing writes the state once the control workqueue is destroyed, so
> store SERVER_STATE_SHUTTING_DOWN again there.
>
> Found while reading the code around a lockdep report from slockdep.
>
> Fixes: 0626e6641f6b ("cifsd: add server handler for central processing an=
d tranport layers")
> Signed-off-by: Sasha Levin <sashal@kernel.org>
Applied it to #ksmbd-for-next.
Thanks!
