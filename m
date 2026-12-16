Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397462;
	b=tdRWiRIjptDuVU0LJeT8LhwXxSJ4UC167tixuRX9WR5hNHH4yZVZHgWXSpN2BbxXWI3d
	 Nuf8o/x70BJLaaIq6NJWZjhje+9K0hSn/Vl0VDV98ESji90KDuZjurt2g3sO3m7HFMa5I
	 jdhshy52KiBitjbNNS3h3KwTbsy6dG5FMU2meKjfHlHTyOi7Xs323bq2vevqIG3KWL5Ng
	 cubYstZvAb51ZFXUOYBB5CN16maN+PEp1cnThLhicN7vgTjqtVw+fiNvU4VqiVbmHNuJx
	 9HZ5RjlGb7KCZYLzsxkLjR2l3XuilGdl+VUvJUaNMHC/pxJVo5W4mL8rND0kMPcQHrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397462;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8xp4TEaoZnUr+HOjYn9ITuSLRecfJylh+ooZAX2bCvA=;
	b=kUjokNzDXAqQ3YagqZzXEBG/r6O7o4n5bBAYD9huCmb3wFzD3DmBX1Nw6vCq5oEcMgPy
	 ceVhfQz2UaVzQSPb5lqnRA4K2WG3vFFLcNVG3foMTWbx928EdRzwS2F8ANnQTtGqG6KFF
	 3H6CzkwzDO9JcwFxbnvstooIGM19etoxrfkFmKr+STTpe2ls9F1tJOlZVpaJqOFTSRfQ7
	 4YjDkbfmj5OL6854HChIqWmuR94c2G7gaYUXI1cpCzbRcK7vCfO4zNw2ebhW2R8B+ZQ82
	 K9VBA34faY8ioh4Vvv1v8w+JQVu9kM3N7iP6SA9+llc/Qfxr+RkOTQllZBua2OafAEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h8HZW0RW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7410A606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 05:04:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h8HZW0RW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BA131F00936;
	Wed, 16 Dec 2026 05:04:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797397462;
	bh=8xp4TEaoZnUr+HOjYn9ITuSLRecfJylh+ooZAX2bCvA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h8HZW0RWJRCTEfLOJW/ltCY3+74FeFtmqBXiL2sNOgrgY1jGxKJ/Gv4voRyGKGSd0
	 vrl71IJVwpk/p1bfLKnYyLwJum8VnoLu9VVUTEAn9qbK5VQQpx5l0NHRWWsVUbf08N
	 sLp5P7AHUt/9oyKEfRczzAGtjQRASBp5K3u9fEt3jGqkbyO54hpKCw63U/069uLoYG
	 MIuuO9dW0SJHNUL31M0aZ783nGNsL1yClCdJdj+zjdp21DcTNw6rHrUnBGLLrZwkCg
	 uWTBxGO8O/BlmsTBGmLAH9/QOjfHpgYPlTO+smZzHla5ElRNx+bvYDUUgXhuci2dK2
	 KtWpJbQ+VK/fQ==
Message-ID: <sashiko-outbox-272129@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH RESEND 25/29] smb: client: send namespace-qualified
 EAs
Reply-To: sashiko-reviews@lists.linux.dev
To: ChenXiaoSong <chen.xiaosong@linux.dev>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261216044030._ahtaLgcQtwiu4x1htvmCaGW1FEYS2sqYUNj6FM9qjU@z>
References: <cover.1797337087.git.tanze@kylinos.cn>
 <20261216044030._ahtaLgcQtwiu4x1htvmCaGW1FEYS2sqYUNj6FM9qjU@z>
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
Date: Wed, 16 Dec 2026 05:04:21 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] smb: catch-all xattr handler bypasses DAC and capability checks
  for system.*
- [High] smb: reentrant self-deadlock on CIFS_INODE_PENDING_WRITERS
  during write()
- [High] smb: catch-all xattr handler breaks execve() and errors on
  legacy mounts
- [High] smb: client: catch-all POSIX xattr handler causes RPC per
  write()/execve()
