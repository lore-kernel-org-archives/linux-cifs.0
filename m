Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798163238;
	b=pqeROz0/PPAoSzyCcx+8/u7LsvbNlubMXU72yI/GF3+UtiOgcyKMIuLIQgV4G4xIWj2O
	 F6mLkPXzwo/2REgCLmJipYlazlpiBS58PV7DNcjH4Wlfm7hM/fRgmDnFVD4kW8tDHB/Iu
	 uP4RmkyiQz5iwGxvJyHZrprq1iWHthtPVtGgoexQg43y6L028WFJsMggJZWL4/yWvZMzH
	 8+uFUzYXKrIgOUKMD0j+iDVuV4kocMcQkIMqWee9J6vny8L1mGUcQ/JxwKyoq0c0mt89k
	 j2FrY3WNTlyKbhiTL3/BbhjjUBzvuJIXE64J7sfqS07i6sKlY3LbE2pjqX4wiGQqAZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798163238;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2mkDwWMSB/4VRMgoIw4gQThv/2he9Zy77IlZ2/JYVOs=;
	b=cy30gISKYg+wbZc/jhpQtPnB6/YbtRiFbALMdB6RiPlxRYGUEk+Go14issvOjFjHNyyi
	 Cc1xpoQHzEEcaYWLfFkSaRhlD1tYvHjNd6JXaNAdB1iZ+3Oj+0Nes8umsHGViQ2J9sqZP
	 w2lrRXkcXBOreXfPKOnytgBHCkKVKZuT4S2Mb/40Aqd262pPaTiXCpmvenJRWqtJ+9Gjn
	 blU1N33hMV+FW0zBKc0cisw8r5ylZZQ+6wn05KALBPWYvJhN4fEI3dsbCt9Ksc392WaOW
	 eavDNAnyoJx9SYrjLteDAF/e/150ju5y4IBns6UvAbgqN34OZta7hEa+Z3aGbGlYjaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pq6f6VXW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01087606A324
	for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 01:47:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pq6f6VXW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F4361F00AED
	for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 01:47:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798163237;
	bh=2mkDwWMSB/4VRMgoIw4gQThv/2he9Zy77IlZ2/JYVOs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Pq6f6VXWTATRupZbTgAWcUIpr8Hx9F34BDN6NB9rBjrxQ8r5iOd9q3QwoFcnsp8Kv
	 SREEMPJ53cF3yv5FexMT8/MT5VU24bCfI7XmimdXWLs/UrHKIDJb7V32pqaanc3F3T
	 WijjNxXAG3uiVLAbRo5Cf40Zv1RZWVMZHAbRRSvbgiGZGoqyHCo3H7kJFZEaavB7qm
	 ptVxhIXukx6xNlSLrJWsJKZXQQTvsKUlzTwWXnVOYx0KLnZDARZCqvS4FICGdSeQE0
	 9h3SAHRzfaw4qqp5AmGjmpdkUb5/Trm3pPvsBFh0Br9gDYJaGNGnwVCZMfXO8aonYW
	 z0LqxYrR6eK/A==
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6d02bc3dc44so3826666a12.0
        for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 17:47:17 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE9oVdHabTW7obEeHOppz2/nV0HqwnFUFziKAvJTQCh2Kdw4IdCW3YxhFGIisO1zsQf5NUDxpfIxYaR@vger.kernel.org
X-Gm-Message-State: AB4q+uEsULhB8fmkWy/mrzNqyilUQjTTq0RC1lu8/SGo9MauMnY25XmH
	3XsE8iMESb+S528urgT7K3SYpjxjwVGDAaiFLT9UGT4y2XBTyHc0YLakco7GsQ6dDvXv+88/19K
	QHxED9ypwETSpi/jv86WfUpKMWmZwzRw=
X-Received: by 2002:a05:6402:2114:b0:6d0:2de5:21f0 with SMTP id
 4fb4d7f45d1cf-6d26403f251mr6941975a12.4.1798163236153; Thu, 24 Dec 2026
 17:47:16 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224011948.750-1-choam2426@78researchlab.com>
In-Reply-To: <20261224011948.750-1-choam2426@78researchlab.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 25 Dec 2026 10:47:03 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_MiZy2bikzRxsJdASSXS_ksjSED8=YdomD2kL71d7o2w@mail.gmail.com>
X-Gm-Features: Aa3M54r9UW2xsmKGl9sKA10-Vbgwq4puZA6ukvDUNaN6TiSEcYQkZgH1H0MqR2o
Message-ID: <CAKYAXd_MiZy2bikzRxsJdASSXS_ksjSED8=YdomD2kL71d7o2w@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] ksmbd: match SIDs exactly in the DACL access check
To: Yonghun Shin <choam2426@78researchlab.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org, 
	Ian Bridges <icb@fastmail.org>, Jan Koester <jan.koester@tuxist.de>, 
	Hasan Flayyih Abdullah <fleyah33x@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 10:19=E2=80=AFAM Yonghun Shin
