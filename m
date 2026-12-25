Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798241082;
	b=wNuKBDGqjclWPoAwbpb2kjLjAPsvXOwGrT4fx9d16MARz3YM/njaY5Y4J2ZTA2/mjZ2K
	 MDD57LPFL69wZhvrMvmIase+4VlqMWNy6fAClQV2yt03A3RVpfCEaf88c8loclQ58gGA7
	 rdz3fLyeqqtcJRtPzHmdWI38IClWxFp4COwpSj19dMSV2ne7PqPj1a1BmxjhCWikgLnMl
	 1nza2ez65Qy4Wn9Q5uEXb3lfPJCc+qftQGC3B+GclZwLyCIUry4OXJiGyRFTVPgPr2UD3
	 wDxdeRe5/aQIbfAZ585ioDFLMBCssotuoT6y8Q08i9cWo33M3yGnmK9cVQNMtnwq4CQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=vTH41ueVbd6+H9hv4ivcIuwL/Pyo3bTI72UbTl25eOg=;
	b=eG+IKLcnpBgMx72FlmPKsBnmBAtHu8EMtJzQhWesYBVEEJ87ZPTAsWqlpU/in7RjWhkQ
	 BX8TIBiJpaLf8MYgfGQjxUKeTX4HEUx+GoZHElkE9hM8CiVH7/Q+PPjjPbTZ2aSIniLIz
	 OqINQbxnFEkMjL2Pw5jWqmEBCicAC/prY9Li9ubgdGQFhZ1grCxJVE7XZLPQzK1rnNsdg
	 TDjy5a52Nd6EchFv29gQP5ycpx2iXAIPXJzahckp+Lq35kTPZ9vWMDTMPOGYOoQmirELP
	 ZnrOwdGAma06PACp0wBXYy7vYlWu0awcSy2Es6B9r5v1+F4OveZVziHYYv3tRUpRTtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sKenJ0U9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0A59606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 23:24:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0A59606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sKenJ0U9
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6d2903075dbso3245207a12.3
        for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 15:24:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798241080; cv=none;
        d=google.com; s=arc-20260327;
        b=I68G9y9nmfptacjnbHKpzMU9NDD+tXqjzs3KSR4mtZl72MS6aRv+qMdgM7HXQzQOB4
         jx/bed9jwrbI8DWwiwfQAGoy7B+m4fxcOa0I+VLvRTvK2gQpfyL1IAhYNehUO5hZON8I
         2JCD9Y89W22RLS/2Oc/ct96DHMHuQwzZOWY8mKmZYInwnRLEUV7vkhxs326nVx4tBgSq
         DpJYkz3LrROXPrW4PckymGn0+8h+CiEkswE5XKoVx81dMBEFtHxwRJ1Uya5ztS7os/UL
         L60T0nO6FZTUwe9hHINXWInQoGjaO13SIO0uj8QHRwrRZ9JGwjPE9DcJciPMN4fbM+jx
         W8Hw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vTH41ueVbd6+H9hv4ivcIuwL/Pyo3bTI72UbTl25eOg=;
        fh=XrgLAaBvFPPNKAZ4bOG4WOANJCuT0ZHAzj3WlDVLakM=;
        b=A9NzsLp+WoR1/MDj2SSQGpA+nBiR9dqeygSFu+GllqODZnn0RlQW/x0yvxMFu72SWj
         aQZrPDwylQk7S8BWV7UOaNhC3xSE8imZy/eYURhnQcp1cuxGnvqeCSdlQ3TokDcGeC0y
         T2KO4H0qKaJhqduPeq3auP1/5YpVBXVqbB3yGOOaKxzfneIV6U1p9SE1CKxDOBNxtO76
         m6tkXFdA/aHJGTQANYjvnz4A5quDQO9v4OtKPORRkA4IUjRrMT0WhL18pMMqzHg9cQCY
         M2ViA/V8NvVGjJD6s0dBz247jpxLqUr43PRvwu0mQ384Lpki8jBpP0fPtwhIoCKfQx9l
         PLjg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798241080; x=1798845880; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vTH41ueVbd6+H9hv4ivcIuwL/Pyo3bTI72UbTl25eOg=;
        b=sKenJ0U9L2+O+/dviLO784CvYp2g1D1fkdLivAHk1OggM0K4yw3pYKWlDMk8xJWU+h
         x/aEbDfL0LTuK/eXdmu2ZpwteaBPJA7fqwYU5OIXvvLyK2vdZpPWLgiyOLnU0B0gFAFA
         VNTNi3HkWje6pomIrectAp4BtZgloezCOubJ4/X3dYuKC88mtSeP4LS5kPbWwLnCinxC
         Jn1U1PntP87lKr/hCvIBE/v8CeG5jw3m24z/DeZMmmEuq8kwtLRYlcT6cO+f5nsqTMAk
         iAIyr57AD8P6Mb9XCoUQdiRqGh/1TvOidQcf/RsbIW8k69ulNmkz469I+DsBKD5BxGKL
         2afQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798241080; x=1798845880;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vTH41ueVbd6+H9hv4ivcIuwL/Pyo3bTI72UbTl25eOg=;
        b=lNcHG9Jp5ebYuWFW59c+4qE36OQ1mCaBEbztFd5u/HyL6L1c7ztWm9GwUPENW4KFxh
         WPQ5PyV1kkBqJxDez2HMwy/2ep9LBpR2JH9O8V129WPn2lAj/r+qfNJPgWzqn53VAELL
         VOkpKGZLwwtbfDtf0wyTUv9MF1bY2/VkAdpnuRd1T7XGa2puQPN41NQqYCFD8MIBfspL
         6X2DL6m5veYNk95qrEWiWXRmq3xbm5IvNu2o2JaM4WiTXSf/GadhV6JD6l61UUy+DShK
         7vOCj3by9TOWV1AdO9kzTUGN4fiTPwQigBIsU30mpwT8cEnR9qvr49E1lKIPhiKMP7aZ
         8XQw==
