Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249428;
	b=YLgrZMRiIPtqfMpSIwFwQF/1UGBwv0dklSbD1S0SJdHdhOqd3uig/L0wIGpeaHlFNEwA
	 FWEpRGCcESQSGFJkz+8Qn1wZkiQhS+mEnmTN/KKnepwjDoH/peV4iUQDSyK3hnOKes1xl
	 fSwkjoD0d2BrszQhUFsobU5mMV9YvfEkBsmpbdXXQOmA2LUgxc6tXA+OISahdvwFohVhC
	 xzKeEJ68BvJ6ONpg4jE+pKR4GyTHxD8XYnO5s4Dw4ZKxVJydPZrCLzOeKu2Yj1vP73Cyx
	 gSGhVbOt6iegDEokBM7ImGku0Ky7DoXEcjI6vSVnmtB270ZV9DG/t5/f7tyXddD3tIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249428;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1hePrO+u9vWS4+D0lRqYDAhsgZ7UlVJQWJeMS9DWaUk=;
	b=1dnp9SwOLiLfm6cMxwQNbdJ4NqCiK1vyiQZIu5wLQlICG50+dJw4FWFq2c3O4gY98qzG
	 /IilvRw1FZG+k4D5OA08dq+IRGxEzrGuA96/CNF4j22ea5DHAY3taqW3iCDuMWa9RPmBN
	 BUSMLWmk523KFgZSLA9tRzOzENRwnITFj3D4fx0dPnLUTu0VB/fAjXHYaphU3GVpVSNsD
	 l9JCpOPKcQGSg2A+YxPPcUwRyilUmJCmZB6SmcHdc1WcLP1lCsPpEhuQKbX/xKE9oB4Lo
	 Wb/ZAlrg5avZM4Ualer/9o/omHotnY2ncHKFHT7h6uhs7/bTING4ajDNzpa4lH4cBRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IOS3zxVp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C065606A31D
	for <linux-cifs@vger.kernel.org>; Mon, 14 Dec 2026 11:57:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IOS3zxVp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 060E71F01564;
	Mon, 14 Dec 2026 11:57:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797249428;
	bh=1hePrO+u9vWS4+D0lRqYDAhsgZ7UlVJQWJeMS9DWaUk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=IOS3zxVpi5LXA5AhTcTmmKYqPPo6eWkE4BbvDveg9mrdgJ9GWhYvP8eqFzxw3vg8E
	 jgYYRS4lIUve+lBhM2SCN6Psj3KGoZC8ilEhiX2q9rtAD80YiPllV/jDPIb/tmxfwx
	 1MbQ+o1dOK7JvaVLHaqDUdtxOSJpa0VaLrhFlBPJhJ4O0EBlCqZEMWfIYPHtl38g3w
	 Id1tF6AmHT+r4j2Q2xCm8+jzngwDmZHxjskH63jOEZfia/Y9AV6ImXUZgRL5Iiz4Qk
	 +KAj9DKj2NjSFyFCYYbpzlsO/A4lTn3V3I/EqdxsrFgDQ1/np2gkyY00wU8msycV3s
	 1imJ3+qb2rQZw==
Message-ID: <sashiko-outbox-268492@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] ksmbd: support SMB2 quotas through mountd
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namjae Jeon" <linkinjeon@kernel.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261214113227.57080-1-linkinjeon@kernel.org>
References: <20261214113227.57080-1-linkinjeon@kernel.org>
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
Date: Mon, 14 Dec 2026 11:57:07 +0000

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [Medium] ksmbd: smb2_query_info() maps backend -ENOENT to
  STATUS_FILE_CLOSED
- [Medium] ksmbd: non-root SMB users can query and enumerate all user
  quotas
- [Medium] ksmbd: single-entry quota Netlink ABI forces up to 128 IPC
  round trips
- [Medium] ksmbd: double jiffies read in ksmbd_ipc_quota_probe() passes
  negative timeout
