Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397759;
	b=r/Lq3STXPZjkbjBsYapjOogRp1J4ypg7xzdqHB47Qr9SzGM/5kyPOSpHH02pOJz9AgvQ
	 usCLG8fKL9eI+0eZ72rsHVS/jd/DdtYZhW4dRAQm8Ao0nW151hQq4IhCbb9A1ROtne6NT
	 cY5zTvJxQfHbXQdrsNfVXVPErfJFag8sEn1CPs2dTuJUuQVTv7uX8w3+63+bCr65frzTo
	 twsFvQilrWyevuek82NlV4kTPb9AePcPDScjpuLse2ukTmi3XK69qojiSjBI/otAJyhBX
	 1f5Zo0JIhOlk7c9GzQKFtgxngswPWaHO3+irv97dZD2m1k/1O8iCkdtTU7Jl2nQUJyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397759;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WHNqPLH7xOU5sOld0PjUx/yWMJ96HlJfMP93mygpxt0=;
	b=UZvioT4dP6F+TxQIK2rxdwVTuXXODeTPe8w4RE4QOWsJXVkkBmfiwgBIyuBoIN+9wIuk
	 hnqSEgtkJOL3HGtTiafvttUyCUBfWDR7QRhayeuhY4RfNbShOlXC613dSYDdIPKSd0hCJ
	 Zljgrg6ebpIz4qXIz1trOpWa9SDe3LQFd1lqVkeg/BvWK+wsRjrEw3zo11XG1plOefJ2e
	 xBtJax8+m8U7xElndjusjyw1Wmkx6XmIsIAIqty0tAYNPFV+ub9QGxXlEfxiOmbdaubrE
	 D+o4nG/7tLOv9vIhCSXIAKPybb30ZZCJ/qo1fJ3VVnZKVFClgk21nnJMm6kn/mOG7HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="eWSq6G1/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A275606A326
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 05:09:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eWSq6G1/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3433D1F01565;
	Wed, 16 Dec 2026 05:09:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797397759;
	bh=WHNqPLH7xOU5sOld0PjUx/yWMJ96HlJfMP93mygpxt0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eWSq6G1/ATHuCO1qAs0OapmlURYFU2MLzF4jsNFgpp86B8huVMep6yIXwEuL2LdoT
	 z2w3ACTvn/V8N/vVGg2iTGWkpuR+EUMT5nS9sz3vYZasvQC4VP77zgcp78nu7lAY/c
	 T2bM+UfJA+413FmCxAHpznXz50H1tyMdxf0jQjKwFo/HVsGiCeph5ZaGGr/VapEpAz
	 qHi3aqJTR1CePrMWzzuYKDmHpVLhO/ZCloQI/Tsdoon+voBq1Bi+iscWp5pxqNz05c
	 UglpC4sT719u/AlL5R8mTi0NIZE4dj2QdyfqL/3OVU/Q9VJmE8wp/zJtVSXfsnPMiO
	 KA216MKeY3rLg==
Message-ID: <sashiko-outbox-272137@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH RESEND 29/29] smb: client: query POSIX inode info by
 open file ID
Reply-To: sashiko-reviews@lists.linux.dev
To: ChenXiaoSong <chen.xiaosong@linux.dev>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261216044034.G6qREcWxaMzGCJISq_Yxlhx1tXt3cti9PZlfPOLqMBw@z>
References: <cover.1797337087.git.tanze@kylinos.cn>
 <20261216044034.G6qREcWxaMzGCJISq_Yxlhx1tXt3cti9PZlfPOLqMBw@z>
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
Date: Wed, 16 Dec 2026 05:09:18 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] smb: client: POSIX O_TRUNC leaves stale i_size and opens
  pagecache race
- [Medium] smb: client: unconditional FILE_READ_ATTRIBUTES breaks
  O_WRONLY POSIX opens
- [Medium] smb: client: cifs_tmpfile() leaks symlink_target across
  EEXIST retries
- [Medium] smb: client: unconditional SMB2_query_posix_info() doubles
  open/create RTT
- [Low] smb: client: misplaced SMB311_POSIX_QINFO_MAX comment and
  duplicate length
--

commit d2853d4d7cb51298f4df896cb37821a341cc965b
Author: Ze Tan <tanze@kylinos.cn>

smb: client: query POSIX inode info by open file ID

This commit queries SMB3.1.1 POSIX metadata by open file ID after CREATE
and OPEN, requests FILE_READ_ATTRIBUTES on POSIX opens, and restricts
cached-handle truncation on POSIX mounts to the handle being reused.

> diff --git a/fs/smb/client/dir.c b/fs/smb/client/dir.c
> index eff4575f2bb3b..2263f12108dd9 100644
> --- a/fs/smb/client/dir.c
> +++ b/fs/smb/client/dir.c

[ ... ]

