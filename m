Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377562;
	b=rPasf1i3MHy0JzqgyN3OK6aY80yF77AFf+rs7sMXA3lxGonE8dNwWTLmMnhNehOxxGxZ
	 GWDYxsh0CLdMap7tFCChZTd8AZp3Z4lHFUVf05cLvX1MqybKqczvvF//9Kc2aui8mZFEB
	 N/HN57fvzJFkC2z49RtN+muj/8Ewrx3Sc56Lx32xKiJ1ExT0j9yjZHaC39zz+yncDFYL/
	 SwXADJTZT6dHU6WseKVYsPiGlH18TehYyXDIVvNJpsiemxk5WB67MqVWR+IU0/JeMFWv1
	 AmgcEBhq85JkQKIPpZiyANlofGrydJoJQDLsA9k9QhuYEcj5nL6Fz2gN/H5F5FdUW6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377562;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hsvrt+D4Y8LBXmkHqOub9d4HYxJSKDHFKDjSxBvrDOg=;
	b=qwT+3CADidpK382usN7Ug/2toMiJ0F/FvKISuGjXAPE2i4IiDaOR5KUgQcazk13ThIZB
	 dQLuefhTfOOIaZOe2/5RTkezbrYnwERxvV9mNhSWnjn1b1aOQ0uj5JcTDcSKtKXEImsQd
	 gWm7eZerjAhSp8I1eDn2PkIcJRi8G/JWSzUhM+m8KY1CwqPyZWfl4wUCIVFBd/7e1T04k
	 poC19CWXA7cj+67YPJ50IKv+spG64zAV3SsrNhm7bADKVDw6VmhrBYVOCBiB4VRnZIUx6
	 TpTR73Iqu+mZil+Erzus1XOYEg9OA7NweI6qbE7A8+gNUxUFUWo1eQDBRyngjivyNlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CS81vVx+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60A3A606A31D
	for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 23:32:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CS81vVx+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D8211F01565
	for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 23:32:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797377562;
	bh=hsvrt+D4Y8LBXmkHqOub9d4HYxJSKDHFKDjSxBvrDOg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=CS81vVx+pxs2uelDEav5/zC9O1Egl+nCLn3akXIWAMDQfsGgpK+GD5oztRT/FidBm
	 ceN+SfOr+IR0zIMZ74dHjiapIj+RW6xe2SWnQr7rnepOBVD9HdT7mvJUx7WYHFeqst
	 656UU7jq21wnRyoJseCPihGFDq/03srohQpkYRwjht+hVEKGtUSxS2q5Z+OVuS62ht
	 KvusPUCKfyI1DpSxqVcC1J8yq6ta00tgGRh159H7DLHuxJCIT9l7DgPxWKofnpFet7
	 tARUjgbvBeGPQuKzfhDAc7mZJ/wFU3Xg3chOBeog3Nx/9wvyg2Fmrruh5Gn2EJeG4G
	 zwZ4FQIGyqK/Q==
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6c94d1ef71fso261750a12.2
        for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 15:32:42 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHlF/HZas8RpebmgRuEK83rCaHn16BMhCQX5ERCwCZ4SR84T7khKKutFkKnokiaf1CrhlPrpGG0RsVX@vger.kernel.org
X-Gm-Message-State: AB4q+uGUqUW9/AxEs2EI403dlBVxur5nL6eZizgzbXrqhO/5w/C3B83S
	kcHjCwP/fMSSaNA7XRwkMds8NBo7ZMcdihIFBUF58ZYXsc6KyPs2ovive5Xc7MSG+87Wv5c4i5J
	O8FYQcTzbXeeHa+jsTMUPbXmBRqzIpus=
X-Received: by 2002:a05:6402:13cf:b0:6c4:dcc9:4ba0 with SMTP id
 4fb4d7f45d1cf-6c95dbe5618mr313068a12.6.1797377560885; Tue, 15 Dec 2026
 15:32:40 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215184623.1475736-1-sashal@kernel.org>
In-Reply-To: <20261215184623.1475736-1-sashal@kernel.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Wed, 16 Dec 2026 08:32:28 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9S2HSv9b9XoFtGTppcZPHGWz+OiMwBeC3BFj6gQTizKQ@mail.gmail.com>
X-Gm-Features: Aa3M54rVdwZmD8RpGXVGRPuwR1A0EWJgq-A4GRT82e5_lG-zZsYmBxbDzudiNRs
Message-ID: <CAKYAXd9S2HSv9b9XoFtGTppcZPHGWz+OiMwBeC3BFj6gQTizKQ@mail.gmail.com>
Subject: Re: [PATCH] ksmbd: give global_ft.lock its own lockdep class
To: Sasha Levin <sashal@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 3:46=E2=80=AFAM Sasha Levin <sashal@kernel.org> wro=
te:
>
> ksmbd_rebind_replay_fd() holds the session file table lock for reading
> and then takes global_ft.lock for writing. Every file table lock is
> set up by the one rwlock_init() in ksmbd_init_file_table(), so both
> locks are in the same lockdep class, and lockdep complains when a
> durable CREATE replay is rebound to a new channel, for example in
> smbtorture's smb2.replay.dhv2-pending2n-vs-oplock-sane:
>
>   WARNING: possible recursive locking detected
>   7.4.0-rc7-00014-g741be8d29b7e #1 Not tainted
>   --------------------------------------------
>   kworker/0:1/11 is trying to acquire lock:
>   ffffffffad1e5f78 (&ft->lock){++++}-{3:3}, at: ksmbd_rebind_replay_fd+0x=
224/0x630
>
>   but task is already holding lock:
>   ffff88810cde92d0 (&ft->lock){++++}-{3:3}, at: ksmbd_rebind_replay_fd+0x=
8d/0x630
>
>   other info that might help us debug this:
>    Possible unsafe locking scenario:
>
>          CPU0
>          ----
>     lock(&ft->lock);
>     lock(&ft->lock);
>
>    *** DEADLOCK ***
>
>    May be due to missing lock nesting notation
>
> This cannot deadlock. global_ft is a static table and the other lock
> is embedded in a session, so they are never the same lock. No path
> takes a session file table lock while it holds global_ft.lock;
> ksmbd_reopen_durable_fd() drops global_ft.lock before it adds the
> handle to the session table.
>
> Give global_ft.lock a lock class of its own when the global table is
> initialised, and state the order in a comment. lockdep then tracks the
> two locks separately, and still reports a cycle if it sees them taken
> in both orders.
>
> Found with slockdep.
>
> Fixes: 864bbcd5dc5e ("ksmbd: rebind completed CREATE replays without drai=
ning the old channel")
> Signed-off-by: Sasha Levin <sashal@kernel.org>
Applied it to #ksmbd-for-next.
Thanks!
