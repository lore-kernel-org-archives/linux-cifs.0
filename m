Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397700;
	b=FVA2a88LLTJwEabihFd+KevnPMyeCcNv27/pm0d1moM8+ZhsGoJBJO+jvB8uH8FVeyvI
	 8uf/UlaUeWra/62Q9ig93S+1HY+be7S71C4Y8/4rjg7yXYISzqw/0RoskdtyyKs0OPXkd
	 y8RxSVuFwN9wtMqoa8rNiPZy1A2NC/CYLi9PzQ9A0KsHN1hsUNntSxe75qCEOb6ZhPyHs
	 Uosr24sEH9j9Xnn8juOcTSPQUA8svKPyTW3MGPoXgaDd9WxKothlEXzLA7ZVBwB2GbpPu
	 3A8LN138amTd7fMFNdohjKuagDOr31Pj5LMO9+k2EKcuOtJQ03D4txPT8ZzB3V480Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397700;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tIv9+cdL2rIMTXqAnw0Wsb7BgGNMRwXD5MOj1ct0DeU=;
	b=tKXP7XRc5px/2AnLFuQogbGpvN0oy2RecpFOjSousHaTDQW8FfwyyINuCYJfyfeUbKgn
	 p93XKGcE4pHlHuDripgFAmDLDvM5QCFL/nRlUmjp2kgPvVFHInQf6SXZNSRQVyhw+NnFd
	 MFDZKbQEr+bO9QQ6+NUH9vBVgOpCySXSdqcQ5j0I1md0T+nbViVjiwz1zHBKIeEsl8Bdd
	 xCdjaTtmvjFyi9XZXnNlYU8jb9IzmqQUvEO0XoxE8CSIvFUSN3+qj5tTe9/inMR4a4dUG
	 TywjMO5w2re3zMd+Z45bYAdzGbhpe5P7APTWQuxsT37Cjq6AOK37rvRG2S+h7CndSKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KZjyd36N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2E30606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 05:08:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KZjyd36N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75D241F00936;
	Wed, 16 Dec 2026 05:08:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797397699;
	bh=tIv9+cdL2rIMTXqAnw0Wsb7BgGNMRwXD5MOj1ct0DeU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KZjyd36NH9HMIRrplocadTEzoNSaPqEzg6MWUvwL8ksymfjbdoLXTFCABFwiF4Xp0
	 BrBwr6Od995xv7wYSHtIzDCdE90NsCgcMrcyg5fyZf7qWkG9pWvYc/ELh+Zot1JXX7
	 v5jMeiaLcfaPsCYweSl8btmyqWV7mw89Nh7PZU7B2QSYyQEGzB1LHsWibhIHhRY7yb
	 Ph7kAUXattdKcZUSRwaFXuZ0zlCE3P9aDOvxAzmlxkCDEPPUPwIv0pap3t/OC/WS03
	 EpEdTs8mHiqIGwq/kc34V/CWZ5Ez4g5bLipoMJoAfuSaVKKX1jpFfTn1DXd5yU1s+s
	 VwhYK/WToBcYg==
Message-ID: <sashiko-outbox-272135@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH RESEND 24/29] smb: client: avoid batch oplocks for
 reentrant POSIX EAs
Reply-To: sashiko-reviews@lists.linux.dev
To: ChenXiaoSong <chen.xiaosong@linux.dev>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261216044029.8qIFlmL7JbyP68cE6kTFC7KA8hynui7GFEUPrayQ20A@z>
References: <cover.1797337087.git.tanze@kylinos.cn>
 <20261216044029.8qIFlmL7JbyP68cE6kTFC7KA8hynui7GFEUPrayQ20A@z>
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
Date: Wed, 16 Dec 2026 05:08:19 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] smb: client: hard-link handle reuse causes killpriv EA lease
  deadlock
- [Medium] smb: client: forcing no oplock in smb2_open_file() breaks
  durable handles and caching
- [Medium] smb: client: remount to user_xattr bypasses smb2_open_file()
  oplock guard
- [Medium] smb: client: racing and stale server capability reads in
  smb2_open_file()
- [Medium] smb: client: smb2_open_file() leaves batch oplock on read
  opens
--

commit 423d5166dfdb7a7be192a12bb10188cf4f4c61c3
Author: Ze Tan <tanze@kylinos.cn>

smb: client: avoid batch oplocks for reentrant POSIX EAs

