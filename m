Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585281;
	b=FF2nEq3HbpsV0V05XzsuNcJ2Ns2RHujfBJt5qy5tVxZtjbMINBCEec5buFF6kpce+GKE
	 NftmOwXPZ8tedKSnJScnidoM87IpFGnNx1BDAdb6DMPYcNtNvGo5f0B7vx4ATOv34j+YR
	 dw+GZOeDixJ7+ZYn1yW9aAvOu6FNDyeYiTlCwAv0DwCcts4xdYVhLl5b+BfPNVNgDkkAW
	 NnnhcNQqT9tcw35Z4ZT5J6xyp93/pmey8NAKhdXDvYm3q+8DWMPenoEYEw8NAd9QyqS6x
	 sUHsBotUtbuJTLaBF72AmsuE3ynTheJ9RygtOBnWBBBbFnT0n9EhK6q0Eb0yRUsGRpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585281;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bVeSTCGwosYmni4C1QMS54HmlH92z/FZYD2unU+f5dM=;
	b=gNzBpm6/EoU6rzVJPRBhNkokXC5wQRohCSI9SimzBal3QSAtzue+tYpJCjMIQJTcZKWS
	 qOKqTagWFT60Z0hNh5cq5CK03ov6a2dT4bSnJIt4fVyP1JoG0N4HvxFOKPr+eS6h8Cr1O
	 QK46o0jsMssyK59YjpQYK7TKxaIPDDR7rRJoJ8IyryBAYWMbk8lru1xC90Jb/QBsNdnUC
	 b0LFJBjrP1Eh6avpiHO8q8kegin5elZId0oRJIM7Y2JPvq8hEnX6x9k73TidahtwsChDG
	 5MqfEUpqC7IQayKAD0JUPISvzzP0ynYG52pwM54XimkEdKZtQCBlBxUu94eVPRBavJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UQAt7Z0w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA22D606A32D
	for <linux-cifs@vger.kernel.org>; Fri, 18 Dec 2026 09:14:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UQAt7Z0w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 479D91F000D9;
	Fri, 18 Dec 2026 09:14:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797585281;
	bh=bVeSTCGwosYmni4C1QMS54HmlH92z/FZYD2unU+f5dM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=UQAt7Z0wPIJnmNmxZTqRDfda7Vo0bIxWOSwSN7MebSJfDTTPxCzoLLA2FKsFtQBnX
	 goZtUBlMFRXXsvPLu3q8dSJ4xXh8ULvutO4qum7ncHowW/uxQCUhj3QmCzHqk/6qR/
	 wE7WMddXnerlxwE0XhHhoY77aUUW8Lz6bMv5GxcJklDGvKAt1uZRopc3iRzFXtrZ2r
	 CtdG1hLSWjQwNrBkeI3CsIkQhfB4wtSGZQSkLgdcDvcdLY7MTLB8JD0z9eMhDIO05W
	 6hReslmdt4O6mEXamRzZkzOeuR5waCGElaitWRSj5SkvsxMsjJxwSYylPi6xGAtrti
	 h3f83G55UAVgA==
Message-ID: <sashiko-outbox-277123@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 3/3] ksmbd: support SMB2 quotas through mountd
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namjae Jeon" <linkinjeon@kernel.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261218085542.105328-3-linkinjeon@kernel.org>
References: <20261218085542.105328-1-linkinjeon@kernel.org>
 <20261218085542.105328-3-linkinjeon@kernel.org>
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
Date: Fri, 18 Dec 2026 09:14:40 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] ksmbd: smb2_set_info() mis-maps quota errors via
  file-specific branches
- [Medium] ksmbd: ksmbd_ipc_quota_probe() causes IPC/wakeup storms on
  uncached errors
- [Medium] ksmbd: smb2_cancel() calls wake_up_interruptible_all() under
  request_lock
- [Low] ksmbd: ipc_msg_send() returns -EINVAL for quota IPC when daemon
  disconnects
- [Low] ksmbd: global ipc_daemon_lock contention and quota_cookie false
  sharing
--

commit 861a0a342b6ea4bfef1aaad3fb3c76d39811996e
Author: Namjae Jeon <linkinjeon@kernel.org>

ksmbd: support SMB2 quotas through mountd

This commit adds SMB2 user quota queries, enumeration, and limit updates
through ksmbd.mountd over Generic Netlink, with per-handle scan
serialization and per-share quota probe caching.

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index 0128f394d5e13..908f93cb921ab 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c

[ ... ]

