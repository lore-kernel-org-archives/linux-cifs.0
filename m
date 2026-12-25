Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798162852;
	b=vx3EzooCQShzgFEp8U/CFXux3eIJaljFgkg7S+6VlHbCp2jXokfOChYEOyrb4EtFsO5y
	 5dNMt/aB17ljq0rAV3ZRLgVAWNxxtv3569MAS8IBBLKT22vamUMM6rw9BFriocxBor+ME
	 aX0bnnacM61F07BUlZxr1EIJMqpIKFBKaKndu/HzNLpGhpcaMCsVqCAbBQoVoqx32tcA6
	 dC0OL6TKk+L1RkJbESWIccvGkxtfCWq7cOQmOqI/eL6mO6CjmqO88AS8C62dS7ecxAh8S
	 TQIuzCpTxpXBuZ8a5/y1TM7CYlXaa/xTjPcLwjvxxzuy9Y6QK/mJYLwS9cjf+mpzuOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798162852;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CSl8W2zMKyltY9qSnamsBsslSY/EaDHzALJLgwKTY/I=;
	b=LWy//JClZ1lIi+6FPSeP5Rh+HgsEeMGivjchR6nOhnLmT47b7/jAyNuSwxSQcJnhPXr1
	 WPOLLT3Qmej4p+kqzUDbJ7bSTo5bByw9eD2q5cAlKmkHTcmCne630ukUfPxjupabBDktZ
	 tpXM2GrrlFiVB3fosP7oKOGuSARPbqWN/mfOm6gR1/y+SsBJOr0Xnp7dk7DhWYlWDVW6w
	 k3aOoqVgMiRTeGBQ4MpTUnD0NkU/SU5BNKBchtRHe0eBs84OoMCFVcubOktgKINwMURhy
	 pR08UCXq21h+w0RblaNhInkkHTtDFYyE8h9TZkg8//ykl6UsqxtAOC8fpP6tNVzUyKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fXgJh2Ux;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1677606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 01:40:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fXgJh2Ux
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BC3D1F000D9;
	Fri, 25 Dec 2026 01:40:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798162852;
	bh=CSl8W2zMKyltY9qSnamsBsslSY/EaDHzALJLgwKTY/I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fXgJh2UxB+UtLxlWOvj5Mk556fJ5XGlSb7J63oEidHAIM39RdkTxJ2LNgLuOeBd5W
	 tutg4kSYt4YT67AWD+fx7mQVI4v05jcQ8xspUqZRwQPSH95W8KdSu3lREvcWap4ZSc
	 H6JSWNzJuJ1riGO0ECZ9iSjMVxY9bYe7eldJkWYtndtiv/jdQqPSXlY8k6yTYUyg1F
	 V1SK2iONIafcbmQtZ3daIMfhGJHHrztqAwMQHSHJHZyECzlsnWaYaPD5WxVOUyJMHc
	 nfGuZACjYaz53oBNR66aFtCHSNy8yk3gnW5NX5PFpclXkuU385vxbmIGKzLmIW1kqX
	 6wHcKp7OuXMug==
Message-ID: <sashiko-outbox-287824@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] smb: client: give FILE_DELETE_CHILD only to
 those who can write
Reply-To: sashiko-reviews@lists.linux.dev
To: "Showta Ishizaki" <zakinko@snowrabbit.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261225-cifs-chmod-v3-2-zakinko@snowrabbit.org>
References: <20261225-cifs-chmod-v3-0-zakinko@snowrabbit.org>
 <20261225-cifs-chmod-v3-2-zakinko@snowrabbit.org>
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
Date: Fri, 25 Dec 2026 01:40:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] smb: populate_new_aces() unconditionally grants
  FILE_DELETE_CHILD to owner
--

commit c0ec555e4ee1c33e37c09e6f1d28c4a9d0a89ba6
Author: Showta Ishizaki <zakinko@snowrabbit.org>

smb: client: give FILE_DELETE_CHILD only to those who can write

This patch stops granting FILE_DELETE_CHILD in group and everyone ACEs
when those classes lack write permission, and updates parse_dacl() and
id_mode_to_cifs_acl() so a sticky bit is not inferred when neither group
nor others can write.

> diff --git a/fs/smb/client/cifsacl.c b/fs/smb/client/cifsacl.c
> index d554c29d04021..48050bc882d92 100644
> --- a/fs/smb/client/cifsacl.c
> +++ b/fs/smb/client/cifsacl.c

[ ... ]

> @@ -1193,9 +1206,9 @@ static void populate_new_aces(char *nacl_base,
>  	group_access =3D class_access_flags(group_mode, 0070, !sticky_set);
>  	other_access =3D class_access_flags(other_mode, 0007, !sticky_set);
>  	deny_user_access =3D denied_access_flags(deny_user_mode, 0700,
> -					       user_access);
> +					       false, user_access);
>  	deny_group_access =3D denied_access_flags(deny_group_mode, 0070,
> -						group_access);
> +						!sticky_set, group_access);
> =20
>  	if (deny_user_mode) {
>  		pnntace =3D (struct smb_ace *) (nacl_base + nsize);

[Severity: Medium]
Should populate_new_aces() also restrict FILE_DELETE_CHILD for the owner
when user_mode lacks write permission?

Just above this hunk, populate_new_aces() unconditionally sets
user_access |=3D FILE_DELETE_CHILD, and here deny_user_access passes false
for deny_delete_child.  On a directory chmodded to 0555 or 0577, the
owner ACE still grants FILE_DELETE_CHILD and the owner deny ACE omits it.

When enforcement relies on the server DACL (such as multiuser or noperm
mounts, where cifs_permission() skips local write checks), the owner can
still delete child entries even though the mode forbids owner write.

Leaving FILE_DELETE_CHILD unconditionally on the owner ACE while
removing it from non-writable group and everyone ACEs also causes modes
such as 0555 and 0000 to newly appear sticky to older Linux clients.

Only sticky modes where the owner cannot write while group or others can
(such as 1577) need FILE_DELETE_CHILD on user_access for parse_dacl() to
preserve the sticky bit; non-sticky modes and modes without 0022 do not.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-cifs-chmod=
-v3-0-zakinko@snowrabbit.org?part=3D2