- [Medium] ksmbd: SMB2_O_INFO_QUOTA unconditionally allocates 4-8 MiB
  vmalloc buffer
- [Low] ksmbd: IPC feature negotiation uses unnamed reserved[0] ABI byte
- [Low] ksmbd: FS_CONTROL_INFORMATION bypasses idmapped-mount quota
  check
- [Low] ksmbd: smb2_get_info_quota() accepts SidListLength with StartSid
  fields
- [Low] ksmbd: unmarked write to share->quota_probe_seq races with
  READ_ONCE()
- [Low] ksmbd: global ipc_daemon_lock contention and quota_cookie false
  sharing
- [Low] ksmbd: lockless hlist_unhashed() data race in ksmbd_inode_free()
--

commit a2c6ee66f297d50286167752a1e7becf4f3289f4
Author: Namjae Jeon <linkinjeon@kernel.org>

ksmbd: support SMB2 quotas through mountd

This commit adds SMB2 user quota queries, enumeration, limit updates, and
volume quota state reporting via a new ksmbd.mountd Netlink IPC interface.
It also applies open-file credentials to writes and copy IOCTLs, drops
CAP_SYS_RESOURCE for non-root users, and maps EDQUOT to
STATUS_QUOTA_EXCEEDED.

> diff --git a/fs/smb/server/ksmbd_netlink.h b/fs/smb/server/ksmbd_netlink.h
> index d47ac9237bdcb..1446466e95236 100644
> --- a/fs/smb/server/ksmbd_netlink.h
> +++ b/fs/smb/server/ksmbd_netlink.h
> @@ -59,6 +59,21 @@
>  #define KSMBD_GENL_NAME		"SMBD_GENL"
>  #define KSMBD_GENL_VERSION		0x01
> =20
> +/* Features advertised in ksmbd_startup_request.reserved[0]. */
> +#define KSMBD_IPC_FEATURE_QUOTA		0x01
> +#define KSMBD_IPC_FEATURE_QUOTA_STATE	0x02

[Severity: Low]
Should the feature flags byte in struct ksmbd_startup_request have its own
named __u8 field instead of living unnamed at reserved[0]?

struct ksmbd_startup_request is a packed userspace ABI structure whose
reserved[] array has been carved from the front when adding fields.  Leaving
the active feature byte unnamed inside reserved[462] (and decoding it with
(u8)req->reserved[0] in handle_startup_event()) risks silent ABI breakage if
a new field is inserted before reserved[].  Splitting out a named __u8 field
followed by reserved[461] pins the offset and avoids the signed-to-unsigned
cast.

[ ... ]

> @@ -298,6 +313,50 @@ struct ksmbd_spnego_authen_response {
>  	__u8	payload[]; /* session key + AP_REP */
>  };
> =20
> +enum ksmbd_quota_command {
> +	KSMBD_QUOTA_GET =3D 1,
> +	KSMBD_QUOTA_GET_NEXT,
> +	KSMBD_QUOTA_SET,
> +	KSMBD_QUOTA_PROBE,
> +	KSMBD_QUOTA_GET_STATE,
> +};
> +
> +/*
> + * Limits are in bytes. Use -1 to denote an unlimited threshold or limit.
> + * Senders zero unused reserved fields. Receivers ignore them. Use those=
 fields
> + * for extensions without changing the structure sizes or the path offse=
t.
> + * Extensions that change behavior require capability negotiation.
> + */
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
Does this single-entry Netlink ABI lock quota enumeration and updates into
O(N) synchronous IPC round trips?

Because struct ksmbd_quota_request and struct ksmbd_quota_response carry on=
ly
one UID record per message, smb2_get_info_quota() and smb2_set_info_quota()
issue up to 128 sequential synchronous Netlink round trips for a single SMB2
request.  Each round trip copies the share path (up to 4096 bytes), contends
on ipc_msg_table_lock, and serializes replies on the global genl_mutex
because ksmbd_genl_family does not set parallel_ops, all while
smb2_get_info_quota() holds fp->quota_lock.

