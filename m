Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797674149;
	b=NkId7jyboWdlm1O9pX9be9jrPbzRoUltSSOlO9F97rVz0ZD6yVD+WMwd3mjy3e6iBz7B
	 etkcPLtO6krNZ65XHYrvORX8Stpoi8E+dVtH9gLuzQJpEYm50huFDFDoeL8RWr7zLpTZg
	 wPLB9G4VqSQvbyCr5h55h1liLpPzJGkfuHu+o+ibBP+yFPtvDs8wduQzdn/O+JhA12eX2
	 ThglxeMTZXwcqg3ocyIV9l0jVrEv9bCBNtZpPU77+lMybN/yEMq/c9HTIShubAQTnETZh
	 K0fsecJ27HzcX2VC8Hq8JCKZKzyuLyPrKAADEYK9URaWZw9E7hwxt9yiT+qho5GEF8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797674149;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CmbgTOsjHiCLpa2XVUkKjtI3bMz8SWmNNTMwxVhyCOk=;
	b=MP/T40E1gpTLhAHndwmCdpwkggaTdv5tBNMv1rKmL9dlsyTI9fh3MRbkCyQnIXpggNAx
	 KAlhRg79IHnFJgmDjeuXRV6CSvsbQr1V+JmIF8F7lX0u4lT3JKdyt1Ft3tdI/zGBa7ra3
	 eLEeYBqQHyHQcxg3cCWofzes2EvzQ78nIaJM17WlV0A0gcQ3NY+amRV9HGsLTWKLep8yk
	 2sgn4Blo4h9YFhtAGtZj1AwYlr2/bbKANutFcMKCAhix32ckgh7Chqt8oCqxtMG4LLzh0
	 An7MSAFdWx1IPit5JDRDxFTU+ze5shSxtV714B8uSqXRdAHVXqW4ROF6aZbIzp6lGdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M98qrFU9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A9C2606A32F
	for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 09:55:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M98qrFU9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E9E41F000DD
	for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 09:55:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797674149;
	bh=CmbgTOsjHiCLpa2XVUkKjtI3bMz8SWmNNTMwxVhyCOk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=M98qrFU9+86XPmLshm3kXmw1UFEysdAO09Hj6KjyMU2VpabwLySAc5rn4qty1jr66
	 5rI1ID+ES0FMl1iKPpjTPmnwoHVkLe7lKj6/8Z/vijYApJQrOGCeEHdYVB7nv9I3UB
	 ZMY/qFuzxSTNHI72gPdu3m7UUrlc38i3w3gVHfvSP/ia6y8fAkT+rSayaeXJaPjdO1
	 vd7+z73zjM3dGik3JFCGm4NBd4oPZ2VwjEyT9sMhnTkZirP+1qA0OGRkz8UlRm8Suy
	 +msZ+zNC7iWhZ6PJjBOABl4sf3lBLI6sv43vjQpRpAwaUztNA8925ISB4C72cP5Fy0
	 JlG1zFN3wajgw==
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6c9883dbd62so3965072a12.0
        for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 01:55:49 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEnqciZ2OYog/z9r+2/JvcSNoSpFqW1CEpA/Nzz080Evo4iMfGXZ0Uw8xKkqcpMPpHIIfSSZddqJoku@vger.kernel.org
X-Gm-Message-State: AB4q+uEePeUNFyO6hPez3uab0Jtq81zaLJqgTYpy8iBoDILfY7sw6ZyP
	c6TrFl1QfipTsh36CAzOVIZqf+OCe/blDl/kjPAH6bqUHUOi6xtgeplo8Wo5xu8Ug1kZO0359+8
	Nsxi5ZbYMv5Nb771AAXp6EiP5tgtj69I=
X-Received: by 2002:a17:907:3c92:b0:c55:f8b6:dff7 with SMTP id
 a640c23a62f3a-c599c6e8ec7mr56796166b.47.1797674147770; Sat, 19 Dec 2026
 01:55:47 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218164724.3543767-1-sashal@kernel.org> <20261218164724.3543767-3-sashal@kernel.org>
In-Reply-To: <20261218164724.3543767-3-sashal@kernel.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sat, 19 Dec 2026 18:55:35 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9nKonDSfq-qw5b8Z10pecqjrLmJCPA3cEw9W7L-14Kmw@mail.gmail.com>
X-Gm-Features: Aa3M54rnh0AFdzJO4IlK_DOQmsjUfW8GZU5R5Iz6e-jKZcz9JCle3mgrH4OT4h4
Message-ID: <CAKYAXd9nKonDSfq-qw5b8Z10pecqjrLmJCPA3cEw9W7L-14Kmw@mail.gmail.com>
Subject: Re: [PATCH 3/3] ksmbd: take the durable scavenger's module reference
 before starting it
To: Sasha Levin <sashal@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, Hyunchul Lee <hyc.lee@gmail.com>, 
	linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 1:47=E2=80=AFAM Sasha Levin <sashal@kernel.org> wro=
te:
>
> The durable handle scavenger thread takes its reference on the ksmbd
> module with __module_get() from inside the new thread. It is started
> from session teardown, for example by a connection thread whose client
> has disconnected, and that thread drops its own module reference soon
> after. If rmmod runs in between, before the scavenger has taken its
> reference, the unload goes ahead. ksmbd_server_shutdown() does not stop
> the scavenger, so it can still be running: it reads global_ft.idr, which
> the unload frees, and it runs module text that the unload frees.
>
> Take the reference with try_module_get() before the scavenger is
> started, and do not start it when that fails. The reference then keeps
> the module loaded for as long as the scavenger runs. A reset can stop
> the scavenger before its thread function has run; kthread_stop()
> returns -EINTR then, and ksmbd_stop_durable_scavenger() drops the
> reference itself.
>
> Found while reviewing a fix for a report from slockdep.
>
> Fixes: d484d621d40f ("ksmbd: add durable scavenger timer")
> Signed-off-by: Sasha Levin <sashal@kernel.org>
Applied it to #ksmbd-for-next.
Thanks!
