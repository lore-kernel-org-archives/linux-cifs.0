Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397489;
	b=rOOiUidzCKD0uI+rLkrla1RfzpdE/OJbLoBQ13q/ZXb343eX1OfjzRvaTkc0PBDi6rB4
	 CLzDG/cUfubdunF6M8+AX5lN75+upRncawDWxj3FjBCxO3qOt4bj8+ZxfnReIBNYjnEFl
	 Q8r4nxVlsXHZ5b7mA0CSsWL+PnS0blE8UA2Qe5zUaU0axHs0ZrEWFbNvevAo5mG/63wlD
	 DL2BCp7uCKupEb2RnEo0ycmvnAGoockA07YZnqA1NIahYcm939a+kFOfK6mi5lMS/b98G
	 rwIkZdSnRQtT8N/SngUq8xfY+g2rJUUro/Yj0Q+IfsCtD6fgAV9sCRGNmxjkydUeZPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397489;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Nx1VPc1Ol6AxJlDCSXK8btsoxJSV13G1+svtV35YjUY=;
	b=pxzARuB7qmG/uospog5zMgro4GHKZWvGqXS5A+M/Zl09JhwfyoJQnzUw7HfXwZvLgIGK
	 MKHd4i4i89x32fAa57Y4Y/9Y0XjVHJEpDD5hnLiEf1HcQVnE9OIGuRs45IT08a8/9IWlk
	 Jnet7FfOIF3yn3tWKXR4n98lcera5zJRPyjlAvOIJZObRY00y//yK4j2p8kuXN9SMB8bG
	 GQPkPxTfTQekD5ht/fesM9iE1HMWRLTsrdupm2je0xzM9G1Oe9zKWeXLFvl2yY/OuVwNP
	 XkJjS/LHwAIMl5P1n/BDkdSFWoosZCEdlSZea+YeF0/XCCtki5mi3qSbE4p/CujgrfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aV+OFVTE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6176F606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 05:04:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aV+OFVTE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DCFE1F00936;
	Wed, 16 Dec 2026 05:04:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797397489;
	bh=Nx1VPc1Ol6AxJlDCSXK8btsoxJSV13G1+svtV35YjUY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aV+OFVTEIHRiAsZ7BtDpaLkMNQ0MsK+LQb3JM6bx0zcHr32lXxXnW2b4E/maR3R1O
	 kwzNkghvphkGHOuDY4nhfC6AxSG8vrI8jUKPh72jlO6aRryQRBg85B7pKEziJppwjy
	 xE6MJTEybacluFHrekhR9OFG0J0n4OG0PUu+GiplVBFzbL3SOIuodYA5GYrN5tycKw
	 ZPb8iIfJLZbAKuAcXanjp68mrz6t/TDMJgYg5fRNziAEctzJNB9/t05YsOVNcVkgJU
	 ySaW+fcRgP7zNY/SCq5wCm2QQdpuWXp5/0n7+B+uUI0DYxKqSooNTUddJSYDkUHD+Z
	 oGohT5dfobLSA==
Message-ID: <sashiko-outbox-272130@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH RESEND 21/29] smb: client: reuse inode leases for EA
 opens
Reply-To: sashiko-reviews@lists.linux.dev
To: ChenXiaoSong <chen.xiaosong@linux.dev>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261216044026.noKtQCqCVfP7k3QLgMyKzoggAcudM-E0lTiu6_jB7Sc@z>
References: <cover.1797337087.git.tanze@kylinos.cn>
 <20261216044026.noKtQCqCVfP7k3QLgMyKzoggAcudM-E0lTiu6_jB7Sc@z>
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
Date: Wed, 16 Dec 2026 05:04:47 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] smb: client: hard-link EA lease-retry deadlocks with
  cifs_oplock_break()
- [Medium] smb: client: smb2_set_ea() retries lease rejection above EA
  pre-query
- [Medium] smb: client: stale retries and cur_sleep kept on non-lease EA
  retry
--

commit 8cba95aeac8197064d36c841b55ab46da2e909d9
Author: Ze Tan <tanze@kylinos.cn>

smb: client: reuse inode leases for EA opens

This commit adds an optional struct inode parameter to the SMB EA query
and set paths so temporary POSIX opens can reuse the inode's lease key,
and retries once without a lease if CREATE fails with
STATUS_INVALID_PARAMETER.

> diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
> index 8783738a31ada..c43802322684e 100644
> --- a/fs/smb/client/smb2ops.c
> +++ b/fs/smb/client/smb2ops.c

[ ... ]