- [High] smb: client: catch-all xattr handler adds hot-path lock/alloc
  on all mounts
- [Medium] smb: cifs_xattr_get() rewrites -EINVAL from name validation
  to -EOPNOTSUPP
- [Medium] smb: client: unlocked race on lease_granted via
  smb2_reuse_inode_lease()
- [Medium] smb: client: os2.* rewrite to user.* bypasses
  xattr_permission() checks
- [Low] smb: undisclosed lease reuse in cifs_xattr_set() and
  cifs_xattr_get()
- [Low] smb: client: unmarked read of posix_ext_version in
  cifs_xattr_wire_name()
--

commit 6a98d20096cd942feea185a3b94e5f46113eaff3
Author: Ze Tan <tanze@kylinos.cn>

smb: client: send namespace-qualified EAs

This commit sends complete namespace-qualified xattr names on SMB3.11
POSIX v2 mounts, maps os2.* names to user.* on POSIX v2, adds a
catch-all xattr handler for arbitrary valid namespaces, and passes the
inode to set_EA() and query_all_EAs().

> diff --git a/fs/smb/client/xattr.c b/fs/smb/client/xattr.c
> index 77028cca11de0..a893fb6d292f7 100644
> --- a/fs/smb/client/xattr.c
> +++ b/fs/smb/client/xattr.c

[ ... ]

> +static const char *
> +cifs_xattr_wire_name(const struct xattr_handler *handler, const char *na=
me,
> +		     struct cifs_tcon *tcon, char **allocated_name)
> +{
> +	const char *wire_name;
> +
> +	*allocated_name =3D NULL;
> +	if (!tcon->posix_extensions ||
> +	    tcon->ses->server->posix_ext_version < SMB2_POSIX_VERSION_2) {
> +		if (handler->flags =3D=3D XATTR_POSIX)
> +			return ERR_PTR(-EOPNOTSUPP);
> +		return name;
> +	}

[Severity: Low]
Should this load of server->posix_ext_version use READ_ONCE()?

During reconnects, SMB2_negotiate() updates server->posix_ext_version
with WRITE_ONCE() concurrently with active xattr calls, while other
readers in smb2pdu.c pair with it using READ_ONCE().

> +
> +	if (handler->flags =3D=3D XATTR_OS2) {
> +		*allocated_name =3D kasprintf(GFP_KERNEL, "%s%s",
> +					 XATTR_USER_PREFIX, name);
> +		if (!*allocated_name)
> +			return ERR_PTR(-ENOMEM);
> +		wire_name =3D *allocated_name;
> +	} else {
> +		wire_name =3D xattr_full_name(handler, name);
> +	}

[Severity: Medium]
Does rewriting os2.* to user.* here bypass VFS xattr_permission() checks
for the user.* namespace?

xattr_permission() only enforces user.* file-type restrictions and the
sticky-directory ownership check (inode_owner_or_capable() for MAY_WRITE
on S_ISVTX directories) when the requested name starts with "user.".  An
unprivileged local user can therefore use the os2. prefix on a POSIX v2
mount to modify or delete user.* xattrs on a mode 1777 directory owned by
another user, or on special files where user.* is disallowed.

[ ... ]

> @@ -148,17 +207,28 @@ static int cifs_xattr_set(const struct xattr_handle=
r *handler,
>  				CIFS_I(inode)->time =3D 0;
>  			break;
>  		}
> +		fallthrough;
> +	case XATTR_OS2:
> +	case XATTR_POSIX:
> =20
>  		if (cifs_sb_flags(cifs_sb) & CIFS_MOUNT_NO_XATTR)
>  			goto out;
> =20
> +		ea_name =3D cifs_xattr_wire_name(handler, name, pTcon,
> +					       &allocated_name);
> +		if (IS_ERR(ea_name)) {
> +			rc =3D PTR_ERR(ea_name);
> +			break;
> +		}
> +
>  		if (pTcon->ses->server->ops->set_EA) {
>  			rc =3D pTcon->ses->server->ops->set_EA(xid, pTcon,
> -				full_path, name, value, (__u16)size,
> -				cifs_sb, NULL);
> +				full_path, ea_name, value, (__u16)size,
> +				cifs_sb, inode);
>  			if (rc =3D=3D 0)
>  				inode_set_ctime_current(inode);
>  		}
> +		kfree(allocated_name);
>  		break;

