Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622921;
	b=nl1F6VR1OGOLNFEAxS1QKD8DlgtnoRZN42eicVRPnV+68qWLzrN1dq/PwB8sV8NxrIss
	 Kh5UAdiP8TQtsfymTeaKkanGGikkS8uERlRbCKx+4qRf/Ou5MNxNDVlbBZg6pgDi7L/nE
	 5s3pmGUroAFHxjp7H8N5JVNs6usWGkG4iBocQmeLDlxiecq1fAYltGRWCA9Gl1iTnj/JB
	 GzcZaJzhXH1AJ3b3JfGDBVcZwQf+gEDMgIvE7E6uKL/7Xqt5wxTp/scIbRuKqwPJyWA7w
	 grY84Wqk6Ozp9lpDcUOBYd2KkkWxN+f3TAmyfsowe5CWdjebH5DxAIUNEj6iUmUAtog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622921;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3GEWRnqxLb6fFWMgHW9paoPiz4kjqO4M5rS61HXmZwI=;
	b=2s/QOVlcS6qZYV+RtgPK5gInXXH7tfOAP1BDOaBPSkq18mlbf1VJfciz2Ju4hh3utnht
	 uFkxcV5FJTJd/AwiR2iTvcwVIW5o5pDr32tpof19vRyfEqvSxOAVldgUqiYCpVnyDk9FY
	 +73J92ayKpTSfHf/5NoczTYR61gFA1VfPk+3kZw6jrrv6aZE3K7EcvcEgMy8z3kOQYTeZ
	 bBTQ84R+w4+qndyyIjJw8rQzohZ8wdJtluhFRQDj50kpU8Ezuoipu4RgOtUqIgq71WHE2
	 FKdoR4QX35MR7rpWpLZuFcsEst34khMD+36D4vxhTiz1U+5FMVzjz4SYF3WgVpWhvpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZkiNSNP/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D2B8606A31F
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 09:28:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZkiNSNP/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 464D81F000D9;
	Wed, 30 Dec 2026 09:28:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798622921;
	bh=3GEWRnqxLb6fFWMgHW9paoPiz4kjqO4M5rS61HXmZwI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZkiNSNP/Qm6eWURsR4lkeFHntcb5ADks3a6Ah3xS0TWKt/rpItnWxAd8CgkuR8ucT
	 3H2gf6zJH3dDlPwYCmgL3bBGnmkz10Ai8OgDW/ZYRBRlbv+1MmtBk+X964stlTHTI+
	 1hcOEvaYOF65Vjv5DdK1HBBeeJnIS0+QxM7g8qmHUpw/x48gYmjbyhlzdN8c0Pa69t
	 9N1B2L0bfYUbauOO/sBEiVwDsmeBj11jd+1xeiftovk3DjHBGz53Jm9KlhFvkGOK7S
	 CgUddH/WTDEzdOqzAZC/D2ebilseAglM2t/qBZsWxqKEIVfwou1BhZVWCEWUuhBwTH
	 HebVF12h1vv2g==
Message-ID: <sashiko-outbox-292602@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 4/4] ksmbd: use the full session key for AES-256
 encryption keys
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hang Nan" <nanx95726@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261230091438.302297-5-nanx95726@gmail.com>
References: <20261230091438.302297-1-nanx95726@gmail.com>
 <20261230091438.302297-5-nanx95726@gmail.com>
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
Date: Wed, 30 Dec 2026 09:28:39 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ksmbd: uninitialized sign_session read on SMB3 channel binding
- [Low] ksmbd: redundant sess_key_lock mutex nested inside auth_lock
- [Low] ksmbd: triple stack key buffers in ntlm_authenticate() /
  krb5_authenticate()
--

commit 6948223cd376d8ad611dc0b3ee48ad25b786d7db
Author: Hang Nan <nanx95726@gmail.com>

ksmbd: use the full session key for AES-256 encryption keys

This commit records the session key length from Kerberos authentication
and uses the full key in the SMB 3.1.1 AES-256 encryption KDF.  It also
stages new session keys in local buffers, installs them under a new
sess_key_lock mutex, and uses smp_load_acquire() on sess->sign readers.

> diff --git a/fs/smb/server/mgmt/user_session.h b/fs/smb/server/mgmt/user_=
session.h
> index c098ca467b88b..e9236827e2b4b 100644
> --- a/fs/smb/server/mgmt/user_session.h
> +++ b/fs/smb/server/mgmt/user_session.h
> @@ -72,10 +72,13 @@ struct ksmbd_session {
>  	__u8				*Preauth_HashValue;
> =20
>  	char				sess_key[CIFS_KEY_SIZE];
> +	unsigned int			sess_key_len;
>  	u64				kerberos_expiry;
> =20
>  	struct hlist_node		hlist;
>  	struct list_head		dispose_entry;
> +	/* Serializes session key material and its KDF. */
> +	struct mutex			sess_key_lock;
>  	struct rw_semaphore		chann_lock;

[Severity: Low]
Is sess_key_lock needed when smb2_sess_setup() already holds
sess->auth_lock?

The only two sites that lock sess_key_lock are ntlm_authenticate() and
krb5_authenticate(), which are called exclusively from smb2_sess_setup()
under sess->auth_lock.  No reader of sess->sess_key or the derived keys
acquires sess_key_lock; readers rely on acquire/release ordering instead.

Dropping sess_key_lock and documenting that sess->auth_lock serializes key
installation would remove an unused mutex from every struct ksmbd_session.

[ ... ]

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index e16525fd24b3c..891a2629191fc 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c

[ ... ]

> @@ -2545,8 +2548,10 @@ static int ntlm_authenticate(struct ksmbd_work *wo=
rk,
>  	struct ksmbd_user *user;
>  	char channel_key[CIFS_KEY_SIZE] =3D {};
>  	char reauth_key[CIFS_KEY_SIZE] =3D {};
> +	char new_key[CIFS_KEY_SIZE] =3D {};
>  	char *auth_key;

[Severity: Low]
Now that initial setup also stages its key on the stack, can channel_key,
reauth_key, and new_key be collapsed into a single auth_key[CIFS_KEY_SIZE]
array?

In both ntlm_authenticate() and krb5_authenticate(), the three buffers are
mutually exclusive and are never referenced directly outside the pointer
selection and the three memzero_explicit() calls at out:.  Using one
buffer would save 80 bytes of stack per call and simplify cleanup.

>  	bool binding =3D conn->binding;
> +	bool key_lock_held =3D false;
>  	bool reauth;
>  	bool sign_session;
>  	bool guest;

[Severity: High]
Can sign_session be read uninitialized on SMB3 channel binding?

In both ntlm_authenticate() and krb5_authenticate(), when sess->state is
SMB2_SESSION_VALID and conn->binding is set, the code jumps to
binding_session:, skipping the assignment to sign_session, and then checks
if (sign_session) to call smp_store_release(&sess->sign, true).

If the uninitialized stack byte is non-zero, this spuriously enables
sess->sign on an established session, causing __process_request() to
reject later unsigned requests with STATUS_ACCESS_DENIED.  Initializing
sign_session to false avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230091438.3022=
97-1-nanx95726@gmail.com?part=3D4
