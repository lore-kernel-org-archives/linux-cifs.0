Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907721;
	b=CTiTOOlKcVi/QL1gcZNKfFrlDz/pBo35RHqf7eXisMl92OMMtoFKg/R2PT6A8IL9VsZj
	 yanGeW8PYbefj/zO2cBaC67gppZOTY51gU/fmQ6rMyurwEy06mUy24MX+1oPnJ0fSREZ4
	 jA341roYRMi2C26311QUcWSTs6CS52+ulUeqToZqU1ncQu/Kr9dWZpn1HmZEdw5WG/+V2
	 nsa4Psev9ZJ700Lciwo8TO/Uyqgoft2PpnXhIaGvL6f97xNA6N0+f3YaMmafoDJqQun9R
	 wMe4TA2dFsrivqX/BnjIQTAXKZXkDG26IS17ve7XHqBnFiC37hofq1zcOIsaOHRlXUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907721;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=n5z+YtMxzZiB9467bc7NgTpbGo4DT8fAH5Mz9X7Igh4=;
	b=ZKhCyNiC4OutjX0Ve91cDGHQaAWLne8LZXfK5B+j8NLRp2O6id5i51+hoIPscQ75Z8K2
	 7mKL3+3QptLWHUDwY5VO4BosBhg/salSCB3P19vfqETpNosnqx1Ip2QCKe2cjQ2IrrC/Q
	 YsXsJnWvF4vZv65cHTxXCvjpQjiZddMHvQ2NF8nxTwJ9HKmXJ4rAlk2aQLvU/Par8rxeY
	 8jx4CpIzdPBOnncbiS9AgrYLXADBfMqGjJ+yu/HZxgJW0MGfPean9wdiB4HukvKKkGxJV
	 T1PVGP2u+35mq7L3TJY8PmNKLJS+mtzl8L9zHCTTDzdkiOfxtwR5hfpBxEf8JPeokQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IU9zEygU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BE99606A31A
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 02:48:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IU9zEygU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83B8C1F000D9;
	Tue, 22 Dec 2026 02:48:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797907720;
	bh=n5z+YtMxzZiB9467bc7NgTpbGo4DT8fAH5Mz9X7Igh4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IU9zEygU2X0Ab/JdLIgoNCDXONCz7+NffPTG6JaMh3+y/ZMjwZS9svp3baLi4N/cN
	 hVKIqZ/c4U/MfpKqw9PqvgvHJepADerQX3+FCreS6jAFB6lBuqvHqT52MdRdtmyDCh
	 iF6dqCLzl8HnhQIjB+nIfYTv+jAcBcLAKim9jM5rnxSFFs5ciDVjNNJ58CN+ETBDfP
	 kJSzLWguDJ2583rhBYXiOh5QFzYJGGNbY1oCYt+Nne6ocUB1GYchDH3v35+uDc+R77
	 iyJc3qney3me+rwTHiTRgTZN5qhhY0OfKSt4zqmUU3iLv0H/SE95wa/i+OxiMLXhb2
	 kl7OH/nnxvefw==
Message-ID: <sashiko-outbox-283643@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/1] ksmbd: restrict POSIX mode ACEs to actual POSIX
 open contexts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hyeonwoo So" <sid753855@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261222023409.496-2-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
 <20261222023409.496-1-sid753855@gmail.com>
 <20261222023409.496-2-sid753855@gmail.com>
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
Date: Tue, 22 Dec 2026 02:48:40 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ksmbd: set_info_sec() persists unmasked NFS mode ACE in
  security.NTACL
- [Medium] ksmbd: non-POSIX CREATE SD_BUFFER still honors NFS mode ACE
  in parse_dacl()
--

commit f0957f389edd3e437a0ab11c8a0d51ed5d1a8496
Author: Hyeonwoo So <sid753855@gmail.com>

ksmbd: restrict POSIX mode ACEs to actual POSIX open contexts

This commit threads the negotiated posix_ctxt flag from smb2_open()
through smb2_create_sd_buffer() into set_info_sec() instead of
unconditionally passing posix_open=3Dtrue.  On non-POSIX creates,
set_info_sec() clears cf_posix_mode and masks cf_mode to 0777 rather
than returning -EOPNOTSUPP.

> diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
> index 25a7e3c5e664e..47ba692d31ea0 100644
> --- a/fs/smb/server/smbacl.c
> +++ b/fs/smb/server/smbacl.c
> @@ -1486,8 +1486,12 @@ int set_info_sec(struct ksmbd_conn *conn, struct k=
smbd_tree_connect *tcon,
>  		fattr.cf_mode =3D inode->i_mode;
>  	}
>  	if (fattr.cf_posix_mode && !posix_open) {
> -		rc =3D -EOPNOTSUPP;
> -		goto out;
> +		if (!type_check) {
> +			rc =3D -EOPNOTSUPP;
> +			goto out;
> +		}
> +		fattr.cf_posix_mode =3D false;
> +		fattr.cf_mode &=3D 0777;
>  	}

[Severity: Medium]
Does this fallback leave the unmasked sid_unix_NFS_mode ACE in sd when
writing security.NTACL?

Masking fattr.cf_mode &=3D 0777 strips SUID/SGID/sticky bits from
notify_change(), but ksmbd_sd_encode() still copies ace->sid verbatim
into security.NTACL when KSMBD_SHARE_FLAG_ACL_XATTR is enabled.

Subsequent security queries then return the unmasked special bits to
clients such as Linux cifs.ko mounted with modefromsid, and a later
POSIX-open SD update writing the stored ACE back can apply them to the
server inode.

[Severity: Medium]
Can parse_dacl() still honor the ACCESS_ALLOWED sid_unix_NFS_mode ACE
and drop the remaining Windows ACEs on a non-POSIX create?

Because parse_sec_desc() runs before this check without knowing
posix_open, parse_dacl() sets fattr.cf_mode from the NFS mode ACE, skips
all following Windows ACEs, and returns early without populating
fattr.cf_acls or fattr.cf_dacls.

Clearing fattr.cf_posix_mode afterward still applies the NFS mode ACE's
0777 bits, removes inherited POSIX ACLs via ksmbd_vfs_remove_acl_xattrs()
without installing replacements, and stores an ACCESS_ALLOWED NFS mode
ACE that a later non-POSIX SET_INFO rejects with -EOPNOTSUPP.

Validating SMB2_CREATE_SD_BUFFER before smb2_creat(), or passing
posix_open into parse_sec_desc() so parse_dacl() ignores NFS mode ACEs
on non-POSIX creates, would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222023409.496-=
1-sid753855@gmail.com?part=3D1
