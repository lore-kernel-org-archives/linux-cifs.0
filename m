Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798164084;
	b=RGve6hUz62iOOFNDFRt1ANJYEHSuGgwkZOSa8oNjgB879rMiecndzaFUvF+qiPgY86DD
	 Y1/FpnzH2eI27yqSUl7JCp0oYc9NJSxfoxiLF9oU4URa1tneCtgaOJO0MVPfoUXobUb5j
	 uPX19A4R4eFR23e4TbFNvSo1DG5ukQWNxT6Xkha10AfOY4rl/5+nBMefFyLxzJJ0sDFwC
	 nrTwncax9CUn+ZLR1MqfSFkUY9LWu/u/t4/hxlMi3f2d4ahz7QOoMV+MjOuOhYEsAdeEq
	 Tc1W76DsvcY/KAzt7V2cmdRH/TiWJrwFmLJZm8RBUKkc9/PAWh+rTkjSmur/ifZ23sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798164084;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=v7mn/fU+YZqgKG/O9cqYrjKPqoM/zfp4xtsXyjEDI7E=;
	b=a3XZRC8o2OAARDeNq2JFMGHD+bSkU42++Y8d+hhUBbjy922cFjZ4fCbXj6IqhNM9x7wM
	 8apMUcxy8SQxVUe3Lpw5BNHX2xU0mKIL0EtHcFW0CLoVRsmwbw/M9fmCJOdtqyfuVtegf
	 5YkKqORxWJdFv+Nd+r/Ct068+kqMtCUzGezuowJmf5IGqeKwkuwL4bQjwUfXWulS6n2TZ
	 ETaI60+tOTSNxqLnJiFsISXxMvkigfj8l/QwAridpZeVQdxam13+Lvs84JxHEKQ33y/GV
	 Tw3HUsBdk6vcoDCLn7CcrPr9xCHt6LJNE+JJyDVYPq0yPR4mi5c5ekAuuq4n34PhAyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JJ7xakYn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C729606A320
	for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 02:01:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JJ7xakYn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9E141F000DB
	for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 02:01:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798164083;
	bh=v7mn/fU+YZqgKG/O9cqYrjKPqoM/zfp4xtsXyjEDI7E=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=JJ7xakYncELCpacu6rTRems+vgupbeXM36THjDgCaFtu2yXCFiU5xGdhElEz4BnKR
	 cFddXAdszdTkCOD8PznDCht147NYBEyrv0m9KycBJtpkfblxUFtAu6JwkvmfeNs0zh
	 YnjzcuFADG4DBDkT1vkUiFz0tqtADXvZ5DVnFQrtf1ltxqGD1DuBQJZJoly3oc35oM
	 SEGSo0l0hpdFFPf6yyuAKPJKXkPZg2ZTZHG4ZgPqeXYomK4i5rQ4ElfR+1n2pD7Bni
	 mgLGvMbznVJxyHqDpSgXaqRy1BRC0uMIrHSF6cCmGgA7joG+H56g/hQONxKw9/WL4c
	 M2lz2rj1FU0lg==
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6d0207e15b8so4334396a12.0
        for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 18:01:23 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG63GF6addytMXMiqoSU4vKUHbRgi5DM7vU2azr3OeQqs4zm8wpLbeIFRuQ5CGZ/yvhlkKRkiJYM6HR@vger.kernel.org
X-Gm-Message-State: AB4q+uF8Mu6XCMeVNPRxVjlhXXIRPffPI3oDDdqRcKl9I+K7Fepg0NTq
	x5UVyLxT0X0jYslsGFsSdi0oT9wHTVsxBA+RvmHGshG9AQq/5jIQYJs4TQ0KHJElJs2HkdIBoP5
	PfMS7wIcgpaU8BZDBQiSMb5CSKCr+INE=
X-Received: by 2002:a05:6402:1d4e:b0:6bd:2fdd:4d2d with SMTP id
 4fb4d7f45d1cf-6d300d10ffdmr5786233a12.45.1798164082517; Thu, 24 Dec 2026
 18:01:22 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221051409.1009-1-sid753855@gmail.com> <20261224044045.511-1-sid753855@gmail.com>
 <20261224044045.511-2-sid753855@gmail.com>
In-Reply-To: <20261224044045.511-2-sid753855@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 25 Dec 2026 11:01:08 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8H6dmSTY=3rfGF+dye9ZdN8r5oABLv8KQr_G7sqLETwg@mail.gmail.com>
X-Gm-Features: Aa3M54pqiqvYdx3GpiWIl40azRRVLSS7d4D9YguzdrtzDMmnjmX7VALOKa0Sr3k
Message-ID: <CAKYAXd8H6dmSTY=3rfGF+dye9ZdN8r5oABLv8KQr_G7sqLETwg@mail.gmail.com>
Subject: Re: [PATCH v20 1/1] ksmbd: strip NFS mode ACEs from non-POSIX SDs to
 block SUID injection
To: Hyeonwoo So <sid753855@gmail.com>
Cc: senozhatsky@chromium.org, tom@talpey.com, chenxiaosong@chenxiaosong.com, 
	linux-cifs@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 1:41=E2=80=AFPM Hyeonwoo So <sid753855@gmail.com> w=
rote:
>
> smb2_create_sd_buffer() unconditionally passes posix_open=3Dtrue to
> set_info_sec(), which allows any authenticated SMB2 client to inject
> SUID/SGID/sticky bits and persist NFS mode ACEs via the SD_BUFFER
> create context, even when the POSIX extensions are not negotiated.
>
> Thread the actual posix_ctxt from smb2_open() through
> smb2_create_sd_buffer() -> set_info_sec() -> parse_sec_desc() ->
> parse_dacl() so that non-POSIX CREATE requests strip
> ACCESS_ALLOWED NFS mode ACEs instead of applying them or storing
> them in security.NTACL.
>
> When stripping removes every ACE and DACL_PROTECTED is not set,
> set_info_sec() applies only the client-supplied owner/group (if
> any) and returns -ENOENT so smb2_open() runs DACL inheritance.
> Mode changes and ACL removal are skipped to preserve inherited
> POSIX ACLs and S_ISGID.  When DACL_PROTECTED is set, the empty
> protected DACL is stored and inheritance is blocked.
>
> For originally absent DACLs (DACL_PRESENT not set), the same
> early-return path applies; owner/group SIDs are not parsed in
> this case so notify_change() is skipped.
>
> Additionally, fix smb2_open() to pass the inode UID/GID through
> the mount idmap (i_uid_into_vfsuid/i_gid_into_vfsgid) to
> smb_inherit_dacl() instead of the session UID/GID, so inherited
> CREATOR_OWNER and CREATOR_GROUP ACEs are granted to the file
> owner/group rather than the session user, correctly on idmapped
> mounts.
>
> Cc: stable@vger.kernel.org
> Fixes: cb19d0ef4513 ("ksmbd: apply POSIX mode ACEs in security updates")
> Signed-off-by: Hyeonwoo So <sid753855@gmail.com>
Applied it to #ksmbd-for-next.
Thanks!
