Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336954;
	b=IX+9DDLsQiS4qUQhDWsqhqbJ/SRdyba3ntObCN7vVu14qYok5rP80akd2+Mcr/vGTWAN
	 QF296dgmkcNlFQJrSnE4lJiiO02gG6rTYcOHLbHOVUI06amZ4lby6FQ4gk1Z8a4dzuE0s
	 q4C1V7WVxMaQRqvHRz6llwXk6fgKF0nq0TPvwppaX8RpY49Pg55sGdQpC4P93WMo6lGX5
	 G996P68XaB5JKwzzSsHdOf7d6jun/4TDEVA9czY/8GYqDoXCn7bUifG9w8J2wOXvw0zyo
	 ElSGooouJMMTkz28QxxwCMmKZVdma6GGYua19ST0+YzUIsKztRyat6mIJHzPlE7ratg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336954;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=QFVvdduwAJPTgqRaW9zngxnRVAfT2WB61MUg+PtKobg=;
	b=FRAB0PszGhMm/uVw3ifFPi8tl17TFlIdE3Y2jLprx3tAsDB4IksfhUtDX5wdMU4IdQPp
	 CXKKUmKX2bEhGjdCeSeyKnJVDTcTEuD44MVWPcIAzXmbcpwMwJFddkp/JCQaldVYWlNiK
	 G/TTzmASuPIQscqIiAZ/kTJy9hspKb86s2r0LXo1fhFTW3euUuIoj46eT9mcR5xy0tK6L
	 Sk/kA5HppdT4szpgNhSsPnSMrG7/hkRraNQbMlUZoaJiVWQoEBUlQQxk4ON4Snq/vig8E
	 D5yB81pPBHBZpiRHnXVAbRQk834yKeNyvVnXSDg8+R9PDjVBKmfW3cDK/sdAP+NqNAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CRypZJRi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B566606A326
	for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 12:15:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CRypZJRi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6A1E1F0156E
	for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 12:15:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797336953;
	bh=QFVvdduwAJPTgqRaW9zngxnRVAfT2WB61MUg+PtKobg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=CRypZJRiKIOjlAhVXaXj0G2gu6jdffaiYLQII2EgFg9MzGpTG2hYvcw4CE7KbwtBe
	 q2/YmKhbwcHT6Tcf8ijIJOfDJpn096eNbyWfKJ5qqfZPQEBjhG2e5+pc49npLSFXGm
	 44Pc+DClHzr0BYTqwrc58JsHj49l88XYR4nCI3uMBL3ilD5QEB/0RTRdKPxNmRTdsJ
	 rK1VPLkme/KgMPnMglWJjBNbyj9mbb8xpc1ijy4dmcACOzwJZu+l8fvXwCwMaAHE2T
	 S+dkC9ZHLV+4OoKuu9XXyDDa3jlLMz5WPgefiP6TqEyvhBBxrqr4ud5/Y/yKKMkU6E
	 U1sPCDNyJZ8Dg==
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c55e785b41fso108166566b.2
        for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 04:15:53 -0800 (PST)
X-Gm-Message-State: AB4q+uG/m7cWw657Mom9R0ckgSJbZuNGOy+oHP0A8lse92mGDmFtiWuq
	acoR4XTEAAkRSTw/t0jt+pugWQt01SEqcprnBd7dxvQMAImb6/UjWSPVfz8EvhYCtZClQBHVrZn
	VWqLYWzEKYdXyzskniikbNa+Y27ndFpo=
X-Received: by 2002:a17:906:7951:b0:c40:231:6eab with SMTP id
 a640c23a62f3a-c5665e6eb75mr42369466b.16.1797336952273; Tue, 15 Dec 2026
 04:15:52 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214113227.57080-1-linkinjeon@kernel.org> <BAA315FE-DB7B-4367-91AE-6DEAD8D794DB@gmail.com>
