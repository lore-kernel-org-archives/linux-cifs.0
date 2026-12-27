Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798342216;
	b=HQaa8FZJFJBoF5Am9yAx3YGH0H0wtzuBnv9Rf3aYBGAw7nUIRr+KoL3sziN0O3fMzuoy
	 qjnc7qGx7uOAHc8xUa9tG5cmiKoIT1w/+6aLlSqEe90jCfWy1kuCsGKv62EYd2uq8Q4xk
	 T2GsVIw2Q+LgQnDlnogNXduCd3HUJSEUZGsoGSQnSoWa4TEjii3N3FslOtF+fRN3oEcwl
	 LmTdq9lWCsWTwOQrCHU6lNDvaaFK6ogGVh6rEgwEwVfCkFqHepgAkzx+9cdgxNrv0XQqU
	 zLge1fS/37yPuSyuVnlRF2CIIkpESUYOJk8sD5Qcs0VgIJiGACA/2zHh2kTjKF/6tng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798342216;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UQ4TQpwVzyYE0IPHg4MUkZz8hzUkrWCwiMCbom3QtXk=;
	b=NCU5xhPRQQW39KAlrv58wzP9wWa93IchGs/c4d4ZqLW2Axwcwnxzyl6+brFfBi3CFnlu
	 Q/emK6Onv/ArvABBmCdO7OOOX7sRdBSSCxsD50l7jNqJVHM4Sw32Tejqpu0grpjQ4pOIm
	 LOWSrKdJ+NEO49sPXvYx4D9opU+AR23cSyCVYqtOpaHqQyV1U6LeSkTysmgXfMVPtPj0g
	 Uj9/GZvFGDQ1MwGZZaBqiEkYNp3isPitsw+gCXYuEo/RisoRHY1jVIfOpgVpPVZ8D+VlV
	 wjUgb+5lQd0iCGeb/P6KPsu+TKi2PB9mdpWpO4Z0y87pSrEInuphDzAFw3AsXgq2hYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jmxtO2rx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39C1A606A31A
	for <linux-cifs@vger.kernel.org>; Sun, 27 Dec 2026 03:30:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jmxtO2rx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF3431F000DB
	for <linux-cifs@vger.kernel.org>; Sun, 27 Dec 2026 03:30:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798342215;
	bh=UQ4TQpwVzyYE0IPHg4MUkZz8hzUkrWCwiMCbom3QtXk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=jmxtO2rxSJbjwnXjvXjgLNgOLt9FTO9PrcPq85rRqegX/nLoje3gs002iqspFl8Zo
	 /o0POB3rLFHSRVJhdfk1RV299SL0vUYBCY12aFzivs7hMiNdOC0vp8s2o0I/AE5Jpk
	 TWIOnGXz6KvnZ6KmVm6VOGEEZWH93mHFntSr0I+Ud2Jn8cfbfwdvvX5rxA1BZKs/fj
	 rXXoiXiRYw7aSqNP+ZKfwtaxYWHOcZ5ZC3V7/0bqblx22Gb/DlFnTbXO79IK3XErOU
	 tK3XJlDBYiPR8ReHGmG5M7ERk5g5jvk4r0ywx1Nh7JqUnriXaBdI1u03cIO63bT0kP
	 5hrs7vUJot/4A==
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5235be7be9so514942966b.2
        for <linux-cifs@vger.kernel.org>; Sat, 26 Dec 2026 19:30:15 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH+nFpukrPg9C93p9oubBSjyYnUmx/KEMa2Tv+1oJ0Q8PKFu6ap+O2w85o57nnaZ/ngQropova3cs/1@vger.kernel.org
X-Gm-Message-State: AB4q+uGghcgkcGAGm6kZ/llRD+eDvyOLK8WItMaVVMuddUFOAoDxrFPc
	faHNJ9kcfXEPt80DGapmvIm8GExQdDSBbs99PEdZuHdZsvxZ9VGxBCBAs1pS7UBgwhYrGFq5rLw
	z7WCeu7Ufqk1w4WT5t0ztkkw/OyNrFtM=
X-Received: by 2002:a17:907:2d86:b0:c56:81ad:3103 with SMTP id
 a640c23a62f3a-c59ea82a1aemr927984766b.34.1798342214423; Sat, 26 Dec 2026
 19:30:14 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261225222027.74138-1-mike.michalo@gmail.com>
 <sashiko-outbox-288497@kernel.org> <CAO+rqLgxNuVaxspuvexHpqmr-u-nn=HRtXCUD6TZKU9j3bb2hg@mail.gmail.com>
In-Reply-To: <CAO+rqLgxNuVaxspuvexHpqmr-u-nn=HRtXCUD6TZKU9j3bb2hg@mail.gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sun, 27 Dec 2026 12:30:01 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-LjDQD9JJK2NyEXP3tynjuBSE6kf=K940nLf0R8huS4A@mail.gmail.com>
X-Gm-Features: Aa3M54ovBQ70qd5VOll8xLrYhNnXIchT9IZsKKRwVA3ucTQw-UuqD7zmiv6p70Q
Message-ID: <CAKYAXd-LjDQD9JJK2NyEXP3tynjuBSE6kf=K940nLf0R8huS4A@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] ksmbd: do not turn the ACL mask into group permissions
To: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
Cc: sashiko-reviews@lists.linux.dev, linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 26, 2026 at 8:24=E2=80=AFAM Michail Andreas Michalopoulos
<mike.michalo@gmail.com> wrote:
>
> Hi Namjae!
>
> I checked the Sashiko comments on v4 against the old code, on tmpfs.
>
> - An allow ACE followed by a deny ACE for the same user: this is real. On=
 a
>   0640 file, "allow bob: Delete, deny bob: Read" still gives bob read. Th=
e
>   old code does the same. I will fix it in v5.
>
> - The owner and group bits of i_mode, and the ACL mask, are not updated f=
rom
>   the DACL: also real, but the old code does the same. On a 0606 file,
>   "deny bob: Write" has no effect, because the mask stays empty. The patc=
h
>   does not grant anything new here. Changing this also changes what allow
>   ACEs do, so I would prefer a separate patch.
>
> - set_posix_acl() skips the hooks of vfs_remove_acl(): this is new in v4.
>   From reading the code, SELinux and Smack make the same check in
>   notify_change(), which now runs just before it. nfsd also calls
>   set_posix_acl() directly. I can add a line about it to the commit messa=
ge.
>
> - A chmod at the same time as the SD is set can be overwritten. The windo=
w
>   is small and the old code has it too.
>
> There are also two regressions in v4. Please do not apply v4:
>
> - Setting an SD fails with STATUS_FILE_LOCK_CONFLICT if the file has a PO=
SIX
>   ACL and an NFS client holds a delegation. The old code waited for it.
> - On a directory, a DACL with an ACE for the group but none for the owner=
,
>   sent without a group SID, gives a default ACL with "user::---". The own=
er
>   then cannot open new files in it.
>
> I have a v5 that fixes both, and the first point above. Shall I send it, =
or
> do you have other comments first?
Thanks for checking these. I found one more case in patch 1/2.

> + if (pa->e_tag =3D=3D ACL_GROUP_OBJ)
> + *mode &=3D pa->e_perm << 3;
What if an ACL_GROUP entry has the same gid as the file? If the file's
gid is 1000, an ACL with group::---, group:1000:rw-, and mask::rw-
still lets other members of group 1000 read and write. Here,
get_group_mode() returns 000. If no new POSIX ACL is added, those
members lose access when the old ACL is removed.
>
> Best,
> Michalis
