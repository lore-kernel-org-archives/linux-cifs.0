Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287644;
	b=Prusi/U59macofLRnhCqoUd+LuOpFaHTmh53cjjZNT+LV3T+vq3vBHe6rcR7aTXQFDEE
	 ojon4qgx+37SmOyaVEFAxqIDVPOf2Ay8DnJLtTqEFEHjbZYrZZ3KiPtukmT1Vi2GOn7kS
	 tEEYYYaJLqvfo1YjrdevDu6FbY2Vol4VnZw5TVN4nVnvLOCo/zYKqmkAoTxgjEXKccX6+
	 fhK5/m9HANT3dOoYBhcNK4mREMJGHhULBOi2+KMahw4vwexqAwB3cfyHZY70QMizkHzyV
	 rejOXKp1tiO7guGnWZFckTI0nbXFMKYNOYNZVUEnJP3oa5wpFNQ62SWvY26g81bAIiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287644;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=19mvW99br1CjugDOtn3fbk6CTXJCTpJFSttwBxSbAuI=;
	b=3K1+1oKQCG3+B43TVJAssalRYq3dJOPddk56B5cBQYQ2mccO5gSze8tp9u+uD/wd416b
	 fxk/gxgvBaJ+rkvlR/n6/1ce7v4EteGOIVj5njNZZbaVheSM1hk75lb+3XMcQKQTGyCzQ
	 P4ZanS1Gwb5ftecxgIzo9MU3uJ8VVZYI5Pwsgi93Ju2KRQF0kpBUbX6jbC493iHrtI8by
	 yCtwXN7J0gifb6S2yjHTKJoQP50QcIhE1pFkFbVwUNM/scxfVt4dOBfqlZupicJ2G5zua
	 vmEbBVjKkUAUj+WFzf+9eZl+syf93B16kAIF+2Lg3XrRgvhtAFr0k/JGXDuEjhLdBKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UsKceJtQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D518606A31D
	for <linux-cifs@vger.kernel.org>; Mon, 14 Dec 2026 22:34:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UsKceJtQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03B3E1F01564
	for <linux-cifs@vger.kernel.org>; Mon, 14 Dec 2026 22:34:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797287644;
	bh=19mvW99br1CjugDOtn3fbk6CTXJCTpJFSttwBxSbAuI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=UsKceJtQtDvHGd2GSbl2QtM9HDzvJiSREA25rBtyegQMBH0fovPR9cvBRMPnelXR1
	 kstGotgLlf1piOukt8Ep6fkB+YBMF4Ajj7MRByZvBzS3MhP10P/DmwTdgqfk2oCJI4
	 2ujMwd77sbatyhjwyDfkpQTdeoI//rRWqurWi1IxhrkQ3QwCeHLrexgGXiMC+uaVgM
	 1CKmc5eEkEY1sUqxhtWsw+t5T+xDQcvP0XxaSPCSeNqIaIKUTakD4y/LPMaJuuc0QC
	 O9OmobwTkH1CCe4GMBrHUqvXGE9BSlWqzSt7IRsxkzk0hHuyqR+7uD8s7kguudmGDw
	 zjbzvWoYWUcSg==
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c516a574bffso25158766b.3
        for <linux-cifs@vger.kernel.org>; Mon, 14 Dec 2026 14:34:03 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGvVVFAdGRH8aVBkOkzHAQwEtQo+AsbxxFvT9AXbFFc6CeJpzSqYz8k9zIc/VZbLJWZLTbGQEeQ+jRC@vger.kernel.org
X-Gm-Message-State: AB4q+uFThTrccGNGfnEwZZlRUc5q7Ep2KwvIQAW8thNTJJFNWTbD584E
	Y43NsVrsvDab4nWNT8lxb16w4W8KLeVfQe7zXzz4CY/IQ26BnA2NEOV8MuWYadsiRtTihoevU8W
	fFS3DE+65XMjyXFf7Qj3QT0FqHh5ce98=
X-Received: by 2002:a17:907:6096:b0:c46:8913:d89d with SMTP id
 a640c23a62f3a-c55f397d961mr466959266b.14.1797287642680; Mon, 14 Dec 2026
 14:34:02 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213150920.4180971-1-noppe18@gmail.com>
In-Reply-To: <20261213150920.4180971-1-noppe18@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Tue, 15 Dec 2026 07:33:50 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9p0yti7Y8HNkenUBaXBoHnySKNC682baP3z--XbH06eg@mail.gmail.com>
X-Gm-Features: Aa3M54r_GUg3XoULc2T4KXaae38T5HEimWEQAx7atAt5pX4zmNE-ur6aI0O-Dcw
Message-ID: <CAKYAXd9p0yti7Y8HNkenUBaXBoHnySKNC682baP3z--XbH06eg@mail.gmail.com>
Subject: Re: [PATCH 0/2] ksmbd: follow MS-SMB2 for FSCTL_VALIDATE_NEGOTIATE_INFO
To: Taigo Nakajima <noppe18@gmail.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, Ian Bridges <icb@fastmail.org>, 
	linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 12:10=E2=80=AFAM Taigo Nakajima <noppe18@gmail.com>=
 wrote:
>
> This follows up on the RFC [1]. Patch 1 makes ksmbd terminate the
> connection where MS-SMB2 3.3.5.15.12 requires it: on a mismatch, on a
> small MaxOutputResponse (pointed out by Ian Bridges), and on SMB 3.1.1.
> Patch 2 makes ksmbd validate the request on SMB 2.1 connections too.
>
> One correction to the RFC: I wrote that Samba returns
> STATUS_ACCESS_DENIED on a mismatch. That status is only used
> internally; Samba drops the connection without a response, and patch 1
> does the same. On a small MaxOutputResponse and on SMB 3.1.1, patch 1
> follows MS-SMB2 and is stricter than Samba, which returns
> STATUS_BUFFER_TOO_SMALL for the former and validates the request as
> usual on the latter.
>
> The RFC was about SMB 2.1, but a downgrade from 3.1.1 to 3.0 also goes
> unnoticed today: smbclient 4.19.5 and the Windows 11 26H1 client accept
> the signed STATUS_INVALID_PARAMETER and continue. On SMB 2.1 both also
> accept the signed STATUS_NOT_SUPPORTED.
>
> Not included: 3.3.5.15.12 also requires a server that implements SMB
> 3.1.1 to compare the Dialects array with Connection.ClientDialects.
> ksmbd does not store that list. Checking the greatest common dialect
> already catches a downgrade, so I left this out.
>
> Patch 1 has a side effect on cifs.ko, which takes SecurityMode in this
> request from the session rather than the NEGOTIATE it sent. With
> vers=3D3.0 or 3.0.2, when a mount with "sign" and one without it share a
> connection, the second mount fails with or without this series. With
> patch 1 the shared connection is dropped too, as already happens
> against Samba. The first mount reconnects, though in 3 of 52 runs a
> sync on it failed during reconnect, and in one of them data written
> just before was lost (0 of 52 without the patches). Mounts using the
> default dialect (SMB 3.1.1) are not affected. This looks like an issue
> on the cifs.ko side.
>
> Tested under virtme-ng on ksmbd-for-next (cd6a6303c644), applying each
> patch in turn:
> - Signed requests on 2.1, 3.0 and 3.0.2 connections followed by an
>   ECHO: matching values, a wrong dialect list, Guid, SecurityMode or
>   Capabilities, a small MaxOutputResponse, and a truncated request. On
>   3.0 some were also sent encrypted or in a compound. On 3.1.1, a
>   matching request and one with a wrong Guid.
> - smbclient through a local proxy that strips the later dialects from
>   NEGOTIATE: connects without the patches, disconnected with them.
> - smbclient and cifs.ko mounts across dialects, and with both patches
>   also with "server max protocol" set to SMB2_10 and SMB3_00.
>
> With both patches applied:
> - Windows 11 26H1 (build 28120) as the client, with ksmbd limited to
>   2.1, 3.0, 3.0.2 and 3.1.1. It sends the request on all but 3.1.1, gets
>   a valid response and can read and write a file. When the proxy strips
>   the later dialects, so that 2.1, 3.0 or 3.0.2 is negotiated, it fails
>   to connect. Without the patches it connects and can read and write.
> - smbtorture smb2.connect, ioctl, session, credits, tcon, compound and
>   notify with the client capped at 2.1, 3.0 and 3.1.1. Results match
>   the unpatched kernel. Some subtests fail both ways, including
>   smb2.ioctl.bug14788.VALIDATE_NEGOTIATE, which passes validation and
>   then fails to connect to a share.
> - 400 connections dropped via this path while a CHANGE_NOTIFY was
>   pending, with KASAN and lockdep enabled. Clean dmesg, and ksmbd
>   unloaded cleanly afterwards.
> - SMB Direct with cifs.ko over the siw and rxe software devices.
>   Matching requests pass on 3.0 and 3.0.2. A wrong dialect list or
>   Capabilities, a small MaxOutputResponse, and a request on 3.1.1 each en=
d
>   the connection. I modified cifs.ko to send those.
>
> When an SMB Direct connection is cut during writes, I see two problems
> in the client: on siw, cifs.ko can hang in
> smbdirect_connection_send_wait_zero_pending(), and on rxe, KASAN reports
> a use-after-free in netfs_limit_iter(). Both also happen without this
> series when a test hook in ksmbd cuts the connection during a write, so
> they look like separate bugs.
>
> I have not tested macOS clients or RDMA hardware.
>
> I used two AI assistants for this series. Claude helped find the issue,
> drafted the patches and changelogs, wrote and ran the tests, and
> reviewed the series. Gemini 4 Carbon helped with the approach, the
> patches and their review, the English text, and the submission steps. I
> reviewed the code and verified the test results myself.
>
> [1] https://lore.kernel.org/linux-cifs/CA+wkgVBwKfDNz1fC=3DwsX12f5aXqwsLO=
0h0OUuGEzFHhZeEwMmg@mail.gmail.com/
>
> Taigo Nakajima (2):
>   ksmbd: disconnect on invalid negotiate info
>   ksmbd: validate negotiate info on SMB 2.1 connections
Applied them to #ksmbd-for-next.
Thanks!
