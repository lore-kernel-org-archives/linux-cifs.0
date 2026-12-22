Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946339;
	b=yQ5PKyIgKxtRV+19pPZkPaK8L/1GQhdWx6oV6+60wlIHdNhJvgph/OprlAuxpHKuvIsC
	 f/jAKDGC6Wrlzg8t7A/2xETkANqdVqxNEi37vprQToKgtER70confxY1tHEIkPHU5ufC/
	 XkoIvxSdXV4/pGxXf6fkQrszN6Iduq2F+9+tCfwUUf5NxhF4bDl3/bMaMHYIugLkWlZKU
	 G4yflrPNu0bH/Qlc0t5oXfeZoGOnXr1dEs1beUlyN6KuVNTb5jeKc64B1/IoKJzyl5wHs
	 U+xWaS6P3n8pZMU5ot9f/dgat5JI3NncTA5aqNbJuzrdoNIZM/xcqDAQDyQepkxjuxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946339;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=NKBn238VYKh2nsj7h/oPfF7r9dpjw0W3NO8wta8dEVg=;
	b=2qqFytuSdHIVUqlwhhavatcs/HGBThD0Ov6ImtpR/4ggf1haSxyBzAmU4AVRCeTZtSxC
	 ANgAPIXwYPpNjWiKJHGRnBfV3B9LAnxOdBTq8Dx7S4PwKus7QtRa5a84UDIc+7MoZ+dQA
	 18rWmBwxlemyTIQEXtY96tFCDsLRdek304akntEExNnKS7HqLEr4X/UF2nlinbBdzflzD
	 RtVj7R46rUq5xx74iczREp2wAoPzc60r8kuHIPDXy2xaaEF6ngXJrzPPRuWKypsPcQZYV
	 Iin1b9vKE3lOuwAah0pw4QA+QO/4Znw981wTC73470JV/qVXHn3ptbY51zgqFMFbNUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ef8nDKnz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 288B6606A31A
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 13:32:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ef8nDKnz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F367C1F000DD
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 13:32:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797946339;
	bh=NKBn238VYKh2nsj7h/oPfF7r9dpjw0W3NO8wta8dEVg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ef8nDKnz5IIThfulLXiwrrFVAHfqFHzdcP2Ok01n6w6U6XlxpMb4XdLS6OQKs8dV0
	 /NtDnLp6HTkqRBbrLjRABXUlKQ2QWCG8QBP8p8JrcccAgXK+34rO/5m1uOK9021tRA
	 /NVKdIaiOh0z5N4CFs8V88F9gC8A8aOoOcTZ+/zsCzLHILqbNYRf26E4r51ysW/OIe
	 Rvl/zTGC3pnmx9XjdegcHaZwR+qsblaRFST8vEGxcMJ4tVkgKC7Cg2UHExZbLSMwgM
	 2MEy3KzELk/jLC83FfbNPWze2TMORuiyKy779DGAM+txphu7KfgiFpdSAqctFpFXj2
	 lCrA0vFTNTH7Q==
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c599d98db65so108856466b.1
        for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 05:32:18 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEYMzefK8KOrzsoInAPfCKjqYIsJUCm34ylhrD4BU4dyvGNDImpDJ9zB+7H0QKthgdh4k1MmoYowrB/@vger.kernel.org
X-Gm-Message-State: AB4q+uHKxzpaZ/WziHZMTL2lPB5EqLBPKodecVLZQ4vo5B4qMJhPhMZs
	w1MNBZ9Yr2a/P7dXr6E7lNGQASgLYOX1bTkQbY1TL6UfhjeaokN0g2mZMSH+eOfigNouCMB+1w4
	4s9v3qHGEOKeGRgnvxZy7FpynpolXR40=
X-Received: by 2002:a17:906:99c3:b0:c55:cb9a:e7bd with SMTP id
 a640c23a62f3a-c59ea812d4bmr150997166b.21.1797946337586; Tue, 22 Dec 2026
 05:32:17 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221051409.1009-1-sid753855@gmail.com> <20261222043850.2458-1-sid753855@gmail.com>
 <20261222043850.2458-2-sid753855@gmail.com>
In-Reply-To: <20261222043850.2458-2-sid753855@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Tue, 22 Dec 2026 22:32:04 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8FOJaw_c6RfYSto444Uj1VXUQ=46TFzM5-iHQn3+iYqQ@mail.gmail.com>
X-Gm-Features: Aa3M54p37RiasP-xky6gRJGF_ng1eK_52FK8z1uX-C43Iyp6Zu90TVxvlTicwKw
Message-ID: <CAKYAXd8FOJaw_c6RfYSto444Uj1VXUQ=46TFzM5-iHQn3+iYqQ@mail.gmail.com>
Subject: Re: [PATCH v8 1/1] ksmbd: strip NFS mode ACEs from non-POSIX SDs to
 block SUID injection