> @@ -9852,7 +10537,20 @@ int smb2_set_info(struct ksmbd_work *work)
>  		rsp->hdr.Status =3D STATUS_INVALID_HANDLE;
>  	else if (rc =3D=3D -EEXIST)
>  		rsp->hdr.Status =3D STATUS_OBJECT_NAME_COLLISION;
> -	else if (rsp->hdr.Status =3D=3D 0 || rc =3D=3D -EOPNOTSUPP)
> +	else if (req->InfoType =3D=3D SMB2_O_INFO_QUOTA && !rsp->hdr.Status) {
> +		if (rc =3D=3D -EOPNOTSUPP || rc =3D=3D -ENOSYS || rc =3D=3D -ESRCH)
> +			rsp->hdr.Status =3D STATUS_NOT_SUPPORTED;
> +		else if (rc =3D=3D -EROFS)
> +			rsp->hdr.Status =3D STATUS_MEDIA_WRITE_PROTECTED;
> +		else if (rc =3D=3D -ETIME || rc =3D=3D -ETIMEDOUT)
> +			rsp->hdr.Status =3D STATUS_IO_TIMEOUT;
> +		else if (rc =3D=3D -ECANCELED)
> +			rsp->hdr.Status =3D STATUS_CANCELLED;
> +		else if (rc =3D=3D -ESHUTDOWN)
> +			rsp->hdr.Status =3D STATUS_CONNECTION_DISCONNECTED;
> +		else
> +			rsp->hdr.Status =3D STATUS_UNEXPECTED_IO_ERROR;
> +	} else if (rsp->hdr.Status =3D=3D 0 || rc =3D=3D -EOPNOTSUPP)
>  		rsp->hdr.Status =3D STATUS_INVALID_INFO_CLASS;
>  	smb2_set_err_rsp(work);
>  	ksmbd_fd_put(work, fp);

[Severity: Medium]
Can quota errors from mountd or netlink be mis-mapped to unrelated file
statuses here?

In smb2_set_info(), the SMB2_O_INFO_QUOTA block sits after the -EBUSY,
-EAGAIN, and -EEXIST branches.  When mountd's netlink receive queue is full,
genlmsg_unicast() returns -EAGAIN, which falls into the !chseq_err branch
and returns STATUS_FILE_LOCK_CONFLICT instead of STATUS_UNEXPECTED_IO_ERROR.
Backend errors like -EBUSY or -EEXIST similarly map to
STATUS_DIRECTORY_NOT_EMPTY or STATUS_OBJECT_NAME_COLLISION.

Moving the SMB2_O_INFO_QUOTA mapping ahead of those file-specific branches,
as smb2_open() already does for quota opens, would prevent this.

[ ... ]

> @@ -11123,6 +11821,7 @@ int smb2_cancel(struct ksmbd_work *work)
>  				    le16_to_cpu(iter->req_cmd));
>  			if (iter->cancel_fn)
>  				iter->cancel_fn(iter->cancel_argv);
> +			wake_up_interruptible_all(&conn->ipc_wait_q);
>  			break;
>  		}
>  		spin_unlock(&conn->request_lock);

[Severity: Medium]
Does wake_up_interruptible_all() need to run while holding
conn->request_lock?

conn->request_lock is taken on every SMB request enqueue and dequeue, so
nesting ipc_wait_q.lock and scheduler wakeups inside it stalls unrelated
requests on the connection and wakes all IPC waiters even when cancelling a
non-IPC command.  None of the ipc_wait_q waiters take conn->request_lock, so
moving the wakeup after spin_unlock(&conn->request_lock) (guarded by
waitqueue_active()) would avoid extending the spinlock hold time.

> diff --git a/fs/smb/server/transport_ipc.c b/fs/smb/server/transport_ipc.c
> index c108828262381..655660e2d9739 100644
> --- a/fs/smb/server/transport_ipc.c
> +++ b/fs/smb/server/transport_ipc.c

[ ... ]

> @@ -30,15 +35,44 @@
>  #include "transport_rdma.h"
> =20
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
Will global ipc_daemon_lock and the placement of quota_cookie cause
unnecessary cacheline bouncing on multi-core servers?

ipc_daemon_lock is taken for reading on every ipc_msg_send(), across
handle_response() in handle_generic_event(), and on every
ipc_has_features() or ipc_quota_generation() call, bouncing a global rwsem
cacheline even though daemon metadata only changes on startup or reset.  In
addition, quota_cookie is incremented on every quota IPC and sits right next
to the read-mostly ksmbd_tools_pid, ksmbd_tools_features, and
ksmbd_tools_generation fields on the same cacheline.

