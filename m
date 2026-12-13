Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797173223;
	b=QBjLcP0qxlWxyl8PK/+IJTgtX+c33gnHfgZ6eSZZzSXJH4EVdYoYDaLvpythH9IUVavH
	 D84DYGVcKnuTvwFJktiTmUCd6oe4NvK6JhWtYA4+/bi+Cv2YIAIJF7o7B/8QtvLpXxE/n
	 fq6keAVI+k92pTfm381oPxRgiGrnm6CtPGT4ADVIAtMIRxTdnI0Bx29N4GitHrrHoBo0d
	 XUSKtCgW3R+hiYHvf9n9yelGx6WHCi0zf48wQeqJMwckMPymXTRp1/CM62g4mzWJNRPvv
	 5hK23fjCnMYztX6mty6Cfc6zx0zmSWIj1pGm0LIoFu0PqAP50NWDsKBakyTKyrTlOpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797173223;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=znyKdMRAd6oCHOEtppwHyJis7hX+P0Qdk7nP1P/vyAE=;
	b=0tgesQweDXegIOdNJSJ/yWt7sDkHZKvPSBZcFChjhrOafREiOgkafShr5nq+0IvvRd1c
	 wsrCS97xlK4MMlaeUwTSakxkhjEk0jZ7fCpIcL10FwHHAEPM4/JDKFiCYu/5cv47vO+lG
	 qx2F4ebTzAUxdLa4tp13HiXr6dQbF108QiqYNRGqZo5QQYDd/4l4UA9slzJdcSAF68Zkn
	 AYJTX5Ht+bqTWdprob/z8BVicdgGvOM0s+QgUPUyfC+uLgLjWgkAa9HeKVLQFWaWcwkW/
	 DhGtbGPCgQWt+hD+d1Zmjln2Z+Eam3k3BbL6ibI6958xt/bY2uxUXb02Zbdyfm1hHYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UdzVltwG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8922606A689
	for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 14:47:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UdzVltwG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 389D31F01567;
	Sun, 13 Dec 2026 14:47:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797173223;
	bh=znyKdMRAd6oCHOEtppwHyJis7hX+P0Qdk7nP1P/vyAE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=UdzVltwG6j1CC6hUCKxoGvN70GYq0KlLMRxutPfsOGpOGvzaDitr0wrwSHfy5yY1K
	 XopOt1zlkOeHQnHvYlZ78q4mi5rRYmkR3HTPhlVPqW6il8JYPCrdBwQcsz7Av7ui3b
	 xeBAN4OhAV0rkVf39nxqYvTa2VBPGg4dstsuMMcDYs03Nh/kTiHhLt4dWE7doMLnIu
	 FYSqxwSGJfruMAidsfyzRSK+ZhQv8kig8AtNC8UZ3kaSiBaKLi+ZBlt20MMaGLGNXx
	 3sU3Oe1i/AFi3OqRdw4IwroFPJixhwmAHwFDvHzC0ABNk99K0KELKOBlRY3KFlfpOS
	 vrhpoTIrhfSjw==
Message-ID: <sashiko-outbox-266871@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] ksmbd: support SMB2 quotas through mountd
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namjae Jeon" <linkinjeon@kernel.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261213142718.10223-1-linkinjeon@kernel.org>
References: <20261213142718.10223-1-linkinjeon@kernel.org>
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
Date: Sun, 13 Dec 2026 14:47:02 +0000

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [Medium] ksmbd: quota SID/UID conversions ignore mount idmapping
- [Medium] ksmbd: non-root SMB users can query and enumerate all
  filesystem user quotas
- [Medium] ksmbd: quota handles collide in ksmbd_lookup_fd_cguid() with
  zero GUIDs
- [Medium] ksmbd: quota_probe_lock held across IPC probe in
  FS_ATTRIBUTE_INFORMATION
- [Medium] ksmbd: single-entry quota Netlink ABI forces up to 128 IPC
  round trips
- [Medium] ksmbd: d_path() in ksmbd_ipc_quota_alloc() omits
  scoped_with_init_fs()
- [Medium] ksmbd: smb2_close() exposes share root directory attributes
  for quota handles
- [Medium] ksmbd: ipc_msg_send_request_timeout() returns raced
  entry.response on error
- [Medium] ksmbd: global mutex ipc_daemon_lock serializes all IPC sends
  and checks
- [Low] ksmbd: smb2_get_info_quota() allows StartSid with non-zero
  SidListLength
