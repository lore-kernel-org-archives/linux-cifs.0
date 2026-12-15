Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377681;
	b=iaC2RDoOEqyg8C30B8YG4PrZ7IcayDdrCGcAQlAZLkV/j/2kqEI5z2YdZrAOJwN5DYpt
	 j9HbvJzx6oZOAuUjAB7JQlvz0WA3tcmtZMDu9j1EJaCP6ei33D6HBcRbPQgxnqghHb0gz
	 vjXmAmljKoPGpsYgpVZNZ87IFVm7kkbkYdkqWGDXjQgIx8Zj58Xmb70t8mXJIsYh/T7uK
	 /mcMxz3D7PztKEz7q9UnRIONN2hSUlW5+urOQyJukyQdSx/Po99ibaFYkfOPA8Nl4nCbe
	 jsRdFxuga+TI0t1bPyNmoOG2T8anhMpHdJobJJgn7juKkZrxzvUwSTxQysQsFDiLr/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377681;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/mOOIr0i7yNX0N3uq5V7ooYJW9nRaWUwr9qFwIhEWdE=;
	b=TTWii+U7jcCCb71dKrcTZg14VlzIAf67gCs70bnuWiazqeA4lam8qK6RrrJc0OPw5Sug
	 D5SBw8VfmE6zGoR2bH0vfxzyUmPazkqbhz7MxAu7oPVdFnKWp8SUpsqRiFGUMi44ijM3s
	 GNFpHW1KC8i297byt7JwDpbekTw7a1VpiKHgFJvUwK2CePWOwRe1fkIaZrLw3ckqrOHOt
	 DzBm6wIytxqDVYqmKMajms+huPM+QWt1sWv4yyDADLFHTV811pCONUkCHwxTXvnYtqfjN
	 NzKh145H5RV279Ynj3RllYf1LnMcJ73EYBqQq4kRNhClpq4mdPaIGWZJjYbKjB4Ps/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FvhDQhLW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBA3C606A31D
	for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 23:34:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FvhDQhLW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AF2F1F01564
	for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 23:34:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797377680;
	bh=/mOOIr0i7yNX0N3uq5V7ooYJW9nRaWUwr9qFwIhEWdE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=FvhDQhLWfhEn7MtRvxNENnOE+yNecI9v/TMaY9biQMA4gsJhwx+gcMzqfOOqP00PI
	 KxaGMVmAh/+p7H5/zCFk/nzqPsS8Fk9B0QVLIDfDFhiOgoJBfTdhsr2rAAxLNTtZgH
	 +jUENHwre2oAvGmxfKSUmdwn61SsXglw4G6nO6Hm6UeesEW7Djt2GmHPd7NJiRgWrP
	 O+5ziBssccH/CCrAsgCE2JN5h+iv/WoD/NS2O+jpsI10i8ZSq7X6ZiH6vTVeGAaRVN
	 TlBY2IK/4iGJrkL8oqVUVgIwnOU6MnRoBkyUizdNwQq/Sq1Oj0bTgsIUYSmRbw0o4Q
	 DvqHFH+V0GCZg==
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c554563b826so276252566b.1
        for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 15:34:40 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG4B6FFw13YMsSo+P/uoftuSss5lOpurktqeisonTaZ/taKoJMXDQkHtuwBBj1dfX1CuqfZogAeok6X@vger.kernel.org
X-Gm-Message-State: AB4q+uHsuHRtSbPi9wDBeaBRGtmQGmQYSd0Aioocj4NOawtAtUneNu4c
	7PC8rwDVziD+bXDtmh0NE6XhJocJvX1RtBomWlF6t05Z0GR0hv/veV1BGbKdM62YoNNTDP5bfEO
	5l1afNzW590UPMR7cGqqxOzsBokm/EM4=
X-Received: by 2002:a17:907:9482:b0:c55:6402:456d with SMTP id
 a640c23a62f3a-c567541601amr25719366b.20.1797377679230; Tue, 15 Dec 2026
 15:34:39 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215203852.2196119-1-sashal@kernel.org>
In-Reply-To: <20261215203852.2196119-1-sashal@kernel.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Wed, 16 Dec 2026 08:34:26 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9vw7X6Wigwh+ZAprGfS7JmteNwP_QmYNSm2HAyq5eG2g@mail.gmail.com>
X-Gm-Features: Aa3M54rsr7tC3pL2TuxOL1KuHUvX6PkEcfcJqii8sCxuSWdXLJUNSo-gp_LuhhE
Message-ID: <CAKYAXd9vw7X6Wigwh+ZAprGfS7JmteNwP_QmYNSm2HAyq5eG2g@mail.gmail.com>
Subject: Re: [PATCH] ksmbd: register the netlink family last in module init
To: Sasha Levin <sashal@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Ronnie Sahlberg <lsahlber@redhat.com>, linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 5:38=E2=80=AFAM Sasha Levin <sashal@kernel.org> wro=
te:
>
> ksmbd_server_init() registers the generic netlink family before it sets
> up the global file table, the inode hash, the crypto contexts and the
> request and connection release workqueues. A ksmbd.mountd started
> before the module keeps retrying until the family shows up, and its
> startup event can arrive while module init is still running, which
> queues the work that starts the TCP listener.
>
> If a later init step then fails, the unwind unregisters the family but
> neither waits for that work nor stops the listener, and the module is
> freed. The queued work, or the listener thread once a client connects,
> then runs code of the freed module. With a later init step made to fail
> by fault injection and a startup event sent during the load, the first
> connection gives:
>
>   Oops: int3: 0000 [#1] SMP KASAN NOPTI
>   CPU: 1 UID: 0 PID: 2182 Comm: ksmbd-lo Not tainted 7.4.0-rc7-00014-g741=
be8d29b7e #1 PREEMPT(full)
>   RIP: 0010:0xffffffffc0259147
>   [...]
>   Modules linked in: nls_ucs2_utils smb_compress [last unloaded: ksmbd]
>
> A client that connects before init has finished can also have work
> queued to the request or the connection release workqueue before it
> exists.
>
> Sending the startup event needs CAP_NET_ADMIN, or no privilege at all
> when CONFIG_SMB_SERVER_CHECK_CAP_NET_ADMIN is disabled, and it has to
> arrive while the module is being loaded. A built-in ksmbd is not
> affected, as no daemon can run before the initcalls are done.
>
> Register the family as the last step of init that can fail. The daemon
> then cannot start the server before everything it uses is set up, and a
> failed init has no running server to undo. The files procfs entry stays
> last, as its creation does not fail init.
>
> Found while reading the code around a lockdep report from slockdep.
>
> Fixes: 0626e6641f6b ("cifsd: add server handler for central processing an=
d tranport layers")
> Signed-off-by: Sasha Levin <sashal@kernel.org>
Applied it to #ksmbd-for-next.
Thanks!
