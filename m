Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418934;
	b=W602nLLzuEUE8aC9MWUgS9L/ASJffxoW5ZnuYDuBLzUIM4VTyKSXDw/H482DUHk8U4sE
	 UqEG8A7ber+noRh3YCWpKHOPQ+Y/okdoRYFmXNWC46klnwiHKF+pxfSjKbgCh6EyXggyp
	 TUuhLBomw2khE+DHe7rosF2LwBQntlww4rQoLdlkuOaw8JUXDyxMqvAKIu2k12PotmZKx
	 GaZhxaTPMtZNuZYdHBy5XUkEMxsH/tQlMVChV7fEoHh9S6w263oPYNaG7tErlXix7KIXq
	 6Db57jtroSHQUR7P/Bd+MW+hzw6meRt3gYH5Gl6BWfUFdMw9+3bEHoqSNlg13dsMkHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418934;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=a/D2rok/85WXQ65Y8PygDQOEnk5HXUfQvheD30MBqb0=;
	b=DN7OzuTQkiSpJZWoUVRKDHSitY0tI5QJTGDXiu+UyF3fLdjDMQXsbJcHJPC5xVHRCJy+
	 OMvC2/Dsu8ixau8pTVOANiVt1kUoU3UECgOuvSNUk0CtE6otA5Hqv/XdXaw+NdahgiGo2
	 6Rx6VR1Y65lNwzeJqhQ0Qf14QEnFoP7UZo/atdFRJlR7YAsSlQjzfjxTzlDPv9osTwuly
	 wR7fzHiJg8QHwUrRZ4sw6gOmqlo0kqM17s29FtZA8OtQiFR/rfXh3cXNE0JJMZM51V1aY
	 eKXZLwQoYM1JJBUcgpJRbEVkcWuYdtuVB8mR4dl2xB2/CXnRkLDd8UW4GYyG5ECIaIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n7EZIF6b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEFA3606A324
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 11:02:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n7EZIF6b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54F441F00936;
	Wed, 16 Dec 2026 11:02:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797418934;
	bh=a/D2rok/85WXQ65Y8PygDQOEnk5HXUfQvheD30MBqb0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=n7EZIF6bv7aBwY/qQS5f4njAzkeHxdbNH8fQo9/pDHTM337KuzVGFXrBTvaBifhWZ
	 63masZbFyTvVbTvG8LnRqbiI8SXzM8tkDWd2pZUnPvVvLXgInzkXBREfwS4cRmzeZt
	 htTtr8whxDexrw7EsNQ6JYqaXe9iZtQCrIqljcFsPoBFgF4Ig6ElQdAkVpnnfVzXi1
	 Fub9UzTiq+LcHv05Mcz/3KbrvnGVsRZrw8P9jrtfWgEmKSmAYJA5f8APRbPXGrLPhL
	 4bPBKo57T8D7idUhiIxgB9Z+SJUqBJQSAJGxH+1R/GKuBv7ydqOpB9Dkcl3SoxDrXX
	 1yG97l6StD/HA==
Message-ID: <sashiko-outbox-272826@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 16/23] smb: client: let cifs_pick_channel() return
 the channel server with a reference
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Metzmacher" <metze@samba.org>, linux-cifs@vger.kernel.org
In-Reply-To: <c522f40c4c8bd63c540a58639797d86c8d2af34b.1797416283.git.metze@samba.org>
References: <cover.1797416283.git.metze@samba.org>
 <c522f40c4c8bd63c540a58639797d86c8d2af34b.1797416283.git.metze@samba.org>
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
Date: Wed, 16 Dec 2026 11:02:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] smb: client: unnecessary server refcount churn on
  open_cached_dir() cache hits
--

commit 8415a65d931a69929bce84b7a71ca0fe314d989d
Author: Stefan Metzmacher <metze@samba.org>

smb: client: let cifs_pick_channel() return the channel server with a refer=
ence

This commit makes cifs_pick_channel() take a reference on the returned
TCP_Server_Info under ses->chan_lock and updates callers to release it
via cifs_put_channel() or cifs_repick_channel().

> diff --git a/fs/smb/client/cached_dir.c b/fs/smb/client/cached_dir.c
> index 50217f47a0ed1..5e0e33d288156 100644
> --- a/fs/smb/client/cached_dir.c
> +++ b/fs/smb/client/cached_dir.c
> @@ -138,7 +138,7 @@ int open_cached_dir(unsigned int xid, struct cifs_tco=
n *tcon,
>  		    bool lookup_only, struct cached_fid **ret_cfid)
>  {
>  	struct cifs_ses *ses;
> -	struct TCP_Server_Info *server;
> +	struct TCP_Server_Info *server __free(cifs_put_channel) =3D NULL;
>  	struct cifs_open_parms oparms;
>  	struct smb2_create_rsp *o_rsp =3D NULL;
>  	struct smb2_query_info_rsp *qi_rsp =3D NULL;
> @@ -174,7 +174,7 @@ int open_cached_dir(unsigned int xid, struct cifs_tco=
n *tcon,
>  	/* reinitialize for possible replay */
>  	flags =3D 0;
>  	oplock =3D SMB2_OPLOCK_LEVEL_II;
> -	server =3D cifs_pick_channel(ses);
> +	cifs_repick_channel(&server, ses);
> =20
>  	if (!server->ops->new_lease_key)
>  		return smb_EIO(smb_eio_trace_no_lease_key);

[Severity: Low]
Does calling cifs_repick_channel() here add avoidable server->obj_refs
refcount churn on open_cached_dir() cache hits?

Every cache hit (for example from cifs_readdir()) and lookup_only miss
now runs kref_get(&server->obj_refs) under ses->chan_lock and
kref_put(&server->obj_refs) on return without doing any network I/O.

Because struct TCP_Server_Info places obj_refs next to credits,
in_flight, and req_lock, this dirties an active channel's hot I/O
cacheline against concurrent data I/O.

Since server is otherwise unused until after find_or_create_cached_dir(),
checking ses->server->ops->new_lease_key upfront and deferring
cifs_repick_channel(&server, ses) until after the cached fast paths
return would avoid the refcount traffic on cache hits.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797416283.gi=
t.metze@samba.org?part=3D16