<choam2426@78researchlab.com> wrote:
>
> smb_check_perm_dacl() still picks the ACEs that apply to the caller
> with compare_sids(), which compares only the sub-authorities that both
> SIDs have. Explicit requests are protected by a second, exact check,
> but a MAXIMUM_ALLOWED open is granted the mask of every ACE whose SID
> matches by prefix. An ACE for S-1-1-0-123 counts as Everyone, and an
> ACE for the domain SID or for <user SID>-1 counts as the user. When a
> DACL has such an ACE, a user whose FILE_READ_DATA open is denied can
> then open the file with MAXIMUM_ALLOWED and read it.
>
> Patch 1 uses smb_sid_equal() and smb_sid_is_owner_rights() in both
> walks of smb_check_perm_dacl(). Patch 2 adds a KUnit case for it.
>
> Changes in v2:
> - 1/2: with exact matching, the second check in the first walk only
>   kept the NFS mode ACE out of requests other than open_max. The first
>   check now does that, and the second check and its stale comment are
>   gone (Sashiko). Which ACEs are counted does not change.
> - 2/2: also checks that an ACE for the NFS mode SID still grants
>   FILE_READ_DATA to a maximal request, but not to an explicit one.
> - Tested the patches themselves on current mainline, with more cases.
>
> v1: https://lore.kernel.org/linux-cifs/20261223015804.18298-1-choam2426@7=
8researchlab.com/
> Review: https://lore.kernel.org/linux-cifs/sashiko-outbox-285250@kernel.o=
rg/
>
> The prefix matching has come up on the list before:
>
> - Jan Koester's RFC asked whether the callers of compare_sids() should
>   move to exact matching, and its patch 4/6 compares the caller's SID
>   exactly in both walks of smb_check_perm_dacl(). Namjae replied:
>   "Please don't change the existing callers. Some of them rely on
>   prefix matching on purpose. If exact comparison is needed, add an
>   exact-match helper and convert only the relevant callers."
>   https://lore.kernel.org/linux-cifs/cover.1793168155.git.jan.koester@tux=
ist.de/
>   https://lore.kernel.org/linux-cifs/0af1c57ce139532dcc7604fea622675a500e=
93d8.1793168155.git.jan.koester@tuxist.de/
>   https://lore.kernel.org/linux-cifs/CAKYAXd-LSxEBXu2P6S1PGid2rzzWELcCncP=
02guz6zMGkZc5VQ@mail.gmail.com/
>   This series changes only the comparisons in smb_check_perm_dacl()
>   that decide whether an ACE is for the caller, Everyone,
>   Authenticated Users or OWNER RIGHTS. These are the relevant ones: a
>   MAXIMUM_ALLOWED open gets the mask of every ACE they accept, so a
>   prefix match there grants the caller what the DACL gives another
>   SID. They now use the existing exact-match helpers smb_sid_equal()
>   and smb_sid_is_owner_rights(). The NFS mode SID, which carries the
>   mode in its sub-authorities, and the other callers of compare_sids()
>   keep prefix matching.
> - Ian Bridges' patch that matches SIDs exactly in parse_dacl() is in
>   mainline since the ksmbd 7.5-rc1 merge. It does not touch
>   smb_check_perm_dacl():
>   https://lore.kernel.org/linux-cifs/20261126000500.1375459-2-icb@fastmai=
l.org/
> - 20bed0d6ff62 ("ksmbd: evaluate the DACL in order for explicit access
>   requests", CVE-2026-143060) made explicit requests match exactly and
>   says that the "MAXIMUM_ALLOWED behavior is unchanged":
>   https://lore.kernel.org/linux-cifs/20261108182011.1888520-2-icb@fastmai=
l.org/
> - Ian has proposed to rewrite the access check with one ordered walk
>   that matches SIDs exactly:
>   https://lore.kernel.org/linux-cifs/20261126053456.1412092-1-icb@fastmai=
l.org/
>   That would cover this as well. I am sending this anyway because
>   the prefix match is in released kernels since 7.3 and in the stable
>   trees that took cc2f133e80eb (6.1.y to 6.18.y), where a small fix is
>   easier to take.
> - Hasan Flayyih Abdullah's series changes the same function. Its v10
>   1/2 and this series apply on top of each other in either order. Its
>   v10 2/2 replaces authusers with authenticated in conditions that
>   patch 1 changes or removes, so one of the two will need a rebase:
>   https://lore.kernel.org/linux-cifs/20261223150423.1323-1-fleyah33x@gmai=
l.com/
>   https://lore.kernel.org/linux-cifs/20261223150423.1323-2-fleyah33x@gmai=
l.com/
>
> Testing: the series is against ksmbd-for-next (14be9d75aaad). There,
> the new KUnit case fails without patch 1 (all four prefix SIDs are
> granted 0x70083) and the whole ksmbd-smbacl suite passes with it (6/6,
> UML). fs/smb/server builds without warnings with W=3D1. The end-to-end
> tests were run on current mainline (204d9a62039b), which has the same
> smbacl.c since the ksmbd 7.5-rc1 merge and takes both patches as they
> are. In a QEMU guest with a raw SMB2 client and "vfs objects =3D
> acl_xattr", another user's MAXIMUM_ALLOWED open succeeded and READ
> returned the data in 5/5 rounds before patch 1 for ACEs that allow
> FILE_GENERIC_READ to S-1-1-0-123, S-1-5-11-1, the domain SID or the
> user's SID with one more sub-authority, and was denied in 5/5 rounds
> with v1 and with v2. ACEs for Everyone, Authenticated Users, the
> user's own SID, OWNER RIGHTS, the NFS mode SID and the user's Unix
> group give the same results with and without the series. v1 and v2
> gave the same results in every case. A CIFS mount with read, write,
> rename and directory listing works as before.
>
> The stable trees 6.1.y to 6.18.y need a backport; their code differs
> further (they do not have 20bed0d6ff62, so explicit requests there
> also match by prefix). I can send backports if that helps.
>
> The reproducer was sent to Namjae separately with v1, not to the list.
>
> Yonghun Shin (2):
>   ksmbd: match SIDs exactly in the DACL access check
>   ksmbd: add a KUnit test for SIDs that match a DACL ACE by prefix
Applied them to #ksmbd-for-next.
Thanks!