> @@ -312,6 +313,9 @@ static int __cifs_do_create(struct inode *dir, struct=
 dentry *direntry,
>  		desired_access |=3D GENERIC_READ;
>  	if (oflags & O_TMPFILE)
>  		desired_access |=3D DELETE;
> +	/* POSIX QUERY_INFO needs this access on the returned handle. */
> +	if (tcon->posix_extensions)
> +		desired_access |=3D FILE_READ_ATTRIBUTES;

[Severity: Medium]
Does setting FILE_READ_ATTRIBUTES unconditionally here and in
cifs_nt_open() break non-truncating O_WRONLY opens on POSIX mounts when
the server denies FILE_READ_ATTRIBUTES?

Because FILE_READ_ATTRIBUTES is already set in desired_access,
smb2_open_file() never sets retry_without_read_attributes, bypassing the
fallback from e255612b5ed9 ("cifs: Add fallback for SMB2 CREATE without
FILE_READ_ATTRIBUTES").  Previously those opens succeeded via the retry
path; now they fail with -EACCES, and the commit message only mentions
truncating write-only opens failing with EACCES.

Consuming the POSIX create response context already requested by
SMB2_open_init() would avoid requiring FILE_READ_ATTRIBUTES on every open.

[ ... ]

> @@ -440,8 +444,15 @@ static int __cifs_do_create(struct inode *dir, struc=
t dentry *direntry,
>  #else
>  	{
>  #endif /* CONFIG_CIFS_ALLOW_INSECURE_LEGACY */
> -		/* TODO: Add support for calling POSIX query info here, but passing in=
 fid */
> -		rc =3D cifs_get_inode_info(&newinode, full_path, buf, dir->i_sb, xid, =
fid);
> +		if (tcon->posix_extensions) {
> +			rc =3D SMB2_query_posix_info(xid, tcon, fid, buf);
> +			if (!rc)
> +				rc =3D smb311_posix_get_inode_info(&newinode, full_path,
> +								 buf, dir->i_sb, xid);
> +		} else {
> +			rc =3D cifs_get_inode_info(&newinode, full_path, buf,
> +						 dir->i_sb, xid, fid);
> +		}

[Severity: Medium]
Does calling SMB2_query_posix_info() unconditionally here and in
cifs_nt_open() double the network round trips for every POSIX create and
uncached open?

Previously, cifs_get_inode_info() consumed the metadata returned in the
SMB2_CREATE response with no extra RPC.  SMB2_query_posix_info() adds a
second synchronous SMB2_QUERY_INFO round trip and a kmalloc/memcpy/kfree
bounce buffer in query_info() on every open or create.

SMB2_open_init() already attaches the SMB2_CREATE_TAG_POSIX and QFid
contexts to SMB2_CREATE, so passing a struct create_posix_rsp to
SMB2_open() in smb2_open_file() would let compliant servers complete the
open in one round trip and only fall back to SMB2_query_posix_info() when
the context is absent.

[ ... ]

> @@ -1105,6 +1116,7 @@ int cifs_tmpfile(const struct mnt_idmap *idmap, str=
uct inode *dir,
>  	int retries =3D 0, max_retries =3D 16;
>  	struct TCP_Server_Info *server;
>  	struct cifs_pending_open open;
> +	struct cifs_open_info_data buf =3D {};
>  	struct cifsFileInfo *cfile;
>  	struct cifs_fid fid =3D {};
>  	struct tcon_link *tlink;
> @@ -1152,7 +1164,9 @@ int cifs_tmpfile(const struct mnt_idmap *idmap, str=
uct inode *dir,
>  		namelen =3D scnprintf(name, namesize, CIFS_TMPNAME_PREFIX "%x",
>  				    atomic_inc_return(&cifs_tmpcounter));
>  		rc =3D __cifs_do_create(dir, dentry, path, xid, tlink, oflags,
> -				      mode, &oplock, &fid, NULL, &inode, &opened);
> +				      mode, &oplock, &fid,
> +				      tcon->posix_extensions ? &buf : NULL,
> +				      &inode, &opened);
>  		if (!rc) {
>  			rc =3D d_mark_tmpfile_name(file, &QSTR_LEN(name, namelen));
>  			if (rc) {
> @@ -1201,6 +1215,7 @@ int cifs_tmpfile(const struct mnt_idmap *idmap, str=
uct inode *dir,
>  	fscache_use_cookie(cifs_inode_cookie(file_inode(file)),
>  			   file->f_mode & FMODE_WRITE);
>  out:
> +	cifs_free_open_info(&buf);

[Severity: Medium]
Can cifs_tmpfile() leak buf.symlink_target across -EEXIST retries?

If a generated temporary filename collides with an existing native
symlink, smb2_open_file() allocates data->symlink_target on
STATUS_STOPPED_ON_SYMLINK and then returns -EEXIST without freeing it.
On a later retry that also hits a symlink, smb2_parse_native_symlink()
overwrites buf.symlink_target without freeing the prior allocation.

Calling cifs_free_open_info(&buf) before retrying would avoid both the
leak and carrying a stale symlink_target into later iterations.

> diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
> index e7ed1ad58f378..697e829f37208 100644
> --- a/fs/smb/client/file.c
> +++ b/fs/smb/client/file.c

[ ... ]

> @@ -1462,7 +1471,8 @@ static int cifs_do_truncate(const unsigned int xid,=
 struct dentry *dentry)
> =20
>  	netfs_wait_for_outstanding_io(inode);
> =20
> -	cfile =3D find_writable_file(cinode, FIND_FSUID_ONLY);
> +	/* A fresh POSIX open must check access before it truncates the file. */
> +	cfile =3D posix ? reuse : find_writable_file(cinode, FIND_FSUID_ONLY);
>  	rc =3D cifs_file_flush(xid, inode, cfile);
>  	if (!rc) {
>  		if (cfile) {

[ ... ]

> @@ -1564,6 +1574,9 @@ int cifs_open(struct inode *inode, struct file *fil=
e)
>  					      FIND_NO_PENDING_DELETE |
>  					      FIND_OPEN_FLAGS,
>  					      file->f_flags, &cfile);
> +	} else if (tcon->posix_extensions && (file->f_flags & O_TRUNC)) {
> +		/* A read-only cached handle cannot perform the truncation. */
> +		rc =3D -ENOENT;
>  	} else {
>  		cfile =3D __find_readable_file(CIFS_I(inode),
>  					     FIND_NO_PENDING_DELETE |
> @@ -1571,6 +1584,16 @@ int cifs_open(struct inode *inode, struct file *fi=
le)
>  					     file->f_flags);
>  		rc =3D cfile ? 0 : -ENOENT;
>  	}
> +	if ((file->f_flags & O_TRUNC) && tcon->posix_extensions) {
> +		int err =3D cifs_do_truncate(xid, file_dentry(file), cfile, true);
> +
> +		if (err) {
> +			if (cfile)
> +				cifsFileInfo_put(cfile);
> +			rc =3D err;
> +			goto out;
> +		}
> +	}

[Severity: High]
Can POSIX O_TRUNC leave inode->i_size stale and race with concurrent I/O
when another writable handle exists on openFileList?

If another FMODE_WRITE handle (active or deferred-closed) has different
open flags, such as an O_RDWR handle when opening with O_WRONLY | O_TRUNC,
__cifs_get_writable_file() returns cfile =3D=3D NULL.  cifs_do_truncate() t=
hen
skips set_file_size(), netfs_resize_file(), and cifs_setsize(), and drops
both invalidate_lock and inode_lock before cifs_nt_open() sends the
truncating SMB2_CREATE:

CPU0 (O_WRONLY | O_TRUNC)         CPU1 (existing O_RDWR handle)
cifs_do_truncate(..., NULL, true)
  truncate_inode_pages(..., 0)
  filemap_invalidate_unlock()
  inode_unlock()
                                  write / page fault
                                    populates or dirties pages
cifs_nt_open()
  SMB2_CREATE (FILE_OVERWRITE)    <-- server truncated, stale pages
                                      remain in pagecache

In addition, when cifs_nt_open() subsequently queries EndOfFile =3D=3D 0,
cifs_fattr_to_inode() skips i_size_write(inode, 0) because
is_size_safe_to_change() returns false while any FMODE_WRITE handle is on
openFileList (on non-DIRECT_IO mounts).  VFS handle_truncate() then calls
cifs_setattr() with ATTR_OPEN, which returns 0 immediately, leaving
inode->i_size and netfs _zero_point stale at the pre-truncate size.

> diff --git a/fs/smb/client/smb2pdu.h b/fs/smb/client/smb2pdu.h
> index 3bb57d093bf08..53e3dbf3af45f 100644
> --- a/fs/smb/client/smb2pdu.h
> +++ b/fs/smb/client/smb2pdu.h
> @@ -179,6 +179,10 @@ struct network_resiliency_req {
>  #define SMB2_IOCTL_IOV_SIZE 2
> =20
>  /* extra iov for the alignment padding smb2_set_next_command() may add */
> +#define SMB311_POSIX_QINFO_MAX (sizeof(struct smb311_posix_qinfo) + \
> +				2 * sizeof(struct smb_sid) + sizeof(__le32) + \
> +				2 * PATH_MAX)
> +
>  #define SMB2_QUERY_INFO_IOV_SIZE 2

[Severity: Low]
This isn't a runtime bug, but SMB311_POSIX_QINFO_MAX is placed between
SMB2_QUERY_INFO_IOV_SIZE and the comment describing it, leaving the
comment attached to the wrong macro.

Also, smb2_compound_op() in fs/smb/client/smb2inode.c still duplicates
this length calculation without sizeof(__le32) instead of reusing
SMB311_POSIX_QINFO_MAX.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216044006.VPVQ=
LxpsST65r7VJlvhaIw2EBxgopvfRtiy2MboG_CI@z?part=3D29