In-Reply-To: <BAA315FE-DB7B-4367-91AE-6DEAD8D794DB@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Tue, 15 Dec 2026 21:15:39 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_axA_WdnTRZj14QBpuzWZ=E4JP-JLnvpP3PxjDubNVag@mail.gmail.com>
X-Gm-Features: Aa3M54qF_KkcCRqim3xUJ11-SxuyJer5FL5NFM_2wbM6SW2uVPLuNI2g9kzzYHk
Message-ID: <CAKYAXd_axA_WdnTRZj14QBpuzWZ=E4JP-JLnvpP3PxjDubNVag@mail.gmail.com>
Subject: Re: [PATCH v4] ksmbd: support SMB2 quotas through mountd
To: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
Cc: linux-cifs@vger.kernel.org, senozhatsky@chromium.org, tom@talpey.com, 
	atteh.mailbox@gmail.com, chenxiaosong@chenxiaosong.com, 
	chenxiaosong@kylinos.cn, icb@fastmail.org, wangzhaolong633@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 10:44=E2=80=AFPM Michail Andreas Michalopoulos
<mike.michalo@gmail.com> wrote:
>
> Hi Namjae!
Hi Michail,

>
>
> I tested the credential part of v4 (the smb_common.c and
> ksmbd_vfs_write() hunks plus the COPYCHUNK and duplicate-extents
> overrides) on ksmbd-for-next 1779a66b47d8. The full patch doesn't apply
> there, so I applied those hunks on their own. Setup: ext4 with user
> quotas, 10 MiB block and 40 inode limits, as a non-root SMB user.
>
> SMB2 WRITE, allocation and file creation stop at the limits, and
> server-side copy and duplicate extents no longer go past them. Without
> the patch, all of these went over. An smbtorture subset gives the same
> results as without the patch, and there are no warnings in dmesg (KASAN
> and lockdep build).
>
> I didn't test the quota query/set path through mountd.
>
> A few comments:
>
> > -     if (!uid_eq(cred->fsuid, GLOBAL_ROOT_UID))
> > +     if (!uid_eq(cred->fsuid, GLOBAL_ROOT_UID)) {
> >               cred->cap_effective =3D cap_drop_fs_set(cred->cap_effecti=
ve);
> > +             cap_lower(cred->cap_effective, CAP_SYS_RESOURCE);
> > +     }
>
> 1. Could this hunk, the ksmbd_vfs_write() override and the COPYCHUNK
>    and duplicate-extents overrides go in as a separate patch before
>    the quota feature? They change behaviour for every non-root write,
>    whether or not mountd supports quotas, so on their own they're
>    easier to review and bisect. Just a thought.
Okay.
>
> > +     saved_cred =3D override_creds(filp->f_cred);
> >       err =3D kernel_write(filp, buf, count, pos);
> > +     revert_creds(saved_cred);
>
> 2. Minor: the vfs_fsync_range() for write-through further down still
>    runs with the worker's credentials. It shouldn't matter for quota, but
>    covering both calls would keep the write path consistent.
Okay.
>
> > +         req->CreateContextsOffset || req->CreateContextsLength) {
> > +             rc =3D -EOPNOTSUPP;
> > +             goto out;
> > +     }
>
> 3. Do Windows clients send create contexts (MxAc, QFid) when they open
>    $Extend\$Quota? If they do, they'd get STATUS_NOT_SUPPORTED here.
>    Ignoring contexts that don't apply to a quota handle might be safer
>    than failing the open.
Okay.
>
> > +             if (!ksmbd_ipc_quota_probe(work))
> > +                     attrs |=3D FILE_VOLUME_QUOTAS;
>
> 4. FS_ATTRIBUTE_INFORMATION now waits for the probe. With a slow
>    daemon, each query can take up to KSMBD_QUOTA_PROBE_TIMEOUT (2s),
>    and a timeout is cached for only one second, so the delay comes
>    back about every second. cifs.ko sends this query at mount time.
>    Could this report the cached result and refresh it in the
>    background, or cache timeouts for longer?
Okay, I will update it on the next version.
Thanks!
>
>
> Thanks,
>
> Michalis
