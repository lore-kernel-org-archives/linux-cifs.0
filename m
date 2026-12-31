Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798723228;
	b=JAVgOG2qoy03acaHwresArNo9mwHB09voEUbMoFeBuh+pRyC5luqQcvSpyv+gbex6S3M
	 U6o2HzyxXJAX8zvdt14ugNzUI7EDifInZkSTa3+wwlmAGeAFLV2kZGHFySlQM+W73X2uJ
	 OLZz4mZwSyHYK7RWUCvFsYbrx6PZlosHoMm8V/5FfBVir6QAQyDfv46iUn+nefxrgiB3Z
	 FAPaWWJV4uaZfHvcyn5EMRyn10bHV1YcYAJn4TVyYN2IH3B32GUxxdzyDaMxoM/8sygdP
	 Km2vQTQzaEO8CRMbzpY1AYrzYhHgZ5dbidx1v4SBPc/gVQecOeUZYhXZl/6FEMzEFsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798723228;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WfaarB8oAq2+XURvPyce3YrclDze8bcEsvNAGoNPTZc=;
	b=V56Lu5zvhAdxgfPToQle1wMfPiSexxwYGWMsSk9INI6rAmhyQsydkUT0v7UmrMo7PygV
	 oPYQv6klEtKg9ZQ28AaKrv7KlWY15IxBjZ5TIGe45oBCJyNH/+dOJAtx0Tsw92DTOHeq/
	 3Gp3KlqFXMsEElzeIvqCK9FAIUFmP7Ad8mDdVlnV+OJZcbPtQedZ8xm98TM17KXu66ewX
	 f83DpcC5FVbd2Jz07ZcA9gEdq7MAwdo3+rEbQKGnUhwftUjCWhStI5P1NVXPJjt8ONcfG
	 W0edo3hexMEyVBBQu/q8gT96gV5A8KS280HUg688u7MkGr9FxRw8be2/PFgzvTLbBjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WbEmEc9M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F357E606A683
	for <linux-cifs@vger.kernel.org>; Thu, 31 Dec 2026 13:20:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WbEmEc9M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 929DF1F000E7
	for <linux-cifs@vger.kernel.org>; Thu, 31 Dec 2026 13:20:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798723227;
	bh=WfaarB8oAq2+XURvPyce3YrclDze8bcEsvNAGoNPTZc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=WbEmEc9MNlqa7kAhskDOTO3TbrW/zMiJzNnLhHi/mM6QCZ6xS+l/i+YxsNGP6bkiR
	 7Hm6qjfRuzAP1XnSfHOUw018gfR1+8KCPYUB6JoVF2Ub4zmG/ephOJDFmOpsgzGLgF
	 hnkzR26/0VSmCW/HEsuFV37SgoPKURjlPPSF8ot4cLLrC/uO9XbSvSerBE+n2KNrau
	 OXj7VJGf0wUmKtdcjOu9Z7aG3vpuM5H5QsFwBlICqaOUXXc76P/uFWirRCxxshPp9t
	 XNzNKDnSEcqrhB2iCtaz1C58SQ3uw/l7omjBAI6ZTsBmR6xqFW/saH7Vq/z6ItrNID
	 6IaLn87k5DftQ==
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6de557d8bbcso4477403a12.2
        for <linux-cifs@vger.kernel.org>; Thu, 31 Dec 2026 05:20:27 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFcKbKzfqXMVGo7LV1y67XisacDbWuaX3Y7oJg4TX78hjDrgZ9fQK9PKahXIOTuuNS2c3Mx6f70xpTi@vger.kernel.org
X-Gm-Message-State: AB4q+uH1u1Xhujj1VER3tsptfZqagVfaLmJ+30S5qw7QvTQamE7iyJf4
	I0eqUhORg/8OM8gedtdM1cDKeghE08kxEECRWCZnKy4pHQAP9kn7zuvQ4dayEITRYgynMpN60Iu
	FStsqp7BygPUnMDUnmrF3FS+uA5R9PE0=
X-Received: by 2002:a05:6402:1ed3:b0:6d3:e9b:f3a4 with SMTP id
 4fb4d7f45d1cf-6d30e9bfb5cmr13370346a12.40.1798723226177; Thu, 31 Dec 2026
 05:20:26 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261231044723.429369-1-rosenp@gmail.com>
In-Reply-To: <20261231044723.429369-1-rosenp@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Thu, 31 Dec 2026 22:20:13 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9JN05f9Usn73pkeojWpA3AkT_faK4H9NB3hDbUL5q2zA@mail.gmail.com>
X-Gm-Features: Aa3M54qWvrCmByoHq8V6aXsH5EugVxMJ6YdL6rZlS8XyRsc48-ZLToG8wNK_hPE
Message-ID: <CAKYAXd9JN05f9Usn73pkeojWpA3AkT_faK4H9NB3hDbUL5q2zA@mail.gmail.com>
Subject: Re: [PATCH] ksmbd: pass the client address to userspace again
To: Rosen Penev <rosenp@gmail.com>
Cc: Steve French <stfrench@microsoft.com>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Tom Talpey <tom@talpey.com>, ChenXiaoSong <chenxiaosong@chenxiaosong.com>, 
	linux-cifs@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 31, 2026 at 1:47=E2=80=AFPM Rosen Penev <rosenp@gmail.com> wrot=
e:
>
> ksmbd passes the address of the client to ksmbd.mountd in the tree connec=
t
> request, so that it can check "hosts allow" and "hosts deny" of the share=
.
>
> Commit 5da92a251e41 ("ksmbd: make ksmbd thread names distinct by client
> IP") removed the kernel_getpeername() call which stored that address in
> conn->peer_addr, but ksmbd_tree_conn_connect() still uses it. It is now a=
ll
> zeroes, so userspace gets "(einval)" from "%pIS" instead of an address, a=
nd
> KSMBD_TREE_CONN_FLAG_REQUEST_IPV6 is never set.
>
> Released versions of ksmbd-tools ignore both parameters. With support for
> them added, access to every share using either one is denied, as the clie=
nt
> can't be identified.
>
> Set peer_addr along with the other copies of the address when the
> transport is allocated. Unlike kernel_getpeername(), this can't fail.
>
> Tested with User-Mode Linux, by mounting shares over loopback from
> different IPv4 and IPv6 source addresses, with ksmbd-tools patched to
> support the parameters. Without this change, no client can access a share
> with either parameter. With it, only the intended clients can.
>
> Fixes: 5da92a251e41 ("ksmbd: make ksmbd thread names distinct by client I=
P")
> Cc: stable@vger.kernel.org
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
Applied it to #ksmbd-for-next.
Thanks!