[ ... ]

> @@ -507,11 +603,28 @@ static int ipc_msg_send(struct ksmbd_ipc_msg *msg)
>  	}
> =20
>  	genlmsg_end(skb, nlh);
> +	down_read(&ipc_daemon_lock);
> +	if (!ksmbd_tools_pid) {
> +		ret =3D -EINVAL;
> +		goto out_unlock;
> +	}
> +	if (msg->type =3D=3D KSMBD_EVENT_QUOTA_REQUEST) {
> +		struct ksmbd_quota_request *req =3D (void *)msg->payload;
> +		unsigned int features =3D quota_features(req->command);
> +
> +		if ((ksmbd_tools_features & features) !=3D features) {
> +			ret =3D -EOPNOTSUPP;
> +			goto out_unlock;
> +		}
> +	}
>  	ret =3D genlmsg_unicast(&init_net, skb, ksmbd_tools_pid);

[Severity: Low]
Should a KSMBD_EVENT_QUOTA_REQUEST return -EOPNOTSUPP rather than -EINVAL
when ksmbd_tools_pid is cleared?

If mountd disconnects or resets between ipc_has_features() in
ipc_quota_send() and down_read(&ipc_daemon_lock) here, ipc_set_daemon(0, 0)
zeroes ksmbd_tools_pid and ksmbd_tools_features.  Because !ksmbd_tools_pid
runs first, ipc_msg_send() returns -EINVAL, which smb2_open(),
smb2_query_info(), and smb2_set_info() map to STATUS_INVALID_PARAMETER
instead of STATUS_NOT_SUPPORTED.

[ ... ]

> +int ksmbd_ipc_quota_probe(struct ksmbd_work *work)
> +{

[ ... ]

> +		generation =3D ipc_quota_generation();
> +		if (!generation)
> +			return -EOPNOTSUPP;
> +
> +		mutex_lock(&share->quota_probe_lock);
> +		if (share->quota_probe_cached &&
> +		    share->quota_probe_generation =3D=3D generation &&
> +		    time_before(jiffies, share->quota_probe_expires)) {
> +			ret =3D share->quota_probe_status;
> +			mutex_unlock(&share->quota_probe_lock);
> +			return ret;
> +		}

[ ... ]

> +		if (!ret || ret =3D=3D -EOPNOTSUPP || ret =3D=3D -ENOSYS ||
> +		    ret =3D=3D -ESRCH || (ret =3D=3D -ETIMEDOUT && !waited))
> +			cache_timeout =3D QUOTA_PROBE_CACHE_TIMEOUT;
> +		else if (ret =3D=3D -ECONNREFUSED || ret =3D=3D -EAGAIN || ret =3D=3D =
-ENOBUFS)
> +			cache_timeout =3D QUOTA_PROBE_RETRY_TIMEOUT;
> +	}
> +	mutex_lock(&share->quota_probe_lock);
> +	if (cache_timeout && generation =3D=3D ipc_quota_generation()) {
> +		share->quota_probe_status =3D ret;
> +		share->quota_probe_generation =3D generation;
> +		share->quota_probe_expires =3D jiffies + cache_timeout;
> +		share->quota_probe_cached =3D true;
> +	}
> +	share->quota_probe_inflight =3D false;
> +	WRITE_ONCE(share->quota_probe_seq, share->quota_probe_seq + 1);
> +	mutex_unlock(&share->quota_probe_lock);
> +	wake_up_all(&share->quota_probe_wait);
> +	return ret;
> +}

[Severity: Medium]
Can uncached probe errors or a cancelled initial probe trigger an IPC and
wakeup storm across concurrent callers?

smb2_get_info_filesystem() now calls ksmbd_ipc_quota_probe() on every
FS_ATTRIBUTE_INFORMATION query.  If mountd returns an error outside the
explicit list (such as -EIO or -ENODEV), cache_timeout stays zero and
wake_up_all(&share->quota_probe_wait) wakes all N waiting workers to contend
on share->quota_probe_lock, pick one new prober, and sleep again.

The same cascade happens when mountd hangs and the initial prober exits via
-ECANCELED or -ESHUTDOWN: every woken waiter has waited =3D=3D true, so non=
e of
their subsequent -ETIMEDOUT results are cached either, producing O(N)
sequential synchronous netlink IPCs and O(N^2) wakeups.  Even on the fast
path, every FS_ATTRIBUTE_INFORMATION query now acquires ipc_daemon_lock and
share->quota_probe_lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218085542.1053=
28-1-linkinjeon@kernel.org?part=3D3
