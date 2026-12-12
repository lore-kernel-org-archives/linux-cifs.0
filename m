Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797038401;
	b=BR4UEe9JHgDtd/N83j4VgUv4APhgTNe4N1DVhPCGA8RcdQuJkTUfcdZjt1jPS5BJQ4Iw
	 JjIdEzD6Zw1c0+OtY9N8oum76JXNR0RvIlht0WlmXUOOZeogi998Gd2hCSMoy88WumJd7
	 hoKNI7iYZjwNbMjlyxMT0tzvceNIwFcwGC632vAd5HWaeOYTT14DH1g61WSeTZq174v+l
	 L7s5ubAhrXEw/fUzh9QVpIHEUNGmrgJKOreSP87sRoNY2ri1MvvtihXPN5o8Cx1VQ3Cxm
	 kZzpYSmqXQnVYPPGburWaxE7+tfJKYgFWe2jQqVVQG9c30n7AWEYm+iCSc1Z/DGFTpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797038401;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DIuJ1ihjWAa8/p9dgqz7sVcqILqV9txUCRYyZo8ilYY=;
	b=dexspxUHXtFk94+h3cAVtJp2AZwDZvNpQiCShUgLrDunHiVudEnnBgQmH+hvn8gFC0yR
	 rRhXIeVC21ftS53Uvt7QNfXQX7QvWprPLQ413GE5aZYuBPWZDxVifZ2CtiLFS2tJIL7x1
	 gZKaFjXA/fkJBmA0hIdKCKakMI8jDR4I5xKpbUC9ZcuK90pAfjdUtYYQF4B4HEkJOcFKo
	 lpXPDHjmuulZHDNrMZsGIxnRTNkTxi0ivOIsuCqNbAga74GPzUjObwx4coAxof+DVToki
	 CgQ43OT+G0bN512Ak11K7lnxWU0yQDeFkF5TqxtKpKQQBrX9lFy8eADtQEAFUeE/Nnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f1wSM+GC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EF01606A31D
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 01:20:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f1wSM+GC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3C911F00936;
	Sat, 12 Dec 2026 01:20:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797038400;
	bh=DIuJ1ihjWAa8/p9dgqz7sVcqILqV9txUCRYyZo8ilYY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=f1wSM+GCc8yvVACZeFIZ9u6MOk4kiVozxzbbZUFlV4koWQyayQ5dS83Z4f9k2G+ya
	 9OcLcrEd4gF65LME8SxI8xkV5wUB/8SMQ2qs0L4CQwZf4EuiFv3aECex5fYqfsww3V
	 bxw3V5o7wPOHrEUKZoa321aACpA3CP8e3iSTcJppmcwTajlw5dQSELhGuFr7MZG9cj
	 3vXjd/+kKvFn88m84gWzWs+NdDL4wMywKAfhl7hVUx4vJK/7V1XvS7hzsEVVd7Fva5
	 jCGTYO/IbWLHawPmkhj8jeex/JPIfzKNUaFZM8jrFvmOsaumNR5UdPBtZfNPIsm06b
	 ssMFAWPMYyhjA==
Message-ID: <sashiko-outbox-264859@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ksmbd: support SMB2 quotas through mountd
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namjae Jeon" <linkinjeon@kernel.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261212005613.37179-1-linkinjeon@kernel.org>
References: <20261212005613.37179-1-linkinjeon@kernel.org>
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
Date: Sat, 12 Dec 2026 01:19:59 +0000

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [High] ksmbd: missing quota handle, guest, and access checks in quota
  info handlers
- [High] ksmbd: missing credential override in copy/clone IOCTLs
  bypasses disk quotas
- [Medium] ksmbd: truncated 72-byte response for STATUS_NO_MORE_ENTRIES
  in quota query
- [Medium] ksmbd: incomplete EDQUOT to STATUS_QUOTA_EXCEEDED mapping
  across SMB2 paths
- [Medium] ksmbd: stale current_quota_id cursor after empty StartSid
  quota scan
- [Medium] ksmbd: quota handles in global_ft not skipped during
  non-POSIX open checks
- [Medium] ksmbd: data races and non-atomic ordering on ksmbd_tools_pid
  and features