X-Gm-Message-State: AB4q+uE8ILlThjfSHgDC4UtqJsQ942xSc7NDVSAAy5Ig6E8QiFSdnw3s
	sLz+Ix0+d6wrDeSvVFJwbqqGaXBOg4yciNU9LCnplhsfRiWSPOFk1F+aB62pj0oJ30gBtoeyXkm
	WOKJ7o3HkzA+KtO5E6pnzdwIhAiQKZoooFSv19vpzyw==
X-Gm-Gg: AZFdTZfnrkBLgVp7K/1biWhO92T3hQvfxgGeIRftHm57CPLnBulG0zVkzR709W+E3h3
	LnKSviqjcQS8lQA1desvrriADRzBg09CjLelqKlrMIdnJVyzUXmQ6aQ2r/MiE4eQxOC6WoKe57E
	KYydpxeVhqAj3B77g1HOy/mqrc8273oLufJhNulaRFmZXdvdi8TGz+TsdR5OJQkgOQgdGx4dPBP
	Pu80YmuM9r3QZeJTh+DagxE8d/gPrIKdxTsM15ZfeVn0QTZhdXdLR+H2SPYVYUgg1HnVtzHJTy3
	l2knCSveuUe6zk3waR1j8IjgYlf4cUqsHbuOrtZflwQu9WOoD3G/1hpvms4gAS2B5Z9F9cZl6e6
	u3kwZwwf69BuNiGuph057bHg3TyjTbp6I7vE3yUclDookpYMqTJCpReBhIWMdy2UbbGtmJ/BYux
	fj/jq6RGYsocTPADCZnjtmn/WXYV8KMZIV/I7iyXkNoqkYDHiOrDD1FF0P9sbxnrWT+66r
X-Received: by 2002:a05:6402:5003:b0:6b8:854:da16 with SMTP id
 4fb4d7f45d1cf-6d2ffabcff3mr6639658a12.18.1798241079743; Fri, 25 Dec 2026
 15:24:39 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261225222027.74138-1-mike.michalo@gmail.com> <sashiko-outbox-288497@kernel.org>
In-Reply-To: <sashiko-outbox-288497@kernel.org>
From: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
Date: Sat, 26 Dec 2026 01:24:28 +0200
X-Gm-Features: Aa3M54ppf65wUkVU72CcjWoKlFBEqN_gcXvrVdYnZlGILrWfvu8koDZPPewTSEc
Message-ID: <CAO+rqLgxNuVaxspuvexHpqmr-u-nn=HRtXCUD6TZKU9j3bb2hg@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] ksmbd: do not turn the ACL mask into group permissions
To: sashiko-reviews@lists.linux.dev
Cc: linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Namjae!

I checked the Sashiko comments on v4 against the old code, on tmpfs.

- An allow ACE followed by a deny ACE for the same user: this is real. On a
  0640 file, "allow bob: Delete, deny bob: Read" still gives bob read. The
  old code does the same. I will fix it in v5.

- The owner and group bits of i_mode, and the ACL mask, are not updated fro=
m
  the DACL: also real, but the old code does the same. On a 0606 file,
  "deny bob: Write" has no effect, because the mask stays empty. The patch
  does not grant anything new here. Changing this also changes what allow
  ACEs do, so I would prefer a separate patch.

- set_posix_acl() skips the hooks of vfs_remove_acl(): this is new in v4.
  From reading the code, SELinux and Smack make the same check in
  notify_change(), which now runs just before it. nfsd also calls
  set_posix_acl() directly. I can add a line about it to the commit message=
.

- A chmod at the same time as the SD is set can be overwritten. The window
  is small and the old code has it too.

There are also two regressions in v4. Please do not apply v4:

- Setting an SD fails with STATUS_FILE_LOCK_CONFLICT if the file has a POSI=
X
  ACL and an NFS client holds a delegation. The old code waited for it.