[Severity: Low]
Should the commit message mention that passing inode to set_EA() here and
to query_all_EAs() in cifs_xattr_get() enables lease reuse?

smb2_reuse_inode_lease() gates on tcon->posix_extensions rather than
SMB2_POSIX_VERSION_2, so this changes SMB2_CREATE lease behavior on both
POSIX v1 and POSIX v2 mounts, whereas the commit message states legacy
behavior is preserved outside POSIX v2.

[Severity: Medium]
Can passing inode to set_EA() and query_all_EAs() race on
cinode->lease_granted?

smb2_reuse_inode_lease() reads CIFS_I(inode)->lease_granted without
holding cinode->open_file_lock or using READ_ONCE().  Concurrently,
smb21_set_oplock_level() transiently sets cinode->lease_granted =3D true
before delegating to smb2_set_oplock_level() to clear it back to false on
an oplocked inode:

CPU0                                    CPU1
cifs_open() -> smb2_set_fid()
  spin_lock(&cinode->open_file_lock)
  smb21_set_oplock_level()
    cinode->lease_granted =3D true
                                        cifs_xattr_get()
                                          smb2_query_eas()
                                            smb2_reuse_inode_lease()
                                              if (!cinode->lease_granted)
                                                <-- reads transient true
    smb2_set_oplock_level()
      cinode->lease_granted =3D false
  spin_unlock(&cinode->open_file_lock)

This is a data race on lease_granted and lets a concurrent xattr call
attach a lease key to a temporary EA open on an oplocked inode.

[ ... ]

> @@ -308,13 +380,24 @@ static int cifs_xattr_get(const struct xattr_handle=
r *handler,
>  			rc =3D cifs_creation_time_get(dentry, inode, value, size);
>  			break;
>  		}
> +		fallthrough;
> +	case XATTR_OS2:
> +	case XATTR_POSIX:
> =20
>  		if (cifs_sb_flags(cifs_sb) & CIFS_MOUNT_NO_XATTR)
>  			goto out;
> =20
> +		ea_name =3D cifs_xattr_wire_name(handler, name, pTcon,
> +					       &allocated_name);
> +		if (IS_ERR(ea_name)) {
> +			rc =3D PTR_ERR(ea_name);
> +			break;
> +		}

[Severity: Medium]
Does breaking out of the switch here turn -EINVAL from
cifs_xattr_wire_name() into -EOPNOTSUPP?

After the switch, cifs_xattr_get() has:

  if (rc =3D=3D -EINVAL)
          rc =3D -EOPNOTSUPP;

So getxattr() with a malformed POSIX v2 name returns -EOPNOTSUPP instead
of -EINVAL, disagreeing with setxattr().  Using goto out here would
preserve -EINVAL.

> +
>  		if (pTcon->ses->server->ops->query_all_EAs)
>  			rc =3D pTcon->ses->server->ops->query_all_EAs(xid, pTcon,
> -				full_path, name, value, size, cifs_sb, NULL);
> +				full_path, ea_name, value, size, cifs_sb, inode);
> +		kfree(allocated_name);
>  		break;

[Severity: High]
Does routing security.capability through cifs_xattr_get() cause a
synchronous SMB2 compound RPC on every write(), truncate(), and execve()
on POSIX v2 mounts?

CIFS never sets SB_NOSEC on its superblock, so inode_has_no_xattr() never
caches S_NOSEC and every buffered write calls file_remove_privs() ->
cap_inode_need_killpriv() -> __vfs_getxattr(..., XATTR_NAME_CAPS, ...).
With cifs_posix_xattr_handler matching security.capability, every write()
now waits on a 3-command SMB2 CREATE + QUERY_INFO + CLOSE compound RPC
before copying into the page cache.

[ ... ]