- [Medium] ksmbd: uncached 30s quota IPC probe in
  smb2_get_info_filesystem()
- [Medium] ksmbd: unbatched quota IPC loops lack cancel and disconnect
  checks
- [Low] ksmbd: sign extension reading signed reserved[0] into
  ksmbd_tools_features
- [Low] ksmbd: ksmbd_tools_features published before ksmbd_tools_pid on
  startup
- [Low] ksmbd: unlocked reads of fp->volatile_id in smb2_open_quota()
--

commit 56a8271ad06050113620ff9d12cd56a1e93528e7
Author: Namjae Jeon <linkinjeon@kernel.org>

ksmbd: support SMB2 quotas through mountd

This commit adds SMB2 user quota queries, enumeration, and limit updates
through ksmbd.mountd over Generic Netlink, negotiated via startup feature
flags. It also runs SMB writes under the open file's credentials while
dropping CAP_SYS_RESOURCE for non-root users so native disk quotas apply.

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index 876b15ac990a9..dc9ad311c2463 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c

[ ... ]

> @@ -4686,6 +4688,132 @@ static int smb2_handle_app_instance_id(struct ksm=
bd_work *work,
>  	return ksmbd_close_fd_app_instance_id(work, old_fp, closed);
>  }
> =20
> +static int smb2_open_quota(struct ksmbd_work *work)
> +{

[ ... ]

> +	rsp->PersistentFileId =3D fp->persistent_id;
> +	rsp->VolatileFileId =3D fp->volatile_id;
> +	smb2_complete_request_open(work);
> +	rc =3D ksmbd_update_fstate(&work->sess->file_table, fp, FP_INITED);
> +	if (rc =3D=3D -ENOENT)
> +		rsp->hdr.Status =3D STATUS_NETWORK_NAME_DELETED;
> +	if (!rc) {
> +		work->request_open =3D fp;
> +		work->request_open_chseq =3D smb3_hdr_channel_sequence(&req->hdr);
> +	}
> +	if (!rc)
> +		rc =3D ksmbd_iov_pin_rsp(work, rsp,
> +				       offsetof(struct smb2_create_rsp, Buffer));
> +out:
> +	if (rc) {
> +		if (fp) {
> +			if (work->request_open =3D=3D fp) {
> +				ksmbd_close_fd(work, fp->volatile_id);
> +				smb2_complete_request_open(work);
> +			} else {
> +				ksmbd_fd_put(work, fp);
> +			}
> +		}

[Severity: Low]
Can these unlocked reads of fp->volatile_id race with concurrent teardown?

Every writer of fp->volatile_id (__open_id(), ksmbd_close_fd(), and
__close_file_table_ids()) updates it under write_lock(&ft->lock). After
ksmbd_open_quota_fd() inserts fp into work->sess->file_table.idr, a
concurrent tree disconnect or logoff can clear fp->volatile_id while
smb2_open_quota() reads it:

CPU0                              CPU1
smb2_open_quota()                 smb2_tree_disconnect()
  ksmbd_open_quota_fd()             __close_file_table_ids()
                                      write_lock(&ft->lock)
  rsp->VolatileFileId =3D
    fp->volatile_id;                  fp->volatile_id =3D KSMBD_NO_FID;
    <-- data race                     write_unlock(&ft->lock)

The same race happens in the error unwind path if ksmbd_iov_pin_rsp() fails
with -ENOMEM in a compound request after FP_INITED is published, where
ksmbd_close_fd(work, fp->volatile_id) also closes by numeric ID without
matching fp under ft->lock. Capturing the volatile ID under ft->lock (or
pinning the response before publishing FP_INITED) and closing by pointer
match would avoid both races.

[ ... ]

> @@ -8523,6 +8660,13 @@ static int smb2_get_info_filesystem(struct ksmbd_w=
ork *work,
>  		if (!(fa.fsx_xflags & FS_XFLAG_CASENONPRESERVING))
>  			attrs |=3D FILE_CASE_PRESERVED_NAMES;
> =20
> +		quota_req =3D ksmbd_ipc_quota_alloc(work, &path);
> +		if (!IS_ERR(quota_req)) {
> +			quota_req->command =3D KSMBD_QUOTA_PROBE;
> +			if (!ksmbd_ipc_quota_request(quota_req, &quota_resp))
> +				attrs |=3D FILE_VOLUME_QUOTAS;
> +			kfree(quota_req);
> +		}

[Severity: Medium]
Should FS_ATTRIBUTE_INFORMATION run an uncached 30-second quota IPC probe on
every query?

Because ksmbd_ipc_quota_alloc() only checks the daemon-global
KSMBD_IPC_FEATURE_QUOTA flag, every FS_ATTRIBUTE_INFORMATION call (including
on non-quota shares) now repeats vfs_statfs(), allocates multiple buffers,
and waits synchronously for a KSMBD_QUOTA_PROBE reply with a 30 * HZ timeou=
t.
All replies also serialize globally on genl_lock() (parallel_ops is unset)
and the upgraded down_write(&ipc_msg_table_lock) in handle_response().

If ksmbd.mountd is stalled on a frozen filesystem during a quota update,
routine volume attribute queries and client mounts will block ksmbd-io
workers for up to 30 seconds just to omit FILE_VOLUME_QUOTAS. Caching the
probe result per share/filesystem or using a shorter timeout for read-only
probes would avoid this regression.

[ ... ]

> @@ -8838,6 +8991,309 @@ static int smb2_get_info_sec(struct ksmbd_work *w=
ork,
>  	return rc;
>  }

[ ... ]

> +static int smb2_get_info_quota(struct ksmbd_work *work,
> +			       struct smb2_query_info_req *req,
> +			       struct smb2_query_info_rsp *rsp)
> +{

[ ... ]

> +	if (req->hdr.Flags & SMB2_FLAGS_RELATED_OPERATIONS &&
> +	    !has_file_id(req->VolatileFileId))
> +		fp =3D ksmbd_lookup_fd_slow(work, work->compound_fid,
> +					  work->compound_pfid);
> +	else
> +		fp =3D ksmbd_lookup_fd_slow(work, req->VolatileFileId,
> +					  req->PersistentFileId);
> +	if (!fp) {
> +		rc =3D -ENOENT;
> +		rsp->hdr.Status =3D STATUS_FILE_CLOSED;
> +		goto out_status;
> +	}
> +	ipc_req =3D ksmbd_ipc_quota_alloc(work, &fp->filp->f_path);

[Severity: High]
Does smb2_get_info_quota() allow guest users and non-quota handles to bypass
the access checks in smb2_open_quota()?

__sanity_check() in fs/smb/server/vfs_cache.c returns true unconditionally
when !fp->is_quota, and smb2_get_info_quota() never checks fp->is_quota,
guest or anonymous session/tree flags, or fp->daccess. An unauthenticated
guest client on a guest-enabled share can open the share root or any file
and send SMB2_QUERY_INFO(SMB2_O_INFO_QUOTA) to enumerate all local Unix
UIDs, SIDs, disk usage, and quota limits on the volume.

Similarly, smb2_set_info_quota() only checks user_uid(work->sess->user) !=
=3D 0
and omits checks on fp->is_quota, write access in fp->daccess,
KSMBD_TREE_CONN_FLAG_GUEST_ACCOUNT, and work->tcon->share_conf->force_uid,
allowing a UID-0 session to modify volume quotas through a read-only regular
file handle or a share mapped to a non-root force_uid.

[ ... ]

> +	while (true) {
> +		if (explicit_list) {
> +			const struct smb2_get_quota_info *item =3D
> +				(const void *)(list + pos);

[ ... ]

> +			if (!rc) {
> +				ipc_req->command =3D KSMBD_QUOTA_GET;
> +				ipc_req->uid =3D uid;
> +				rc =3D ksmbd_ipc_quota_request(ipc_req, &dq);
> +				if (rc =3D=3D -ENOENT)
> +					rc =3D 0;

[ ... ]

> +		} else {
> +			if (next_id =3D=3D U32_MAX)
> +				break;
> +			if (ALIGN(used, 8) + sizeof(struct smb2_file_quota_info) +
> +			    sid_len > max_len)
> +				break;
> +			ipc_req->command =3D KSMBD_QUOTA_GET_NEXT;
> +			ipc_req->uid =3D next_id;
> +			rc =3D ksmbd_ipc_quota_request(ipc_req, &dq);

[Severity: Medium]
Can an authenticated client pin a ksmbd-io worker and stall connection
teardown for minutes via this unbatched quota IPC loop?

With the default 4 MiB max_trans_size, a single SMB2_QUERY_INFO request
repeating a 16-byte Unix SID in explicit_list mode triggers up to 74,898
synchronous netlink round-trips to ksmbd.mountd (and scan mode or
smb2_set_info_quota() can loop over tens of thousands of entries too),
taking genl_lock() and down_write(&ipc_msg_table_lock) on each iteration
while holding fp->quota_lock in scan mode.

Neither loop checks ksmbd_conn_exiting(), ksmbd_conn_releasing(), or
KSMBD_WORK_CANCELLED between iterations, and wait_event_interruptible_timeo=
ut()
uses a 30-second timeout on a kworker thread. After a client disconnects,
ksmbd_conn_handler_loop() blocks uninterruptibly waiting for conn->r_count
to drop to zero until the loop finishes, which also stalls server reset or
shutdown. Checking disconnect/cancellation between iterations and batching
or capping entries per IPC message would prevent these teardown stalls.

[ ... ]

> +out_scan:
> +	if (scan) {
> +		if (!rc && used)
> +			fp->current_quota_id =3D next_id;
> +		mutex_unlock(&fp->quota_lock);
> +	}

[Severity: Medium]
Does an empty StartSid scan leave fp->current_quota_id stale?

When start_len is non-zero and StartSid matches the highest existing quota
UID, next_id is set to uid + 1 and the first KSMBD_QUOTA_GET_NEXT call
returns -ENOENT, breaking out of the loop with rc =3D=3D 0 and used =3D=3D =
0.
Because updating fp->current_quota_id is gated on used !=3D 0, a follow-up
continuation scan (RestartScan =3D=3D 0, no StartSid) on the same handle
restarts from the stale cursor instead of returning STATUS_NO_MORE_ENTRIES.

> +	if (rc)
> +		goto out_fd;
> +	if (!used) {
> +		rsp->hdr.Status =3D STATUS_NO_MORE_ENTRIES;
> +		rsp->OutputBufferOffset =3D 0;
> +		rsp->OutputBufferLength =3D 0;
> +	} else {
> +		rsp->OutputBufferLength =3D cpu_to_le32(used);
> +	}
> +	rc =3D ksmbd_iov_pin_rsp(work, rsp,
> +			   offsetof(struct smb2_query_info_rsp, Buffer) + used);

[Severity: Medium]
Is this response truncated to 72 bytes when used =3D=3D 0?

smb2_query_info() sets rsp->StructureSize to 9, which requires a minimum
73-byte PDU (64-byte header, 8-byte fixed body, and at least 1 buffer byte).
When used =3D=3D 0, offsetof(struct smb2_query_info_rsp, Buffer) + used pins
only 72 bytes; unlike smb2_query_dir(), it does not zero rsp->Buffer[0] and
pin offsetof(..., Buffer) + 1, so strict SMB2 clients reject the response as
malformed when quota enumeration completes.

[ ... ]

> @@ -9831,6 +10387,21 @@ int smb2_set_info(struct ksmbd_work *work)
>  		rsp->hdr.Status =3D STATUS_INVALID_HANDLE;
>  	else if (rc =3D=3D -EEXIST)
>  		rsp->hdr.Status =3D STATUS_OBJECT_NAME_COLLISION;
> +	else if (req->InfoType =3D=3D SMB2_O_INFO_QUOTA && !rsp->hdr.Status) {
> +		if (rc =3D=3D -EOPNOTSUPP || rc =3D=3D -ENOSYS ||
> +		    rc =3D=3D -ESRCH)
> +			rsp->hdr.Status =3D STATUS_NOT_SUPPORTED;
> +		else if (rc =3D=3D -ENOMEM)
> +			rsp->hdr.Status =3D STATUS_INSUFFICIENT_RESOURCES;
> +		else if (rc =3D=3D -EDQUOT)
> +			rsp->hdr.Status =3D STATUS_QUOTA_EXCEEDED;
> +		else if (rc =3D=3D -EROFS)
> +			rsp->hdr.Status =3D STATUS_MEDIA_WRITE_PROTECTED;
> +		else if (rc =3D=3D -ETIMEDOUT)
> +			rsp->hdr.Status =3D STATUS_IO_TIMEOUT;
> +		else
> +			rsp->hdr.Status =3D STATUS_UNEXPECTED_IO_ERROR;
> +	}
>  	else if (rsp->hdr.Status =3D=3D 0 || rc =3D=3D -EOPNOTSUPP)
>  		rsp->hdr.Status =3D STATUS_INVALID_INFO_CLASS;

[Severity: Medium]
Should -EDQUOT be mapped to STATUS_QUOTA_EXCEEDED for all SMB2_SET_INFO
types, as well as smb2_open() and fsctl_copychunk()?

Because rc =3D=3D -EDQUOT is nested inside req->InfoType =3D=3D SMB2_O_INFO=
_QUOTA,
quota failures on SMB2_O_INFO_FILE (such as FILE_ALLOCATION_INFORMATION or
FILE_FULL_EA_INFORMATION) and SMB2_O_INFO_SECURITY fall through to
STATUS_INVALID_INFO_CLASS. Likewise, smb2_open() and fsctl_copychunk() do
not map -EDQUOT and return STATUS_UNEXPECTED_IO_ERROR instead.

Also, the else if (rc =3D=3D -ENOMEM) branch inside the SMB2_O_INFO_QUOTA b=
lock
is unreachable dead code because rc =3D=3D -ENOMEM is already handled earli=
er in
the same if-else chain.

[ ... ]

> diff --git a/fs/smb/server/transport_ipc.c b/fs/smb/server/transport_ipc.c
> index f2335145edafb..cca86c137e536 100644
> --- a/fs/smb/server/transport_ipc.c
> +++ b/fs/smb/server/transport_ipc.c

[ ... ]

> @@ -441,6 +479,8 @@ static int handle_startup_event(struct sk_buff *skb, =
struct genl_info *info)
>  		server_queue_ctrl_init_work();
>  	}
> =20
> +	WRITE_ONCE(ksmbd_tools_features, ((struct ksmbd_startup_request *)
> +		   nla_data(info->attrs[KSMBD_EVENT_STARTING_UP]))->reserved[0]);

[Severity: Low]
Will reading signed reserved[0] into ksmbd_tools_features sign-extend bit 7?

In struct ksmbd_startup_request, reserved[462] is declared as signed __s8.
Assigning reserved[0] directly into unsigned int ksmbd_tools_features
sign-extends 0x80 to 0xffffff80U, falsely setting bits 8..31 once bit 7 is
defined. Carving out an unsigned field (as done for request_wq_mode) or
casting to u8 would avoid this.

>  	ksmbd_tools_pid =3D info->snd_portid;
>  	ipc_update_last_active();

[Severity: Low]
Can publishing ksmbd_tools_features before ksmbd_tools_pid cause quota IPC
requests to fail or go to a stale daemon during startup or reconnect?

On initial startup (after server_queue_ctrl_init_work()) or daemon
reconnect, an SMB worker can see KSMBD_IPC_FEATURE_QUOTA before
ksmbd_tools_pid is updated:

CPU0                              CPU1
handle_startup_event()            ksmbd_ipc_quota_request()
  WRITE_ONCE(ksmbd_tools_features,
             ...)
                                    READ_ONCE(ksmbd_tools_features)
                                    ipc_msg_send()
                                      reads old ksmbd_tools_pid
                                      <-- -EINVAL or stale portid
  ksmbd_tools_pid =3D info->snd_portid;

handle_generic_event() can then also reject the new daemon's reply with
-EPERM if it checks READ_ONCE(ksmbd_tools_pid) before the store completes.

[ ... ]

> @@ -473,6 +513,9 @@ static int handle_generic_event(struct sk_buff *skb, =
struct genl_info *info)
> =20
>  	if (!ksmbd_ipc_validate_version(info))
>  		return -EINVAL;
> +	if (type =3D=3D KSMBD_EVENT_QUOTA_RESPONSE &&
> +	    info->snd_portid !=3D READ_ONCE(ksmbd_tools_pid))
> +		return -EPERM;

[Severity: Medium]
Are ksmbd_tools_pid and ksmbd_tools_features subject to data races and a
TOCTOU mismatch across daemon reconnect and reset?

handle_generic_event() reads READ_ONCE(ksmbd_tools_pid) without
startup_lock, while handle_startup_event(), __ipc_heartbeat(), and
ksmbd_ipc_soft_reset() write ksmbd_tools_pid with plain stores.
ipc_msg_send() also reads ksmbd_tools_pid twice without locks or READ_ONCE(=
),
so a concurrent reset can pass portid 0 to genlmsg_unicast().

In addition, ksmbd_ipc_quota_request() checks ksmbd_tools_features
separately from ipc_msg_send()'s read of ksmbd_tools_pid:

CPU0                              CPU1
ksmbd_ipc_quota_request()         handle_startup_event() (older daemon)
  READ_ONCE(ksmbd_tools_features)
  (sees QUOTA from old daemon)
                                    WRITE_ONCE(ksmbd_tools_features, 0)
                                    ksmbd_tools_pid =3D new_portid
  ipc_msg_send()
    genlmsg_unicast(..., new_portid)
    <-- quota request sent to
        non-quota daemon

This violates the compatibility contract with older ksmbd.mountd versions
and stalls the request until the 30-second timeout. Publishing the pid and
features together (or reading them under a shared lock/RCU snapshot) would
eliminate both the data races and the mismatch.

[ ... ]

> diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
> index 47681d3f3be2c..57174a01a2d5f 100644
> --- a/fs/smb/server/vfs.c
> +++ b/fs/smb/server/vfs.c

[ ... ]

> @@ -586,7 +587,9 @@ int ksmbd_vfs_write(struct ksmbd_work *work, struct k=
smbd_file *fp,
>  	/* Do we need to break any of a levelII oplock? */
>  	smb_break_all_levII_oplock(work, fp, 1);
> =20
> +	saved_cred =3D override_creds(filp->f_cred);
>  	err =3D kernel_write(filp, buf, count, pos);
> +	revert_creds(saved_cred);

[Severity: High]
Can a non-root SMB client bypass native disk quota hard limits using
server-side copy or extent-duplication IOCTLs?

ksmbd_vfs_write() overrides credentials to filp->f_cred so CAP_SYS_RESOURCE
is dropped and dquot's ignore_hardlimit() enforces hard quotas. However,
smb2_ioctl() runs under the kworker's root credentials (which retain
CAP_SYS_RESOURCE), and neither ksmbd_vfs_copy_file_ranges() (for
FSCTL_SRV_COPYCHUNK and FSCTL_SRV_COPYCHUNK_WRITE) nor the
FSCTL_DUPLICATE_EXTENTS_TO_FILE handler in smb2_ioctl() overrides credentia=
ls
to the destination file's f_cred before calling vfs_copy_file_range() or
vfs_clone_file_range(). A non-root user blocked by hard quotas on SMB2_WRITE
can therefore still allocate arbitrary disk space past their limit.

[ ... ]

> diff --git a/fs/smb/server/vfs_cache.c b/fs/smb/server/vfs_cache.c
> index 6d237a304195b..569858ff5c11a 100644
> --- a/fs/smb/server/vfs_cache.c
> +++ b/fs/smb/server/vfs_cache.c

[ ... ]

> @@ -577,6 +580,10 @@ static struct ksmbd_inode *ksmbd_inode_get(struct ks=
mbd_file *fp)
>  		return NULL;
>  	}
> =20
> +	/* Quota handles do not share delete or oplock state with the directory=
. */
> +	if (fp->is_quota)
> +		return ci;

[Severity: Medium]
Should ksmbd_has_other_nonposix_open() and ksmbd_has_nonposix_open_child()
skip fp->is_quota handles in global_ft.idr?

Although ksmbd_inode_get() keeps quota handles out of inode_hashtable,
smb2_open_quota() still registers them in global_ft.idr with
fp->is_posix_ctxt =3D false and an O_PATH filp on the share root. When one
share exports a subdirectory of another share, holding an open quota handle
on the nested share causes ksmbd_vfs_rename() on an ancestor directory in
the parent share to fail spuriously with -EACCES.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212005613.3717=
9-1-linkinjeon@kernel.org?part=3D1