> @@ -1228,8 +1252,10 @@ static int smb2_set_ea(const unsigned int xid, str=
uct cifs_tcon *tcon,
>  	struct smb2_query_info_rsp *rsp;
>  	int rc, used_len =3D 0;
>  	int retries =3D 0, cur_sleep =3D 0;
> +	bool retry_without_lease;
> =20
>  replay_again:
> +	retry_without_lease =3D false;
>  	/* reinitialize for possible replay */
>  	used_len =3D 0;
>  	flags =3D CIFS_CP_CREATE_CLOSE_OP;

[ ... ]

> @@ -1260,7 +1286,7 @@ static int smb2_set_ea(const unsigned int xid, stru=
ct cifs_tcon *tcon,
>  		if (!ea_value) {
>  			rc =3D ses->server->ops->query_all_EAs(xid, tcon, path,
>  							     ea_name, NULL, 0,
> -							     cifs_sb);
> +							     cifs_sb, inode);
>  			if (rc =3D=3D -ENODATA)
>  				goto sea_exit;
>  		} else {

[ ... ]

> @@ -1276,7 +1302,8 @@ static int smb2_set_ea(const unsigned int xid, stru=
ct cifs_tcon *tcon,
>  				      CIFSMaxBufSize -
>  				      MAX_SMB2_CREATE_RESPONSE_SIZE -
>  				      MAX_SMB2_CLOSE_RESPONSE_SIZE,
> -				      &rsp_iov[1], &resp_buftype[1], cifs_sb);
> +				      &rsp_iov[1], &resp_buftype[1], cifs_sb,
> +				      inode);
>  			if (rc =3D=3D 0) {
>  				rsp =3D (struct smb2_query_info_rsp *)rsp_iov[1].iov_base;
>  				used_len =3D le32_to_cpu(rsp->OutputBufferLength);

[ ... ]

> @@ -1312,6 +1339,7 @@ static int smb2_set_ea(const unsigned int xid, stru=
ct cifs_tcon *tcon,
>  		.replay =3D !!(retries),
>  	};
> =20
> +	smb2_reuse_inode_lease(tcon, server, inode, &fid, &oplock);
>  	rc =3D SMB2_open_init(tcon, server,
>  			    &rqst[0], &oplock, &oparms, utf16_path);
>  	if (rc)

[ ... ]

> @@ -1383,6 +1413,11 @@ static int smb2_set_ea(const unsigned int xid, str=
uct cifs_tcon *tcon,
>  out_free_path:
>  	kfree(utf16_path);
> =20
> +	if (retry_without_lease) {
> +		inode =3D NULL;
> +		goto replay_again;
> +	}
> +
>  	if (is_replayable_error(rc) &&
>  	    smb2_should_replay(tcon, &retries, &cur_sleep))
>  		goto replay_again;

[Severity: Medium]
Should this retry jump to a label after the EA pre-query rather than
replay_again?

replay_again sits above the query_all_EAs() and smb2_query_info_compound()
pre-query block.  On a hard link where the server rejects the reused lease
key, the pre-query retries internally with inode =3D NULL and succeeds
without informing smb2_set_ea().

smb2_set_ea() then sends the same rejected lease key again and jumps back
to replay_again, re-running the completed pre-query before sending the
non-lease compound.  Propagating the fallback from the pre-query or
retrying only the CREATE+SET_INFO+CLOSE compound avoids the extra round-tri=
ps.

[ ... ]

> @@ -3120,6 +3160,11 @@ smb2_query_info_compound(const unsigned int xid, s=
truct cifs_tcon *tcon,
>  out_free_path:
>  	kfree(utf16_path);
> =20
> +	if (retry_without_lease) {
> +		inode =3D NULL;
> +		goto replay_again;
> +	}
> +
>  	if (is_replayable_error(rc) &&
>  	    smb2_should_replay(tcon, &retries, &cur_sleep))
>  		goto replay_again;

[Severity: Medium]
Should retries and cur_sleep be reset to 0 before jumping to replay_again
here and in smb2_set_ea()?

If a transport replay (-EAGAIN or -ECONNABORTED) precedes the hard-link
STATUS_INVALID_PARAMETER error, retries and cur_sleep stay non-zero on the
non-lease fallback.

The fresh non-lease compound then sleeps for cur_sleep, sets
SMB2_FLAGS_REPLAY_OPERATION on a request with different CreateContexts that
was never sent before, and starts with a reduced retry budget.
smb2_unlink() resets both counters before retrying without a lease.

[Severity: High]
Can retrying without a lease on a hard link deadlock with
cifs_oplock_break() during a buffered write?

When ea-test holds a write lease and hard link ea-link is opened O_RDWR,
__cifs_get_writable_file() reuses ea-test's cifsFileInfo while keeping
ea-link as the dentry.  Once xattr.c passes inode, a buffered write on
ea-link runs file_remove_privs() under CIFS_INODE_PENDING_WRITERS:

CPU0 (writer on ea-link)              kworker
cifs_strict_writev()
  cifs_get_writer()
    set CIFS_INODE_PENDING_WRITERS
  cifs_writev()
    down_read(&cinode->lock_sem)
    ...
    file_remove_privs()
      cap_inode_need_killpriv()
        cifs_xattr_get()
          smb2_query_info_compound()
            CREATE("ea-link", lease)
              -> STATUS_INVALID_PARAMETER
            CREATE("ea-link", no lease)
              wait_for_response()
              (server breaks write lease)
                                      cifs_oplock_break()
                                        wait_on_bit(...,
                                          CIFS_INODE_PENDING_WRITERS)
                                          <-- deadlocks waiting for writer

Because FILE_READ_EA is not an attribute-only open, the non-lease CREATE
forces the server to break ea-test's write lease and wait for an ACK.
cifs_oplock_break() blocks uninterruptibly on CIFS_INODE_PENDING_WRITERS
(and later needs cinode->lock_sem for write) before sending the ACK.

The same deadlock hits smb2_set_ea() during cap_inode_killpriv() when
removing security.capability.  Both threads hang until the server times
out and revokes the lease without flushing dirty client pages.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216044006.VPVQ=
LxpsST65r7VJlvhaIw2EBxgopvfRtiy2MboG_CI@z?part=3D21