- [Low] ksmbd: smb2_get_info_quota() mutates quota cursor before IPC and
  iov pin
- [Low] ksmbd: ksmbd_inode_free() takes inode_hash_lock for unhashed
  quota inodes
--

commit f6e2312eb15f91ad181fd9bbc6252ae4a949a9b9
Author: Namjae Jeon <linkinjeon@kernel.org>

ksmbd: support SMB2 quotas through mountd

This commit adds SMB2 user quota query, enumeration, volume quota state,
and limit update support to ksmbd via new Generic Netlink IPC messages to
ksmbd.mountd.  It also runs SMB writes and copy/clone IOCTLs under the
open file's credentials, drops CAP_SYS_RESOURCE for non-root users, and
maps EDQUOT to STATUS_QUOTA_EXCEEDED.

> diff --git a/fs/smb/server/ksmbd_netlink.h b/fs/smb/server/ksmbd_netlink.h
> index d47ac9237bdcb..1446466e95236 100644
> --- a/fs/smb/server/ksmbd_netlink.h
> +++ b/fs/smb/server/ksmbd_netlink.h

[ ... ]

> +struct ksmbd_quota_request {
> +	__u32	handle;
> +	__u32	command;
> +	__u64	cookie;
> +	__u64	session_id;
> +	__u64	connect_id;
> +	__u64	ino;
> +	__s64	threshold;
> +	__s64	limit;
> +	__u32	uid;
> +	__u32	dev_major;
> +	__u32	dev_minor;
> +	__s32	fsid[2];
> +	__u32	reserved[16];
> +	__u32	path_len;
> +	__s8	path[];
> +};
> +
> +struct ksmbd_quota_response {
> +	__u32	handle;
> +	__s32	status;
> +	__u64	cookie;
> +	__u64	used;
> +	__s64	threshold;
> +	__s64	limit;
> +	__u32	uid;
> +	__u32	flags;		/* Flags are used only with GET_STATE (KSMBD_QUOTA_STATE_=
*). */
> +	__u32	reserved[16];
> +};

[Severity: Medium]
Should the new quota Netlink ABI support batched entries instead of a
single UID per message?

Because struct ksmbd_quota_request and struct ksmbd_quota_response carry
only one UID record, smb2_get_info_quota() and smb2_set_info_quota() issue
up to 128 sequential synchronous Netlink round trips per SMB2 request,
re-copying the share path and contending on genl_mutex, ipc_daemon_lock,
and ipc_msg_table_lock on every iteration while holding fp->quota_lock.
Once released, this Netlink message layout becomes permanent uAPI, locking
in the O(N) round-trip overhead for quota enumeration and batch updates.

[ ... ]

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index 876b15ac990a9..2c8103122bdaa 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c

[ ... ]

> +	fp =3D ksmbd_open_quota_fd(work, filp);
> +	if (IS_ERR(fp)) {
> +		rc =3D PTR_ERR(fp);
> +		fp =3D NULL;
> +		fput(filp);
> +		goto out;
> +	}
> +	ksmbd_open_durable_fd(fp);
> +	if (!has_file_id(fp->persistent_id)) {
> +		rc =3D -ENOMEM;
> +		goto out;
> +	}

[Severity: Medium]
Can quota handles collide with durable v2 creates in
ksmbd_lookup_fd_cguid()?

smb2_open_quota() inserts fp into global_ft.idr via
ksmbd_open_durable_fd(fp) while leaving fp->client_guid and
fp->create_guid all zero.  When durable handles are enabled,
ksmbd_lookup_fd_cguid() scans global_ft.idr without skipping fp->is_quota,
so another client that negotiates an all-zero ClientGUID and sends a DH2Q
context with an all-zero CreateGuid matches the quota handle in
parse_durable_handle_context() and gets STATUS_DUPLICATE_OBJECTID,
leaking whether another session has a quota handle open.  Skipping
fp->is_quota in ksmbd_lookup_fd_cguid() would prevent the collision.

[ ... ]