- On a directory, a DACL with an ACE for the group but none for the owner,
  sent without a group SID, gives a default ACL with "user::---". The owner
  then cannot open new files in it.

I have a v5 that fixes both, and the first point above. Shall I send it, or
do you have other comments first?

Best,
Michalis

On Sat, Dec 26, 2026 at 12:38=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] ksmbd: set_info_sec() mutates ACL mask and mode without
>   rollback on error
> - [Medium] ksmbd: set_info_sec() amplifies metadata transactions under
>   inode_lock()
> - [Medium] ksmbd: remove_posix_acl() bypasses LSM, EVM/IMA, and fsnotify
>   hooks
> --
>
> commit 71ab1180634aa7a301edfbddc55732e0a2920935
> Author: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
>
> ksmbd: do not turn the ACL mask into group permissions
>
> This commit changes set_info_sec() to read the owning group's effective
> permissions, update the mode before removing existing POSIX ACLs via
> set_posix_acl(), and perform the mode and ACL updates under one inode loc=
k.
>
> > diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
> > index 75ad9a6148fd7..27c03dfc00fa4 100644
> > --- a/fs/smb/server/smbacl.c
> > +++ b/fs/smb/server/smbacl.c
> > @@ -1490,6 +1490,103 @@ static unsigned int smb_parent_derived_rights(s=
truct ksmbd_conn *conn,
>
> [ ... ]
>
> > +static int remove_posix_acl(const struct mnt_idmap *idmap,
> > +                         struct dentry *dentry, int type)
> > +{
> > +     int rc =3D set_posix_acl(idmap, dentry, type, NULL);
> > +
> > +     return rc =3D=3D -ENODATA || rc =3D=3D -EOPNOTSUPP ? 0 : rc;
> > +}
>
> [Severity: Medium]
> Does calling set_posix_acl(..., NULL) directly here bypass the LSM, EVM/I=
MA,
> and fsnotify hooks that vfs_remove_acl() previously ran?
>
> On an inode with an EVM portable immutable signature, evm_inode_remove_ac=
l()
> rejects ACL removal with -EPERM, but the preceding notify_change() passes
> evm_inode_setattr() when uid, gid, and mode are unchanged.  An SMB client
> owning the file can thus strip its POSIX ACLs via SMB2_SET_INFO.
>
> Skipping security_inode_remove_acl() also misses ima_inode_remove_acl(),
> leaving IMA appraisal and measurement flags stale, and omits fsnotify_xat=
tr()
> after removal when no new access ACL is installed.
>
> [ ... ]
>
> > @@ -1585,37 +1688,29 @@ int set_info_sec(struct ksmbd_conn *conn, struc=
t ksmbd_tree_connect *tcon,
>
> [ ... ]
>
> >       inode_lock(inode);
> > -     rc =3D notify_change(idmap, path->dentry, &newattrs, NULL);
> > +     if (!fattr.cf_posix_mode) {
> > +             rc =3D get_group_mode(idmap, path, &fattr.cf_group_mode);
> > +             newattrs.ia_mode =3D (mode & ~0070) | fattr.cf_group_mode=
;
> > +     }
> > +     if (!rc)
> > +             rc =3D notify_change(idmap, path->dentry, &newattrs, NULL=
);
> > +     if (!rc)
> > +             rc =3D replace_posix_acls(idmap, path, &fattr, mode);
> >       inode_unlock(inode);
>
> [Severity: Medium]
> Can a failure in replace_posix_acls() leave the existing POSIX ACL mask
> permanently shrunk on disk?
>
> Because notify_change() runs with ATTR_MODE while the old access ACL is s=
till
> attached, posix_acl_chmod() persists its ACL_MASK shrunk to cf_group_mode=
.
> If remove_posix_acl() then fails (e.g. -ENOSPC or -EIO), set_info_sec() e=
xits
> without rollback, revoking named-entry access in the old ACL.
>
> Similarly, if set_posix_acl() installs the new access ACL in
> replace_posix_acls() and the trailing notify_change() fails, the new ACL
> stays active (with cleared owner bits if the DACL lacked an owner ACE) wh=
ile
> security.NTACL is not updated.
>
> [Severity: Medium]
> Won't this sequence add several redundant journaled transactions while ho=
lding
> exclusive inode_lock(inode)?
>
> Calling notify_change() with ATTR_MODE before remove_posix_acl() triggers
> posix_acl_chmod() to rewrite the old ACL right before deleting it.  When =
a new
> ACL is installed, the trailing notify_change() in replace_posix_acls() ca=
uses
> a second setattr and posix_acl_chmod() write.
>
> In addition, remove_posix_acl() calls set_posix_acl(..., NULL) unconditio=
nally
> even when no ACL exists, which still starts a journal transaction on ext4=
,
> btrfs, and XFS.  On directories, holding exclusive inode->i_rwsem across =
all
> of these writes serializes concurrent lookups, readdir, and file creation=
s.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225222027.74=
138-1-mike.michalo@gmail.com?part=3D1
