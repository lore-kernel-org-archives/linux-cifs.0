Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798085450;
	b=thV8igX1iKpM16/nJiwHQ5lN5rPFmXRHaI/5LHFt5UbcyX5wIGteXuHLZw1i6KQMjwM+
	 5NH0lFexndKzaziKu5oUXl4e5qRy0sry8Dr7NNhDPr1DPksifmt9xpG2DqjlTUTw9tDCv
	 LPClCOvfN5JmPwwKi6on6Dc1N/T41OQ4+3PIFW4W0aQ76yUPQYyHbsR037bLE843WJWN7
	 yC4+XkxmDj7bFeoWmKX/ANUoOizeNsg3vwsmZ58KPil1YQga9Y4EejR2RGOjUO2Y29X2S
	 WVYOR2Cc+ZzzgI73hS1WaEnCpo1b6RuX1TdwBlEoFRO3zGa898RmBZoTgOD99IrX1LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798085450;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=G7zhSNlsjrCGgPCSlPjjLClerf26j5MtYqOAvIMdr1Y=;
	b=T97ymUqsd+RD8zE7DDNv7svi7otG8ZhsfUG841gyGOFkSxE59+qTta+BAxCPGqTJSLGr
	 LlByn1dqJsb0VMmd5C3q+7utbwuQeP3rUP+nAEfDTgeFIOVhbYoG4UAerhfEWfPsnVKWJ
	 9NPkmRnai3SIKgn3ZMZ3QamDTaQvuTAwlNvmAdTnhSTXIrywV0kDtWbTis2Dc49Dv92oE
	 2gC9JPqkUtHT1dq+j5nJcYJjLFe9YvrfM5r5DgEFDqfPPU4D7VUCN5/hw3vWH5dyUiMSr
	 T4ggyHcSwi3puy/ag3WZR5iAiS86wFGDKQ0Bn5qN1wWMs5XfQ6NpA/bbFuYkw7d8iuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nEMpjTBV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EAA1606A333
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 04:10:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nEMpjTBV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4602B1F000D9;
	Thu, 24 Dec 2026 04:10:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798085450;
	bh=G7zhSNlsjrCGgPCSlPjjLClerf26j5MtYqOAvIMdr1Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nEMpjTBVVwbmNvcqUhCblkpr6ONsAAe8GxlqoK1P7Ww5ic0l+0fduAbSw0svXFmyY
	 PNeFVE8RqsfMlTdcSMBGKvQ705IECchC79toBZyJbwEdW9jaPybYuOf46Q0kwXl7b6
	 FPjJGt65pYo6Uy3N4rLQND0Pn3qx0UVT7lMqWq/AHnFcSjqO/5FYPdkhoRqO9ai8tL
	 1KVp8W1L0AyVANSTwT48h41/DSJtL4h4nZ1hy8D7v79RNf8XBdYnD60faIMLDi5XIf
	 5wl8MiYiBjytIrOPaOnEFUSJUOq1196M5LUuHHSRDx0CaIvF7Zogout2lXiEaJeQch
	 9FOqPRj/pLeIA==
Message-ID: <sashiko-outbox-286849@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 1/1] ksmbd: strip NFS mode ACEs from non-POSIX SDs
 to block SUID injection
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hyeonwoo So" <sid753855@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261224035632.501-2-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
 <20261224035632.501-1-sid753855@gmail.com>
 <20261224035632.501-2-sid753855@gmail.com>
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
Date: Thu, 24 Dec 2026 04:10:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ksmbd: smb2_open() passes unmapped UID/GID to
  smb_inherit_dacl()
--

commit ba26aec357e774515e1202436f03e0d19a60c66c
Author: Hyeonwoo So <sid753855@gmail.com>

ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection

This commit threads posix_ctxt through smb2_create_sd_buffer() so non-POSIX
creates strip ACCESS_ALLOWED NFS mode ACEs instead of applying or storing
them.  It also changes smb2_open() to pass the inode uid and gid to
smb_inherit_dacl() instead of the session uid and gid.

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index 54c955c401852..9567a35bb35ab 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c

[ ... ]

> @@ -5480,15 +5481,15 @@ int smb2_open(struct ksmbd_work *work)
>  		if (posix_acl_rc)
>  			ksmbd_debug(SMB, "inherit posix acl failed : %d\n", posix_acl_rc);
> =20
> -		rc =3D smb2_create_sd_buffer(work, req, &path);
> +		rc =3D smb2_create_sd_buffer(work, req, &path, posix_ctxt);
>  		if (rc && rc !=3D -ENOENT)
>  			goto err_out;
> =20
>  		if (rc =3D=3D -ENOENT) {
>  			if (test_share_config_flag(work->tcon->share_conf,
>  						   KSMBD_SHARE_FLAG_ACL_XATTR)) {
> -				rc =3D smb_inherit_dacl(conn, &path, sess->user->uid,
> -						      sess->user->gid);
> +				rc =3D smb_inherit_dacl(conn, &path, i_uid_read(d_inode(path.dentry)=
),
> +						      i_gid_read(d_inode(path.dentry)));
>  			}

[Severity: High]
Does passing i_uid_read() and i_gid_read() here bypass the mount idmap?

On an idmapped mount with KSMBD_SHARE_FLAG_ACL_XATTR enabled, i_uid_read()
and i_gid_read() return raw backing-filesystem IDs instead of translating
through idmap.  smb_inherit_dacl() encodes those unmapped IDs directly into
inherited creator_owner and creator_group SIDs in security.NTACL.

Because smb_check_perm_dacl() matches stored SIDs against init_user_ns
session IDs, newly created files deny those inherited ACEs to the actual
owner and grant them to any SMB user matching the raw backing ID.

Translating inode with i_uid_into_vfsuid(idmap, inode) and
i_gid_into_vfsgid(idmap, inode) into init_user_ns, as ksmbd_acls_fattr()
does, would avoid this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224035632.501-=
1-sid753855@gmail.com?part=3D1