> +/* Linux user quotas can name local users through the server or Unix SID=
. */
> +static int smb2_quota_sid_to_uid(const u8 *buf, u32 len, u32 *uid)
> +{
> +	const struct smb_sid *sid =3D (const struct smb_sid *)buf;
> +	struct smb_sid expected;
> +	u32 id;
> +
> +	if (smb2_quota_sid_len(buf, len) !=3D len)
> +		return -EINVAL;
> +	if (!sid->num_subauth)
> +		return -ENOENT;
> +	id =3D le32_to_cpu(sid->sub_auth[sid->num_subauth - 1]);
> +	if (id =3D=3D U32_MAX)
> +		return -ENOENT;
> +	if (server_conf.domain_sid.num_subauth < SID_MAX_SUB_AUTHORITIES) {
> +		id_to_sid(id, SIDOWNER, &expected);
> +		if (expected.num_subauth =3D=3D sid->num_subauth &&
> +		    !memcmp(&expected, sid, len)) {
> +			*uid =3D id;
> +			return 0;
> +		}
> +	}

[Severity: Medium]
Should quota SID-to-UID conversions translate through
file_mnt_idmap(fp->filp)?

Unlike sid_to_id() and find_file_posix_info(), smb2_quota_sid_to_uid()
passes the raw wire RID straight to ksmbd.mountd as a filesystem UID, and
scan mode in smb2_get_info_quota() encodes raw on-disk dq.uid values
directly into SIDs.  On an idmapped mount, SMB2 quota updates modify
limits for the wrong host UID instead of the on-disk UID charged by the
filesystem, and quota queries expose unmapped host UIDs while
misreporting mapped users' quotas.

[ ... ]

> +static int smb2_check_quota_access(struct ksmbd_work *work,
> +				   struct ksmbd_file *fp, bool write)
> +{
> +	if (!fp->is_quota)
> +		return -EBADF;
> +	if (!ksmbd_user_authenticated(work->sess->user) ||
> +	    test_tree_conn_flag(work->tcon, KSMBD_TREE_CONN_FLAG_GUEST_ACCOUNT)=
 ||
> +	    !(fp->daccess & (write ? FILE_WRITE_DATA_LE : FILE_READ_DATA_LE)))
> +		return -EACCES;
> +	if (write && (user_uid(work->sess->user) ||
> +		      !uid_eq(fp->filp->f_cred->fsuid, GLOBAL_ROOT_UID)))
> +		return -EACCES;
> +	return 0;
> +}

[Severity: Medium]
Should non-root SMB users be prevented from querying and enumerating other
users' quotas?

smb2_check_quota_access() only checks for UID 0 when write is true, so any
authenticated non-root user on a share can pass arbitrary UIDs to
KSMBD_QUOTA_GET or enumerate all host UIDs via KSMBD_QUOTA_GET_NEXT
through privileged ksmbd.mountd.  This bypasses Linux's
check_quotactl_permission() boundary and discloses other users' disk usage
and quota limits.

[ ... ]

> +	list_len =3D le32_to_cpu(query->SidListLength);
> +	start_len =3D le32_to_cpu(query->StartSidLength);
> +	start_off =3D le32_to_cpu(query->StartSidOffset);
> +	if (list_len) {
> +		if (list_len !=3D in_len - sizeof(*query) ||
> +		    smb2_quota_check_list(query->SidBuffer, list_len, false)) {
> +			rc =3D -EINVAL;
> +			goto out_fd;
> +		}
> +	} else if (start_len || start_off) {

[Severity: Low]
Should this branch also reject non-zero start_len or start_off?

Per MS-SMB2 2.2.37.1 and 3.3.5.20.3, SidListLength and StartSid are
mutually exclusive and requests setting both must fail with
STATUS_INVALID_PARAMETER, whereas this check silently accepts them as an
explicit-list query.

[ ... ]

> +		} else {
> +			if (query->RestartScan)
> +				fp->current_quota_id =3D 0;
> +			next_id =3D fp->current_quota_id;
> +		}

[ ... ]

> +out_scan:
> +	if (scan) {
> +		if (!rc)
> +			fp->current_quota_id =3D next_id;
> +		mutex_unlock(&fp->quota_lock);
> +	}
> +	if (rc)
> +		goto out_fd;
> +	if (!used) {
> +		rsp->hdr.Status =3D STATUS_NO_MORE_ENTRIES;
> +		rsp->OutputBufferOffset =3D 0;
> +		rsp->OutputBufferLength =3D 0;
> +		rsp->Buffer[0] =3D 0;
> +	} else {
> +		rsp->OutputBufferLength =3D cpu_to_le32(used);
> +	}
> +	rc =3D ksmbd_iov_pin_rsp(work, rsp,
> +			   offsetof(struct smb2_query_info_rsp, Buffer) +
> +			   max_t(u32, used, 1));

[Severity: Low]
Can error paths leave fp->current_quota_id corrupted here?

Setting fp->current_quota_id =3D 0 directly on RestartScan clobbers the
previous cursor if the subsequent ksmbd_ipc_quota_request() fails; using
next_id =3D query->RestartScan ? 0 : fp->current_quota_id avoids mutating
the handle before the scan succeeds.  In addition, out_scan commits
fp->current_quota_id before ksmbd_iov_pin_rsp(), which can fail with
-ENOMEM in ksmbd_reserve_iov() for compound responses and leave the cursor
advanced past entries the client never received.

[ ... ]

> diff --git a/fs/smb/server/transport_ipc.c b/fs/smb/server/transport_ipc.c
> index f2335145edafb..fe377fbcf8179 100644
> --- a/fs/smb/server/transport_ipc.c
> +++ b/fs/smb/server/transport_ipc.c

[ ... ]

>  	genlmsg_end(skb, nlh);
> +	mutex_lock(&ipc_daemon_lock);
> +	if (!ksmbd_tools_pid) {
> +		ret =3D -EINVAL;
> +		goto out_unlock;
> +	}
> +	if (msg->type =3D=3D KSMBD_EVENT_QUOTA_REQUEST) {
> +		struct ksmbd_quota_request *req =3D (void *)msg->payload;
> +		unsigned int features =3D KSMBD_IPC_FEATURE_QUOTA;
> +
> +		if (req->command =3D=3D KSMBD_QUOTA_GET_STATE)
> +			features |=3D KSMBD_IPC_FEATURE_QUOTA_STATE;
> +		if ((ksmbd_tools_features & features) !=3D features) {
> +			ret =3D -EOPNOTSUPP;
> +			goto out_unlock;
> +		}
> +	}
>  	ret =3D genlmsg_unicast(&init_net, skb, ksmbd_tools_pid);
> +	mutex_unlock(&ipc_daemon_lock);

[Severity: Medium]
Does taking exclusive ipc_daemon_lock across genlmsg_unicast() serialize
all ksmbd IPC traffic unnecessarily?

Every outgoing Netlink message across all workers, every feature or
generation check on FS_ATTRIBUTE_INFORMATION, and every incoming quota
reply in handle_generic_event() (which holds ipc_daemon_lock under global
genl_mutex across handle_response() and kvzalloc()) now contends on this
single global mutex.  Using an rw_semaphore with down_read() for sends,
feature checks, and replies and down_write() only on daemon startup or
reset would preserve daemon-replacement serialization without serializing
concurrent workers.

[ ... ]

>  	down_write(&ipc_msg_table_lock);
>  	entry.handle =3D handle;
>  	hash_add(ipc_msg_table, &entry.ipc_table_hlist, entry.handle);
>  	up_write(&ipc_msg_table_lock);
> =20
> -	ret =3D ipc_msg_send(msg);
> +	ret =3D ipc_request_status(work);
> +	if (!ret)
> +		ret =3D time_after_eq(jiffies, deadline) ? -ETIMEDOUT :
> +			ipc_msg_send(msg);
>  	if (ret) {
>  		down_write(&ipc_msg_table_lock);
>  		goto out;
>  	}

[ ... ]

>  out:
>  	hash_del(&entry.ipc_table_hlist);
>  	up_write(&ipc_msg_table_lock);
> +	*error =3D ret;
>  	return entry.response;
>  }

