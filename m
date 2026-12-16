Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425157;
	b=40G/3IL5GgT3jjdSbTr7+8SbUbBTmPAmg6kpit9rBkZ5rlrcGyqY0mzsFud0xUyCtxwe
	 VR0iwU9gbi6sHkbGIH85+gGRGFvtI2Ulzokf31Plhy3m6F9A8i+7/8ApljH1w091Za+D7
	 KDHGFuKtRMpVPPIs3aRJlV3Wjq/Y5PBI9BTdw6QylarrowHOKJ6qaOYYxZSunWS5j7Sar
	 GRA+fZi7T4XyTN/ECtOUkqiu18dBet9ODvthHrO9+Us85khnh3JH907e3MoFZZ50uFCiT
	 O+eqnSPOZx1Ia4oCjejSPM8G35F+XV1WaDSXad9Z7lJVNnvwiPnEF0/w0IK+wbGrbuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425157;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Zaw0cGYfoALDILYEMpfzRX0Q8Dl4kVUqvIu/z2Dan8c=;
	b=QmeIppo7qQ+HQSRPSvWATfuOTr7NHVxZCJmRPD2uv3WYQ91bTXjpapJuOYPS/RNMrF/F
	 b5EYTD0++ZEgYR3MdY33a3e0vP2jKsorlbxp3LPuJm99WlmSkyfBF9G+Gcwb/NN9GjkIP
	 xO8oMvOA7lO1EL4u/9M9Ojpzk3NFSyikB4k7UjhWKdfk2CBaiFTRRdoqmWSv0rBbCqZPQ
	 UqDAmIUocIqCuer1gB3I5A4Dfp5BWzZdrUh75i7QMOhHP4NxqXqFfdA5HAiNatWcEQ7tu
	 SKOYmGCW1LzRb5ys4OuQFpLepKD+WnFUXHx+frhwIdFH9qYTR8ZeidaKb3mcq/X6hSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fSjgzGLY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9FE1606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 12:45:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fSjgzGLY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8390E1F00936;
	Wed, 16 Dec 2026 12:45:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797425157;
	bh=Zaw0cGYfoALDILYEMpfzRX0Q8Dl4kVUqvIu/z2Dan8c=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=fSjgzGLYj21aWYvsB3VwukmGvxPpHdUNExv4PrBgjNrKaNyduQcMQkv6HUwFLjBmM
	 vpUfc936jYOlFTzOvc6Czr6ZBCOFD8kR7PLWz3iSg8WW3ekEJNDlirVEFf0myZJQdZ
	 nk+utK8hMfrW8zrJaCvC2IFGuivhxUGzadVgNSyO6jGRLEUSA8mtMRMus1Uax27P/+
	 EgTP6jmSVGItPQdGDaeTEfaGN4QctKUGKmHC3OiDvz4dHTq994n4i4B8uEEIGxRLPI
	 +DtK6GVS8DKK1qMStbPobczvCv1tE9T+ogmpsyPgHCwiDuvNr0131x7OsY0PI0bydN
	 owxGltO0ZVMYQ==
Message-ID: <sashiko-outbox-273033@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND v5 2/2] ksmbd: support SMB2 quotas through mountd
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namjae Jeon" <linkinjeon@kernel.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261216122838.12021-2-linkinjeon@kernel.org>
References: <20261216122838.12021-1-linkinjeon@kernel.org>
 <20261216122838.12021-2-linkinjeon@kernel.org>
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
Date: Wed, 16 Dec 2026 12:45:57 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] ksmbd: smb2_open() maps unmapped quota errors to
  STATUS_NOT_SUPPORTED
- [Medium] ksmbd: ksmbd_ipc_quota_probe() caches caller-specific errors
  share-wide
- [Medium] ksmbd: ksmbd_ipc_quota_probe() reuses expired deadline and
  caches -ETIMEDOUT
- [Low] ksmbd: quota handlers mix __free(kfree) with goto cleanup and
  split init
- [Low] ksmbd: quota_response_valid() enforces resp->uid =3D=3D req->uid on
  GET_NEXT_BATCH
- [Low] ksmbd: global ipc_daemon_lock causes cacheline bouncing across
  IPC paths
- [Low] ksmbd: 100ms timer polling in ipc_wait_response() and
  ksmbd_ipc_quota_probe()
