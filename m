Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798207949;
	b=WhGy29O9rtp568M4tCCFrqALonwbUq6bYUwhGfPwhQkFH8ovPg1oL1JP4ktcHvKIiZNI
	 Uoe5tfPNimm67ymISrMzo6pKZWjPl3DpjXvU77SOQ8+CnZp3tpt+6lP7lCyf1rEfUPFZI
	 iNMvoDcIBv2RKajM9KfWpKbXhb/CPkuUib4FjfqnV6MBIcTo1t9pqTap6zqpieQugLBIs
	 NnDPtKBJ4ti4VaFf6xRsyeNX1+pk6IcBNpc1//Lh43ow9qKXDRBMEDruOKU+q33n+fGmA
	 k9OChQ9DNB1UXeW8TUSwNnzDlqKhYeATz4IFUdv1ldSs2Y/JV2/XCEkRwj8MI0PzVuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798207949;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=kx9SODuWI4EToIs0Q9OfvGc4x1ewtR68hCEj2JBZRIc=;
	b=jhgBa5A/BZ8Kn9qwNDBEoYLigvMGADie6zEVs5kDHAt8AG1XKlKAZ7pv+7xCRCG3cdDE
	 xHNsF/EJdvntF687y5Ks8PSeZHb2gyh9K5+3P2kBhE4kzgDdK2MYbfMQprNS5kPinTmpt
	 SgjnUruFz1R8MLuXuRJKocNeDysa/YzdhYKs/lR2zzuOYwIbQLHyndoo+gVdpF2VVsPis
	 mrHPeJDDkLYxjqWZlo7GrVGpaKq2NHOHKS8tt2j0qMhcFgOJB/KsRtl9qVZoynfOLUDxG
	 ELSh0RXJ8X/38gLvVQn5q3iOUyWWE7xmMoH4uxz/p1eRAgzDW49LySun/Zs6/Gw854w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bVnJuXt4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D7B8606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 14:12:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bVnJuXt4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B78F81F000DD
	for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 14:12:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798207948;
	bh=kx9SODuWI4EToIs0Q9OfvGc4x1ewtR68hCEj2JBZRIc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=bVnJuXt4UzTw2B01pXsHvbPzGub5tDEDvyHojkT8DUhrJ+YYkksd3YLX2R3pGQFKv
	 XqTjzRsEeCjicNaGZNidr9NiQAfyYlK1fo4naKQBYsCNHZaE1eSTjA0hHd8q9UCueX
	 WEOs/Snl0Yr/o50eh1WDgTbz13qOzWL4yoLulTJP5omwYmLrHHAUcQAlAQSxkyEE7n
	 VfcWvUIGjdNJUeto99TSCBzW/tR1SGrvIMzKT6LLG2vfcpxB8K935uPW5xmsho6frj
	 S3spYWCvLRxHviCbKkY54W1IrhZKarsxcHwxkJ+lNKrigQZhqOp3RGSZ8793MtpuRF
	 YsXeldQfAe4Zw==
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c598e3634b5so615585066b.1
        for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 06:12:28 -0800 (PST)
X-Gm-Message-State: AB4q+uGfV+TtJ+oEX+g+J7Ft7eD1REHBi+AEc9SV2wREAOIRaF8qwpn+
	QZ8G+fF4RNNf0wpbOKmS1dR46FZFnYVPQIsCh/egc+Gj9AThQ+kaxdsZzVkdBdrn/pYh6K6S68b
	6Qk8pWu3H0emw2qs0U0Bhae7SKZN8IpQ=
X-Received: by 2002:a17:907:1611:b0:c59:90be:189d with SMTP id
 a640c23a62f3a-c59ea80eeb1mr777687466b.27.1798207947427; Fri, 25 Dec 2026
 06:12:27 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218085542.105328-1-linkinjeon@kernel.org> <20261223020311.18700-1-choam2426@78researchlab.com>
In-Reply-To: <20261223020311.18700-1-choam2426@78researchlab.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 25 Dec 2026 23:12:15 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_zertLvL-Hvg+ADaqQC4yx_Fp9bkB6jANszLHgUMSPcg@mail.gmail.com>
X-Gm-Features: Aa3M54oHu--vhDmSCPXokR3Ws8P0K_CIXZ34TBZn3PuN3Tdw0sSgfD1aggTFhE4
Message-ID: <CAKYAXd_zertLvL-Hvg+ADaqQC4yx_Fp9bkB6jANszLHgUMSPcg@mail.gmail.com>
Subject: Re: [PATCH v8 1/3] ksmbd: use file credentials for writes and copy operations
To: Yonghun Shin <choam2426@78researchlab.com>
Cc: linux-cifs@vger.kernel.org, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Tom Talpey <tom@talpey.com>, atteh.mailbox@gmail.com, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, ChenXiaoSong <chenxiaosong@kylinos.cn>, 
	Ian Bridges <icb@fastmail.org>, Michail Andreas Michalopoulos <mike.michalo@gmail.com>, wangzhaolong633@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 11:03=E2=80=AFAM Yonghun Shin
<choam2426@78researchlab.com> wrote:
>
> On Fri, Dec 18, 2026 at 05:55:40PM +0900, Namjae Jeon wrote:
> > ksmbd workers can retain CAP_SYS_RESOURCE while allocating blocks for
> > a non-root user. The quota code checks this capability when deciding
> > whether to allow an allocation over the user's limit.
> >
> > Drop CAP_SYS_RESOURCE for non-root filesystem credentials. Use the
> > open file's credentials for writes and write-through syncs, and the
> > destination file's credentials for COPYCHUNK and duplicate extents,
> > including the copy fallback.
>
> Hi Namjae,
>
> Writing with the worker credentials in ksmbd_vfs_write() has two more
> effects that the changelog does not mention. I saw both on mainline
> (db76e4b3b62c) with ext4, ksmbd-tools 3.5.3 and plain writable shares:
>
> 1. A write over SMB does not clear the setuid bit. kernel_write() runs
>    with the capabilities of the worker, so CAP_FSETID is set when
>    setattr_should_drop_suidgid() checks it. An SMB write by another
>    user who may write a setuid file left the bit set, while the same
>    write done locally cleared it.
>
> 2. A non-root user can fill the blocks that ext4 reserves for root,
>    because the worker keeps CAP_SYS_RESOURCE. On a 96 MiB ext4 file
>    system made with -m 50, a local write by user bob stopped with ENOSPC
>    at 36,110,336 bytes, but bob's SMB writes went on until
>    86,441,984 bytes (STATUS_DISK_FULL). After that, root could not
>    write to the file system either.
>
> I tested a minimal change in the same direction as this patch:
> kernel_write() in ksmbd_vfs_write() under override_creds(filp->f_cred),
> and CAP_SYS_RESOURCE dropped in __ksmbd_override_fsids() for non-root
> users. With it, the SMB write cleared the setuid bit, bob's SMB writes
> stopped at 36,110,336 bytes, and root could still write. I have not
> run v8 itself, but its write path does the same, so I expect it to
> fix both. I did not test sessions whose fsuid is 0, for example
> through "force user =3D root", which keep their capabilities.
>
> Could the changelog mention the setuid bit and the reserved blocks as
> well? That would make it clearer why the patch matters beyond quota
> setups, also for stable.
Thanks, I'll update the changelog.
