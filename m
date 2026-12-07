Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633405;
	b=RbkMeIJZH9fOKjEKH1rdqGKRIQQDtePX3i1pHqTmySPV4aHO2dZMnz6Auabl1Y1m0Xno
	 19gtVvmCtIWsg5REebv31pL7X1yACQWWAurTbwsqHl+55ioYFAGm18NCQfNgjTD2eHDbQ
	 fsvFDE4HQCblpe6/vYl2Z7k6Ly1h0CYI1uoZwd/UA9/Jz+J2etE/pSlwUKuVgglaTVRBP
	 pK5WWih8AwmeZj/bRn3bqhF3zM4qMijfo6L58HqSu/ZaglMa/MhM66a4eJYSlfmndG/yk
	 isrKVVA/JKomSjoJgBsiAIBstqSf7lw32OBlUEx02qeEce880SxobTL9zH5Ce925hww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633405;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DlnS5+pZMkYPUkLf3NzQa/Bazq2twFt+9rXOWoQRV2c=;
	b=lybnXVZNwtxqjH1MjZppVIOlADRIJzs0cCCiMFfjhk/ECZj+mDmfJS6uZkhF+DsWeEqS
	 rshKx8t0o3lSFDsG0WqBvI87V81b9f45MTw5r3Lp6i9BK/fOfZEOT7aLT5DGvnAA3SJS4
	 ukvDsoarPqoPnWHwnWJV/wSwm6yCdlm8Yk6/LlOZY8lClXs1/fVf3vqd/DJ0m4KhwWWFQ
	 vDPWkNn5/VHNgBn5Ke+3UU7iwG0GC9isJEHVxHlcJ0+Gs/aaySNJjnMPvXc4PwOVVaBNl
	 HW0SxRZ38W5yLh7tp2NMeVMtZbIKiGHykji8RKcEvUb8zsGS2tWdLt+KpuCZGl/bzxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YI1NXtkB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0DEA606A31D
	for <linux-cifs@vger.kernel.org>; Mon,  7 Dec 2026 08:50:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YI1NXtkB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EDF81F00A10
	for <linux-cifs@vger.kernel.org>; Mon,  7 Dec 2026 08:50:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796633405;
	bh=DlnS5+pZMkYPUkLf3NzQa/Bazq2twFt+9rXOWoQRV2c=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=YI1NXtkBvCOqnsGv/XR5MLb1X2R5mrzqReRprhdZvehKmQPTUuCt/v2+j3NF1tN92
	 fGMRE7D3GcEBqLVsOF+fZZwF0vbEHyW+kz/gL1xSrTL3gSrWSxjBM/K/fqjphdk7kW
	 vbkWxQH82oNprhaOJX7o4bV6a8ZW6aSCQFGCkk9iHRPTtp0ie7Li8sNw0VSOJWFlB7
	 xjepfjW2l2lONqPhAC4cVd3DHEtJMwKBqwvbir3kqUjdBo7ZNQLVcgfS/rxql9cj35
	 +PUW0mqBW+dobNmEAVtKpvvzDx/G9PBbUOQO5SWHB2p8+NOzA8qgEXXgQoUaNN4lJJ
	 TT/oQOG9HY6nA==
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c525b413cceso489971266b.1
        for <linux-cifs@vger.kernel.org>; Mon, 07 Dec 2026 00:50:05 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFm6X8gxE789RaiWqPHJSJX5HDe4BbwBmtZCZzIBxylTP4URhhUlw2hqbm1dOsS2BbDHkhdnfukogAh@vger.kernel.org
X-Gm-Message-State: AB4q+uFzAETLOZKfmzbXwUOrGnRg6isnvmCE93/Nvqkh9It4eREj/DkM
	xOe81aMiVJT+ntYsewwvIHDDLyESVelXGq/DHiKrTyYBitbmoOLkaTM/6D4Bwd2HRVpGztkj5vF
	MUNzmDqPIpjTWTzW/nO8JveGYgh4TJw8=
X-Received: by 2002:a17:907:1c87:b0:c31:9a1c:de76 with SMTP id
 a640c23a62f3a-c52624e5626mr570333866b.14.1796633404012; Mon, 07 Dec 2026
 00:50:04 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206232750.2157914-1-icb@fastmail.org> <20261206232750.2157914-5-icb@fastmail.org>
In-Reply-To: <20261206232750.2157914-5-icb@fastmail.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Mon, 7 Dec 2026 17:49:51 +0900
X-Gmail-Original-Message-ID: <CAKYAXd__Jo0BV4aJ8_9LL_sox+SO49WK_sM819eqj6zdmSNmFw@mail.gmail.com>
X-Gm-Features: Aa3M54olk_FmlEr20UZQtmm49KJ8zJ6dt8sO4D_AgbhueAnnsxZkau6flGBLwEk
Message-ID: <CAKYAXd__Jo0BV4aJ8_9LL_sox+SO49WK_sM819eqj6zdmSNmFw@mail.gmail.com>
Subject: Re: [PATCH v3 4/4] ksmbd: delete only the stream whose handle has delete-on-close
To: Ian Bridges <icb@fastmail.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, Gael Blivet <gael.blivet@gmail.com>, 
	linux-cifs@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 8:28=E2=80=AFAM Ian Bridges <icb@fastmail.org> wrote=
:
>
> A delete-on-close open of a named stream sets a flag on the inode, not
> on the handle. The next stream handle of the file to close takes the
> flag and deletes its own stream, with its own credentials. So the wrong
> stream can be deleted, and a user who cannot write the file can make
> another user's handle delete it. A stream that is marked with
> FileDispositionInformation is also removed when the marking handle
> closes, while other handles of the stream are still open.
>
> Keep the deletion mark on a stream object that all handles of the
> stream share, as MS-FSA does. A delete-on-close handle marks the stream
> when it closes. The last close of a marked stream removes it, with the
> credentials of the handle that marked it first. A new open of a marked
> stream fails with STATUS_DELETE_PENDING, and an open that must create
> it still fails with STATUS_OBJECT_NAME_COLLISION.
>
> The stream object is kept per file name, like the other state of an
> open file. So a handle opened through another hard link does not see
> the mark. A new mutex orders the opens of the streams of a file against
> the removal of a stream, and against an overwrite that removes them.
>
> Because the mark now belongs to the stream, some other behaviour
> changes with it.
>
> - A failed delete-on-close CREATE no longer deletes a stream that
>   existed before it.
> - A delete-on-close open of a stream no longer closes the disconnected
>   durable handles of the file, since deleting a stream never removes
>   the file.
> - A stream handle reports DeletePending when any handle marked the
>   stream, not only when it marked the stream itself.
> - A delete-on-close or disposition request on a stream fails with
>   STATUS_ACCESS_DENIED when the file permissions do not allow the
>   removal. Before, the request succeeded and the removal failed at
>   close.
> - A stream can be removed while it has handles, by an overwrite of the
>   file, through another hard link, or outside ksmbd. Its mark does not
>   pass to a stream that a later open through the same file name
>   creates. That open is not refused, and the handles of the removed
>   stream do not remove the new stream.
>
> Fixes: f44158485826 ("cifsd: add file operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ian Bridges <icb@fastmail.org>
I have applied 0001 ~ 0003 patches to #ksmbd-for-next.
Sashiko reported several issues on patch 0004. Could you please check
if these are false alarms?

https://sashiko.dev/#/patchset/20261206232750.2157914-1-icb%40fastmail.org

Thanks.
