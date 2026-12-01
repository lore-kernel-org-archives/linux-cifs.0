Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135805;
	b=icg5zk1AXwokMRsZqHwz4RnqypYBAbWHdBcszKT/iKOqghExgqIkczqR0g73y7Ujopju
	 gEqP1n6ecrAzLoGvMPG0LvB7bps1p4jYTNtDLefNY75yYqnPkL0KXq4qPACF9bcvdsTfv
	 3UQjya4y+jxgRAZVOVCmjdZXbl7vzzdlqB8vxHVVQBDtNuy/h3b/pe6BdOUx1G18UTCDq
	 rbA7EoWb0MMbdj2svQmMHWYomQKveO3+gJybYoRTNFx+nqgXB6Whg6grPKm1G8ohqFaoD
	 o+1BEuNHZHPlvpkSEaUPCjuDLv6xuShVpvSInlKYqvFhiUCiAvAq8bA5+MOQbqHZEPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135805;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mhPa+OP+7Gg+h/lJAQnWbA33TzVgosNqiAzjYet8RTg=;
	b=soj+6gnw4eoilqx2gPmUL5yFpWbLOfKcnGhikHUNKP3ZaypGyYFil57js9yJuyKOyC9w
	 zT02F3HNj3aE0HPaRCkliVlhPSGnEQphw89P/53tCgbjYaXX6qLmnsILQ9NBxPCGGEYPW
	 CqrVbbZxvC23oa/NLuvVZseBviiYXqy0hKOKwVqI1xIElygNQ1EDwsEceOIcYUje/fo59
	 yvFcpCCZvFbHr0j+ORHvPXAokgK7lOfGqn55xKvn7uFJ3LdPcWF4R+3aPRy/6BMKUnEzs
	 h2FdvejvdVpJu82g6G5PJDQne45iWTDceRgYyLdN/UZnDqZ8TG61cXnScb4E0cDo9vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jjdZmAWi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B54E606A31A
	for <linux-cifs@vger.kernel.org>; Tue,  1 Dec 2026 14:36:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jjdZmAWi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D97391F0089C
	for <linux-cifs@vger.kernel.org>; Tue,  1 Dec 2026 14:36:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796135804;
	bh=mhPa+OP+7Gg+h/lJAQnWbA33TzVgosNqiAzjYet8RTg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=jjdZmAWiw+27oACoUSgbcI9D/Aq1hM8r7iw949T7uVrCJCnaNJH9npsADuA8tm9y+
	 hsN2ECBX2yl1AwpAhOp/iQG93SPTXd2OBmSoFI/U95/b4JFgeh0Jq5l/vVp1jE3Kgd
	 6b/fDlhZIZ/8trEIn2Hz2SRUuvuSgehv7+AFubhsRYwg8g50CP52g+AfW5KSB3xlYJ
	 ce949sbHmSs+LD5Wpn20gh/JjXsZKSTZusuusFVZ/xTDds7nvoim5y2SvreuaTo/wg
	 wFpjdN/fNxwBPtpCE2e1TXCc1D9xZ7yDVKFr63EaL79ACf1t/mm843wi32AzBugZsA
	 sbLx94cxcjHIg==
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c4d28f75d62so1978581866b.0
        for <linux-cifs@vger.kernel.org>; Tue, 01 Dec 2026 06:36:44 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFiShB+lCB+WL8r1/m/g+RBvNx00aJ0/ZcWyuHRMt1o7gBQFORhsSStxllK5yWmmn2aWNJQej9OE2TY@vger.kernel.org
X-Gm-Message-State: APuU4Z/VYzRzp+/teSin1DIeYHoWXoaPepCZ9OhNZf2Oz1gCwFp1887E
	MRmVW+M/I+/WauP8wBY+8l2Vo2CSZ7d8SQ9mtj7wAFRXLJswc0p8Oc9FTMheXf+EyvdOmPKA9H+
	lAtTzLyP0aBcmLrqAwXs3dy/o3esPl6Y=
X-Received: by 2002:a17:906:b758:b0:c2d:bd87:7fa7 with SMTP id
 a640c23a62f3a-c513ab0c35fmr2061423166b.24.1796135803597; Tue, 01 Dec 2026
 06:36:43 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201033612.2177557-1-icb@fastmail.org> <20261201052647.10672-1-nanx95726@gmail.com>
In-Reply-To: <20261201052647.10672-1-nanx95726@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Tue, 1 Dec 2026 23:36:31 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9a1gfB4pc4idBTTcvewXyxQx+5=TB1=KstbVnVZiJcOw@mail.gmail.com>
X-Gm-Features: Aa3M54ro37t1OjP4wH0MHooraV4SF_6ueHsZqx0Evbp82vqdTRjukuC6GSmh6iA
Message-ID: <CAKYAXd9a1gfB4pc4idBTTcvewXyxQx+5=TB1=KstbVnVZiJcOw@mail.gmail.com>
Subject: Re: [PATCH v3] ksmbd: reject a short NTLMv2 key instead of truncating it
To: Hang Nan <nanx95726@gmail.com>
Cc: Ian Bridges <icb@fastmail.org>, Steve French <smfrench@gmail.com>, Tom Talpey <tom@talpey.com>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, ChenXiaoSong <chenxiaosong@kylinos.cn>, 
	linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 2:28=E2=80=AFPM Hang Nan <nanx95726@gmail.com> wrote=
:
>
> calc_ntlmv2_hash() feeds CIFS_ENCPWD_SIZE bytes to
> hmac_md5_init_usingrawkey() whatever length the daemon sent in
> LOGIN_RESPONSE.hash_sz.  A hash shorter than 16 bytes makes the ksmbd-io
> worker read past the passkey allocation, and hash_sz 0 allocates
> ZERO_SIZE_PTR, so the copy reads from 0x10:
>
>   BUG: KASAN: slab-out-of-bounds in __hmac_md5_preparekey
>   Read of size 16 at addr ffff888007cdf8c0
>   Workqueue: ksmbd-io handle_ksmbd_work
>    __hmac_md5_preparekey
>    hmac_md5_init_usingrawkey
>    calc_ntlmv2_hash
>    ksmbd_auth_ntlmv2
>    smb2_sess_setup
>
> Padding the key down to hash_sz is not a fix: HMAC-MD5 zero pads a key,
> so an empty key is the same key as the all-zero 16 byte NT hash, and any
> client can log in with it.  Ian Bridges reproduced that on ksmbd-for-next
> 4543a3349127 with such a truncation applied: with a ksmbd-tools entry
> whose password field decodes to no bytes ("alice:A"), an NTLMv2 login
> using the all-zero NT hash succeeded for a normal, non-guest user.
>
> Guest accounts never reach calc_ntlmv2_hash(), so there is nothing to
> preserve for them: refuse the short key and let the login fail.
>
> Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
> Reviewed-by: Ian Bridges <icb@fastmail.org>
> Tested-by: Ian Bridges <icb@fastmail.org>
> Signed-off-by: Hang Nan <nanx95726@gmail.com>
Applied it to #ksmbd-for-next.
Thanks!