> +static const struct xattr_handler cifs_posix_xattr_handler =3D {
> +	.prefix =3D "",
> +	.flags =3D XATTR_POSIX,
> +	.get =3D cifs_xattr_get,
> +	.set =3D cifs_xattr_set,
> +};

[Severity: High]
Does this catch-all handler bypass DAC and capability checks for
system.* xattrs on POSIX v2 mounts?

xattr_permission() returns 0 for system.* without calling
inode_permission() or checking CAP_SYS_ADMIN, leaving access control to
the filesystem handler.  Because cifs_posix_xattr_handler matches every
remaining system.* name and cifs_valid_posix_ea_name() accepts any
dot-separated UTF-8 name, an unprivileged local user can read, modify, or
delete arbitrary system.* xattrs on files owned by root or other users
regardless of file permissions (and on a root-mapped SMB account, ksmbd
forwards non-ACL system.* writes to vfs_setxattr() as root).

[Severity: High]
Can routing security.capability through cifs_posix_xattr_handler cause a
reentrant self-deadlock on CIFS_INODE_PENDING_WRITERS during write()?

When SMB2_GLOBAL_CAP_LEASING is advertised and either the server grants a
Batch/Exclusive oplock instead of a lease (e.g. per-share smb2 leases =3D
no) or a hard-link lease reuse gets STATUS_INVALID_PARAMETER and
smb2_query_info_compound() retries without a lease, the EA SMB2_CREATE
breaks the write handle's own oplock/lease while the writer holds
CIFS_INODE_PENDING_WRITERS:

CPU0 (write)                            CPU1 (kworker)
cifs_strict_writev()
  cifs_get_writer(cinode)
    set_bit(CIFS_INODE_PENDING_WRITERS)
  netfs_buffered_write_iter_locked()
    file_remove_privs()
      __vfs_getxattr(security.capability)
        cifs_xattr_get()
          SMB2_CREATE(FILE_READ_EA)
            <-- waits for server break
                                        cifs_oplock_break()
                                          wait_on_bit(
                                            CIFS_INODE_PENDING_WRITERS,
                                            TASK_UNINTERRUPTIBLE)
                                            <-- blocks before break ACK

The write and oplock/lease break worker deadlock until the server's break
timeout expires.

[ ... ]

> @@ -532,5 +622,6 @@ const struct xattr_handler * const cifs_xattr_handler=
s[] =3D {
>  	&smb3_ntsd_xattr_handler, /* alias for above since avoiding "cifs" */
>  	&cifs_cifs_ntsd_full_xattr_handler,
>  	&smb3_ntsd_full_xattr_handler, /* alias for above since avoiding "cifs"=
 */
> +	&cifs_posix_xattr_handler,
>  	NULL
>  };

[Severity: High]
Can registering cifs_posix_xattr_handler unconditionally here break
execve() on non-POSIX and POSIX v1 mounts?

Before this patch, security.capability returned -EOPNOTSUPP immediately
in xattr_resolve_name().  Now cifs_xattr_get() runs cifs_sb_tlink() and
build_path_from_dentry() before cifs_xattr_wire_name() checks for POSIX
v2, so errors like -EACCES on a multiuser mount without a valid tlink or
-ENAMETOOLONG on deep paths propagate out of get_vfs_caps_from_disk() and
abort execve().

[Severity: High]
Does adding this catch-all handler to the global table also add global
lock contention and path-allocation overhead to every write(),
truncate(), and execve() on all non-POSIX v2 and nouser_xattr mounts?

Because SB_NOSEC is never set, every write() enters cifs_xattr_get() for
security.capability and runs cifs_sb_tlink(), get_xid()/free_xid()
(taking the system-wide GlobalMid_Lock twice), a 4 KiB
alloc_dentry_path() allocation, and build_path_from_dentry() before
discarding everything and returning -EOPNOTSUPP.  Using a separate
xattr_handler table for POSIX v2 superblocks, or checking POSIX v2 and
CIFS_MOUNT_NO_XATTR before allocating resources, would avoid this
regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216044006.VPVQ=
LxpsST65r7VJlvhaIw2EBxgopvfRtiy2MboG_CI@z?part=3D25