To: Hyeonwoo So <sid753855@gmail.com>
Cc: senozhatsky@chromium.org, tom@talpey.com, chenxiaosong@chenxiaosong.com, 
	linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> @@ -385,7 +385,8 @@ static bool smb_sid_equal(const struct smb_sid *a, const struct smb_sid *b)
>  static int parse_dacl(const struct mnt_idmap *idmap,
>                       struct ksmbd_sd *sd,
>                       const struct smb_sid *pownersid,
> -                     const struct smb_sid *pgrpsid, struct smb_fattr *fattr)
> +                     const struct smb_sid *pgrpsid, struct smb_fattr *fattr,
> +                     bool posix_open)
>  {
>         int i, ret;
>         u16 num_aces = 0;
> @@ -431,10 +432,12 @@ static int parse_dacl(const struct mnt_idmap *idmap,
>                 if (ace->type == ACCESS_ALLOWED &&
>                     ace->sid->num_subauth == 3 &&
>                     !(compare_sids(ace->sid, &sid_unix_NFS_mode))) {
I'm fine with keeping this check for modefromsid compatibility.
However, sid_to_id() maps the owner and group SIDs. The client reads
the mode in parse_dacl(), which checks num_subauth >= 3 regardless of
ACE type.

> -                       fattr->cf_mode =
> -                               le32_to_cpu(ace->sid->sub_auth[2]);
> +                       if (posix_open) {
> +                               fattr->cf_mode =
> +                                       le32_to_cpu(ace->sid->sub_auth[2]);
> +                               nfs_mode_found = true;
> +                       }
>                         fattr->cf_posix_mode = true;
> -                       nfs_mode_found = true;
I agree that the order of the checks in set_info_sec() hasn't changed.
But on a non-POSIX SET_INFO, parse_dacl() used to skip building POSIX
ACLs once it saw a mode ACE. Now it can build them from the remaining
ACEs even if the client only requested OWNER_SECINFO. When
DACL_SECINFO is clear, set_info_sec() resets cf_posix_mode and
cf_mode, but leaves cf_acls and cf_dacls intact. It can still install
those ACLs.

>                 } else if (pownersid && smb_sid_equal(ace->sid, pownersid)) {
>                         acl_mode = access_flags_to_mode(fattr,
>                                                         cpu_to_le32(ace->mask),
> @@ -499,7 +502,31 @@ static int parse_dacl(const struct mnt_idmap *idmap,
>                                 ((acl_mode & 0700) >> 6) | 0004;
>                 }
>         }
> -       if (fattr->cf_posix_mode) {
> +       /*
> +        * On non-POSIX creates, strip NFS mode ACEs from sd so
> +        * ksmbd_sd_encode() does not persist them in security.NTACL.
> +        * Only ACCESS_ALLOWED ACEs with exactly 3 sub-authorities are
> +        * stripped; ACCESS_DENIED NFS mode ACEs used by modefromsid
> +        * clients are left intact.
> +        */
> +       if (!posix_open && fattr->cf_posix_mode) {
This also changes the SD that SET_INFO can write back to
security.NTACL. Could you pass a strip_nfs_mode flag down from
set_info_sec() and set it only for type_check && !posix_open? Using it
in both places would limit the change to non-POSIX CREATE.

> +               unsigned int j = 0;
> +
> +               for (i = 0; i < sd->num_aces; i++) {
> +                       if (sd->aces[i].type == ACCESS_ALLOWED &&
> +                           sd->aces[i].sid->num_subauth == 3 &&
> +                           !compare_sids(sd->aces[i].sid,
> +                                         &sid_unix_NFS_mode))
> +                               continue;
> +                       if (j != i)
> +                               sd->aces[j] = sd->aces[i];
> +                       j++;
> +               }
> +               sd->num_aces = j;
> +               if (!j)
> +                       sd->dacl = KSMBD_ACL_ABSENT;
The POSIX ACL removal predates this patch. What changes here is that
we also skip storing the SD on CREATE.
ksmbd_vfs_inherit_posix_acl() only checks whether the parent has
default ACL. set_info_sec() still calls ksmbd_vfs_remove_acl_xattrs()
and, on success, smb2_open() skips smb_inherit_dacl().
If the mode ACE was the only information in the SD, could we return
-ENOENT to smb2_open() before removing any ACLs so it takes the usual
inheritance path? Please keep this case distinct from an explicitly
empty DACL.