[ ... ]

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index 876b15ac990a9..5ec57bfb1e2fe 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c
> @@ -1144,7 +1146,8 @@ int smb2_allocate_rsp_buf(struct ksmbd_work *work)
>  			  (req->FileInfoClass =3D=3D FILE_FULL_EA_INFORMATION ||
>  			   req->FileInfoClass =3D=3D FILE_NORMALIZED_NAME_INFORMATION ||
>  			   req->FileInfoClass =3D=3D FILE_STREAM_INFORMATION)) ||
> -			 req->InfoType =3D=3D SMB2_O_INFO_SECURITY)
> +			 req->InfoType =3D=3D SMB2_O_INFO_SECURITY ||
> +			 req->InfoType =3D=3D SMB2_O_INFO_QUOTA)
>  			sz =3D large_sz;
>  	}

[Severity: Medium]
Can SMB2_O_INFO_QUOTA use a bounded response size instead of large_sz?

Adding SMB2_O_INFO_QUOTA here (while smb2_query_info_rsp_bound() still
returns 0 for it) forces every standalone and compound quota query to
allocate, zero, and vfree() a 4 MiB to 8 MiB vmalloc buffer.
smb2_get_info_quota() caps replies at 128 entries of at most 112 bytes each
(about 14.4 KiB including headers), so bounding SMB2_O_INFO_QUOTA in
smb2_query_info_rsp_bound() and clamping by req->OutputBufferLength would
keep these allocations in kmalloc.

[ ... ]