[Severity: Medium]
Can ipc_msg_send_request_timeout() return a raced entry.response when the
pre-send check or ipc_msg_send() fails?

CPU0                                    CPU1
ipc_msg_send_request_timeout()
  hash_add(ipc_msg_table, ...)
  up_write(&ipc_msg_table_lock)
                                        handle_response()
                                          entry->response =3D kvzalloc(...)
  ret =3D ipc_request_status(work)
  /* or deadline / ipc_msg_send fails */
  down_write(&ipc_msg_table_lock)
  goto out;
  return entry.response;                <-- unvalidated buffer / masks ret

Jumping directly to out: skips both ipc_validate_msg() and freeing
entry.response.  For non-quota callers via ipc_msg_send_request() this
returns an unvalidated heap buffer despite the send failure, and for
ksmbd_ipc_quota_request() the non-NULL reply causes the caller to discard
*error (-ECANCELED, -ESHUTDOWN, -ETIMEDOUT, or -EOPNOTSUPP).  Moving the
pre-send checks before hash_add() and freeing entry.response (and setting
it to NULL) on the error path avoids both issues.

[ ... ]

> +	buf =3D kmalloc(KSMBD_QUOTA_MAX_PATH, KSMBD_DEFAULT_GFP);
> +	if (!buf)
> +		return ERR_PTR(-ENOMEM);
> +	path =3D d_path(target, buf, KSMBD_QUOTA_MAX_PATH);

