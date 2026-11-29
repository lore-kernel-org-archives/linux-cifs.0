Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795936037;
	b=L4+aZKoRzPWIdyXKIqginwMWY7+tnKDUcLGiqAxEb74rx1hT6D0N+N4KtmtJz3g0kpZG
	 c3MDx+9bzOe0U01tEQXItmIf6a8/7B5F6CvCsgHKnbQmDlIKjgdUXgNRc9wH50r59MEZU
	 wAXTPtm9WECJZOvvqyDzfRuOC+pJc4n8feHmEGUZdKhpmZ7bV7B3XkAWBBqLCEBcm24uk
	 arlrlBJbTIFNCdCbOewY09qo+QPZ4Hbb9cTGn49o5JAUTNDgeAyymkMzGzOENfh4QZpuA
	 Hw0b1d5Z8xImVvquKV6Deyr00wKfLzDI3L/txHToejwJBK3j08hAawUTk5I6RPiS1NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795936037;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=09/6xTlVI5ZVzBoUcpKBX0fM2kxdX1nKbwd4h0n5hoA=;
	b=zXYg9Kj6b16ZqSaBgeio2l2yw0b1eewsob2MXoC+yYt+dv9Ijk23NeW77+KHqYim6F0M
	 xWsRaScDBerDhoxDwpV1N9Vn1EbNgqFhZf+qlpmGa4iJBnHryPrQT6/CVz8GIn0Loz3/x
	 MeMB8yuXg/BZqC6TIs74uK9++pv16FfFswNO6rfHMJGgImPvbYhF19Zz/hdQfHeLILZ98
	 AJlyOPmvS7E4bEwZN7uxepHRMAZHIDhOU06WXSZ3+TyjnjgFQ5XNdGK1Sn8fZzWw2Dk3u
	 vXUDYMAqdNwaqbM8BvjgKXIycdnaQkG9IdneIr0B9J0GE/IVT/GSwMzDLACkfWjwWCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SkiVkIUF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AE3D606A31C
	for <linux-cifs@vger.kernel.org>; Sun, 29 Nov 2026 07:07:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SkiVkIUF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0C401F0089A
	for <linux-cifs@vger.kernel.org>; Sun, 29 Nov 2026 07:07:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795936036;
	bh=09/6xTlVI5ZVzBoUcpKBX0fM2kxdX1nKbwd4h0n5hoA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=SkiVkIUFD1bGZ3S3mV6HeETQl2arR4FxqTweLCmJWYQLsK6EvLAA0H4doQfrXwoRt
	 bJEk6qcQauxNGM2LATXw1OlGlkG1jtfU5+93Du/qBxLclv+s8YKxKzeTModB/pN1ke
	 9MVIRoANqXkdfPfTakoAdqYn1GHOvld8UrA1iZxlkJ+rVDz0IdocJyNKVUdSc/uf9f
	 cSNS2iuuTntPh6fEg5/GRwF6NRqvOpCSJ7SCIfO/Us+FQ33Z/hSleMc0/I1UlGdIO8
	 ZVCWTsL0qFmmy8XVx4HC1BHFRxhX4kG97N+h5pnzz3hS3lTXS73C7CapjcHvIZN58z
	 pKwKhlAFafIAw==
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c4d2b741ed9so1507234466b.2
        for <linux-cifs@vger.kernel.org>; Sat, 28 Nov 2026 23:07:16 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEMEgP0RHYbSzeutsxINvobPqJ+Ri/0lHMivrH5MGnfutTxIE4EybOSoOaDQPtTop1FehLFYsLe4V4O@vger.kernel.org
X-Gm-Message-State: APuU4Z9FMsIvhb6r1F1Lf7JgLEgAFIY/61+5DLCfRZXIrhfJcL8q/yWO
	YXmnLkMqIBlp/JlMF97nynu0rMb6kPL4vwsUn4JSs62IepmiMCgj3PCSm4RKRwbhVDJDCOLPy0t
	MZMgU2l19FnmplSUFx46NGjLhrJWjrYo=
X-Received: by 2002:a17:906:6bc9:b0:c46:ca3a:10d5 with SMTP id
 a640c23a62f3a-c513aad1846mr1632692866b.45.1795936035457; Sat, 28 Nov 2026
 23:07:15 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAKYAXd9vYAHR9Ak6=Pe8=fn+HX3aVMX=z1odpbDc3dk=j+bLTw@mail.gmail.com>
 <20261128150301.1782640-1-icb@fastmail.org>
In-Reply-To: <20261128150301.1782640-1-icb@fastmail.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sun, 29 Nov 2026 16:07:02 +0900
X-Gmail-Original-Message-ID: <CAKYAXd88_K=FkdjQPFVJtLf3oGca_JvwBD3rwuAnDK94-vQZUg@mail.gmail.com>
X-Gm-Features: Aa3M54rIwns86CyUIu560DGaE7fJfjTwy4NEBBpf1knLuaJMYQaJELw3siqBsF4
Message-ID: <CAKYAXd88_K=FkdjQPFVJtLf3oGca_JvwBD3rwuAnDK94-vQZUg@mail.gmail.com>
Subject: Re: [RFC] ksmbd: rework the DACL access check?
To: Ian Bridges <icb@fastmail.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 12:03=E2=80=AFAM Ian Bridges <icb@fastmail.org> wro=
te:
>
> On Sat, Nov 28, 2026 at 9:03 PM Namjae Jeon <linkinjeon@kernel.org> wrote=
:
> > I agree with the proposed rules overall. My one suggestion is to use
> > the parent directory's Linux permissions to determine whether it can
> > supply DELETE or FILE_READ_ATTRIBUTES when it has no current stored
> > DACL.
>
> Thanks. I will do that. The parent will supply DELETE only if the
> caller has w and x on it, and FILE_READ_ATTRIBUTES only if the caller
> has r and x on it. Those are the directory entries of the table for
> FILE_DELETE_CHILD and FILE_LIST_DIRECTORY.
>
> I would like to make the same check when the parent does have a stored
> DACL. Otherwise, storing a DACL on a directory could give a caller a
> right that the directory's mode refused before. With the check in both
> cases, the parent supplies a right only if its DACL and the filesystem
> both allow it. That is the formula applied to the parent.
Agreed. Thanks!
