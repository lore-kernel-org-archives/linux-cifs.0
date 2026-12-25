Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798160549;
	b=Cfo19RP2j8cD3OmxOmZdz8I4Kq7ZoCxPVJVHk0XPddO2+y/AIi+W6jHfnCLl+mX+U29U
	 dfI9h30cJQQWG4tp9C7E+ESipeI+b4emWES75GRzfyD6nvonRoiH91Qf0jg4rMf/9fEvU
	 bI6jfJXLH+7PLrztXfiRWc4LaxrmZusevtoQyxFTTsktXe8z+r90A1do9RQ81B357jGCL
	 Y33Ma3UteAWRtLt7nPS5LEiSBimArak7UYudWwsEkJFbe2M2PYDsQrCV6G0YMdv55H+uT
	 ri299ac/KoTUeL40DgFdflAfJMMDPgUqJPqDy/LwY8A5l7IA4Eipye2wPO1tTZIf+rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798160549;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oYZ6iLFM9lJALQLwFgCSwIXLLhfi+eUZkeTAHQoYFl0=;
	b=NdEm0qbKJpsAl5oSCAQRGTKvetCIYquEULkbz0AbpVLA1MMojbjC/cHh31+WbPvsi3P7
	 NJw9ghRFfirc+GWUysG28DArbv72fRZNLtY8WYR93X1cK0knk2jDwUwO7LUuTPGDB0W8c
	 0fSfFaxgzWmSL0G1Fw/sJWuexcG8GL3FM5lzTADjGP1oF7xICDxZ5edPvac9/KMH7dtly
	 bU+TdXRZuDFE5dzL3UQ9i4mDPK8KA9tC5utWFmSRBPyA2uk/p9sg4rjXRaNHwxYuf7lyQ
	 FA/RTEeh03t6uFwsRlOX7jxxwd9UlVWR6qawADqxDcjY4yLqozGAXetSuGSminFR9NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SmqDECzJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98C0C606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 01:02:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SmqDECzJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C6201F000DE
	for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 01:02:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798160549;
	bh=oYZ6iLFM9lJALQLwFgCSwIXLLhfi+eUZkeTAHQoYFl0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=SmqDECzJlUVnljoktu6eEvV9daCO/mTPV5VWEmgxTwIJVON+j8mLAo7IlDCJwU+OD
	 A1jyp7eHQyZNUqs6S0bMFzZFsriojkaDHwIVzX+USro3jVjGgEcecLwIiNS+AprjKf
	 A1uuJEm3B2dFyz+3+plNyPseOl9m/VMX49u8YnjSFBQQFIJ3a4a5vnWBdc1Q9hyXBJ
	 UvFLnp8qiWDuXIQ4ydn8KhcqqahTt2j2vwBMw1smkLajrYYzkGbcz1vlcVYRM/diIt
	 FElxG8eK2W2O2EfAwvpQ+N5JNbzr4AseArvBsUqRe+kbNRjIL0w2/AFAsByaLMiRdp
	 oJ3xIYUmGlEug==
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so3574350a12.1
        for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 17:02:29 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFWhc/voDiPSdSishhIviRVZT9wKuhR/fb2EZigvpAm4KhR8jtEsvVxAltUc0lc2dUbWk+7I0IfzHei@vger.kernel.org
X-Gm-Message-State: AB4q+uEw66gkrGs8U/nOg02GqGjrZwGlX2pqOmYIdHk2we2euC5r2QdT
	ho42YucPowZs4A78AYPbngOADNdYM79+afwqlWZVR2MCLKviNKT3FQZmJacvb6MR6+NZjHKqptE
	fcm8p49EiGp8feB3GJamZkcpGuRpUiBc=
X-Received: by 2002:a05:6402:2410:b0:6d1:c8a5:cad1 with SMTP id
 4fb4d7f45d1cf-6d2ffda14e8mr5737127a12.26.1798160548030; Thu, 24 Dec 2026
 17:02:28 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224011847.694-1-choam2426@78researchlab.com>