This patch requests SMB2_OPLOCK_LEVEL_NONE instead of SMB2_OPLOCK_LEVEL_BAT=
CH
in smb2_open_file() for data-writing opens on SMB3.1.1 POSIX v2 mounts when
xattrs are enabled and the server does not advertise leasing.

> diff --git a/fs/smb/client/smb2file.c b/fs/smb/client/smb2file.c
> index 764cfd894ad09..d42fc3a1e8489 100644
> --- a/fs/smb/client/smb2file.c
> +++ b/fs/smb/client/smb2file.c
> @@ -163,6 +163,13 @@ int smb2_parse_symlink_response(struct cifs_sb_info =
*cifs_sb, const struct kvec
>  					 cifs_sb);
>  }
> =20
> +static bool smb2_open_writes_data(const struct cifs_open_parms *oparms)
> +{
> +	return oparms->desired_access &
> +		(FILE_WRITE_DATA | FILE_APPEND_DATA |
> +		 GENERIC_WRITE | GENERIC_ALL);
> +}
> +
>  int smb2_open_file(const unsigned int xid, struct cifs_open_parms *oparm=
s,
>  		   __u32 *oplock, void *buf)
>  {
> @@ -173,6 +180,8 @@ int smb2_open_file(const unsigned int xid, struct cif=
s_open_parms *oparms,
>  	struct kvec err_iov =3D {};
>  	int err_buftype =3D CIFS_NO_BUFFER;
>  	struct cifs_fid *fid =3D oparms->fid;
> +	struct cifs_tcon *tcon =3D oparms->tcon;
> +	struct TCP_Server_Info *server =3D tcon->ses->server;
>  	struct network_resiliency_req nr_ioctl_req;
>  	bool retry_without_read_attributes =3D false;
>  	bool reconnect =3D oparms->reconnect;
> @@ -200,6 +209,17 @@ int smb2_open_file(const unsigned int xid, struct ci=
fs_open_parms *oparms,
>  		}
>  	}
>  	smb2_oplock =3D SMB2_OPLOCK_LEVEL_BATCH;
> +	/*
> +	 * A killpriv EA reopen without a lease can break this write's batch
> +	 * oplock and deadlock against itself.
> +	 */
> +	if (IS_ENABLED(CONFIG_CIFS_XATTR) && oparms->cifs_sb &&
> +	    !(cifs_sb_flags(oparms->cifs_sb) & CIFS_MOUNT_NO_XATTR) &&
> +	    tcon->posix_extensions &&
> +	    server->posix_ext_version >=3D SMB2_POSIX_VERSION_2 &&
> +	    !(server->capabilities & SMB2_GLOBAL_CAP_LEASING) &&
> +	    smb2_open_writes_data(oparms))
> +		smb2_oplock =3D SMB2_OPLOCK_LEVEL_NONE;
> =20
>  	rc =3D SMB2_open(xid, oparms, smb2_path, &smb2_oplock, data, NULL, &err=
_iov,
>  		       &err_buftype);

[Severity: High]
Can hard-link handle reuse still trigger the killpriv EA self-deadlock on
servers that support leases?

Skipping this workaround when SMB2_GLOBAL_CAP_LEASING is set relies on lease
reuse for reentrant EA opens.  When hard link A is opened for writing, it
acquires an RWH lease bound to path A.  Opening hard link B (the same inode
under serverino) with matching flags hits cifs_open() ->
__cifs_get_writable_file(), which reuses cfile_A without checking
open_file->dentry, leaving file_B with dentry_B but cfile_A's lease on path=
 A.

Writing to link B then holds CIFS_INODE_PENDING_WRITERS across
file_remove_privs() -> smb2_query_info_compound() on path B.  An
MS-SMB2-compliant server rejects cinode->lease_key on the mismatched filena=
me
with STATUS_INVALID_PARAMETER, causing smb2_ea_lease_rejected() to retry the
FILE_READ_EA open without a lease:

write() on link B                  cifsoplockd_wq
cifs_strict_writev()
  cifs_get_writer(cinode)
    sets CIFS_INODE_PENDING_WRITERS
  ... -> file_remove_privs()
    smb2_query_info_compound(path B)
      CREATE (lease_key) -> EINVAL
      CREATE (FILE_READ_EA, no lease)
        blocks on server lease break
                                   cifs_oplock_break(cfile_A)
                                     wait_on_bit(CIFS_INODE_PENDING_WRITERS)
                                       <-- deadlocks until break timeout

Both the writer (holding inode_lock and cinode->lock_sem) and cifsoplockd_wq
stall in TASK_UNINTERRUPTIBLE until the server's lease break timeout expires
(typically 35 seconds).

[Severity: Medium]
Can an O_RDONLY open still acquire a batch oplock and self-deadlock on a
later write after reconnect?

Restricting SMB2_OPLOCK_LEVEL_NONE to smb2_open_writes_data(oparms) leaves
O_RDONLY opens and lazy reopens requesting SMB2_OPLOCK_LEVEL_BATCH.  If an
inode has both an O_RDONLY handle (fd1) and a writable handle (fd2) open
across a non-persistent reconnect, cifs_mark_open_files_invalid() marks both
invalid.  Reading fd1 first reopens it via cifs_reopen_file() with
GENERIC_READ, allowing the server to grant fd1 a batch oplock as the sole
open handle:

write() on fd2                     cifsoplockd_wq
cifs_strict_writev()
  cifs_get_writer(cinode)
    sets CIFS_INODE_PENDING_WRITERS
  ... -> file_remove_privs()
    smb2_query_eas()
      CREATE (FILE_READ_EA)
        blocks breaking fd1 oplock
                                   cifs_oplock_break(fd1)
                                     wait_on_bit(CIFS_INODE_PENDING_WRITERS)
                                       <-- deadlocks until break timeout

Because cifs_strict_writev() sets CIFS_INODE_PENDING_WRITERS before fd2 is
reopened and before file_remove_privs() runs, the write and cifsoplockd_wq
deadlock until the server's oplock break timeout expires.

[Severity: Medium]
Does gating this on CIFS_MOUNT_NO_XATTR allow a remount to bypass the oplock
guard?

smb3_verify_reconfigure_ctx() allows changing ctx->no_xattr, and
smb3_reconfigure() -> smb3_update_mnt_flags() clears CIFS_MOUNT_NO_XATTR li=
ve
while existing write handles (or deferred-close handles) remain open with
batch oplocks.  A mount started with nouser_xattr and remounted with
user_xattr will then issue native killpriv EA opens on those handles while
holding CIFS_INODE_PENDING_WRITERS, reproducing the cifs_oplock_break()
self-deadlock.

Dropping the CIFS_MOUNT_NO_XATTR check here, or rejecting no_xattr changes =
in
smb3_verify_reconfigure_ctx(), would close this gap.

[Severity: Medium]
Is reading server->capabilities and server->posix_ext_version here safe
against concurrent negotiate, reconnect, or multichannel selection?

smb2_open_file() snapshots primary tcon->ses->server before SMB2_open()
selects a channel via cifs_pick_channel() or reconnects via smb2_reconnect(=
).
If SMB2_GLOBAL_CAP_LEASING is lost across a reconnect/replay or absent on t=
he
selected channel, SMB2_open_init() sends the stale SMB2_OPLOCK_LEVEL_BATCH =
on
the wire and re-exposes the killpriv EA deadlock.

Reading server->posix_ext_version without READ_ONCE() and
server->capabilities unlocked also races with SMB2_negotiate(), which updat=
es
them concurrently (using WRITE_ONCE() for posix_ext_version).  Moving this
check into SMB2_open_init() alongside the existing server->oplocks and
SMB2_GLOBAL_CAP_LEASING checks (after smb2_reconnect() on the selected
channel) with READ_ONCE(server->posix_ext_version) would avoid both the data
race and stale state.

[Severity: Medium]
Does forcing SMB2_OPLOCK_LEVEL_NONE on all data-writing opens silently break
durable/persistent handles and client caching?

SMB2_open_init() only calls add_durable_context() when *oplock =3D=3D
SMB2_OPLOCK_LEVEL_BATCH, so downgrading to SMB2_OPLOCK_LEVEL_NONE skips
durable and persistent handle creation and reconnect on every writable open,
even on mounts using persistenthandles or continuous availability.

smb2_set_oplock_level() also leaves cinode->oplock at 0 instead of
CIFS_CACHE_RHW_FLG, disabling read, write, handle, and byte-range lock
caching (for example, cifs_strict_readv() on O_RDWR handles falls back to
unbuffered netfs_unbuffered_read_iter()).  Addressing the reentrancy in the
write or EA path around CIFS_INODE_PENDING_WRITERS held across
file_remove_privs(), or reusing an open handle for EA queries, would avoid
stripping durable handles and caching from all writable opens.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216044006.VPVQ=
LxpsST65r7VJlvhaIw2EBxgopvfRtiy2MboG_CI@z?part=3D24
