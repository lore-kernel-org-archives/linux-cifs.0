Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796538816;
	b=2xhVZ/fYjOwX+D8OJy1fFaa77P0LS1NghXaW0EvBmZa24BzQUpSwOnH/h57rI1F0SKiH
	 ya88qbUwJDZefRQ6GH6jXQvdP/tmneKWVk/+uJpQwVyATEwlF+CbEb2fAubvswZwgWhsl
	 vMUGWQwA0p3qk3T7QFLKVDbgaJbgLSdqEt6XuxAqDMPWbsjg45CYOhW0xsDgcc83HhQxk
	 pDuv6tDxWofmWkYpebUEqOGa0enX6O9BrztOsl8yrSWdnSm0uAkTI9ahxMsC2xIoMNXEp
	 FN59EURJHamE3Ihce2I/nR26vl1OmPuCZ+9gxHqubO6xFVEfr39SObYqGBXVLRJsJGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796538816;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9jtl5Zm6sNxCGg/lqUnDl+g6FXF+yv5WeBejHLy2bHA=;
	b=Q4RSrakKeGKTJCI/yT2R/ejQsMiWT2xC3S42ymWZHnhSAvsKC8vWJirkO1uyNZm/M28F
	 own9l4Zcchy8Jmxle2pUjYfylDHz2wM4uaEjSBruv96xKmd+rwsJ4QCagX9pK3EmT2zHN
	 U0JVRCmfIZfXxDcdAdOrBRCKFjozpI/B5YSJynTyh1WvSl0wbY8TLbhAGAXfeH7bnh0AS
	 E3a8uO76am1RdITPxH66+D/pS25K7uIWDDj5bauonR4IDHlUqLr6XYXpJ5HA2haI8/Loj
	 vdFdHJnlAXix8Z7YIW9SEDeIl7yLF8k8WbXW3z3LIw1cIrbi1SfZKuSI2tVc83DjK3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KtsC2lWc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22B99606A31F
	for <linux-cifs@vger.kernel.org>; Sun,  6 Dec 2026 06:33:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KtsC2lWc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B73061F00A13
	for <linux-cifs@vger.kernel.org>; Sun,  6 Dec 2026 06:33:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796538815;
	bh=9jtl5Zm6sNxCGg/lqUnDl+g6FXF+yv5WeBejHLy2bHA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=KtsC2lWcN0t90mR2iXqq1k9iv5KoBoKfzMThXqnZPUzNTvS+Eo3c5sJhCXXXrr+HO
	 Kw6DqetCit7QE3Aoma99SXasRywNLsN1Qk+eiQ82v/tWhLb32zI4y8juYwSYRUtC/k
	 f/QPShXdjnvRtmt9VEhWvZovD85y96EPnrqDLBNuhvNsrZ5rQYmerLkguksDCn9DXL
	 fSOfbSzcoBrTrxPsalDqued27sW+uwBbP1bGvsszt6bGX3xRNZZcKKHFXIWb6UKPSH
	 XnJw2CP1IChJN+wCrscbuwz07L1QdSyG24yIoZ3DI/TLCgEi+zKLiWBGwgyaEjiLGI
	 1H5cqgBSd0vsg==
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5329af5fa7so150263566b.0
        for <linux-cifs@vger.kernel.org>; Sat, 05 Dec 2026 22:33:35 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGOu8NdGOMaYeAAP9/6/68ixNYO6YEAXeaGey0SjUD7v0hpaIN78aDXAG3Q+8MX73F8c1hsiVzi5VKm@vger.kernel.org
X-Gm-Message-State: AB4q+uFs9BKLlSQGNLLk+nZu5FgBBSspYTLXoV+9twJ0u2sUSfM5+hHH
	OcPlyheF3uf8mIFUc8gxtDhLgyM2Is71fWoSeC+j+KlADw30PHbtykkAa8iesJD+JGXtnbI6OCs
	VzYI1JLmZDPgCUWhEI3Coi10pS+/g8Jw=
X-Received: by 2002:a05:6402:234c:b0:6ba:6fe2:d9c7 with SMTP id
 4fb4d7f45d1cf-6bcc1641d03mr3521229a12.17.1796538814436; Sat, 05 Dec 2026
 22:33:34 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796365947.git.research@rootsys.at>
In-Reply-To: <cover.1796365947.git.research@rootsys.at>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sun, 6 Dec 2026 15:33:22 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_Oosp7h9H+OoYetPDZjKcjiyFehBoo4xMi6oAqwEDOyA@mail.gmail.com>
X-Gm-Features: Aa3M54randSEsbQwehHWgB0bLdR8gd6A5QmE-RexWP-ESdE6EMqHdrDTSc6OJO4
Message-ID: <CAKYAXd_Oosp7h9H+OoYetPDZjKcjiyFehBoo4xMi6oAqwEDOyA@mail.gmail.com>
Subject: Re: [PATCH v3 0/5] ksmbd: enforce mandatory signing and encryption on requests
To: RootSys GmbH Research <team@rootsys.at>
Cc: Michail Andreas Michalopoulos <mike.michalo@gmail.com>, Ian Bridges <icb@fastmail.org>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org, 
	RootSys GmbH Research <research@rootsys.at>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 3:53=E2=80=AFPM RootSys GmbH Research <team@rootsys.=
at> wrote:
>
> From: RootSys GmbH Research <research@rootsys.at>
>
> ksmbd does not enforce "server signing =3D mandatory" or "smb3 encryption=
 =3D
> mandatory" on requests once a client has offered a cipher in NEGOTIATE,
> which the Linux and current Windows clients always do. sess->sign is
> cleared for such sessions, and the gate added by 2bebf2470af1 ("ksmbd:
> enforce signing required by the session") only looks at sess->sign, so
> an unsigned plaintext request is executed on a session that requires
> signing, and a plaintext request on a session that was told
> SMB2_SESSION_FLAG_ENCRYPT_DATA. A client that cannot encrypt gets a
> plaintext session even with mandatory encryption, and so does a
> SESSION_SETUP that sets SMB2_SESSION_REQ_FLAG_BINDING without a
> SessionId. On SMB 3.0 and 3.0.2, one client's SMB2_GLOBAL_CAP_ENCRYPTION
> is ORed into the static per-dialect table and changes how every later
> session of that dialect is set up, until the module is reloaded.
>
> The consequence is that a man-in-the-middle between a client and ksmbd
> can inject requests into an authenticated session and have them run
> with the victim's credentials, and that an NTLM relay to ksmbd is not
> stopped by either setting, which is what the two settings exist for.
Please check sashiko's review comments.

https://sashiko.dev/#/patchset/cover.1796365947.git.research%40rootsys.at

Thanks.