In-Reply-To: <20261224011847.694-1-choam2426@78researchlab.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 25 Dec 2026 10:02:15 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-2KL1pO7Qo1baF2Fv=E3ajbX9idSyM2eUC=HUSvKo14Q@mail.gmail.com>
X-Gm-Features: Aa3M54q_un0DnU5y7AJRJ4JwU0f849SvjiFR5oCbUzPcnV6fI3DZNa9wDJLFpW0
Message-ID: <CAKYAXd-2KL1pO7Qo1baF2Fv=E3ajbX9idSyM2eUC=HUSvKo14Q@mail.gmail.com>
Subject: Re: [PATCH v2] ksmbd: reject durable handle reconnects through
 another share
To: Yonghun Shin <choam2426@78researchlab.com>
Cc: Dairui Zhang <zhangdairui@gmail.com>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Tom Talpey <tom@talpey.com>, ChenXiaoSong <chenxiaosong@chenxiaosong.com>, 
	Steve French <smfrench@gmail.com>, Paulo Alcantara <pc@manguebit.org>, 
	Sung Byeongchan <tjdqudcks0424@naver.com>, linux-cifs@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 10:19=E2=80=AFAM Yonghun Shin
<choam2426@78researchlab.com> wrote:
>
> A durable open that was preserved after a disconnect can be reclaimed
> through a tree connect to any share that the same user can access.
> smb2_check_durable_oplock() compares the reconnect name with the open
> only for lease-backed handles. Batch oplock handles skip that check, as
> MS-SMB2 3.3.5.9.7 specifies. ksmbd_reopen_durable_fd() then binds the
> open to the new tree connect and its share.
>
> Share policy such as "read only" is checked against the tree connect of
> each request, but the access of the open was granted on the original
> share. ksmbd grants an open with write access on a read-only share and
> refuses the writes later. If that open is reconnected through a
> writable share of the same user, writes to the file on the read-only
> share succeed.
>
> Dairui Zhang reported that a durable open is not bound to its original
> share and suggested binding it; commit 783a7fc45499 ("ksmbd: fix OOB
> read and cross-share confusion in ksmbd_validate_name_reconnect()")
> checks the share path in the name validation, which only lease
> reconnects go through. Sung Byeongchan reported that batch oplock
> reconnects can rebind the open to another tree and proposed sending
> them through that validation. That was turned down, because MS-SMB2
> 3.3.5.9.7 does not validate the name for them.
>
> Reject a reconnect, before the oplock and lease checks, unless the tree
> connect is to a share with the same name and the same path as the
> share of the open. The path matters after a configuration reload that
> points the share name at another directory: a batch oplock handle
> opened under the old path could otherwise be reconnected through the
> new share and written to, although the file is no longer inside that
> share. The file name is still not checked, so batch oplock reconnects
> keep the MS-SMB2 behaviour. MS-SMB2 3.3.5.9.7 does not compare the
> share of the tree connect with that of the open, for lease or batch
> oplock handles. A client reconnects through the share on which it
> opened the file (MS-SMB2 3.2.4.4), so this only refuses reconnects
> that a conforming client does not send. Samba also fails a durable
> reconnect whose share path does not match.
>
> Tested with "durable handles =3D yes", a read-only and a writable share,
> and a raw SMB 3.0.2 client. Cross-share DHnC and DH2C reconnects now
> fail with STATUS_OBJECT_NAME_NOT_FOUND and the file is unchanged. So
> do reconnects after a reload that points the read-only share at
> another directory and makes it writable, and the file in the old
> directory is unchanged. Same-share reconnects, and writes after a
> reconnect on the writable share, still work, also after a reload that
> changes nothing, after ksmbd.adduser and after a restart of
> ksmbd.mountd.
>
> The issue was found and this patch was written with help from an AI
> assistant.
>
> Reported-by: Dairui Zhang <zhangdairui@gmail.com>
> Link: https://lore.kernel.org/linux-cifs/20260926081335.1671600-1-zhangda=
irui@gmail.com/
> Reported-by: Sung Byeongchan <tjdqudcks0424@naver.com>
> Link: https://lore.kernel.org/linux-cifs/20261007074444.84875-1-tjdqudcks=
0424@naver.com/
> Fixes: c8efcc786146 ("ksmbd: add support for durable handles v1/v2")
> Cc: stable@vger.kernel.org # 7.3+
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yonghun Shin <choam2426@78researchlab.com>
Applied it with Ian's tag to #ksmbd-for-next.
Thanks!
