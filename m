Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831141;
	b=hcjwLL/xoD+/llNHQvEffFw0eJxoqwTInBmfZ6PFD1zMpdmj2VwRy7ZJ5r3KtpzOAztq
	 HOb8T8pKqRkLoagVVxI/bUJPjVeo4WzM99ijAgCR/hnT/XWy0FY8NichND3SgmQwJpxIL
	 jD99zofhjaUxUlV9kLyjRcVwLC4OmAryLqzfJ0ray4mwMzhdRkIRFAup/eRSeJ+5oVe7j
	 +LuwrV5JDjI8Wip+12hWRu5MLLBecaTqRZO7qNvZqb1pXT9SMO+eiKLeazHg98P+lPunD
	 7QkgzaOUnaFYpyXy5b3Js/wqZrcVElWvqujjppV/E4znrUmD2zwQwyZnHfZ2MB3S2/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831141;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dq/t+GDAYZ0yGjVeAeebD2FGI+TfX8ZYBDJczfJeonY=;
	b=u55h09h2XLKrkeriCnDG2b96oRuAVyHMKeyqlinq0JEDnkQ3B2OUEJGU/zlWtVr1A7D/
	 ow4EapVd+VF0e2qDwU/eniEPSqGWlTkokCzoXpdJ3i9M1oYlT3GFN5AZwE1bdBa1q3NLs
	 n2uxFJU4Cgm//kK+umAB6T8Fke94sCj8c+C1t3DVaZ58xVzac50ua0kkqFrJwuSFLYc1V
	 v+a1ZlQMV8eVDnLnpyjFqHCmxqfwLYqCqQ39+FLz0jrG83lM2gyg1xHuwhA+HgJMK+DCf
	 kyb/1LM/dbnRNEYXhQAQYDGiuClh9a1sNcZo5wfKHMU8UNF+Ge8wPbU6oirobLkFsZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZRE1cmkG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B6F7606A333
	for <linux-cifs@vger.kernel.org>; Mon, 21 Dec 2026 05:32:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZRE1cmkG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01AB61F000D9;
	Mon, 21 Dec 2026 05:32:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797831141;
	bh=dq/t+GDAYZ0yGjVeAeebD2FGI+TfX8ZYBDJczfJeonY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZRE1cmkGngc/emYq1m8aM5HPs/XVHpbDOVdrRGzfJekPEKBldazmRHQ2NOaCS+FGq
	 dbbzEO0dmwj0bYvzxR8p3yNOaUa61L0qk2iDDHOdQWe3FffKAItmzlFvKEE2WGl9Xg
	 gYVNKMpNwpqXfndcrL+ywDIOrele5Lfp5bGCaLp7rbiO4bRbUXjSMRVxISqXQNOgYy
	 7826CTR9dH8QVnjPkgyGWLSleOUO3yc0AYh09LkLC2g2oiTn+bhK6SA21WvGDK0aOE
	 ztwvvA9bdQ3GhPxvbXqdpSh9NhmtcjApM8FRzsWtkN2e6M6cl+pwBCu3rkROZCzXbm
	 KRUHPTU4ZyXhQ==
Message-ID: <sashiko-outbox-280964@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] smb: smbdirect: add smp_mb__after_atomic() before
 checking recv credits wakeup
Reply-To: sashiko-reviews@lists.linux.dev
To: wangyang <wangyang25@otcaix.iscas.ac.cn>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <179782992660.3852368.8174383745939519888@otcaix.iscas.ac.cn>
References: <179782992660.3852368.8174383745939519888@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 05:32:19 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] smb: smbdirect: commit message misdescribes patched code and
  litmus model
- [Low] smb: smbdirect: missing Fixes trailer for commit 54abc694ebb8
--

commit 52cd434caee7f9c26048cccbf64af8b22ca6c99e
Author: wangyang <wangyang25@otcaix.iscas.ac.cn>

> smb: smbdirect: add smp_mb__after_atomic() before checking recv credits w=
akeup
>
> Insert `smp_mb__after_atomic()` after `atomic_add(posted, &sc->recv_io.cr=
edits.available)` in `smbdirect_connection_recv_io_refill()` (`fs/smb/smbdi=
rect/connection.c`).
>
> Affected Location:
> - Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
> - File: `fs/smb/smbdirect/connection.c:1754`
>
> ```c
>         atomic_add(posted, &sc->recv_io.credits.available);
>
>         /*
>          * If the last send credit is waiting for credits
>          * it can grant we need to wake it up
>          */
>         if (atomic_read(&sc->send_io.bcredits.count) =3D=3D 0 &&
>             atomic_read(&sc->send_io.credits.count) =3D=3D 0)
>                 wake_up(&sc->send_io.credits.wait_queue);
>
>         /*
>          * If we posted at least one smbdirect_recv_io buffer,
>          * we need to inform the peer about it and grant
> ```
>
> Analysis:
> Dekker missed-wakeup defect in `fs/smb/smbdirect/connection.c:1748-1756` =
(`smbdirect_connection_recv_io_refill`).
>
> Verification:
> `herd7 7.58` litmus verification: AArch64 release-only clear before `wait=
queue_active()` load yields `Sometimes 1 3` (`0:X2=3D0 /\ 1:X2=3D0`, missed=
 wakeup), fixed to `Never 0 3` with `DMB ISH`; RISC-V yields `Sometimes 1 3=
` without `fence rw,rw` and `Never 0 3` with `fence rw,rw`.

[Severity: Low]
Does the commit message accurately describe the patched code and tree?

Under Verification, the litmus model describes a release-only clear before
a waitqueue_active() load.  In reality, smbdirect_connection_recv_io_refill=
()
does an unordered atomic_add() on sc->recv_io.credits.available followed by
atomic_read() checks on send_io.{bcredits,credits}.count before wake_up().

In addition, the cited source locations in fs/smb/smbdirect/connection.c
fall inside smbdirect_connection_recv_io_done() rather than
smbdirect_connection_recv_io_refill(), and this tree is v7.4-rc7 rather
than linux-v7.3-rc7.

>
> Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>

[Severity: Low]
This fixes a missed-wakeup memory-ordering bug introduced when the
wakeup check in smbdirect_connection_recv_io_refill() was added without
a barrier.  Should this include:

  Fixes: 54abc694ebb8 ("smb: smbdirect: introduce smbdirect_connection_send=
_iter() and related functions")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179782992660.385236=
8.8174383745939519888@otcaix.iscas.ac.cn?part=3D1