[Severity: Medium]
Does this d_path() call need scoped_with_init_fs()?

ksmbd workers run with current->fs set to init_fs (nullfs), unlike
share_config_resolve_path() which runs under scoped_with_init_fs().  When
userspace_init_fs->root differs from the mount-namespace root (for
example when PID 1 is chrooted), d_path() walks past
userspace_init_fs->root and sends a path that ksmbd.mountd cannot
resolve, breaking all quota operations.

[ ... ]

> +int ksmbd_ipc_quota_probe(struct ksmbd_work *work)
> +{
> +	struct ksmbd_share_config *share =3D work->tcon->share_conf;
> +	struct ksmbd_quota_request *req;
> +	struct ksmbd_quota_response resp;
> +	u64 generation;
> +	int ret;
> +
> +	ret =3D ipc_request_status(work);
> +	if (ret)
> +		return ret;
> +	mutex_lock(&share->quota_probe_lock);
> +	generation =3D ipc_quota_generation();
> +	if (!generation) {
> +		ret =3D -EOPNOTSUPP;
> +		goto out;
> +	}
> +	if (share->quota_probe_cached &&
> +	    share->quota_probe_generation =3D=3D generation &&
> +	    time_before(jiffies, share->quota_probe_expires)) {
> +		ret =3D share->quota_probe_status;
> +		goto out;
> +	}
> +
> +	req =3D ksmbd_ipc_quota_alloc(work, &share->vfs_path);
> +	if (IS_ERR(req)) {
> +		ret =3D PTR_ERR(req);
> +	} else {
> +		req->command =3D KSMBD_QUOTA_PROBE;
> +		ret =3D ksmbd_ipc_quota_request(work, req, &resp,
> +					     jiffies + KSMBD_QUOTA_PROBE_TIMEOUT);
> +		kfree(req);
> +	}

[Severity: Medium]
Can holding share->quota_probe_lock across the Netlink IPC round trip
stall concurrent FS_ATTRIBUTE_INFORMATION queries?

smb2_get_info_filesystem() calls ksmbd_ipc_quota_probe() on every
FS_ATTRIBUTE_INFORMATION request, taking share->quota_probe_lock and
global ipc_daemon_lock even on cache hits or when quota IPC is disabled.
On a cache miss, concurrent workers on the same share block
uninterruptibly on share->quota_probe_lock for up to
KSMBD_QUOTA_PROBE_TIMEOUT (2s) without responding to SMB2_CANCEL or
disconnects, and if the probing worker is cancelled the result is not
cached, causing queued waiters to issue back-to-back probes.

[ ... ]

> diff --git a/fs/smb/server/vfs_cache.c b/fs/smb/server/vfs_cache.c
> index 6d237a304195b..c64949aec5954 100644
> --- a/fs/smb/server/vfs_cache.c
> +++ b/fs/smb/server/vfs_cache.c

[ ... ]

> +	/* Quota handles do not share delete or oplock state with the directory=
. */
> +	if (fp->is_quota)
> +		return ci;

[Severity: Low]
Does closing a quota handle still take global write_lock(&inode_hash_lock)
even though its ksmbd_inode was never hashed?

ksmbd_inode_free() calls ksmbd_inode_unhash(ci) unconditionally, bouncing
inode_hash_lock against concurrent smb2_open() readers on every quota
handle close.  Guarding ksmbd_inode_unhash() with
if (!hlist_unhashed(&ci->m_hash)) avoids the lock for quota inodes.

[ ... ]

> +	hdr =3D work->next_smb2_rcv_hdr_off ? ksmbd_req_buf_next(work) :
> +		smb_get_msg(work->request_buf);
> +	switch (hdr->Command) {
> +	case SMB2_CLOSE:
> +		return true;

[Severity: Medium]
Does allowing SMB2_CLOSE on quota handles cause smb2_close() to return the
share root directory's attributes?

When SMB2_CLOSE_FLAG_POSTQUERY_ATTRIB is set, smb2_close() runs
vfs_getattr() on fp->filp->f_path without checking fp->is_quota and copies
the share root directory's size, atime, and mtime into the response,
contradicting the zeroed sizes and timestamps returned by
smb2_open_quota().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213142718.1022=
3-1-linkinjeon@kernel.org?part=3D1