--

commit b11d87fb13e901128aa0df694c3899b192d33ec8
Author: Namjae Jeon <linkinjeon@kernel.org>

ksmbd: support SMB2 quotas through mountd

This commit adds SMB2 user quota query, enumeration, and limit update
support via ksmbd.mountd over Generic Netlink, along with volume quota
state queries and per-share quota capability probing.

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index 6fbe3a3301ac8..518cf80ccd35a 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c

[ ... ]

> @@ -6051,7 +6212,20 @@ int smb2_open(struct ksmbd_work *work)
>  	if (rc) {
>  		if (rc =3D=3D -EINVAL)
>  			rsp->hdr.Status =3D STATUS_INVALID_PARAMETER;
> -		else if (rc =3D=3D -EBADMSG)
> +		else if (rc =3D=3D -EMFILE || (quota && rc =3D=3D -ENOMEM))
> +			rsp->hdr.Status =3D STATUS_INSUFFICIENT_RESOURCES;
> +		else if (quota) {
> +			if (rc =3D=3D -ENOTCONN)
> +				rsp->hdr.Status =3D STATUS_NETWORK_NAME_DELETED;
> +			else if (rc =3D=3D -EACCES || rc =3D=3D -EPERM)
> +				rsp->hdr.Status =3D STATUS_ACCESS_DENIED;
> +			else if (rc =3D=3D -ECANCELED)
> +				rsp->hdr.Status =3D STATUS_CANCELLED;
> +			else if (rc =3D=3D -ESHUTDOWN)
> +				rsp->hdr.Status =3D STATUS_CONNECTION_DISCONNECTED;
> +			else if (rc =3D=3D -ETIMEDOUT)
> +				rsp->hdr.Status =3D STATUS_IO_TIMEOUT;
> +		} else if (rc =3D=3D -EBADMSG)

[ ... ]

> @@ -6084,11 +6256,11 @@ int smb2_open(struct ksmbd_work *work)
>  		else if (rc =3D=3D -EAGAIN)
>  			rsp->hdr.Status =3D STATUS_FILE_NOT_AVAILABLE;
>  		if (!rsp->hdr.Status)
> -			rsp->hdr.Status =3D STATUS_UNEXPECTED_IO_ERROR;
> +			rsp->hdr.Status =3D quota ? STATUS_NOT_SUPPORTED : STATUS_UNEXPECTED_=
IO_ERROR;

[Severity: Medium]
Should unmapped quota open errors fall back to STATUS_UNEXPECTED_IO_ERROR
instead of STATUS_NOT_SUPPORTED?

Failures such as -EIO from an invalid daemon reply or -ECONNREFUSED when
ksmbd.mountd is down leave rsp->hdr.Status zero and get reported as
STATUS_NOT_SUPPORTED, misleading clients into treating the share as lacking
quota support. Mapping only -EOPNOTSUPP, -ENOSYS, and -ESRCH to
STATUS_NOT_SUPPORTED and defaulting other failures to
STATUS_UNEXPECTED_IO_ERROR would match smb2_query_info() and
smb2_set_info().

[ ... ]

> @@ -8525,6 +8708,8 @@ static int smb2_get_info_filesystem(struct ksmbd_wo=
rk *work,
>  		if (!(fa.fsx_xflags & FS_XFLAG_CASENONPRESERVING))
>  			attrs |=3D FILE_CASE_PRESERVED_NAMES;
> =20
> +		if (!ksmbd_ipc_quota_probe(work))
> +			attrs |=3D FILE_VOLUME_QUOTAS;
>  		info->Attributes =3D cpu_to_le32(attrs);
>  		info->Attributes |=3D cpu_to_le32(server_conf.share_fake_fscaps);

[Severity: Medium]
Can an unprivileged or guest session poison share->quota_probe_status for
other users on the same share here?

smb2_query_info() calls ksmbd_override_fsids(work) before dispatching to
smb2_get_info_filesystem(), and FS_ATTRIBUTE_INFORMATION probes without
filtering guest or unauthenticated sessions. Inside ksmbd_ipc_quota_probe(),
ksmbd_ipc_quota_alloc() runs vfs_getattr() and vfs_statfs() under the
caller's overridden credentials and tags the IPC request with the caller's
session_id and connect_id.

Because ksmbd_ipc_quota_probe() only excludes -ECANCELED and -ESHUTDOWN
from caching, caller-specific failures like -EACCES or -EPERM (or a
per-task -ERESTARTSYS) get stored in share->quota_probe_status for
QUOTA_PROBE_RETRY_TIMEOUT. Subsequent authenticated clients on the share
then fail smb2_open_quota() and stop seeing FILE_VOLUME_QUOTAS until the
cache entry expires.

[ ... ]

> @@ -8840,6 +9037,357 @@ static int smb2_get_info_sec(struct ksmbd_work *w=
ork,

[ ... ]

> +	} else {
> +		struct ksmbd_quota_entry *entries __free(kfree) =3D NULL;

[ ... ]

> +		entries =3D kzalloc_objs(*entries, count, KSMBD_DEFAULT_GFP);
> +		if (!entries) {
> +			rc =3D -ENOMEM;
> +			goto out_fd;
> +		}

[Severity: Low]
In smb2_get_info_quota(), entries uses __free(kfree) alongside goto-based
unwinding (out_scan_done and out_fd) for fp->quota_lock, ipc_req, and fp,
and is declared as NULL before being assigned later in the same scope.
smb2_quota_query_list() and smb2_set_info_quota() also split the
__free(kfree) declaration from the kzalloc_objs() assignment (and
smb2_set_info_quota() manually frees ipc_req).

Following the cleanup.h conventions, these new routines should either stick
to goto cleanup or define and initialize __free() variables in a single
statement at the allocation site.

[ ... ]

> diff --git a/fs/smb/server/transport_ipc.c b/fs/smb/server/transport_ipc.c
> index f2335145edafb..81701a0a47b00 100644
> --- a/fs/smb/server/transport_ipc.c
> +++ b/fs/smb/server/transport_ipc.c

[ ... ]

> @@ -30,15 +36,44 @@
>  #define IPC_MSG_HASH_BITS	3
>  static DEFINE_HASHTABLE(ipc_msg_table, IPC_MSG_HASH_BITS);
>  static DECLARE_RWSEM(ipc_msg_table_lock);
>  static DEFINE_MUTEX(startup_lock);
> +/* Serialize daemon replacement with feature checks and message delivery=
. */
> +static DECLARE_RWSEM(ipc_daemon_lock);

[Severity: Low]
Will this global ipc_daemon_lock cause cacheline bouncing across IPC and
metadata paths on multi-core servers?

ipc_msg_send() now takes down_read(&ipc_daemon_lock) across
genlmsg_unicast() on every IPC message, FS_ATTRIBUTE_INFORMATION calls
ipc_quota_generation() even when quotas are disabled, and
handle_generic_event() holds the reader lock across handle_response()
(which takes ipc_msg_table_lock for write and calls kvzalloc()). A single
quota request also acquires it four times (rising to 258 times for a
128-entry non-batched request).

Since ksmbd_tools_pid, ksmbd_tools_features, and ksmbd_tools_generation
only change on daemon startup, reconnect, or reset, a percpu_rw_semaphore
or an RCU-protected state snapshot would avoid global rwsem contention on
readers.

[ ... ]

> @@ -605,16 +727,76 @@ static int ipc_validate_msg(struct ipc_msg_table_en=
try *entry)

[ ... ]

> +		timeout =3D deadline - now;
> +		/* Connection teardown and CANCEL do not wake the IPC waitqueue. */
> +		if (work)
> +			timeout =3D min_t(long, timeout, max_t(long, HZ / 10, 1));
> +		ret =3D wait_event_interruptible_timeout(entry->wait,
> +				READ_ONCE(entry->response) ||
> +				ipc_request_status(work), timeout);

[Severity: Low]
Can ipc_wait_response() and ksmbd_ipc_quota_probe() use an event-driven
wakeup instead of 100ms timer polling?

Clamping wait_event_interruptible_timeout() to HZ / 10 generates 10 Hz
wakeups per blocked worker when ksmbd.mountd is slow and adds up to 100ms
of latency to SMB2_CANCEL and connection teardown in
ksmbd_conn_handler_loop() while draining conn->r_count. Registering a
cancel callback via setup_async_work() would wake the waitqueue immediately
from smb2_cancel() and ksmbd_conn_cancel_async_requests().

[ ... ]

> @@ -622,30 +804,358 @@ static void *ipc_msg_send_request(struct ksmbd_ipc=
_msg *msg, unsigned int handle

[ ... ]

> +	if (req->command =3D=3D KSMBD_QUOTA_GET_NEXT)
> +		return resp->uid >=3D req->uid && resp->uid !=3D U32_MAX;
> +	return resp->uid =3D=3D req->uid;
> +}

[Severity: Low]
Should quota_response_valid() skip the resp->uid =3D=3D req->uid check for
KSMBD_QUOTA_GET_NEXT_BATCH?

For batched enumeration, ksmbd_ipc_quota_batch() rewrites
KSMBD_QUOTA_GET_NEXT to KSMBD_QUOTA_GET_NEXT_BATCH while keeping req->uid
set to the start cursor, and quota_batch_result() reads UIDs exclusively
from resp->entries[]. The ABI documented in ksmbd_netlink.h does not
require the daemon to echo req->uid in the unused response header resp->uid
field, so a daemon that leaves resp->uid zeroed will pass page 1 (where
req->uid is 0) and fail subsequent pages or StartSid scans with -EIO.

[ ... ]

> +int ksmbd_ipc_quota_probe(struct ksmbd_work *work)
> +{
> +	struct ksmbd_share_config *share =3D work->tcon->share_conf;
> +	struct ksmbd_quota_request *req;
> +	struct ksmbd_quota_response resp;
> +	unsigned long deadline =3D jiffies + KSMBD_QUOTA_PROBE_TIMEOUT;

[ ... ]

> +		for (;;) {
> +			ret =3D ipc_request_status(work);
> +			if (ret)
> +				return ret;
> +			if (READ_ONCE(share->quota_probe_seq) !=3D seq)
> +				break;
> +			now =3D jiffies;
> +			if (time_after_eq(now, deadline))
> +				return -ETIMEDOUT;

[ ... ]

> +		req->command =3D KSMBD_QUOTA_PROBE;
> +		ret =3D ksmbd_ipc_quota_request(work, req, &resp, deadline);
> +		kfree(req);
> +	}
> +	mutex_lock(&share->quota_probe_lock);
> +	if (ret !=3D -ECANCELED && ret !=3D -ESHUTDOWN &&
> +	    generation =3D=3D ipc_quota_generation()) {
> +		share->quota_probe_status =3D ret;
> +		share->quota_probe_generation =3D generation;
> +		share->quota_probe_expires =3D jiffies +
> +			(!ret || ret =3D=3D -EOPNOTSUPP || ret =3D=3D -ESRCH || ret =3D=3D -E=
TIMEDOUT ?
> +			 QUOTA_PROBE_CACHE_TIMEOUT : QUOTA_PROBE_RETRY_TIMEOUT);
> +		share->quota_probe_cached =3D true;
> +	}

[Severity: Medium]
Can a waiting worker reuse its expired deadline and cache a spurious
-ETIMEDOUT for five seconds?

CPU0 (prober)                     CPU1 (waiter)
ksmbd_ipc_quota_probe()           ksmbd_ipc_quota_probe()
  quota_probe_inflight =3D true       deadline =3D jiffies + 2s
  ...                               waits on quota_probe_wait
  (canceled right as deadline
   expires on CPU1)
  quota_probe_inflight =3D false
  quota_probe_seq++
  wake_up_all()
                                    sees quota_probe_seq !=3D seq, breaks
                                    claims quota_probe_inflight =3D true
                                    ksmbd_ipc_quota_request(..., deadline)
                                      -> -ETIMEDOUT immediately
                                    caches -ETIMEDOUT for 5s <-- poisons ca=
che

When CPU0 exits without caching (-ECANCELED or -ESHUTDOWN) just as CPU1's
initial deadline expires, CPU1 breaks out of the wait loop on the
quota_probe_seq change before checking time_after_eq(now, deadline). On the
next iteration it claims quota_probe_inflight and passes the expired
deadline to ksmbd_ipc_quota_request(), causing ipc_quota_send() to return
-ETIMEDOUT without probing mountd and caching that timeout share-wide for
QUOTA_PROBE_CACHE_TIMEOUT. Refreshing deadline when claiming
quota_probe_inflight, or checking expiry before claiming it, would prevent
this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216122838.1202=
1-1-linkinjeon@kernel.org?part=3D2