> @@ -8651,13 +8804,25 @@ static int smb2_get_info_filesystem(struct ksmbd_=
work *work,
>  	}
>  	case FS_CONTROL_INFORMATION:
>  	{
> -		/*
> -		 * TODO : The current implementation is based on
> -		 * test result with win7(NTFS) server. It's need to
> -		 * modify this to get valid Quota values
> -		 * from Linux kernel
> -		 */
>  		struct smb2_fs_control_info *info;
> +		struct ksmbd_quota_request *quota_req;
> +		struct ksmbd_quota_response quota_resp;
> +
> +		quota_req =3D ksmbd_ipc_quota_alloc(work, &path);
> +		if (IS_ERR(quota_req)) {
> +			rc =3D PTR_ERR(quota_req);
> +		} else {
> +			quota_req->command =3D KSMBD_QUOTA_GET_STATE;
> +			rc =3D ksmbd_ipc_quota_request(work, quota_req, &quota_resp,
> +						     jiffies + KSMBD_QUOTA_PROBE_TIMEOUT);
> +			kfree(quota_req);
> +			if (rc =3D=3D -ENOSYS)
> +				rsp->hdr.Status =3D STATUS_VOLUME_NOT_UPGRADED;
> +		}
> +		if (rc) {
> +			path_put(&path);
> +			return rc;
> +		}

[Severity: Low]
Does FS_CONTROL_INFORMATION bypass the idmapped-mount quota check?

ksmbd_ipc_quota_probe() returns -EOPNOTSUPP on idmapped mounts so
FS_ATTRIBUTE_INFORMATION omits FILE_VOLUME_QUOTAS and smb2_open_quota() fai=
ls
with STATUS_NOT_SUPPORTED.  Here, however, FS_CONTROL_INFORMATION calls
ksmbd_ipc_quota_alloc() and KSMBD_QUOTA_GET_STATE directly without checking
is_valid_mnt_idmap(mnt_idmap(path.mnt)), so it still reports quotas as
tracked or enforced on idmapped shares.  Checking the mount idmap in
ksmbd_ipc_quota_alloc() would cover this path too.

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

smb2_check_quota_access() only checks UID 0 when write is true, so any
authenticated non-guest user can pass arbitrary UIDs via KSMBD_QUOTA_GET or
enumerate every UID on the backing filesystem via KSMBD_QUOTA_GET_NEXT
through privileged mountd.  This bypasses the CAP_SYS_ADMIN and own-UID
restriction in fs/quota/quota.c:check_quotactl_permission().

In addition, smb2_open_quota() opens share_conf->vfs_path with O_PATH, which
skips inode_permission() and security_file_open() in do_dentry_open(),
letting users without access to the share directory still obtain a quota
handle.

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
Should the list_len branch also reject nonzero start_len or start_off?

Per MS-SMB2 3.3.5.20.3, SidListLength and StartSidLength/StartSidOffset are
mutually exclusive, so a request setting both should fail with
STATUS_INVALID_PARAMETER instead of being accepted as an explicit-list quer=
y.

[ ... ]

> @@ -8891,13 +9389,35 @@ int smb2_query_info(struct ksmbd_work *work)
>  			rsp->hdr.Status =3D STATUS_ACCESS_DENIED;
>  		else if (rc =3D=3D -ENOENT)
>  			rsp->hdr.Status =3D STATUS_FILE_CLOSED;
> +		else if (rc =3D=3D -EBADF)
> +			rsp->hdr.Status =3D STATUS_INVALID_HANDLE;
>  		else if (rc =3D=3D -EIO)
>  			rsp->hdr.Status =3D STATUS_UNEXPECTED_IO_ERROR;
>  		else if (rc =3D=3D -ENOMEM)
>  			rsp->hdr.Status =3D STATUS_INSUFFICIENT_RESOURCES;
>  		else if (rc =3D=3D -EINVAL && rsp->hdr.Status =3D=3D 0)
>  			rsp->hdr.Status =3D STATUS_INVALID_PARAMETER;
> -		else if (rsp->hdr.Status =3D=3D 0)
> +		else if (rsp->hdr.Status =3D=3D 0 &&
> +			 (req->InfoType =3D=3D SMB2_O_INFO_QUOTA ||
> +			  (req->InfoType =3D=3D SMB2_O_INFO_FILESYSTEM &&
> +			   req->FileInfoClass =3D=3D FS_CONTROL_INFORMATION))) {

[Severity: Medium]
Will a backend -ENOENT from FS_CONTROL_INFORMATION or ksmbd_ipc_quota_alloc=
()
be misreported as STATUS_FILE_CLOSED?

When ksmbd_ipc_quota_alloc() or KSMBD_QUOTA_GET_STATE returns -ENOENT on a
valid open handle, the earlier -ENOENT branch intercepts it before the quota
and FS_CONTROL_INFORMATION status mapping block and tells the client its li=
ve
handle was closed.  smb2_set_info() distinguishes handle lookup failure from
backend -ENOENT, whereas smb2_query_info() does not.

[ ... ]

> diff --git a/fs/smb/server/transport_ipc.c b/fs/smb/server/transport_ipc.c
> index f2335145edafb..d8a114b578a17 100644
> --- a/fs/smb/server/transport_ipc.c
> +++ b/fs/smb/server/transport_ipc.c
> @@ -30,15 +36,44 @@
>  #define IPC_WAIT_TIMEOUT	(2 * HZ)
> +#define QUOTA_PROBE_CACHE_TIMEOUT	(5 * HZ)
> +#define QUOTA_PROBE_RETRY_TIMEOUT	HZ
> =20
>  #define IPC_MSG_HASH_BITS	3
>  static DEFINE_HASHTABLE(ipc_msg_table, IPC_MSG_HASH_BITS);
>  static DECLARE_RWSEM(ipc_msg_table_lock);
>  static DEFINE_MUTEX(startup_lock);
> +/* Serialize daemon replacement with feature checks and message delivery=
. */
> +static DECLARE_RWSEM(ipc_daemon_lock);
> =20
>  static DEFINE_IDA(ipc_ida);
> =20
>  static unsigned int ksmbd_tools_pid;
> +static unsigned int ksmbd_tools_features;
> +static u64 ksmbd_tools_generation;
> +static atomic64_t quota_cookie =3D ATOMIC64_INIT(0);

[Severity: Low]
Will ipc_daemon_lock contention and quota_cookie false sharing hurt
concurrent metadata workloads?

ipc_daemon_lock is acquired for read on every ipc_msg_send(), on every
FS_ATTRIBUTE_INFORMATION query (even when quotas are disabled), multiple
times per quota request, and across handle_response() (including sleeping
kvzalloc()) on quota replies, despite protecting daemon metadata that only
changes on startup or reset.  In addition, quota_cookie is dirtied on every
quota request while sitting next to the read-mostly daemon fields in static
storage.

Using RCU (or a percpu_rw_semaphore) for the daemon state and placing
quota_cookie on its own cacheline would avoid this cacheline bouncing.

[ ... ]

> +			if (time_after_eq(jiffies, deadline))
> +				return -ETIMEDOUT;
> +			timeout =3D min_t(long, deadline - jiffies,
> +					max_t(long, HZ / 10, 1));
> +			waited =3D ipc_wait_quota_probe(share, work, seq, timeout);
> +			if (waited < 0)
> +				return waited;

[Severity: Medium]
Can reading jiffies twice pass a negative timeout to ipc_wait_quota_probe()?

If jiffies advances past deadline between time_after_eq(jiffies, deadline)
and deadline - jiffies, min_t(long, ...) selects a negative timeout.  Passi=
ng
a negative timeout to wait_event_interruptible_timeout() either triggers
pr_err() and dump_stack() in schedule_timeout() when the wait condition is
false, or returns the negative tick delta directly as a bogus errno (for
example -1/-EPERM) when the condition is true.

Snapshotting unsigned long now =3D jiffies once per iteration, as
ipc_wait_response() does, avoids the negative timeout.

[ ... ]

> +	share->quota_probe_inflight =3D false;
> +	share->quota_probe_seq++;
> +	mutex_unlock(&share->quota_probe_lock);

[Severity: Low]
Does this plain increment of share->quota_probe_seq race with the lockless
READ_ONCE(share->quota_probe_seq) checks in waiting threads?

Pairing lockless READ_ONCE() readers with an unmarked write triggers KCSAN
data-race warnings; using WRITE_ONCE(share->quota_probe_seq,
share->quota_probe_seq + 1) fixes the race.

[ ... ]

> diff --git a/fs/smb/server/vfs_cache.c b/fs/smb/server/vfs_cache.c
> index 6d237a304195b..9defa4f77c1be 100644
> --- a/fs/smb/server/vfs_cache.c
> +++ b/fs/smb/server/vfs_cache.c
> @@ -591,7 +598,8 @@ static struct ksmbd_inode *ksmbd_inode_get(struct ksm=
bd_file *fp)
> =20
>  static void ksmbd_inode_free(struct ksmbd_inode *ci)
>  {
> -	ksmbd_inode_unhash(ci);
> +	if (!hlist_unhashed(&ci->m_hash))
> +		ksmbd_inode_unhash(ci);
>  	kfree(ci);
>  }

[Severity: Low]
Should this check use hlist_unhashed_lockless(&ci->m_hash) instead of
hlist_unhashed(&ci->m_hash)?

ksmbd_inode_free() runs without inode_hash_lock while a non-quota ci is sti=
ll
linked in inode_hashtable, so another thread inserting or removing a neighb=
or
in the same bucket can concurrently update ci->m_hash.pprev via WRITE_ONCE()
in hlist_add_head() or __hlist_del().  Using hlist_unhashed_lockless() pairs
with those writes and avoids KCSAN data-race warnings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214113227.5708=
0-1-linkinjeon@kernel.org?part=3D1
