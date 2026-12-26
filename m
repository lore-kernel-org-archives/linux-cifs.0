Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798245445;
	b=CzkvLwa8dAi4S0vABP6EGSzX5qUOXome0xx6MkAkIeSqVb0Fm1Wvof3Uu0oFeEZSWxdO
	 fmfCMvJn+/GCUOGdCdoYPvkghgz4LSOrHpuVNSIhL5JP8qeQ14DJCIJf1lWDcWUC5itNz
	 1piEJ2B70j1iHmndgGsRZ35GqItNZtGkyqlaG2IixCOKhBCn3k7Z4vpfvfkKiBTC6cIOR
	 8lBVmAZCVWacxTagkVfk0R5qcXfb4qm5BXAlzR3490oKHJzxAUVz8GOQKccdbdBXnIxMa
	 HcEhGf9XQ2Dcd8/WrlxXU4qAvv6l+ZRWPAFLHF+vSAkBUoZJStanGJ8sSFSKxHHkQmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798245445;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=X3rWqR3Z7u8UJ+wf9hBS6tqaX2W38FNSZcIvlkVv6bw=;
	b=GwrKFWJznGzF2ShbI8WP1UCv0k0xKgF5vMhrfmUv79lmLkcpubW5MislIt6bWbUDK0Ee
	 /s7sgy0X3aqwZgpmDvXiyZKVBm5UrRjfjMlA1r6G+4uOq5MeaXlWS9mIMuYFDpjAFEMgR
	 EcBvUxWUcm5YnF+mJ0ERZqqEOCmrxJ/4Q5TxUJSJvgyLmbreGQh2uGVvoROuVorEYvE1v
	 uvPfSF7HgFRa5fzPbU6v+0speQq592eSRSbEiL8EXX3KsJcah+5BZk4abc2KZVEsVutGQ
	 T8JX9LR1zlKB7yfdWIQDnhnw5irKiAIhh392oH6Eg0UtT2N4K4YpvCu/JU7+7WchO6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aAyFv94z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2BA0606A31A
	for <linux-cifs@vger.kernel.org>; Sat, 26 Dec 2026 00:37:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aAyFv94z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72C4F1F000D9;
	Sat, 26 Dec 2026 00:37:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798245445;
	bh=X3rWqR3Z7u8UJ+wf9hBS6tqaX2W38FNSZcIvlkVv6bw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aAyFv94zaAYlnFU8KdSHeTbL8UmMvX1fMIxzRlLL0jJwM8KdJfIBOCgFUN6sKuqSt
	 u/+uk91P4G1Wta8P5zdq/VzE2sLQnpP/nuIPW38Huj+hrk6ALSYxMwYB7MjJJy1hlQ
	 3IZu6D5fI9UaZcNbBt3YrIjSG9glWBIMN252WJNLk4VaIJP/g3pno8UYYfMlQx9FpF
	 cu1MGuDKR97CU3XAVKRaL6yAKFM4rJsaksUB8DkQa//1FVX5iV/DOqNL4rC3xe6k3+
	 s2uXbNE8TtwYH7ikIjDq7grEMMahAG7hU4huBQx1JATrRJzaeVIdk2Y32vj7gwWVep
	 NTG3raOdGqXDQ==
From: Namjae Jeon <linkinjeon@kernel.org>
To: linux-cifs@vger.kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	atteh.mailbox@gmail.com,
	chenxiaosong@chenxiaosong.com,
	chenxiaosong@kylinos.cn,
	icb@fastmail.org,
	mike.michalo@gmail.com,
	wangzhaolong633@gmail.com,
	Namjae Jeon <linkinjeon@kernel.org>
Subject: [PATCH v10 3/3] ksmbd: support SMB2 quotas through mountd
Date: Sat, 26 Dec 2026 09:37:01 +0900
Message-Id: <20261226003701.96383-3-linkinjeon@kernel.org>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261226003701.96383-1-linkinjeon@kernel.org>
References: <20261226003701.96383-1-linkinjeon@kernel.org>
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add support for SMB2 user quota queries, enumeration and limit updates
through ksmbd.mountd. Query the volume containing the open file or
directory as specified in [MS-SMB2] section 2.2.37.

Authenticated users can query their own quota. Only sessions mapped
to UID 0 can query other users' quotas, enumerate entries or set limits.
Updates also require write access to the quota file on a writable share.

Serialize scans per open so only one request advances the cursor at
a time. Let a waiting request exit on cancellation, disconnect or
timeout. Share probe results across requests to avoid repeated IPC
when the daemon is unavailable.

Negotiate quota support, volume quota state and batching separately
to maintain compatibility with older versions of ksmbd.mountd.

Tested-by: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
---
v10:
- Cache quota probe permission errors for one second for the same
  session and tree connection.
- Report the hidden, system, directory and archive attributes for
  the virtual quota file.

v9:
- Allow file and directory handles for quota queries. Initialize
  the scan wait queue for each open and check volume support even
  when no SID maps to a local UID. Keep updates on the quota file.
- Map quota SET_INFO errors before file-specific errors. Report
  missing quota support when the daemon has gone away.
- Wake IPC waiters after dropping the request lock. Skip the wakeup
  when the cancelled request is not waiting for IPC.
- Read cached probe results without taking the share mutex. Avoid
  the daemon semaphore for feature and generation checks, and put
  the quota cookie on a separate cache line.
- Use a per-CPU rwsem to serialize daemon replacement with IPC
  sends and quota replies without a shared reader count.
- Cache share-wide probe errors for one second, including an
  overlong share path. Keep permission errors, cancellation,
  interrupted waits and local resource failures out of the cache.
  Wake one waiter when the result cannot be shared.

v8:
- Allow CANCEL and disconnect to wake quota scans waiting for the
  same handle, including requests on another channel. Keep the
  original request deadline while waiting for the cursor.
- Cache ECONNREFUSED, EAGAIN and ENOBUFS from quota probes for one
  second per share. Keep permission and cancellation errors local
  to the caller.
- Drop the unused FILE_SYNCHRONOUS_IO definitions.
- Document why a nonzero SidListLength must match the entire
  SidBuffer even when the server ignores the StartSid fields.

v7:
- Validate quota open options without changing CreateOptions.
  Ignore unknown CREATE contexts and accept backup intent and valid
  file attributes. Check the lease context size and dialect, and open
  the quota file without an oplock.
- Cache ENOSYS from quota probes for five seconds. Use is_idmapped_mnt()
  for quota requests and skip probes on idmapped mounts before taking
  the share lock. Keep wake_up_all() because waiters are non-exclusive.

v6:
- Reuse the contexts collected by patch 2. Save the first quota error
  during the walk and apply it only when opening the quota file.
- Check quota handles in QUERY_INFO and SET_INFO after lookup. Keep
  quota handles out of ordinary file operations and use the common
  lookup helper to resolve compound file IDs.
- Return STATUS_UNEXPECTED_IO_ERROR for unexpected quota open failures.
  Reserve STATUS_NOT_SUPPORTED for EOPNOTSUPP, ENOSYS and ESRCH.
- Keep caller-specific probe errors out of the share cache. Check the
  deadline before taking over a probe and avoid caching timeouts after
  waiting for another probe.
- Check batched enumeration UIDs in the entries. The daemon can leave the
  response header UID unset.
- Wake synchronous IPC waits on CANCEL and disconnect instead of
  polling every 100 ms.
- Initialize __free() variables at allocation and keep goto-based cleanup
  in smb2_get_info_quota().

v5:
- Move write and copy credentials and EDQUOT handling to patch 1.
- Handle MxAc and QFid on quota opens. Return the same file ID for QFid
  and FileInternalInformation.
- Cache probe timeouts for five seconds. Keep the two-second IPC deadline
  and retry other transient errors after one second.
- Batch quota queries, enumeration and updates for up to 128 entries when
  mountd advertises KSMBD_IPC_FEATURE_QUOTA_BATCH. Use single-entry requests
  with older daemons.
- Give the quota IPC feature byte a named field at the existing ABI offset.
- Bound quota QUERY_INFO buffers by the 128-entry maximum and requested output
  length.
- Check search permission on the share root before opening a quota handle.
- Apply the idmapped-mount check to volume state requests.
- Distinguish backend ENOENT from a missing open handle.
- Use one jiffies snapshot for probe waits and mark the sequence update for
  lockless readers.
- Check inode hash membership with the lockless helper.
- Clarify mountd UID checks and SID-list precedence in code comments.

v4:
- Keep quota handles out of durable GUID lookups and avoid the inode hash lock
  when closing them.
- Disable quota handles and quota advertising on idmapped shares until mountd
  can translate quota UIDs safely.
- Update the enumeration cursor after the response is pinned.
- Allow concurrent daemon IPC reads, and let callers cancel while another
  worker probes quota support.
- Drop raced IPC replies when a request fails before it is sent.
- Resolve quota IPC paths under userspace_init_fs.
- Return quota handle attributes on CLOSE without reading share-root metadata.

v3:
- Map ENOSYS from volume quota state queries to STATUS_VOLUME_NOT_UPGRADED.
- Return zero-filled results for unmapped SIDs, including zero-subauthority
  SIDs and the invalid UID sentinel.
- Check exact quota query input lengths and SID-list alignment, and locate
  the open handle before checking the query buffers.
- Return STATUS_INVALID_PARAMETER for invalid quota threshold and limit
  values before applying updates.
- Allow guest volume-state queries with the accompanying ksmbd-tools patch.
- Map MAXIMUM_ALLOWED to specific read and write access bits.
- Read filesystem attributes from the share root.
- Cache quota probes per share for five seconds and invalidate the cache
  after daemon reconnect or reset. Retry transient errors after one second.
- Limit quota lists and enumeration responses to 128 entries. Check the
  entire update list before sending quota changes to mountd.
- Pass EDQUOT from EOF updates to the SET_INFO status mapping.
- Check init_net as well as the daemon port ID for quota replies.

v2:
- Check quota handles and granted access, deny guest and anonymous
  contexts, and check force user credentials before quota updates.
- Protect quota file ID reads and match the file pointer when closing a
  failed CREATE.
- Limit each quota query or update to one 30-second IPC deadline, use
  2-second probes, and check cancellation and disconnects during waits.
- Set the daemon PID and feature flags together before starting the server,
  serialize feature checks with delivery, and decode the feature byte as u8.
- Save the cursor for empty StartSid scans and send the zero buffer byte
  in quota enumeration completion responses.
- Apply destination credentials to COPYCHUNK and extent duplication, map
  EDQUOT in CREATE, SET_INFO and copy IOCTLs, and omit quota handles from
  rename conflict checks.
- Use the same quota IPC message layout and command numbers as v1.

 Documentation/filesystems/smb/ksmbd.rst |  26 +
 fs/smb/server/connection.c              |   6 +
 fs/smb/server/connection.h              |   9 +
 fs/smb/server/ksmbd_netlink.h           |  93 ++-
 fs/smb/server/ksmbd_work.h              |   7 +
 fs/smb/server/mgmt/share_config.c       |   3 +
 fs/smb/server/mgmt/share_config.h       |  13 +
 fs/smb/server/server.c                  |  10 +-
 fs/smb/server/smb2misc.c                |   1 +
 fs/smb/server/smb2pdu.c                 | 885 +++++++++++++++++++++---
 fs/smb/server/smb2pdu.h                 |  26 +
 fs/smb/server/smb_common.c              |   1 +
 fs/smb/server/transport_ipc.c           | 610 +++++++++++++++-
 fs/smb/server/transport_ipc.h           |  24 +
 fs/smb/server/vfs_cache.c               |  94 ++-
 fs/smb/server/vfs_cache.h               |  14 +-
 16 files changed, 1682 insertions(+), 140 deletions(-)

diff --git a/Documentation/filesystems/smb/ksmbd.rst b/Documentation/filesystems/smb/ksmbd.rst
index 728cfca13205..1e5e06ba36b1 100644
--- a/Documentation/filesystems/smb/ksmbd.rst
+++ b/Documentation/filesystems/smb/ksmbd.rst
@@ -104,6 +104,7 @@ Persistent handle              Under development.
 Resilient handle               Planned for future.
 SMB2 notify                    Under development.
 Sparse file support            Supported.
+SMB2 user quotas               Supported through ksmbd.mountd.
 DCE/RPC support                Partially Supported. a few calls(NetShareEnumAll,
                                NetServerGetInfo, SAMR, LSARPC) that are needed
                                for file server handled via netlink interface
@@ -164,6 +165,31 @@ How to run
 
 6. Access share from Windows or Linux using SMB3 client (cifs.ko or smbclient of samba)
 
+SMB2 user quotas
+================
+
+SMB2 quota queries and updates are handled by ksmbd.mountd through netlink.
+Quota support is optional, so older ksmbd-tools versions can still start the
+server and serve ordinary SMB requests. If the daemon does not advertise
+quota IPC support at startup, the kernel sends no quota requests, does not
+advertise volume quota support, and returns STATUS_NOT_SUPPORTED for quota
+operations.
+
+Guests can query volume quota support and state. Per-user quota queries
+require an authenticated session and a handle with read access to a file,
+directory or the quota file on the volume. Limit updates require a writable
+share, a quota file handle with write access and a session mapped to UID 0.
+A non-root force user on the share also prevents quota updates.
+
+Volume quota state queries also require the quota state IPC feature. They
+report whether quotas are tracked or enforced, and whether Btrfs accounting
+is incomplete or being rebuilt. If the daemon does not advertise this feature,
+these queries return STATUS_NOT_SUPPORTED instead of reporting quotas as off.
+
+See the `ksmbd-tools quota usage guide
+<https://github.com/cifsd-team/ksmbd-tools/blob/master/README.md#smb-user-quotas>`_
+for filesystem preparation and smbcquotas examples.
+
 Shutdown KSMBD
 ==============
 
diff --git a/fs/smb/server/connection.c b/fs/smb/server/connection.c
index 9c54acf5e6b9..dd1b6b7077d3 100644
--- a/fs/smb/server/connection.c
+++ b/fs/smb/server/connection.c
@@ -320,6 +320,7 @@ struct ksmbd_conn *ksmbd_conn_alloc(void)
 
 	init_waitqueue_head(&conn->req_running_q);
 	init_waitqueue_head(&conn->r_count_q);
+	init_waitqueue_head(&conn->ipc_wait_q);
 	INIT_LIST_HEAD(&conn->requests);
 	INIT_LIST_HEAD(&conn->async_requests);
 	INIT_LIST_HEAD(&conn->preauth_sess_table);
@@ -481,6 +482,8 @@ void ksmbd_all_conn_set_status(struct ksmbd_session *sess, u32 status)
 			    !ksmbd_conn_releasing(conn))
 				WRITE_ONCE(conn->status, status);
 			spin_unlock(&conn->request_lock);
+			if (status == KSMBD_SESS_NEED_RECONNECT)
+				ksmbd_conn_wake_ipc(conn);
 		}
 	}
 	up_read(&conn_list_lock);
@@ -492,6 +495,7 @@ void ksmbd_conn_abort(struct ksmbd_conn *conn)
 	if (!ksmbd_conn_exiting(conn) && !ksmbd_conn_releasing(conn))
 		ksmbd_conn_set_exiting(conn);
 	spin_unlock(&conn->request_lock);
+	ksmbd_conn_wake_ipc(conn);
 	wake_up_all(&conn->req_running_q);
 
 	if (conn->transport->ops->shutdown)
@@ -876,6 +880,7 @@ int ksmbd_conn_handler_loop(void *p)
 	spin_lock(&conn->request_lock);
 	ksmbd_conn_set_releasing(conn);
 	spin_unlock(&conn->request_lock);
+	ksmbd_conn_wake_ipc(conn);
 	/* TCP writers waiting for queue space must release their work references. */
 	wake_up_all(&conn->req_running_q);
 	ksmbd_conn_cancel_async_requests(conn);
@@ -995,6 +1000,7 @@ static void stop_sessions(void)
 	up_read(&conn_list_lock);
 
 	if (target) {
+		ksmbd_conn_wake_ipc(target);
 		t = target->transport;
 		if (t->ops->shutdown)
 			t->ops->shutdown(t);
diff --git a/fs/smb/server/connection.h b/fs/smb/server/connection.h
index 891612382d0f..6a8a6605cee4 100644
--- a/fs/smb/server/connection.h
+++ b/fs/smb/server/connection.h
@@ -103,6 +103,8 @@ struct ksmbd_conn {
 	DECLARE_BITMAP(seq_bitmap, KSMBD_CMD_SEQ_WINDOW);
 	wait_queue_head_t		req_running_q;
 	wait_queue_head_t		r_count_q;
+	/* Wake synchronous IPC waits on CANCEL or a connection state change. */
+	wait_queue_head_t		ipc_wait_q;
 	/* Lock to protect requests list*/
 	spinlock_t			request_lock;
 	/* Set under request_lock at teardown start and kept set thereafter. */
@@ -344,5 +346,12 @@ static inline void ksmbd_conn_set_releasing(struct ksmbd_conn *conn)
 	WRITE_ONCE(conn->status, KSMBD_SESS_RELEASING);
 }
 
+/* Call after publishing cancellation or connection state and dropping request_lock. */
+static inline void ksmbd_conn_wake_ipc(struct ksmbd_conn *conn)
+{
+	if (wq_has_sleeper(&conn->ipc_wait_q))
+		wake_up_interruptible_all(&conn->ipc_wait_q);
+}
+
 void ksmbd_all_conn_set_status(struct ksmbd_session *sess, u32 status);
 #endif /* __CONNECTION_H__ */
diff --git a/fs/smb/server/ksmbd_netlink.h b/fs/smb/server/ksmbd_netlink.h
index d47ac9237bdc..b6736c888e5c 100644
--- a/fs/smb/server/ksmbd_netlink.h
+++ b/fs/smb/server/ksmbd_netlink.h
@@ -59,6 +59,23 @@
 #define KSMBD_GENL_NAME		"SMBD_GENL"
 #define KSMBD_GENL_VERSION		0x01
 
+/* Features advertised in ksmbd_startup_request.ipc_features. */
+#define KSMBD_IPC_FEATURE_QUOTA		0x01
+#define KSMBD_IPC_FEATURE_QUOTA_STATE	0x02
+#define KSMBD_IPC_FEATURE_QUOTA_BATCH	0x04
+#define KSMBD_QUOTA_MAX_PATH		4096
+#define KSMBD_QUOTA_MAX_ENTRIES		128
+
+/* FILE_FS_CONTROL_INFORMATION quota state flags. */
+#define KSMBD_QUOTA_STATE_TRACK		0x00000001
+#define KSMBD_QUOTA_STATE_ENFORCE		0x00000002
+#define KSMBD_QUOTA_STATE_INCOMPLETE	0x00000100
+#define KSMBD_QUOTA_STATE_REBUILDING	0x00000200
+#define KSMBD_QUOTA_STATE_MASK		(KSMBD_QUOTA_STATE_TRACK | \
+					 KSMBD_QUOTA_STATE_ENFORCE | \
+					 KSMBD_QUOTA_STATE_INCOMPLETE | \
+					 KSMBD_QUOTA_STATE_REBUILDING)
+
 #define KSMBD_REQ_MAX_ACCOUNT_NAME_SZ	48
 #define KSMBD_REQ_MAX_HASH_SZ		18
 #define KSMBD_REQ_MAX_SHARE_NAME	64
@@ -120,7 +137,8 @@ struct ksmbd_startup_request {
 	__u32	max_ip_connections;	/* Number of maximum connection per ip address */
 	__s8	aapl_model[32];		/* AAPL model string for Finder icon, e.g. "Xserve" */
 	__u32	max_sessions_per_connection; /* Maximum sessions per connection */
-	__s8	reserved[462];		/* Reserved room */
+	__u8	ipc_features;		/* KSMBD_IPC_FEATURE_* */
+	__s8	reserved[461];		/* Reserved room */
 	__u8	request_wq_mode;	/* enum ksmbd_wq_mode */
 	__u32	ifc_list_sz;		/* interfaces list size */
 	__s8	____payload[];
@@ -298,6 +316,76 @@ struct ksmbd_spnego_authen_response {
 	__u8	payload[]; /* session key + AP_REP */
 };
 
+enum ksmbd_quota_command {
+	KSMBD_QUOTA_GET = 1,
+	KSMBD_QUOTA_GET_NEXT,
+	KSMBD_QUOTA_SET,
+	KSMBD_QUOTA_PROBE,
+	KSMBD_QUOTA_GET_STATE,
+	KSMBD_QUOTA_GET_BATCH,
+	KSMBD_QUOTA_GET_NEXT_BATCH,
+	KSMBD_QUOTA_SET_BATCH,
+};
+
+/*
+ * With KSMBD_IPC_FEATURE_QUOTA_BATCH, GET_BATCH and SET_BATCH append
+ * count entries after path_len bytes rounded up to an 8-byte boundary.
+ * GET_NEXT_BATCH sends only the path, with uid as the inclusive start
+ * and count as the maximum number of entries to return.
+ *
+ * GET_BATCH returns one entry per UID in request order, with -ENOENT
+ * for a missing quota. GET_NEXT_BATCH returns increasing UIDs in entries[]
+ * and an empty list at EOF. The response header uid is unused for this
+ * command. SET_BATCH and failed requests return only the response header.
+ * Single-entry commands ignore count.
+ */
+struct ksmbd_quota_entry {
+	__u32	uid;
+	__s32	status;
+	__u64	used;
+	__s64	threshold;
+	__s64	limit;
+};
+
+/*
+ * Limits are in bytes. Use -1 to denote an unlimited threshold or limit.
+ * Senders zero unused reserved fields. Receivers ignore them. Use those fields
+ * for extensions without changing the structure sizes or the path offset.
+ * Extensions that change behavior require capability negotiation.
+ */
+struct ksmbd_quota_request {
+	__u32	handle;
+	__u32	command;
+	__u64	cookie;
+	__u64	session_id;
+	__u64	connect_id;
+	__u64	ino;
+	__s64	threshold;
+	__s64	limit;
+	__u32	uid;
+	__u32	dev_major;
+	__u32	dev_minor;
+	__s32	fsid[2];
+	__u32	count;
+	__u32	reserved[15];
+	__u32	path_len;
+	__s8	path[];
+};
+
+struct ksmbd_quota_response {
+	__u32	handle;
+	__s32	status;
+	__u64	cookie;
+	__u64	used;
+	__s64	threshold;
+	__s64	limit;
+	__u32	uid;
+	__u32	flags;		/* Flags are used only with GET_STATE (KSMBD_QUOTA_STATE_*). */
+	__u32	count;
+	__u32	reserved[15];
+	struct ksmbd_quota_entry entries[];
+};
+
 /*
  * This also used as NETLINK attribute type value.
  *
@@ -334,6 +422,9 @@ enum ksmbd_event {
 	KSMBD_EVENT_LOGIN_REQUEST_EXT,
 	KSMBD_EVENT_LOGIN_RESPONSE_EXT,
 
+	KSMBD_EVENT_QUOTA_REQUEST,
+	KSMBD_EVENT_QUOTA_RESPONSE,
+
 	__KSMBD_EVENT_MAX,
 	KSMBD_EVENT_MAX = __KSMBD_EVENT_MAX - 1
 };
diff --git a/fs/smb/server/ksmbd_work.h b/fs/smb/server/ksmbd_work.h
index 4e12ac4e171f..e4178886afda 100644
--- a/fs/smb/server/ksmbd_work.h
+++ b/fs/smb/server/ksmbd_work.h
@@ -108,6 +108,7 @@ struct ksmbd_work {
 	bool				session_setup_reauth:1;
 	/* Retain the binding decision for response signing and preauth hashing. */
 	bool				session_setup_binding:1;
+	bool				ipc_waiting;
 
 	unsigned int                    remote_key;
 	/* cancel works */
@@ -158,6 +159,12 @@ static inline void *ksmbd_req_buf_next(struct ksmbd_work *work)
 	return work->request_buf + work->next_smb2_rcv_hdr_off + 4;
 }
 
+static inline void ksmbd_work_start_ipc_wait(struct ksmbd_work *work)
+{
+	/* Publish the waiter before checking state. Pairs with cmpxchg() in smb2_cancel(). */
+	smp_store_mb(work->ipc_waiting, true);
+}
+
 int ksmbd_work_status(const struct ksmbd_work *work);
 struct ksmbd_work *ksmbd_alloc_work_struct(void);
 void ksmbd_free_work_struct(struct ksmbd_work *work);
diff --git a/fs/smb/server/mgmt/share_config.c b/fs/smb/server/mgmt/share_config.c
index 33714cbdc228..75cb137f9254 100644
--- a/fs/smb/server/mgmt/share_config.c
+++ b/fs/smb/server/mgmt/share_config.c
@@ -255,6 +255,9 @@ static struct ksmbd_share_config *share_config_request(struct ksmbd_work *work,
 		goto out;
 
 	share->flags = resp->flags;
+	mutex_init(&share->quota_probe_lock);
+	seqcount_mutex_init(&share->quota_probe_seq, &share->quota_probe_lock);
+	init_waitqueue_head(&share->quota_probe_wait);
 	atomic_set(&share->refcount, 1);
 	ksmbd_share_tree_conn_init(share);
 	INIT_LIST_HEAD(&share->veto_list);
diff --git a/fs/smb/server/mgmt/share_config.h b/fs/smb/server/mgmt/share_config.h
index 3ed034a6725b..192fad48c81d 100644
--- a/fs/smb/server/mgmt/share_config.h
+++ b/fs/smb/server/mgmt/share_config.h
@@ -8,8 +8,11 @@
 
 #include <linux/workqueue.h>
 #include <linux/hashtable.h>
+#include <linux/mutex.h>
 #include <linux/path.h>
+#include <linux/seqlock.h>
 #include <linux/unicode.h>
+#include <linux/wait.h>
 
 struct ksmbd_work;
 
@@ -25,6 +28,16 @@ struct ksmbd_share_config {
 
 	struct path		vfs_path;
 
+	struct mutex		quota_probe_lock;
+	wait_queue_head_t	quota_probe_wait;
+	unsigned long		quota_probe_expires;
+	seqcount_mutex_t	quota_probe_seq;
+	u64			quota_probe_generation;
+	u64			quota_probe_session_id;
+	int			quota_probe_tree_id;
+	int			quota_probe_status;
+	bool			quota_probe_inflight;
+
 	atomic_t		refcount;
 #ifdef CONFIG_PROC_FS
 	atomic_t		tree_connections;
diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
index b2108aecbafa..11b46b2f3c11 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -821,10 +821,15 @@ static int __init ksmbd_server_init(void)
 {
 	int ret;
 
+	/* The kill_server attribute can reset the daemon as soon as it appears. */
+	ret = percpu_init_rwsem(&ksmbd_ipc_daemon_lock);
+	if (ret)
+		return ret;
+
 	ret = class_register(&ksmbd_control_class);
 	if (ret) {
 		pr_err("Unable to register ksmbd-control class\n");
-		return ret;
+		goto err_daemon_lock;
 	}
 
 	ret = ksmbd_proc_init();
@@ -898,6 +903,8 @@ static int __init ksmbd_server_init(void)
 	ksmbd_proc_cleanup();
 err_unregister:
 	class_unregister(&ksmbd_control_class);
+err_daemon_lock:
+	percpu_free_rwsem(&ksmbd_ipc_daemon_lock);
 
 	return ret;
 }
@@ -916,6 +923,7 @@ static void __exit ksmbd_server_exit(void)
 	 */
 	ksmbd_conn_wq_destroy();
 	ksmbd_release_inode_hash();
+	percpu_free_rwsem(&ksmbd_ipc_daemon_lock);
 }
 
 MODULE_AUTHOR("Namjae Jeon <linkinjeon@kernel.org>");
diff --git a/fs/smb/server/smb2misc.c b/fs/smb/server/smb2misc.c
index 4103a33e6f84..e8bfedde127b 100644
--- a/fs/smb/server/smb2misc.c
+++ b/fs/smb/server/smb2misc.c
@@ -560,6 +560,7 @@ int ksmbd_smb2_check_message(struct ksmbd_work *work)
 	 */
 	if (smb2_check_sequence_number(work, hdr)) {
 		ksmbd_conn_set_exiting(work->conn);
+		ksmbd_conn_wake_ipc(work->conn);
 		return 1;
 	}
 
diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 0226d09a48df..f282fe8bbcb1 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -72,6 +72,7 @@ static void __wbuf(struct ksmbd_work *work, void **req, void **rsp)
 
 /* MAXFILESIZE in [MS-FSA] 2.1.5.3 Server Requests a Write. */
 #define SMB2_MAX_FILE_SIZE		0xfffffff0000ULL
+#define SMB2_QUOTA_FILE_NAME		"$Extend/$Quota:$Q:$INDEX_ALLOCATION"
 
 struct channel *lookup_chann_list(struct ksmbd_session *sess, struct ksmbd_conn *conn)
 {
@@ -1009,6 +1010,13 @@ static size_t smb2_query_info_rsp_bound(u8 info_type, u8 file_info_class)
 {
 	size_t fixed_size;
 
+	/* The largest allowed quota list with maximum-length SIDs. */
+	if (info_type == SMB2_O_INFO_QUOTA)
+		return offsetof(struct smb2_query_info_rsp, Buffer) +
+		       KSMBD_QUOTA_MAX_ENTRIES *
+		       ALIGN(sizeof(struct smb2_file_quota_info) +
+			     CIFS_SID_BASE_SIZE +
+			     SID_MAX_SUB_AUTHORITIES * sizeof(__le32), 8);
 	if (info_type != SMB2_O_INFO_FILE)
 		return 0;
 
@@ -1028,6 +1036,20 @@ static size_t smb2_query_info_rsp_bound(u8 info_type, u8 file_info_class)
 	       fixed_size + PATH_MAX * sizeof(__le16);
 }
 
+static size_t smb2_query_info_req_bound(const struct smb2_query_info_req *req)
+{
+	size_t bound = smb2_query_info_rsp_bound(req->InfoType,
+						 req->FileInfoClass);
+	size_t hdr_len = offsetof(struct smb2_query_info_rsp, Buffer);
+
+	if (bound && (req->InfoType == SMB2_O_INFO_QUOTA ||
+		      (req->InfoType == SMB2_O_INFO_FILE &&
+		       req->FileInfoClass == SMB_FIND_FILE_POSIX_INFO)))
+		bound = hdr_len + min_t(size_t, bound - hdr_len,
+					le32_to_cpu(req->OutputBufferLength));
+	return bound;
+}
+
 /*
  * Return the reply bound without the RFC1002 prefix, or 0 to fall back.
  * On success, *req_size is the minimum request size. The reply bound
@@ -1056,16 +1078,9 @@ static size_t smb2_chained_rsp_bound(const struct smb_version_values *vals,
 		*req_size = sizeof(*req);
 		if (len < *req_size)
 			return 0;
-		bound = smb2_query_info_rsp_bound(req->InfoType, req->FileInfoClass);
+		bound = smb2_query_info_req_bound(req);
 		if (!bound)
 			return 0;
-		if (req->FileInfoClass == SMB_FIND_FILE_POSIX_INFO) {
-			size_t hdr_len = offsetof(struct smb2_query_info_rsp, Buffer);
-
-			/* POSIX info checks the output limit before copying the name. */
-			bound = hdr_len + min_t(size_t, bound - hdr_len,
-						le32_to_cpu(req->OutputBufferLength));
-		}
 		return max(min_payload, bound);
 	}
 	default:
@@ -1132,14 +1147,15 @@ int smb2_allocate_rsp_buf(struct ksmbd_work *work)
 		struct smb2_query_info_req *req;
 
 		if (get_rfc1002_len(work->request_buf) <
-		    offsetof(struct smb2_query_info_req, OutputBufferLength))
+		    offsetofend(struct smb2_query_info_req, OutputBufferLength))
 			return -EINVAL;
 
 		req = smb_get_msg(work->request_buf);
-		if (req->InfoType == SMB2_O_INFO_FILE &&
-		    req->FileInfoClass == FILE_ALL_INFORMATION)
-			sz = min(large_sz, sizeof(__be32) +
-				 smb2_query_info_rsp_bound(req->InfoType, req->FileInfoClass));
+		if ((req->InfoType == SMB2_O_INFO_FILE &&
+		     req->FileInfoClass == FILE_ALL_INFORMATION) ||
+		    req->InfoType == SMB2_O_INFO_QUOTA)
+			sz = max(sz, min(large_sz, sizeof(__be32) +
+					  smb2_query_info_req_bound(req)));
 		else if ((req->InfoType == SMB2_O_INFO_FILE &&
 			  (req->FileInfoClass == FILE_FULL_EA_INFORMATION ||
 			   req->FileInfoClass == FILE_NORMALIZED_NAME_INFORMATION ||
@@ -3177,6 +3193,7 @@ int smb2_sess_setup(struct ksmbd_work *work)
 			}
 			if (try_delay) {
 				ksmbd_conn_set_need_reconnect(conn);
+				ksmbd_conn_wake_ipc(conn);
 				ssleep(5);
 				ksmbd_conn_set_need_setup(conn);
 			}
@@ -4202,6 +4219,7 @@ struct smb2_open_contexts {
 	struct create_context *app_instance_id;
 	struct create_context *app_instance_version;
 	struct create_context *durable[DURABLE_REQ];
+	int quota_err;
 };
 
 static struct create_context **smb2_create_context_slot(struct smb2_open_contexts *ctx,
@@ -4246,6 +4264,26 @@ static struct create_context **smb2_create_context_slot(struct smb2_open_context
 	return NULL;
 }
 
+static int smb2_quota_context_error(struct smb2_open_contexts *ctx,
+				    struct create_context **slot, u32 len)
+{
+	if (!slot)
+		return 0;
+
+	/* Only MxAc accepts an optional timestamp. */
+	if (slot == &ctx->mxac)
+		return ctx->mxac || (len && len != sizeof(__le64)) ? -EINVAL : 0;
+	if (slot == &ctx->qfid)
+		return ctx->qfid || len ? -EINVAL : 0;
+	if (slot == &ctx->lease)
+		return ctx->lease ? -EINVAL : 0;
+
+	/* FILE_OPEN ignores initial attributes on the quota file. */
+	if (slot == &ctx->ea || slot == &ctx->sd || slot == &ctx->alloc)
+		return 0;
+	return -EOPNOTSUPP;
+}
+
 /*
  * Validate the whole chain and keep the first instance of each known tag.
  * The individual handlers check the payload when they use the context.
@@ -4285,6 +4323,9 @@ static int smb2_parse_open_contexts(struct smb2_create_req *req,
 		slot = smb2_create_context_slot(ctx, cc->Buffer, name_len);
 		if (slot == &ctx->posix && ctx->posix)
 			return -EINVAL;
+		/* Defer the first quota error until the file name is known. */
+		if (!ctx->quota_err)
+			ctx->quota_err = smb2_quota_context_error(ctx, slot, value_len);
 		if (slot && !*slot)
 			*slot = cc;
 
@@ -4764,6 +4805,85 @@ static int smb2_handle_app_instance_id(struct ksmbd_work *work,
 	return ksmbd_close_fd_app_instance_id(work, old_fp, closed);
 }
 
+static struct file *smb2_open_quota(struct ksmbd_work *work,
+				    const struct smb2_create_req *req,
+				    const struct smb2_open_contexts *ctx)
+{
+	const struct path *path = &work->tcon->share_conf->vfs_path;
+	u32 off = le32_to_cpu(req->CreateContextsOffset);
+	struct file *filp;
+	int rc;
+
+	if (!ksmbd_user_authenticated(work->sess->user) ||
+	    test_tree_conn_flag(work->tcon, KSMBD_TREE_CONN_FLAG_GUEST_ACCOUNT))
+		return ERR_PTR(-EACCES);
+	if (le32_to_cpu(req->ImpersonationLevel) > le32_to_cpu(IL_DELEGATE) ||
+	    !req->DesiredAccess || (req->DesiredAccess & ~DESIRED_ACCESS_MASK) ||
+	    (req->CreateOptions & ~CREATE_OPTIONS_MASK_LE) ||
+	    (req->FileAttributes & ~FILE_ATTRIBUTE_MASK_LE) ||
+	    (req->ShareAccess & ~(FILE_SHARE_READ_LE | FILE_SHARE_WRITE_LE |
+				 FILE_SHARE_DELETE_LE)))
+		return ERR_PTR(-EINVAL);
+	if (req->CreateDisposition != FILE_OPEN_LE ||
+	    (req->CreateOptions & (FILE_DIRECTORY_FILE_LE | FILE_DELETE_ON_CLOSE_LE |
+				   FILE_OPEN_BY_FILE_ID_LE | CREATE_TREE_CONNECTION |
+				   FILE_RESERVE_OPFILTER_LE)))
+		return ERR_PTR(-EOPNOTSUPP);
+
+	if (req->CreateContextsLength) {
+		if (!IS_ALIGNED(off, 8) ||
+		    off < offsetof(struct smb2_create_req, Buffer) ||
+		    off < le16_to_cpu(req->NameOffset) + le16_to_cpu(req->NameLength))
+			return ERR_PTR(-EINVAL);
+		if (ctx->quota_err)
+			return ERR_PTR(ctx->quota_err);
+		if (ctx->ea && (req->CreateOptions & FILE_NO_EA_KNOWLEDGE_LE))
+			return ERR_PTR(-EACCES);
+	} else if (off) {
+		return ERR_PTR(-EINVAL);
+	}
+
+	/* Validate the request, but grant no oplock on the virtual file. */
+	switch (req->RequestedOplockLevel) {
+	case SMB2_OPLOCK_LEVEL_NONE:
+	case SMB2_OPLOCK_LEVEL_II:
+	case SMB2_OPLOCK_LEVEL_EXCLUSIVE:
+	case SMB2_OPLOCK_LEVEL_BATCH:
+		break;
+	case SMB2_OPLOCK_LEVEL_LEASE:
+		if (work->conn->dialect < SMB21_PROT_ID)
+			return ERR_PTR(-EINVAL);
+		if (ctx->lease) {
+			u32 len = le32_to_cpu(ctx->lease->DataLength);
+
+			if (len != sizeof(struct lease_context) &&
+			    (work->conn->dialect < SMB30_PROT_ID ||
+			     len != sizeof(struct lease_context_v2)))
+				return ERR_PTR(-EINVAL);
+		}
+		break;
+	default:
+		return ERR_PTR(-EOPNOTSUPP);
+	}
+
+	/* Use the directory only to identify the quota filesystem. */
+	rc = ksmbd_override_fsids(work);
+	if (rc)
+		return ERR_PTR(rc);
+	rc = inode_permission(mnt_idmap(path->mnt), d_inode(path->dentry), MAY_EXEC);
+	filp = rc ? ERR_PTR(rc) : dentry_open(path, O_PATH, current_cred());
+	ksmbd_revert_fsids(work);
+	if (IS_ERR(filp))
+		return filp;
+
+	rc = ksmbd_ipc_quota_probe(work);
+	if (rc) {
+		fput(filp);
+		return ERR_PTR(rc);
+	}
+	return filp;
+}
+
 /**
  * smb2_open() - handler for smb file open request
  * @work:	smb work containing request buffer
@@ -4785,13 +4905,13 @@ int smb2_open(struct ksmbd_work *work)
 	struct kstat stat;
 	struct smb2_open_contexts ctx = {};
 	struct lease_ctx_info *lc = NULL;
-	struct oplock_info *opinfo;
+	struct oplock_info *opinfo = NULL;
 	struct durable_info dh_info = {0};
 	__le32 *next_ptr = NULL;
 	int req_op_level = 0, open_flags = 0, may_flags = 0, file_info = 0;
 	int rc = 0;
 	int contxt_cnt = 0;
-	bool posix_ctxt = false;
+	bool quota = false, posix_ctxt = false;
 	bool aapl_ctxt = false;
 	bool durable_enabled;
 	bool durable_rsp = true;
@@ -4873,6 +4993,27 @@ int smb2_open(struct ksmbd_work *work)
 
 		ksmbd_debug(SMB, "converted name = %s\n", name);
 
+		if (!posix_ctxt && !strcasecmp(name, SMB2_QUOTA_FILE_NAME)) {
+			quota = true;
+			filp = smb2_open_quota(work, req, &ctx);
+			if (IS_ERR(filp)) {
+				rc = PTR_ERR(filp);
+				goto err_out2;
+			}
+
+			maximal_access = cpu_to_le32(GENERIC_READ_FLAGS);
+			if (!user_uid(sess->user) &&
+			    uid_eq(filp->f_cred->fsuid, GLOBAL_ROOT_UID) &&
+			    test_tree_conn_flag(tcon, KSMBD_TREE_CONN_FLAG_WRITABLE))
+				maximal_access |= cpu_to_le32(GENERIC_WRITE_FLAGS);
+			daccess = smb_map_generic_desired_access(req->DesiredAccess);
+			if (daccess & FILE_MAXIMAL_ACCESS_LE) {
+				daccess &= ~FILE_MAXIMAL_ACCESS_LE;
+				daccess |= maximal_access;
+			}
+			goto open_fd;
+		}
+
 		if (posix_ctxt == false) {
 			if (strchr(name, ':')) {
 				if (!test_share_config_flag(work->tcon->share_conf,
@@ -5467,8 +5608,9 @@ int smb2_open(struct ksmbd_work *work)
 
 	ksmbd_vfs_set_fadvise(filp, req->CreateOptions);
 
+open_fd:
 	/* Obtain Volatile-ID */
-	fp = ksmbd_open_fd(work, filp);
+	fp = ksmbd_open_fd(work, filp, quota);
 	if (IS_ERR(fp)) {
 		fput(filp);
 		rc = PTR_ERR(fp);
@@ -5485,6 +5627,26 @@ int smb2_open(struct ksmbd_work *work)
 		goto err_out;
 	}
 
+	fp->cdoption = req->CreateDisposition;
+	fp->daccess = daccess;
+	fp->saccess = req->ShareAccess;
+	fp->coption = req->CreateOptions;
+
+	if (quota) {
+		/* The virtual quota file has no oplock, timestamps or size. */
+		memset_after(rsp, 0, hdr);
+		file_info = FILE_OPENED;
+		fp->f_ci->m_fattr =
+			FILE_ATTRIBUTE_HIDDEN_LE | FILE_ATTRIBUTE_SYSTEM_LE |
+			FILE_ATTRIBUTE_DIRECTORY_LE | FILE_ATTRIBUTE_ARCHIVE_LE;
+		/* MS-FSCC 2.1.9: the virtual quota file has no unique disk ID. */
+		stat.ino = SMB2_NO_FID;
+		read_lock(&sess->file_table.lock);
+		rsp->VolatileFileId = fp->volatile_id;
+		read_unlock(&sess->file_table.lock);
+		goto create_rsp;
+	}
+
 	/*
 	 * Publish the client and create GUID before an oplock/lease break can
 	 * make this CREATE pending.  A replay of that in-flight CREATE must find
@@ -5511,11 +5673,7 @@ int smb2_open(struct ksmbd_work *work)
 			goto err_out;
 	}
 
-	fp->cdoption = req->CreateDisposition;
 	fp->create_file_attributes = req->FileAttributes;
-	fp->daccess = daccess;
-	fp->saccess = req->ShareAccess;
-	fp->coption = req->CreateOptions;
 
 	/* Set default windows and posix acls if creating new file */
 	if (created) {
@@ -5840,7 +5998,6 @@ int smb2_open(struct ksmbd_work *work)
 	reconnected_fp:
 	if (dh_info.replay)
 		file_info = le32_to_cpu(fp->create_action);
-	rsp->StructureSize = cpu_to_le16(89);
 	opinfo = opinfo_get(fp);
 	rsp->OplockLevel = opinfo != NULL ? opinfo->level : 0;
 	/*
@@ -5853,8 +6010,6 @@ int smb2_open(struct ksmbd_work *work)
 		rsp->OplockLevel = SMB2_OPLOCK_LEVEL_NONE;
 		durable_rsp = false;
 	}
-	rsp->Flags = 0;
-	rsp->CreateAction = cpu_to_le32(file_info);
 	rsp->CreationTime = cpu_to_le64(fp->create_time);
 	time = ksmbd_UnixTimeToNT(stat.atime);
 	rsp->LastAccessTime = cpu_to_le64(time);
@@ -5883,12 +6038,15 @@ int smb2_open(struct ksmbd_work *work)
 		rsp->AllocationSize = cpu_to_le64(fp->allocation_size);
 		rsp->EndofFile = S_ISDIR(stat.mode) ? 0 : cpu_to_le64(stat.size);
 	}
-	rsp->FileAttributes = fp->f_ci->m_fattr;
+	rsp->VolatileFileId = fp->volatile_id;
 
+create_rsp:
+	rsp->StructureSize = cpu_to_le16(89);
+	rsp->Flags = 0;
+	rsp->CreateAction = cpu_to_le32(file_info);
+	rsp->FileAttributes = fp->f_ci->m_fattr;
 	rsp->Reserved2 = 0;
-
 	rsp->PersistentFileId = fp->persistent_id;
-	rsp->VolatileFileId = fp->volatile_id;
 
 	rsp->CreateContextsOffset = 0;
 	rsp->CreateContextsLength = 0;
@@ -5914,24 +6072,26 @@ int smb2_open(struct ksmbd_work *work)
 	opinfo_put(opinfo);
 
 	if (ctx.mxac) {
-		struct create_context *mxac_ccontext;
+		struct create_mxac_rsp *mxac;
 
-		if (maximal_access == 0)
-			ksmbd_vfs_query_maximal_access(idmap,
-						       path.dentry,
+		if (!quota && !maximal_access)
+			ksmbd_vfs_query_maximal_access(idmap, path.dentry,
 						       &maximal_access);
-		mxac_ccontext = (struct create_context *)(rsp->Buffer +
-				le32_to_cpu(rsp->CreateContextsLength));
+		mxac = (void *)(rsp->Buffer + le32_to_cpu(rsp->CreateContextsLength));
 		contxt_cnt++;
-		create_mxac_rsp_buf(rsp->Buffer +
-				le32_to_cpu(rsp->CreateContextsLength),
-				le32_to_cpu(maximal_access));
+		create_mxac_rsp_buf((char *)mxac, le32_to_cpu(maximal_access));
+		if (quota && ctx.mxac->DataLength &&
+		    get_unaligned_le64(smb2_context_data(ctx.mxac)) ==
+		    le64_to_cpu(rsp->ChangeTime)) {
+			mxac->QueryStatus = STATUS_NONE_MAPPED;
+			mxac->MaximalAccess = 0;
+		}
 		le32_add_cpu(&rsp->CreateContextsLength,
 			     conn->vals->create_mxac_size);
 		iov_len += conn->vals->create_mxac_size;
 		if (next_ptr)
 			*next_ptr = cpu_to_le32(next_off);
-		next_ptr = &mxac_ccontext->Next;
+		next_ptr = &mxac->ccontext.Next;
 		next_off = conn->vals->create_mxac_size;
 	}
 
@@ -6043,7 +6203,8 @@ int smb2_open(struct ksmbd_work *work)
 		path_put(&path);
 
 err_out1:
-	ksmbd_revert_fsids(work);
+	if (!quota)
+		ksmbd_revert_fsids(work);
 
 err_out2:
 	if (!rc) {
@@ -6071,7 +6232,25 @@ int smb2_open(struct ksmbd_work *work)
 	if (rc) {
 		if (rc == -EINVAL)
 			rsp->hdr.Status = STATUS_INVALID_PARAMETER;
-		else if (rc == -EBADMSG)
+		else if (rc == -EMFILE || (quota && rc == -ENOMEM))
+			rsp->hdr.Status = STATUS_INSUFFICIENT_RESOURCES;
+		else if (quota) {
+			if (rc == -ENOTCONN)
+				rsp->hdr.Status = STATUS_NETWORK_NAME_DELETED;
+			else if (!rsp->hdr.Status) {
+				if (rc == -EACCES || rc == -EPERM)
+					rsp->hdr.Status = STATUS_ACCESS_DENIED;
+				else if (rc == -EOPNOTSUPP || rc == -ENOSYS ||
+					 rc == -ESRCH)
+					rsp->hdr.Status = STATUS_NOT_SUPPORTED;
+				else if (rc == -ETIME || rc == -ETIMEDOUT)
+					rsp->hdr.Status = STATUS_IO_TIMEOUT;
+				else if (rc == -ECANCELED)
+					rsp->hdr.Status = STATUS_CANCELLED;
+				else if (rc == -ESHUTDOWN)
+					rsp->hdr.Status = STATUS_CONNECTION_DISCONNECTED;
+			}
+		} else if (rc == -EBADMSG)
 			rsp->hdr.Status = STATUS_EA_LIST_INCONSISTENT;
 		else if (rc == -EOPNOTSUPP)
 			rsp->hdr.Status = STATUS_NOT_SUPPORTED;
@@ -6095,8 +6274,6 @@ int smb2_open(struct ksmbd_work *work)
 			rsp->hdr.Status = STATUS_NO_SUCH_DEVICE;
 		else if (rc == -EEXIST)
 			rsp->hdr.Status = STATUS_OBJECT_NAME_COLLISION;
-		else if (rc == -EMFILE)
-			rsp->hdr.Status = STATUS_INSUFFICIENT_RESOURCES;
 		else if (rc == -ENOSPC)
 			rsp->hdr.Status = STATUS_DISK_FULL;
 		else if (rc == -EDQUOT)
@@ -6112,7 +6289,7 @@ int smb2_open(struct ksmbd_work *work)
 			if (created)
 				ksmbd_vfs_unlink(fp->filp);
 			if (work->request_open == fp) {
-				ksmbd_close_fd(work, fp->volatile_id);
+				ksmbd_close_fd_by_fp(work, fp);
 				smb2_complete_request_open(work);
 			} else {
 				if (dh_info.reconnected && fp == dh_info.fp)
@@ -8013,10 +8190,15 @@ static int get_file_internal_info(struct smb2_query_info_rsp *rsp,
 	struct kstat stat;
 	int ret;
 
-	ret = vfs_getattr(&fp->filp->f_path, &stat, STATX_BASIC_STATS,
-			  AT_STATX_SYNC_AS_STAT);
-	if (ret)
-		return ret;
+	if (fp->is_quota) {
+		/* Match QFid without exposing the share root's inode number. */
+		stat.ino = SMB2_NO_FID;
+	} else {
+		ret = vfs_getattr(&fp->filp->f_path, &stat, STATX_BASIC_STATS,
+				  AT_STATX_SYNC_AS_STAT);
+		if (ret)
+			return ret;
+	}
 
 	file_info = (struct smb2_file_internal_info *)rsp->Buffer;
 	file_info->IndexNumber = cpu_to_le64(stat.ino);
@@ -8321,11 +8503,15 @@ static int smb2_get_info_file(struct ksmbd_work *work,
 		pid = req->PersistentFileId;
 	}
 
-	fp = ksmbd_lookup_fd_slow(work, id, pid);
+	fp = ksmbd_lookup_handle_slow(work, id, pid);
 	if (!fp)
 		return -ENOENT;
 
 	fileinfoclass = req->FileInfoClass;
+	if (fp->is_quota && fileinfoclass != FILE_INTERNAL_INFORMATION) {
+		ksmbd_fd_put(work, fp);
+		return -ENOENT;
+	}
 
 	switch (fileinfoclass) {
 	case FILE_ACCESS_INFORMATION:
@@ -8449,16 +8635,22 @@ static int smb2_get_info_filesystem(struct ksmbd_work *work,
 	struct ksmbd_conn *conn = work->conn;
 	struct ksmbd_share_config *share = work->tcon->share_conf;
 	struct ksmbd_file *fp;
-	int fsinfoclass = 0;
+	int fsinfoclass = req->FileInfoClass;
+	bool posix = fsinfoclass == FS_POSIX_INFORMATION;
 	struct kstatfs stfs;
 	struct path path;
 	int rc = 0, len;
 	unsigned int fixed_len = 0;
 	u64 id, pid;
 
-	if (req->FileInfoClass == FS_POSIX_INFORMATION) {
-		if (conn->dialect != SMB311_PROT_ID ||
-		    !work->tcon->posix_extensions) {
+	if (fsinfoclass == FS_ATTRIBUTE_INFORMATION) {
+		if (!share->path)
+			return -EIO;
+		path = share->vfs_path;
+		path_get(&path);
+	} else if (posix || fsinfoclass == FS_CONTROL_INFORMATION) {
+		if (posix && (conn->dialect != SMB311_PROT_ID ||
+			      !work->tcon->posix_extensions)) {
 			rsp->hdr.Status = STATUS_INVALID_INFO_CLASS;
 			return -EOPNOTSUPP;
 		}
@@ -8468,10 +8660,12 @@ static int smb2_get_info_filesystem(struct ksmbd_work *work,
 			id = work->compound_fid;
 			pid = work->compound_pfid;
 		}
-		fp = ksmbd_lookup_fd_slow(work, id, pid);
-		if (!fp)
+		fp = ksmbd_lookup_handle_slow(work, id, pid);
+		if (!fp) {
+			rsp->hdr.Status = STATUS_FILE_CLOSED;
 			return -ENOENT;
-		if (!fp->is_posix_ctxt) {
+		}
+		if (posix && !fp->is_posix_ctxt) {
 			ksmbd_fd_put(work, fp);
 			rsp->hdr.Status = STATUS_INVALID_INFO_CLASS;
 			return -EOPNOTSUPP;
@@ -8498,8 +8692,6 @@ static int smb2_get_info_filesystem(struct ksmbd_work *work,
 		return -EIO;
 	}
 
-	fsinfoclass = req->FileInfoClass;
-
 	switch (fsinfoclass) {
 	case FS_DEVICE_INFORMATION:
 	{
@@ -8549,6 +8741,8 @@ static int smb2_get_info_filesystem(struct ksmbd_work *work,
 		if (!(fa.fsx_xflags & FS_XFLAG_CASENONPRESERVING))
 			attrs |= FILE_CASE_PRESERVED_NAMES;
 
+		if (!ksmbd_ipc_quota_probe(work))
+			attrs |= FILE_VOLUME_QUOTAS;
 		info->Attributes = cpu_to_le32(attrs);
 		info->Attributes |= cpu_to_le32(server_conf.share_fake_fscaps);
 
@@ -8677,13 +8871,25 @@ static int smb2_get_info_filesystem(struct ksmbd_work *work,
 	}
 	case FS_CONTROL_INFORMATION:
 	{
-		/*
-		 * TODO : The current implementation is based on
-		 * test result with win7(NTFS) server. It's need to
-		 * modify this to get valid Quota values
-		 * from Linux kernel
-		 */
 		struct smb2_fs_control_info *info;
+		struct ksmbd_quota_request *quota_req;
+		struct ksmbd_quota_response quota_resp;
+
+		quota_req = ksmbd_ipc_quota_alloc(work, &path);
+		if (IS_ERR(quota_req)) {
+			rc = PTR_ERR(quota_req);
+		} else {
+			quota_req->command = KSMBD_QUOTA_GET_STATE;
+			rc = ksmbd_ipc_quota_request(work, quota_req, &quota_resp,
+						     jiffies + KSMBD_QUOTA_PROBE_TIMEOUT);
+			kfree(quota_req);
+			if (rc == -ENOSYS)
+				rsp->hdr.Status = STATUS_VOLUME_NOT_UPGRADED;
+		}
+		if (rc) {
+			path_put(&path);
+			return rc;
+		}
 
 		info = (struct smb2_fs_control_info *)(rsp->Buffer);
 		info->FreeSpaceStartFiltering = 0;
@@ -8691,7 +8897,7 @@ static int smb2_get_info_filesystem(struct ksmbd_work *work,
 		info->FreeSpaceStopFiltering = 0;
 		info->DefaultQuotaThreshold = cpu_to_le64(SMB2_NO_FID);
 		info->DefaultQuotaLimit = cpu_to_le64(SMB2_NO_FID);
-		info->FileSystemControlFlags = 0;
+		info->FileSystemControlFlags = cpu_to_le32(quota_resp.flags);
 		info->Padding = 0;
 		rsp->OutputBufferLength = cpu_to_le32(48);
 		fixed_len = 48;
@@ -8864,6 +9070,399 @@ static int smb2_get_info_sec(struct ksmbd_work *work,
 	return rc;
 }
 
+static int smb2_quota_sid_len(const u8 *buf, u32 len)
+{
+	const struct smb_sid *sid = (const struct smb_sid *)buf;
+	u32 size;
+
+	if (len < CIFS_SID_BASE_SIZE || sid->revision != 1 ||
+	    sid->num_subauth > SID_MAX_SUB_AUTHORITIES)
+		return -EINVAL;
+	size = CIFS_SID_BASE_SIZE + sid->num_subauth * sizeof(__le32);
+	return size <= len ? size : -EINVAL;
+}
+
+/* Linux user quotas can name local users through the server or Unix SID. */
+static int smb2_quota_sid_to_uid(const u8 *buf, u32 len, u32 *uid)
+{
+	const struct smb_sid *sid = (const struct smb_sid *)buf;
+	struct smb_sid expected;
+	u32 id;
+
+	if (smb2_quota_sid_len(buf, len) != len)
+		return -EINVAL;
+	if (!sid->num_subauth)
+		return -ENOENT;
+	id = le32_to_cpu(sid->sub_auth[sid->num_subauth - 1]);
+	if (id == U32_MAX)
+		return -ENOENT;
+	if (server_conf.domain_sid.num_subauth < SID_MAX_SUB_AUTHORITIES) {
+		id_to_sid(id, SIDOWNER, &expected);
+		if (expected.num_subauth == sid->num_subauth &&
+		    !memcmp(&expected, sid, len)) {
+			*uid = id;
+			return 0;
+		}
+	}
+	id_to_sid(id, SIDUNIX_USER, &expected);
+	if (expected.num_subauth == sid->num_subauth &&
+	    !memcmp(&expected, sid, len)) {
+		*uid = id;
+		return 0;
+	}
+	return -ENOENT;
+}
+
+static int smb2_quota_list_count(const u8 *buf, u32 len, bool set)
+{
+	u32 pos = 0, base = set ? sizeof(struct smb2_file_quota_info) :
+				  sizeof(struct smb2_get_quota_info);
+	u32 align = set ? 8 : 4;
+	int count = 0;
+
+	if (!len || (!set && !IS_ALIGNED(len, 4)))
+		return -EINVAL;
+	while (pos < len) {
+		u32 next;
+		u32 sid_len;
+
+		if (++count > KSMBD_QUOTA_MAX_ENTRIES || len - pos < base)
+			return -EINVAL;
+		next = get_unaligned_le32(buf + pos);
+		sid_len = get_unaligned_le32(buf + pos + sizeof(__le32));
+		if (sid_len > len - pos - base ||
+		    smb2_quota_sid_len(buf + pos + base, sid_len) != sid_len)
+			return -EINVAL;
+		if (!next)
+			return len - pos - base - sid_len < align ? count : -EINVAL;
+		if (next < ALIGN(base + sid_len, align) || next > len - pos ||
+		    !IS_ALIGNED(next, align))
+			return -EINVAL;
+		pos += next;
+	}
+	return -EINVAL;
+}
+
+static int smb2_quota_append(struct smb2_query_info_rsp *rsp, u32 max_len,
+			     u32 *used, struct smb2_file_quota_info **last,
+			     const u8 *sid, u32 sid_len)
+{
+	struct smb2_file_quota_info *entry;
+	u32 pos = *used;
+
+	if (*last)
+		pos = ALIGN(pos, 8);
+	if (pos > max_len || sid_len > max_len - pos ||
+	    sizeof(*entry) > max_len - pos - sid_len)
+		return -ENOSPC;
+	if (*last) {
+		(*last)->NextEntryOffset = cpu_to_le32(pos -
+			((u8 *)*last - rsp->Buffer));
+		memset(rsp->Buffer + *used, 0, pos - *used);
+	}
+	entry = (struct smb2_file_quota_info *)(rsp->Buffer + pos);
+	memset(entry, 0, sizeof(*entry));
+	entry->SidLength = cpu_to_le32(sid_len);
+	memcpy(entry->Sid, sid, sid_len);
+	*used = pos + sizeof(*entry) + sid_len;
+	*last = entry;
+	return 0;
+}
+
+static void smb2_quota_fill(struct smb2_file_quota_info *entry,
+			    const struct ksmbd_quota_entry *dq)
+{
+	entry->QuotaUsed = cpu_to_le64(dq->used);
+	entry->QuotaThreshold = cpu_to_le64(dq->threshold);
+	entry->QuotaLimit = cpu_to_le64(dq->limit);
+}
+
+static int smb2_check_quota_access(struct ksmbd_work *work,
+				   struct ksmbd_file *fp, bool write)
+{
+	/* [MS-SMB2] 2.2.37 queries the volume containing the open file. */
+	if (write && !fp->is_quota)
+		return -EBADF;
+	if (!ksmbd_user_authenticated(work->sess->user) ||
+	    test_tree_conn_flag(work->tcon, KSMBD_TREE_CONN_FLAG_GUEST_ACCOUNT) ||
+	    !(fp->daccess & (write ? FILE_WRITE_DATA_LE : FILE_READ_DATA_LE)))
+		return -EACCES;
+	/*
+	 * The daemon verifies the session and UID on each request. Non-root
+	 * sessions can GET only their own quota and cannot GET_NEXT or SET.
+	 */
+	if (write && (user_uid(work->sess->user) ||
+		      !uid_eq(fp->filp->f_cred->fsuid, GLOBAL_ROOT_UID)))
+		return -EACCES;
+	return 0;
+}
+
+static int smb2_quota_query_list(struct ksmbd_work *work, struct ksmbd_quota_request *req,
+				 const struct smb2_query_quota_info *query, int count,
+				 struct smb2_query_info_rsp *rsp, u32 max_len,
+				 u32 *used, unsigned long deadline)
+{
+	struct smb2_file_quota_info *last = NULL;
+	u32 offsets[KSMBD_QUOTA_MAX_ENTRIES];
+	u32 pos = 0;
+	int i, nr = 0, rc;
+
+	if (query->ReturnSingle)
+		count = 1;
+
+	struct ksmbd_quota_entry *entries __free(kfree) =
+		kzalloc_objs(*entries, count, KSMBD_DEFAULT_GFP);
+
+	if (!entries)
+		return -ENOMEM;
+
+	/* Unmapped SIDs keep their zeroed result and need no IPC slot. */
+	for (i = 0; i < count; i++) {
+		const struct smb2_get_quota_info *item = (const void *)(query->SidBuffer + pos);
+		u32 sid_len = le32_to_cpu(item->SidLength);
+
+		rc = smb2_quota_append(rsp, max_len, used, &last, item->Sid, sid_len);
+		if (rc == -ENOSPC && *used)
+			break;
+		if (rc)
+			return rc;
+		rc = smb2_quota_sid_to_uid(item->Sid, sid_len, &entries[nr].uid);
+		if (!rc)
+			offsets[nr++] = (u8 *)last - rsp->Buffer;
+		else if (rc != -ENOENT)
+			return rc;
+		pos += le32_to_cpu(item->NextEntryOffset);
+	}
+	if (!nr) {
+		struct ksmbd_quota_response resp;
+
+		/* An unmapped SID list still requires a volume with quotas. */
+		req->command = KSMBD_QUOTA_PROBE;
+		return ksmbd_ipc_quota_request(work, req, &resp, deadline);
+	}
+	req->command = KSMBD_QUOTA_GET;
+	rc = ksmbd_ipc_quota_batch(work, req, entries, nr, deadline);
+	if (rc < 0)
+		return rc;
+	for (i = 0; i < nr; i++) {
+		if (!entries[i].status)
+			smb2_quota_fill((void *)(rsp->Buffer + offsets[i]), &entries[i]);
+	}
+	return 0;
+}
+
+static int smb2_quota_begin_scan(struct ksmbd_work *work, struct ksmbd_file *fp,
+				 unsigned long deadline)
+{
+	DECLARE_WAITQUEUE(wait, current);
+	unsigned long now;
+	long ret;
+	int status;
+
+	/*
+	 * Only one scan can advance the cursor. Wait on the connection for
+	 * CANCEL and disconnect even if another channel owns the cursor.
+	 */
+	add_wait_queue_exclusive(&fp->quota_wait, &wait);
+	ksmbd_work_start_ipc_wait(work);
+	now = jiffies;
+	ret = wait_event_interruptible_timeout(work->conn->ipc_wait_q,
+			(status = ksmbd_work_status(work)) ||
+			(time_before(jiffies, deadline) &&
+			 !atomic_cmpxchg_acquire(&fp->quota_busy, 0, 1)),
+			time_before(now, deadline) ? deadline - now : 0);
+	WRITE_ONCE(work->ipc_waiting, false);
+	remove_wait_queue(&fp->quota_wait, &wait);
+	if (!status && ret > 0)
+		return 0;
+
+	/* Pass on a wakeup that raced with cancellation. */
+	wake_up_interruptible(&fp->quota_wait);
+	return status ?: (ret < 0 ? ret : -ETIMEDOUT);
+}
+
+static int smb2_get_info_quota(struct ksmbd_work *work,
+			       struct smb2_query_info_req *req,
+			       struct smb2_query_info_rsp *rsp)
+{
+	struct ksmbd_file *fp;
+	struct smb2_query_quota_info *query;
+	struct ksmbd_quota_request *ipc_req = NULL;
+	struct ksmbd_quota_entry *entries = NULL;
+	unsigned long deadline = jiffies + KSMBD_QUOTA_TIMEOUT;
+	u32 in_len = le32_to_cpu(req->InputBufferLength);
+	u32 list_len, start_len, start_off, used = 0, next_id = 0;
+	int count = 0, max_len, rc;
+
+	fp = ksmbd_lookup_handle_slow(work, req->VolatileFileId,
+				      req->PersistentFileId);
+	if (!fp) {
+		rsp->hdr.Status = STATUS_FILE_CLOSED;
+		return -ENOENT;
+	}
+
+	if (in_len < sizeof(*query) ||
+	    le16_to_cpu(req->InputBufferOffset) < offsetof(typeof(*req), Buffer) ||
+	    le16_to_cpu(req->InputBufferOffset) >
+			smb2_current_req_len(work, &req->hdr) ||
+	    in_len > smb2_current_req_len(work, &req->hdr) -
+			le16_to_cpu(req->InputBufferOffset)) {
+		rc = -EINVAL;
+		goto out_fd;
+	}
+	query = (void *)req + le16_to_cpu(req->InputBufferOffset);
+	list_len = le32_to_cpu(query->SidListLength);
+	start_len = le32_to_cpu(query->StartSidLength);
+	start_off = le32_to_cpu(query->StartSidOffset);
+	if (list_len) {
+		/*
+		 * A nonzero SidListLength covers the entire SidBuffer
+		 * ([MS-SMB2] 2.2.37.1). Ignore StartSidOffset and
+		 * StartSidLength (3.3.5.20.4). Extra bytes after the
+		 * list make InputBufferLength invalid (3.3.5.20).
+		 */
+		if (list_len != in_len - sizeof(*query)) {
+			rc = -EINVAL;
+			goto out_fd;
+		}
+		count = smb2_quota_list_count(query->SidBuffer, list_len, false);
+		if (count < 0) {
+			rc = count;
+			goto out_fd;
+		}
+	} else if (start_len || start_off) {
+		if (!start_len || start_off > in_len - sizeof(*query) ||
+		    start_len != in_len - sizeof(*query) - start_off ||
+		    smb2_quota_sid_len(query->SidBuffer + start_off,
+				   start_len) != start_len) {
+			rc = -EINVAL;
+			goto out_fd;
+		}
+	} else if (in_len != sizeof(*query)) {
+		rc = -EINVAL;
+		goto out_fd;
+	}
+
+	max_len = smb2_calc_max_out_buf_len(work,
+			offsetof(struct smb2_query_info_rsp, Buffer),
+			le32_to_cpu(req->OutputBufferLength));
+	if (max_len < 0) {
+		rc = -EINVAL;
+		goto out_fd;
+	}
+	if (!max_len) {
+		rc = -ENOSPC;
+		goto out_fd;
+	}
+	rc = smb2_check_quota_access(work, fp, false);
+	if (rc)
+		goto out_fd;
+	ipc_req = ksmbd_ipc_quota_alloc(work, &fp->filp->f_path);
+	if (IS_ERR(ipc_req)) {
+		rc = PTR_ERR(ipc_req);
+		ipc_req = NULL;
+		goto out_fd;
+	}
+	if (list_len) {
+		rc = smb2_quota_query_list(work, ipc_req, query, count, rsp,
+					   max_len, &used, deadline);
+		if (rc)
+			goto out_fd;
+	} else {
+		struct smb2_file_quota_info *last = NULL;
+		struct smb_sid sid;
+		u32 sid_type, sid_len, entry_len;
+		int i, nr;
+
+		sid_type = server_conf.domain_sid.num_subauth <
+			SID_MAX_SUB_AUTHORITIES ? SIDOWNER : SIDUNIX_USER;
+		id_to_sid(0, sid_type, &sid);
+		sid_len = CIFS_SID_BASE_SIZE + sid.num_subauth * sizeof(__le32);
+		entry_len = sizeof(*last) + sid_len;
+		if (max_len < entry_len) {
+			rc = -ENOSPC;
+			goto out_fd;
+		}
+		/* Only the last result can omit its alignment padding. */
+		count = query->ReturnSingle ? 1 :
+			min_t(u32, KSMBD_QUOTA_MAX_ENTRIES,
+			      1 + (max_len - entry_len) / ALIGN(entry_len, 8));
+		entries = kzalloc_objs(*entries, count, KSMBD_DEFAULT_GFP);
+		if (!entries) {
+			rc = -ENOMEM;
+			goto out_fd;
+		}
+		rc = smb2_quota_begin_scan(work, fp, deadline);
+		if (rc)
+			goto out_fd;
+		if (start_len) {
+			struct ksmbd_quota_response dq;
+			u32 uid;
+
+			rc = smb2_quota_sid_to_uid(query->SidBuffer + start_off,
+						 start_len, &uid);
+			if (rc) {
+				rc = -EINVAL;
+				goto out_scan_done;
+			}
+			/* StartSid must identify an existing quota entry. */
+			ipc_req->command = KSMBD_QUOTA_GET;
+			ipc_req->uid = uid;
+			rc = ksmbd_ipc_quota_request(work, ipc_req, &dq, deadline);
+			if (rc == -ENOENT)
+				rc = -EINVAL;
+			if (rc)
+				goto out_scan_done;
+			next_id = uid + 1;
+		} else {
+			next_id = query->RestartScan ? 0 : fp->current_quota_id;
+		}
+
+		nr = 0;
+		if (next_id != U32_MAX) {
+			ipc_req->command = KSMBD_QUOTA_GET_NEXT;
+			ipc_req->uid = next_id;
+			nr = ksmbd_ipc_quota_batch(work, ipc_req, entries, count, deadline);
+			if (nr < 0) {
+				rc = nr;
+				goto out_scan_done;
+			}
+		}
+		for (i = 0; i < nr; i++) {
+			id_to_sid(entries[i].uid, sid_type, &sid);
+			rc = smb2_quota_append(rsp, max_len, &used, &last,
+					       (const u8 *)&sid, sid_len);
+			if (rc)
+				goto out_scan_done;
+			smb2_quota_fill(last, &entries[i]);
+			next_id = entries[i].uid + 1;
+		}
+	}
+	if (!used) {
+		rsp->hdr.Status = STATUS_NO_MORE_ENTRIES;
+		rsp->OutputBufferOffset = 0;
+		rsp->OutputBufferLength = 0;
+		rsp->Buffer[0] = 0;
+	} else {
+		rsp->OutputBufferLength = cpu_to_le32(used);
+	}
+	rc = ksmbd_iov_pin_rsp(work, rsp,
+			   offsetof(struct smb2_query_info_rsp, Buffer) +
+			   max_t(u32, used, 1));
+out_scan_done:
+	if (!list_len) {
+		if (!rc)
+			fp->current_quota_id = next_id;
+		atomic_set_release(&fp->quota_busy, 0);
+		wake_up_interruptible(&fp->quota_wait);
+	}
+out_fd:
+	kfree(entries);
+	kfree(ipc_req);
+	ksmbd_fd_put(work, fp);
+	return rc;
+}
+
 /**
  * smb2_query_info() - handler for smb2 query info command
  * @work:	smb work containing query info request buffer
@@ -8904,6 +9503,9 @@ int smb2_query_info(struct ksmbd_work *work)
 		ksmbd_debug(SMB, "GOT SMB2_O_INFO_SECURITY\n");
 		rc = smb2_get_info_sec(work, req, rsp);
 		break;
+	case SMB2_O_INFO_QUOTA:
+		rc = smb2_get_info_quota(work, req, rsp);
+		break;
 	default:
 		ksmbd_debug(SMB, "InfoType %d not supported yet\n",
 			    req->InfoType);
@@ -8915,15 +9517,41 @@ int smb2_query_info(struct ksmbd_work *work)
 	if (rc < 0) {
 		if (rc == -EACCES)
 			rsp->hdr.Status = STATUS_ACCESS_DENIED;
-		else if (rc == -ENOENT)
-			rsp->hdr.Status = STATUS_FILE_CLOSED;
+		else if (rc == -ENOENT && !rsp->hdr.Status) {
+			if (req->InfoType == SMB2_O_INFO_QUOTA ||
+			    (req->InfoType == SMB2_O_INFO_FILESYSTEM &&
+			     req->FileInfoClass == FS_CONTROL_INFORMATION))
+				rsp->hdr.Status = STATUS_UNEXPECTED_IO_ERROR;
+			else
+				rsp->hdr.Status = STATUS_FILE_CLOSED;
+		} else if (rc == -EBADF)
+			rsp->hdr.Status = STATUS_INVALID_HANDLE;
 		else if (rc == -EIO)
 			rsp->hdr.Status = STATUS_UNEXPECTED_IO_ERROR;
 		else if (rc == -ENOMEM)
 			rsp->hdr.Status = STATUS_INSUFFICIENT_RESOURCES;
 		else if (rc == -EINVAL && rsp->hdr.Status == 0)
 			rsp->hdr.Status = STATUS_INVALID_PARAMETER;
-		else if (rsp->hdr.Status == 0)
+		else if (rsp->hdr.Status == 0 &&
+			 (req->InfoType == SMB2_O_INFO_QUOTA ||
+			  (req->InfoType == SMB2_O_INFO_FILESYSTEM &&
+			   req->FileInfoClass == FS_CONTROL_INFORMATION))) {
+			if (rc == -EPERM)
+				rsp->hdr.Status = STATUS_ACCESS_DENIED;
+			else if (rc == -EOPNOTSUPP || rc == -ENOSYS ||
+				 rc == -ESRCH)
+				rsp->hdr.Status = STATUS_NOT_SUPPORTED;
+			else if (req->InfoType == SMB2_O_INFO_QUOTA && rc == -ENOSPC)
+				rsp->hdr.Status = STATUS_BUFFER_TOO_SMALL;
+			else if (rc == -ETIME || rc == -ETIMEDOUT)
+				rsp->hdr.Status = STATUS_IO_TIMEOUT;
+			else if (rc == -ECANCELED)
+				rsp->hdr.Status = STATUS_CANCELLED;
+			else if (rc == -ESHUTDOWN)
+				rsp->hdr.Status = STATUS_CONNECTION_DISCONNECTED;
+			else
+				rsp->hdr.Status = STATUS_UNEXPECTED_IO_ERROR;
+		} else if (rsp->hdr.Status == 0)
 			rsp->hdr.Status = STATUS_INVALID_INFO_CLASS;
 		smb2_set_err_rsp(work);
 
@@ -9036,16 +9664,30 @@ int smb2_close(struct ksmbd_work *work)
 
 	rsp->StructureSize = cpu_to_le16(60);
 	rsp->Reserved = 0;
+	rsp->Flags = 0;
+	rsp->AllocationSize = 0;
+	rsp->EndOfFile = 0;
+	rsp->Attributes = 0;
+	rsp->CreationTime = 0;
+	rsp->LastAccessTime = 0;
+	rsp->LastWriteTime = 0;
+	rsp->ChangeTime = 0;
 
 	if (req->Flags == SMB2_CLOSE_FLAG_POSTQUERY_ATTRIB) {
 		struct kstat stat;
 		int ret;
 
-		fp = ksmbd_lookup_fd_fast(work, volatile_id);
+		fp = ksmbd_lookup_handle_fast(work, volatile_id);
 		if (!fp) {
 			err = -ENOENT;
 			goto out;
 		}
+		if (fp->is_quota) {
+			rsp->Flags = SMB2_CLOSE_FLAG_POSTQUERY_ATTRIB;
+			rsp->Attributes = fp->f_ci->m_fattr;
+			ksmbd_fd_put(work, fp);
+			goto close_fd;
+		}
 
 		ret = vfs_getattr(&fp->filp->f_path, &stat, STATX_BASIC_STATS,
 				  AT_STATX_SYNC_AS_STAT);
@@ -9068,17 +9710,9 @@ int smb2_close(struct ksmbd_work *work)
 		rsp->LastWriteTime = cpu_to_le64(time);
 		rsp->ChangeTime = cpu_to_le64(fp->change_time);
 		ksmbd_fd_put(work, fp);
-	} else {
-		rsp->Flags = 0;
-		rsp->AllocationSize = 0;
-		rsp->EndOfFile = 0;
-		rsp->Attributes = 0;
-		rsp->CreationTime = 0;
-		rsp->LastAccessTime = 0;
-		rsp->LastWriteTime = 0;
-		rsp->ChangeTime = 0;
 	}
 
+close_fd:
 	err = ksmbd_close_fd(work, volatile_id);
 out:
 	if (!err)
@@ -9741,6 +10375,63 @@ static int smb2_set_info_sec(struct ksmbd_file *fp, int addition_info,
 			addition_info & DACL_SECINFO);
 }
 
+static int smb2_set_info_quota(struct ksmbd_work *work, struct ksmbd_file *fp,
+			       struct smb2_set_info_req *req)
+{
+	const u8 *buf;
+	unsigned long deadline = jiffies + KSMBD_QUOTA_TIMEOUT;
+	u32 len = le32_to_cpu(req->BufferLength);
+	u32 pos = 0;
+	int count, i, rc;
+
+	rc = smb2_check_quota_access(work, fp, true);
+	if (rc)
+		return rc;
+	if (le16_to_cpu(req->BufferOffset) < offsetof(typeof(*req), Buffer) ||
+	    le16_to_cpu(req->BufferOffset) >
+			smb2_current_req_len(work, &req->hdr) ||
+	    len > smb2_current_req_len(work, &req->hdr) -
+			le16_to_cpu(req->BufferOffset))
+		return -EINVAL;
+	buf = (const u8 *)req + le16_to_cpu(req->BufferOffset);
+	count = smb2_quota_list_count(buf, len, true);
+	if (count < 0)
+		return count;
+
+	struct ksmbd_quota_entry *entries __free(kfree) =
+		kzalloc_objs(*entries, count, KSMBD_DEFAULT_GFP);
+
+	if (!entries)
+		return -ENOMEM;
+
+	/* Validate the whole list before applying any of its entries. */
+	for (i = 0; i < count; i++) {
+		const struct smb2_file_quota_info *item = (const void *)(buf + pos);
+		struct ksmbd_quota_entry *entry = &entries[i];
+
+		rc = smb2_quota_sid_to_uid(item->Sid, le32_to_cpu(item->SidLength),
+					   &entry->uid);
+		if (rc)
+			return rc == -ENOENT ? -EOPNOTSUPP : rc;
+		entry->threshold = le64_to_cpu(item->QuotaThreshold);
+		entry->limit = le64_to_cpu(item->QuotaLimit);
+		if (entry->threshold < -1 || entry->limit < -2)
+			return -EINVAL;
+		/* Deleting a quota entry is not supported by these backends. */
+		if (entry->limit == -2)
+			return -EOPNOTSUPP;
+		pos += le32_to_cpu(item->NextEntryOffset);
+	}
+
+	struct ksmbd_quota_request *ipc_req __free(kfree) =
+		ksmbd_ipc_quota_alloc(work, &fp->filp->f_path);
+
+	if (IS_ERR(ipc_req))
+		return PTR_ERR(ipc_req);
+	ipc_req->command = KSMBD_QUOTA_SET;
+	return ksmbd_ipc_quota_batch(work, ipc_req, entries, count, deadline);
+}
+
 /**
  * smb2_set_info() - handler for smb2 set info command handler
  * @work:	smb work containing set info request buffer
@@ -9787,9 +10478,9 @@ int smb2_set_info(struct ksmbd_work *work)
 		pid = req->PersistentFileId;
 	}
 
-	fp = ksmbd_lookup_fd_slow(work, id, pid);
-	if (!fp) {
-		ksmbd_debug(SMB, "Invalid id for close: %u\n", id);
+	fp = ksmbd_lookup_handle_slow(work, id, pid);
+	if (!fp || (fp->is_quota && req->InfoType != SMB2_O_INFO_QUOTA)) {
+		ksmbd_debug(SMB, "Invalid SET_INFO handle %u\n", id);
 		rc = -ENOENT;
 		goto err_out;
 	}
@@ -9814,6 +10505,9 @@ int smb2_set_info(struct ksmbd_work *work)
 				       (char *)req + le16_to_cpu(req->BufferOffset),
 				       le32_to_cpu(req->BufferLength));
 		break;
+	case SMB2_O_INFO_QUOTA:
+		rc = smb2_set_info_quota(work, fp, req);
+		break;
 	default:
 		rc = -EOPNOTSUPP;
 	}
@@ -9837,26 +10531,41 @@ int smb2_set_info(struct ksmbd_work *work)
 	}
 	else if (rc == -EINVAL)
 		rsp->hdr.Status = STATUS_INVALID_PARAMETER;
-	else if (rc == -EBADMSG)
-		rsp->hdr.Status = STATUS_EA_LIST_INCONSISTENT;
-	else if (rc == -EMSGSIZE)
-		rsp->hdr.Status = STATUS_INFO_LENGTH_MISMATCH;
 	else if (rc == -ENOSPC || rc == -EFBIG || rc == -E2BIG)
 		rsp->hdr.Status = STATUS_DISK_FULL;
 	else if (rc == -EDQUOT)
 		rsp->hdr.Status = STATUS_QUOTA_EXCEEDED;
 	else if (rc == -ENOMEM)
 		rsp->hdr.Status = STATUS_INSUFFICIENT_RESOURCES;
-	else if (rc == -ESHARE)
-		rsp->hdr.Status = STATUS_SHARING_VIOLATION;
+	else if (rc == -ENOENT && req->InfoType == SMB2_O_INFO_QUOTA)
+		rsp->hdr.Status = fp ? STATUS_NOT_FOUND : STATUS_FILE_CLOSED;
 	else if (rc == -ENOENT)
 		rsp->hdr.Status = STATUS_OBJECT_NAME_INVALID;
+	else if (rc == -EBADF || rc == -ESTALE)
+		rsp->hdr.Status = STATUS_INVALID_HANDLE;
+	else if (req->InfoType == SMB2_O_INFO_QUOTA && !rsp->hdr.Status) {
+		if (rc == -EOPNOTSUPP || rc == -ENOSYS || rc == -ESRCH)
+			rsp->hdr.Status = STATUS_NOT_SUPPORTED;
+		else if (rc == -EROFS)
+			rsp->hdr.Status = STATUS_MEDIA_WRITE_PROTECTED;
+		else if (rc == -ETIME || rc == -ETIMEDOUT)
+			rsp->hdr.Status = STATUS_IO_TIMEOUT;
+		else if (rc == -ECANCELED)
+			rsp->hdr.Status = STATUS_CANCELLED;
+		else if (rc == -ESHUTDOWN)
+			rsp->hdr.Status = STATUS_CONNECTION_DISCONNECTED;
+		else
+			rsp->hdr.Status = STATUS_UNEXPECTED_IO_ERROR;
+	} else if (rc == -EBADMSG)
+		rsp->hdr.Status = STATUS_EA_LIST_INCONSISTENT;
+	else if (rc == -EMSGSIZE)
+		rsp->hdr.Status = STATUS_INFO_LENGTH_MISMATCH;
+	else if (rc == -ESHARE)
+		rsp->hdr.Status = STATUS_SHARING_VIOLATION;
 	else if (rc == -EBUSY || rc == -ENOTEMPTY)
 		rsp->hdr.Status = STATUS_DIRECTORY_NOT_EMPTY;
 	else if (rc == -EAGAIN && !chseq_err)
 		rsp->hdr.Status = STATUS_FILE_LOCK_CONFLICT;
-	else if (rc == -EBADF || rc == -ESTALE)
-		rsp->hdr.Status = STATUS_INVALID_HANDLE;
 	else if (rc == -EEXIST)
 		rsp->hdr.Status = STATUS_OBJECT_NAME_COLLISION;
 	else if (rsp->hdr.Status == 0 || rc == -EOPNOTSUPP)
@@ -11067,6 +11776,7 @@ int smb2_cancel(struct ksmbd_work *work)
 	struct smb2_hdr *hdr = smb_get_msg(work->request_buf);
 	struct ksmbd_work *iter;
 	struct list_head *command_list;
+	bool wake_ipc = false;
 
 	if (work->next_smb2_rcv_hdr_off)
 		hdr = ksmbd_resp_buf_next(work);
@@ -11130,9 +11840,12 @@ int smb2_cancel(struct ksmbd_work *work)
 				    le16_to_cpu(iter->req_cmd));
 			if (iter->cancel_fn)
 				iter->cancel_fn(iter->cancel_argv);
+			wake_ipc = READ_ONCE(iter->ipc_waiting);
 			break;
 		}
 		spin_unlock(&conn->request_lock);
+		if (wake_ipc)
+			ksmbd_conn_wake_ipc(conn);
 	}
 
 	/* For SMB2_CANCEL command itself send no response*/
diff --git a/fs/smb/server/smb2pdu.h b/fs/smb/server/smb2pdu.h
index 3edd7747b96f..f3870c7aa63a 100644
--- a/fs/smb/server/smb2pdu.h
+++ b/fs/smb/server/smb2pdu.h
@@ -227,6 +227,32 @@ struct file_sparse {
 #define FILE_NETWORK_OPEN_INFORMATION_SIZE    56
 #define FILE_ATTRIBUTE_TAG_INFORMATION_SIZE   8
 
+struct smb2_query_quota_info {
+	u8 ReturnSingle;
+	u8 RestartScan;
+	__le16 Reserved;
+	__le32 SidListLength;
+	__le32 StartSidLength;
+	__le32 StartSidOffset;
+	u8 SidBuffer[];
+} __packed;
+
+struct smb2_get_quota_info {
+	__le32 NextEntryOffset;
+	__le32 SidLength;
+	u8 Sid[];
+} __packed;
+
+struct smb2_file_quota_info {
+	__le32 NextEntryOffset;
+	__le32 SidLength;
+	__le64 ChangeTime;
+	__le64 QuotaUsed;
+	__le64 QuotaThreshold;
+	__le64 QuotaLimit;
+	u8 Sid[];
+} __packed;
+
 /* FS Info response  size */
 #define FS_DEVICE_INFORMATION_SIZE     8
 #define FS_ATTRIBUTE_INFORMATION_SIZE  16
diff --git a/fs/smb/server/smb_common.c b/fs/smb/server/smb_common.c
index 59a8102e9113..dd2bea8e6cf2 100644
--- a/fs/smb/server/smb_common.c
+++ b/fs/smb/server/smb_common.c
@@ -638,6 +638,7 @@ int ksmbd_smb_negotiate_common(struct ksmbd_work *work, unsigned int command)
 			work->send_no_response = 1;
 			ksmbd_conn_set_exiting(conn);
 			ksmbd_conn_unlock(conn);
+			ksmbd_conn_wake_ipc(conn);
 			return 0;
 		}
 
diff --git a/fs/smb/server/transport_ipc.c b/fs/smb/server/transport_ipc.c
index c10882826238..14a341974c15 100644
--- a/fs/smb/server/transport_ipc.c
+++ b/fs/smb/server/transport_ipc.c
@@ -14,11 +14,16 @@
 #include <linux/socket.h>
 #include <linux/workqueue.h>
 #include <linux/overflow.h>
+#include <linux/statfs.h>
+#include <linux/kdev_t.h>
+#include <linux/fs.h>
+#include <linux/fs_struct.h>
 
 #include "vfs_cache.h"
 #include "transport_ipc.h"
 #include "server.h"
 #include "smb_common.h"
+#include "ksmbd_work.h"
 
 #include "mgmt/user_config.h"
 #include "mgmt/share_config.h"
@@ -30,15 +35,42 @@
 #include "transport_rdma.h"
 
 #define IPC_WAIT_TIMEOUT	(2 * HZ)
+#define QUOTA_PROBE_CACHE_TIMEOUT	(5 * HZ)
+#define QUOTA_PROBE_RETRY_TIMEOUT	HZ
 
 #define IPC_MSG_HASH_BITS	3
 static DEFINE_HASHTABLE(ipc_msg_table, IPC_MSG_HASH_BITS);
 static DECLARE_RWSEM(ipc_msg_table_lock);
 static DEFINE_MUTEX(startup_lock);
+/* Only daemon replacement and reset need to wait for IPC readers. */
+struct percpu_rw_semaphore ksmbd_ipc_daemon_lock;
 
 static DEFINE_IDA(ipc_ida);
 
 static unsigned int ksmbd_tools_pid;
+static unsigned int ksmbd_tools_features;
+static atomic64_t quota_generation = ATOMIC64_INIT(0);
+static atomic64_t quota_cookie __cacheline_aligned_in_smp = ATOMIC64_INIT(0);
+
+static bool ipc_has_features(unsigned int features)
+{
+	/* ipc_msg_send() checks again under the daemon lock. */
+	return (READ_ONCE(ksmbd_tools_features) & features) == features;
+}
+
+static void ipc_set_daemon(unsigned int pid, unsigned int features)
+{
+	static u64 generation;
+
+	guard(percpu_write)(&ksmbd_ipc_daemon_lock);
+	ksmbd_tools_pid = pid;
+	WRITE_ONCE(ksmbd_tools_features, features);
+	/* Publish zero when no daemon can answer quota probes. */
+	if (features & KSMBD_IPC_FEATURE_QUOTA)
+		atomic64_set(&quota_generation, ++generation);
+	else
+		atomic64_set(&quota_generation, 0);
+}
 
 static bool ksmbd_ipc_validate_version(struct genl_info *m)
 {
@@ -62,6 +94,8 @@ struct ksmbd_ipc_msg {
 struct ipc_msg_table_entry {
 	unsigned int		handle;
 	unsigned int		type;
+	u64			quota_cookie;
+	unsigned int		quota_max_entries;
 	wait_queue_head_t	wait;
 	struct hlist_node	ipc_table_hlist;
 
@@ -128,6 +162,10 @@ static const struct nla_policy ksmbd_nl_policy[KSMBD_EVENT_MAX + 1] = {
 	[KSMBD_EVENT_LOGIN_RESPONSE_EXT] = {
 		.len = sizeof(struct ksmbd_login_response_ext),
 	},
+	[KSMBD_EVENT_QUOTA_REQUEST] =
+		NLA_POLICY_MIN_LEN(sizeof(struct ksmbd_quota_request)),
+	[KSMBD_EVENT_QUOTA_RESPONSE] =
+		NLA_POLICY_MIN_LEN(sizeof(struct ksmbd_quota_response)),
 };
 
 static struct genl_ops ksmbd_genl_ops[] = {
@@ -203,6 +241,14 @@ static struct genl_ops ksmbd_genl_ops[] = {
 		.cmd	= KSMBD_EVENT_LOGIN_RESPONSE_EXT,
 		.doit	= handle_generic_event,
 	},
+	{
+		.cmd	= KSMBD_EVENT_QUOTA_REQUEST,
+		.doit	= handle_unsupported_event,
+	},
+	{
+		.cmd	= KSMBD_EVENT_QUOTA_RESPONSE,
+		.doit	= handle_generic_event,
+	},
 };
 
 static struct genl_family ksmbd_genl_family = {
@@ -221,9 +267,13 @@ static void ksmbd_nl_init_fixup(void)
 {
 	int i;
 
-	for (i = 0; i < ARRAY_SIZE(ksmbd_genl_ops); i++)
+	/* Keep the legacy IPC ABI. Validate new commands strictly. */
+	for (i = 0; i < ARRAY_SIZE(ksmbd_genl_ops); i++) {
+		if (ksmbd_genl_ops[i].cmd >= ksmbd_genl_family.resv_start_op)
+			continue;
 		ksmbd_genl_ops[i].validate = GENL_DONT_VALIDATE_STRICT |
 						GENL_DONT_VALIDATE_DUMP;
+	}
 
 	ksmbd_genl_family.policy = ksmbd_nl_policy;
 }
@@ -275,12 +325,11 @@ static int handle_response(int type, void *payload, size_t sz)
 	handle = *(unsigned int *)payload;
 
 	ipc_update_last_active();
-	down_read(&ipc_msg_table_lock);
+	down_write(&ipc_msg_table_lock);
 	hash_for_each_possible(ipc_msg_table, entry, ipc_table_hlist, handle) {
 		if (handle != entry->handle)
 			continue;
 
-		entry->response = NULL;
 		/*
 		 * Response message type value should be equal to
 		 * request message type + 1.
@@ -291,6 +340,30 @@ static int handle_response(int type, void *payload, size_t sz)
 			continue;
 		}
 
+		if (entry->type == KSMBD_EVENT_QUOTA_REQUEST) {
+			struct ksmbd_quota_response resp;
+
+			if (sz < sizeof(resp)) {
+				ret = -EINVAL;
+				break;
+			}
+			memcpy(&resp, payload, sizeof(resp));
+			/* Old daemons may leave the reserved count word nonzero. */
+			if (!entry->quota_max_entries)
+				resp.count = 0;
+			if (resp.cookie != entry->quota_cookie ||
+			    resp.count > entry->quota_max_entries ||
+			    (resp.status && resp.count) ||
+			    sz != struct_size(&resp, entries, resp.count)) {
+				ret = -EINVAL;
+				break;
+			}
+		}
+		if (entry->response) {
+			ret = -EALREADY;
+			break;
+		}
+
 		entry->response = kvzalloc(sz, KSMBD_DEFAULT_GFP);
 		if (!entry->response) {
 			ret = -ENOMEM;
@@ -303,7 +376,7 @@ static int handle_response(int type, void *payload, size_t sz)
 		ret = 0;
 		break;
 	}
-	up_read(&ipc_msg_table_lock);
+	up_write(&ipc_msg_table_lock);
 
 	return ret;
 }
@@ -405,6 +478,8 @@ static int ipc_server_config_on_startup(struct ksmbd_startup_request *req)
 
 static int handle_startup_event(struct sk_buff *skb, struct genl_info *info)
 {
+	struct ksmbd_startup_request *req;
+	bool init_server = false;
 	int ret = 0;
 
 #ifdef CONFIG_SMB_SERVER_CHECK_CAP_NET_ADMIN
@@ -417,6 +492,7 @@ static int handle_startup_event(struct sk_buff *skb, struct genl_info *info)
 
 	if (!info->attrs[KSMBD_EVENT_STARTING_UP])
 		return -EINVAL;
+	req = nla_data(info->attrs[KSMBD_EVENT_STARTING_UP]);
 
 	mutex_lock(&startup_lock);
 	if (!ksmbd_server_configurable()) {
@@ -433,17 +509,16 @@ static int handle_startup_event(struct sk_buff *skb, struct genl_info *info)
 
 		pr_err("Reconnect to a new user space daemon\n");
 	} else {
-		struct ksmbd_startup_request *req;
-
-		req = nla_data(info->attrs[info->genlhdr->cmd]);
 		ret = ipc_server_config_on_startup(req);
 		if (ret)
 			goto out;
-		server_queue_ctrl_init_work();
+		init_server = true;
 	}
 
-	ksmbd_tools_pid = info->snd_portid;
+	ipc_set_daemon(info->snd_portid, req->ipc_features);
 	ipc_update_last_active();
+	if (init_server)
+		server_queue_ctrl_init_work();
 
 out:
 	mutex_unlock(&startup_lock);
@@ -480,19 +555,38 @@ static int handle_generic_event(struct sk_buff *skb, struct genl_info *info)
 
 	payload = nla_data(info->attrs[info->genlhdr->cmd]);
 	sz = nla_len(info->attrs[info->genlhdr->cmd]);
+	if (type == KSMBD_EVENT_QUOTA_RESPONSE) {
+		if (!net_eq(genl_info_net(info), &init_net))
+			return -EPERM;
+		guard(percpu_read)(&ksmbd_ipc_daemon_lock);
+		if (info->snd_portid != ksmbd_tools_pid)
+			return -EPERM;
+		return handle_response(type, payload, sz);
+	}
 	return handle_response(type, payload, sz);
 }
 
+static unsigned int quota_features(unsigned int command)
+{
+	switch (command) {
+	case KSMBD_QUOTA_GET_STATE:
+		return KSMBD_IPC_FEATURE_QUOTA | KSMBD_IPC_FEATURE_QUOTA_STATE;
+	case KSMBD_QUOTA_GET_BATCH:
+	case KSMBD_QUOTA_GET_NEXT_BATCH:
+	case KSMBD_QUOTA_SET_BATCH:
+		return KSMBD_IPC_FEATURE_QUOTA | KSMBD_IPC_FEATURE_QUOTA_BATCH;
+	default:
+		return KSMBD_IPC_FEATURE_QUOTA;
+	}
+}
+
 static int ipc_msg_send(struct ksmbd_ipc_msg *msg)
 {
 	struct genlmsghdr *nlh;
 	struct sk_buff *skb;
 	int ret = -EINVAL;
 
-	if (!ksmbd_tools_pid)
-		return ret;
-
-	skb = genlmsg_new(msg->sz, KSMBD_DEFAULT_GFP);
+	skb = genlmsg_new(nla_total_size(msg->sz), KSMBD_DEFAULT_GFP);
 	if (!skb)
 		return -ENOMEM;
 
@@ -507,11 +601,28 @@ static int ipc_msg_send(struct ksmbd_ipc_msg *msg)
 	}
 
 	genlmsg_end(skb, nlh);
+	percpu_down_read(&ksmbd_ipc_daemon_lock);
+	if (!ksmbd_tools_pid) {
+		ret = msg->type == KSMBD_EVENT_QUOTA_REQUEST ? -EOPNOTSUPP : -EINVAL;
+		goto out_unlock;
+	}
+	if (msg->type == KSMBD_EVENT_QUOTA_REQUEST) {
+		struct ksmbd_quota_request *req = (void *)msg->payload;
+		unsigned int features = quota_features(req->command);
+
+		if (!ipc_has_features(features)) {
+			ret = -EOPNOTSUPP;
+			goto out_unlock;
+		}
+	}
 	ret = genlmsg_unicast(&init_net, skb, ksmbd_tools_pid);
+	percpu_up_read(&ksmbd_ipc_daemon_lock);
 	if (!ret)
 		ipc_update_last_active();
 	return ret;
 
+out_unlock:
+	percpu_up_read(&ksmbd_ipc_daemon_lock);
 out:
 	nlmsg_free(skb);
 	return ret;
@@ -606,16 +717,61 @@ static int ipc_validate_msg(struct ipc_msg_table_entry *entry)
 	return entry->msg_sz != msg_sz ? -EINVAL : 0;
 }
 
-static void *ipc_msg_send_request(struct ksmbd_ipc_msg *msg, unsigned int handle)
+static long ipc_wait_response(struct ipc_msg_table_entry *entry,
+			      struct ksmbd_work *work,
+			      unsigned long deadline)
 {
-	struct ipc_msg_table_entry entry;
+	DECLARE_WAITQUEUE(cancel, current);
+	unsigned long now;
+	long ret;
+	int status;
+
+	/* Listen for disconnect and CANCEL without making the SMB request async. */
+	if (work) {
+		add_wait_queue(&work->conn->ipc_wait_q, &cancel);
+		ksmbd_work_start_ipc_wait(work);
+	}
+	now = jiffies;
+	ret = wait_event_interruptible_timeout(entry->wait,
+			(status = ksmbd_work_status(work)) || READ_ONCE(entry->response),
+			time_before(now, deadline) ? deadline - now : 0);
+	if (work) {
+		WRITE_ONCE(work->ipc_waiting, false);
+		remove_wait_queue(&work->conn->ipc_wait_q, &cancel);
+	}
+	return status ?: ret;
+}
+
+static void *ipc_msg_send_request_timeout(struct ksmbd_ipc_msg *msg,
+					  unsigned int handle,
+					  struct ksmbd_work *work,
+					  unsigned long deadline, int *error)
+{
+	struct ipc_msg_table_entry entry = {};
 	int ret;
 
-	if ((int)handle < 0)
+	if ((int)handle < 0) {
+		*error = -EINVAL;
 		return NULL;
+	}
+	ret = ksmbd_work_status(work);
+	/* Distinguish an exhausted budget from a timeout waiting for mountd. */
+	if (!ret && time_after_eq(jiffies, deadline))
+		ret = -ETIME;
+	if (ret) {
+		*error = ret;
+		return NULL;
+	}
 
 	entry.type = msg->type;
-	entry.response = NULL;
+	if (entry.type == KSMBD_EVENT_QUOTA_REQUEST) {
+		const struct ksmbd_quota_request *req = (const void *)msg->payload;
+
+		entry.quota_cookie = req->cookie;
+		if (req->command == KSMBD_QUOTA_GET_BATCH ||
+		    req->command == KSMBD_QUOTA_GET_NEXT_BATCH)
+			entry.quota_max_entries = req->count;
+	}
 	init_waitqueue_head(&entry.wait);
 
 	down_write(&ipc_msg_table_lock);
@@ -623,30 +779,420 @@ static void *ipc_msg_send_request(struct ksmbd_ipc_msg *msg, unsigned int handle
 	hash_add(ipc_msg_table, &entry.ipc_table_hlist, entry.handle);
 	up_write(&ipc_msg_table_lock);
 
-	ret = ipc_msg_send(msg);
+	ret = ksmbd_work_status(work);
+	if (!ret)
+		ret = time_after_eq(jiffies, deadline) ? -ETIME :
+			ipc_msg_send(msg);
 	if (ret) {
 		down_write(&ipc_msg_table_lock);
-		goto out;
+		goto out_free;
 	}
 
-	ret = wait_event_interruptible_timeout(entry.wait,
-					       entry.response != NULL,
-					       IPC_WAIT_TIMEOUT);
-
+	ret = ipc_wait_response(&entry, work, deadline);
 	down_write(&ipc_msg_table_lock);
-	if (entry.response) {
-		ret = ipc_validate_msg(&entry);
-		if (ret) {
-			kvfree(entry.response);
-			entry.response = NULL;
-		}
+	if (ret >= 0)
+		ret = entry.response ? ipc_validate_msg(&entry) : -ETIMEDOUT;
+out_free:
+	if (ret < 0) {
+		kvfree(entry.response);
+		entry.response = NULL;
 	}
-out:
 	hash_del(&entry.ipc_table_hlist);
 	up_write(&ipc_msg_table_lock);
+	*error = ret;
 	return entry.response;
 }
 
+static void *ipc_msg_send_request(struct ksmbd_ipc_msg *msg, unsigned int handle)
+{
+	int error;
+
+	return ipc_msg_send_request_timeout(msg, handle, NULL,
+					    jiffies + IPC_WAIT_TIMEOUT, &error);
+}
+
+struct ksmbd_quota_request *
+ksmbd_ipc_quota_alloc(struct ksmbd_work *work, const struct path *target)
+{
+	struct ksmbd_quota_request *req;
+	struct kstatfs fsstat;
+	struct kstat stat;
+	char *buf, *path;
+	size_t path_len;
+	int ret;
+
+	/* The daemon's quota IDs do not account for mount idmapping. */
+	if (is_idmapped_mnt(target->mnt))
+		return ERR_PTR(-EOPNOTSUPP);
+	if (!ipc_has_features(KSMBD_IPC_FEATURE_QUOTA))
+		return ERR_PTR(-EOPNOTSUPP);
+	ret = vfs_getattr(target, &stat, STATX_BASIC_STATS,
+			  AT_STATX_SYNC_AS_STAT);
+	if (ret)
+		return ERR_PTR(ret);
+	ret = vfs_statfs(target, &fsstat);
+	if (ret)
+		return ERR_PTR(ret);
+	buf = kmalloc(KSMBD_QUOTA_MAX_PATH, KSMBD_DEFAULT_GFP);
+	if (!buf)
+		return ERR_PTR(-ENOMEM);
+	scoped_with_init_fs()
+		path = d_path(target, buf, KSMBD_QUOTA_MAX_PATH);
+	if (IS_ERR(path)) {
+		req = ERR_CAST(path);
+		goto out;
+	}
+	path_len = strlen(path) + 1;
+	req = kzalloc(sizeof(*req) + path_len, KSMBD_DEFAULT_GFP);
+	if (!req) {
+		req = ERR_PTR(-ENOMEM);
+		goto out;
+	}
+	req->session_id = work->sess->id;
+	req->connect_id = work->tcon->id;
+	req->ino = stat.ino;
+	req->dev_major = MAJOR(stat.dev);
+	req->dev_minor = MINOR(stat.dev);
+	req->fsid[0] = fsstat.f_fsid.val[0];
+	req->fsid[1] = fsstat.f_fsid.val[1];
+	req->path_len = path_len;
+	memcpy(req->path, path, path_len);
+out:
+	kfree(buf);
+	return req;
+}
+
+static bool quota_response_valid(const struct ksmbd_quota_request *req,
+				 const struct ksmbd_quota_response *resp)
+{
+	if (resp->status > 0 || resp->status < -MAX_ERRNO)
+		return false;
+	if (resp->status)
+		return true;
+	if (resp->used > S64_MAX || resp->threshold < -1 || resp->limit < -1)
+		return false;
+	if (req->command == KSMBD_QUOTA_GET_STATE &&
+	    (resp->flags & ~KSMBD_QUOTA_STATE_MASK ||
+	     (resp->flags & (KSMBD_QUOTA_STATE_TRACK |
+			     KSMBD_QUOTA_STATE_ENFORCE)) ==
+			    (KSMBD_QUOTA_STATE_TRACK |
+			     KSMBD_QUOTA_STATE_ENFORCE)))
+		return false;
+	if (req->command == KSMBD_QUOTA_GET_NEXT)
+		return resp->uid >= req->uid && resp->uid != U32_MAX;
+	if (req->command == KSMBD_QUOTA_GET_NEXT_BATCH)
+		return true; /* quota_batch_result() checks each UID against the cursor. */
+	return resp->uid == req->uid;
+}
+
+/* handle_response() has checked the cookie, count and exact payload length. */
+static int quota_batch_result(const struct ksmbd_quota_request *req,
+			      const struct ksmbd_quota_response *resp,
+			      struct ksmbd_quota_entry *entries)
+{
+	u32 next = req->uid;
+	unsigned int i;
+
+	if (req->command == KSMBD_QUOTA_SET_BATCH)
+		return resp->count ? -EIO : 0;
+	if (req->command == KSMBD_QUOTA_GET_BATCH && resp->count != req->count)
+		return -EIO;
+	for (i = 0; i < resp->count; i++) {
+		const struct ksmbd_quota_entry *entry = &resp->entries[i];
+
+		if (req->command == KSMBD_QUOTA_GET_BATCH) {
+			if (entry->uid != entries[i].uid)
+				return -EIO;
+			if (entry->status == -ENOENT)
+				continue;
+		} else {
+			if (entry->uid < next || entry->uid == U32_MAX)
+				return -EIO;
+			next = entry->uid + 1;
+		}
+		if (entry->status || entry->used > S64_MAX ||
+		    entry->threshold < -1 || entry->limit < -1)
+			return -EIO;
+	}
+	memcpy(entries, resp->entries, resp->count * sizeof(*entries));
+	return resp->count;
+}
+
+static int ipc_quota_send(struct ksmbd_work *work, struct ksmbd_quota_request *req,
+			  struct ksmbd_quota_response *resp,
+			  struct ksmbd_quota_entry *entries, unsigned long deadline)
+{
+	struct ksmbd_quota_response *reply;
+	struct ksmbd_ipc_msg *msg;
+	size_t len = sizeof(*req) + req->path_len;
+	size_t offset = 0;
+	int handle, ret;
+
+	ret = ksmbd_work_status(work);
+	if (ret)
+		return ret;
+	if (time_after_eq(jiffies, deadline))
+		return -ETIME;
+	if (!ipc_has_features(quota_features(req->command)))
+		return -EOPNOTSUPP;
+	handle = ksmbd_ipc_id_alloc();
+	if (handle < 0)
+		return handle;
+	if (req->command == KSMBD_QUOTA_GET_BATCH ||
+	    req->command == KSMBD_QUOTA_SET_BATCH) {
+		offset = ALIGN(len, 8);
+		len = offset + req->count * sizeof(*entries);
+	}
+	msg = ipc_msg_alloc(len);
+	if (!msg) {
+		ret = -ENOMEM;
+		goto out_handle;
+	}
+	req->handle = handle;
+	req->cookie = atomic64_inc_return(&quota_cookie);
+	msg->type = KSMBD_EVENT_QUOTA_REQUEST;
+	memcpy(msg->payload, req, sizeof(*req) + req->path_len);
+	if (offset)
+		memcpy(msg->payload + offset, entries, len - offset);
+	reply = ipc_msg_send_request_timeout(msg, handle, work, deadline, &ret);
+	if (reply) {
+		if (!quota_response_valid(req, reply))
+			ret = -EIO;
+		else if (reply->status)
+			ret = reply->status;
+		else if (entries)
+			ret = quota_batch_result(req, reply, entries);
+		else
+			*resp = *reply;
+		kvfree(reply);
+	}
+	ipc_msg_free(msg);
+out_handle:
+	ipc_msg_handle_free(handle);
+	return ret;
+}
+
+int ksmbd_ipc_quota_request(struct ksmbd_work *work,
+			    struct ksmbd_quota_request *req,
+			    struct ksmbd_quota_response *resp,
+			    unsigned long deadline)
+{
+	return ipc_quota_send(work, req, resp, NULL, deadline);
+}
+
+/* Return the number of results for reads, zero for updates, or an error. */
+int ksmbd_ipc_quota_batch(struct ksmbd_work *work,
+			  struct ksmbd_quota_request *req,
+			  struct ksmbd_quota_entry *entries,
+			  unsigned int count, unsigned long deadline)
+{
+	unsigned int i;
+	int ret;
+
+	if (!count || count > KSMBD_QUOTA_MAX_ENTRIES)
+		return -EINVAL;
+	if (count > 1 && ipc_has_features(KSMBD_IPC_FEATURE_QUOTA_BATCH)) {
+		switch (req->command) {
+		case KSMBD_QUOTA_GET:
+			req->command = KSMBD_QUOTA_GET_BATCH;
+			break;
+		case KSMBD_QUOTA_GET_NEXT:
+			req->command = KSMBD_QUOTA_GET_NEXT_BATCH;
+			break;
+		case KSMBD_QUOTA_SET:
+			req->command = KSMBD_QUOTA_SET_BATCH;
+			break;
+		default:
+			return -EINVAL;
+		}
+		req->count = count;
+		return ipc_quota_send(work, req, NULL, entries, deadline);
+	}
+
+	/* Older daemons use one request per UID with the same SMB deadline. */
+	for (i = 0; i < count; i++) {
+		struct ksmbd_quota_response resp;
+		struct ksmbd_quota_entry *entry = &entries[i];
+
+		if (req->command != KSMBD_QUOTA_GET_NEXT)
+			req->uid = entry->uid;
+		else if (req->uid == U32_MAX)
+			break;
+		if (req->command == KSMBD_QUOTA_SET) {
+			req->threshold = entry->threshold;
+			req->limit = entry->limit;
+		}
+		ret = ksmbd_ipc_quota_request(work, req, &resp, deadline);
+		if (ret == -ENOENT && req->command == KSMBD_QUOTA_GET_NEXT)
+			break;
+		if (ret == -ENOENT && req->command == KSMBD_QUOTA_GET) {
+			entry->status = -ENOENT;
+			continue;
+		}
+		if (ret)
+			return ret;
+		if (req->command == KSMBD_QUOTA_SET)
+			continue;
+		entry->uid = resp.uid;
+		entry->used = resp.used;
+		entry->threshold = resp.threshold;
+		entry->limit = resp.limit;
+		if (req->command == KSMBD_QUOTA_GET_NEXT)
+			req->uid = resp.uid + 1;
+	}
+	return req->command == KSMBD_QUOTA_SET ? 0 : i;
+}
+
+static int ipc_wait_quota_probe(struct ksmbd_share_config *share,
+				struct ksmbd_work *work,
+				unsigned int seq, unsigned long deadline)
+{
+	DECLARE_WAITQUEUE(wait, current);
+	unsigned long now;
+	long ret;
+	int status;
+
+	/* Wake one successor for a retry, but all waiters for a cached result. */
+	add_wait_queue_exclusive(&share->quota_probe_wait, &wait);
+	ksmbd_work_start_ipc_wait(work);
+	now = jiffies;
+	ret = wait_event_interruptible_timeout(work->conn->ipc_wait_q,
+					       (status = ksmbd_work_status(work)) ||
+					       read_seqcount_retry(&share->quota_probe_seq, seq),
+					       time_before(now, deadline) ? deadline - now : 0);
+	WRITE_ONCE(work->ipc_waiting, false);
+	remove_wait_queue(&share->quota_probe_wait, &wait);
+	if (status)
+		return status;
+	if (ret < 0)
+		return ret;
+	return ret ? 0 : -ETIMEDOUT;
+}
+
+/* Keep per-request and local resource failures out of the retry cache. */
+static bool quota_probe_error_cacheable(int err)
+{
+	switch (err) {
+	case -ECANCELED:
+	case -ESHUTDOWN:
+	case -EINTR:
+	case -ERESTARTSYS:
+	case -ETIME:	/* Deadline expired before sending. */
+	case -ENOMEM:
+	case -ENOSPC:	/* No free IPC handle. */
+		return false;
+	default:
+		return true;
+	}
+}
+
+int ksmbd_ipc_quota_probe(struct ksmbd_work *work)
+{
+	struct ksmbd_share_config *share = work->tcon->share_conf;
+	struct ksmbd_quota_request *req;
+	struct ksmbd_quota_response resp;
+	unsigned long deadline = jiffies + KSMBD_QUOTA_PROBE_TIMEOUT;
+	unsigned long cache_timeout = 0;
+	unsigned int seq;
+	u64 generation;
+	bool same_connection, waited = false;
+	int ret;
+
+	if (is_idmapped_mnt(share->vfs_path.mnt))
+		return -EOPNOTSUPP;
+
+	for (;;) {
+		ret = ksmbd_work_status(work);
+		if (ret)
+			goto out_wait;
+		generation = atomic64_read(&quota_generation);
+		if (!generation) {
+			ret = -EOPNOTSUPP;
+			goto out_wait;
+		}
+
+		/* Most filesystem attribute queries only read the cached result. */
+		seq = read_seqcount_begin(&share->quota_probe_seq);
+		if (share->quota_probe_generation == generation &&
+		    time_before(jiffies, share->quota_probe_expires)) {
+			ret = share->quota_probe_status;
+			same_connection = share->quota_probe_session_id == work->sess->id &&
+					  share->quota_probe_tree_id == work->tcon->id;
+			if (read_seqcount_retry(&share->quota_probe_seq, seq))
+				continue;
+			/* A missing mountd session must not affect another session. */
+			if (ret != -EACCES && ret != -EPERM)
+				return ret;
+			if (same_connection)
+				return ret;
+		}
+
+		mutex_lock(&share->quota_probe_lock);
+		if (read_seqcount_retry(&share->quota_probe_seq, seq)) {
+			mutex_unlock(&share->quota_probe_lock);
+			continue;
+		}
+		if (!share->quota_probe_inflight) {
+			if (time_after_eq(jiffies, deadline)) {
+				mutex_unlock(&share->quota_probe_lock);
+				ret = -ETIMEDOUT;
+				goto out_wait;
+			}
+			share->quota_probe_inflight = true;
+			mutex_unlock(&share->quota_probe_lock);
+			break;
+		}
+		mutex_unlock(&share->quota_probe_lock);
+		waited = true;
+		ret = ipc_wait_quota_probe(share, work, seq, deadline);
+		if (ret)
+			goto out_wait;
+	}
+
+	req = ksmbd_ipc_quota_alloc(work, &share->vfs_path);
+	if (IS_ERR(req)) {
+		ret = PTR_ERR(req);
+		/* All probes resolve the same share root in userspace_init_fs. */
+		if (ret == -ENAMETOOLONG)
+			cache_timeout = QUOTA_PROBE_RETRY_TIMEOUT;
+	} else {
+		req->command = KSMBD_QUOTA_PROBE;
+		ret = ksmbd_ipc_quota_request(work, req, &resp, deadline);
+		kfree(req);
+		/* A waiter may have sent its probe with little time left. */
+		if (!ret || ret == -EOPNOTSUPP || ret == -ENOSYS ||
+		    ret == -ESRCH || (ret == -ETIMEDOUT && !waited))
+			cache_timeout = QUOTA_PROBE_CACHE_TIMEOUT;
+		else if (quota_probe_error_cacheable(ret))
+			cache_timeout = QUOTA_PROBE_RETRY_TIMEOUT;
+	}
+	mutex_lock(&share->quota_probe_lock);
+	if (generation != atomic64_read(&quota_generation))
+		cache_timeout = 0;
+	write_seqcount_begin(&share->quota_probe_seq);
+	if (cache_timeout) {
+		share->quota_probe_status = ret;
+		share->quota_probe_generation = generation;
+		share->quota_probe_session_id = work->sess->id;
+		share->quota_probe_tree_id = work->tcon->id;
+		share->quota_probe_expires = jiffies + cache_timeout;
+	}
+	write_seqcount_end(&share->quota_probe_seq);
+	share->quota_probe_inflight = false;
+	mutex_unlock(&share->quota_probe_lock);
+	if (cache_timeout)
+		wake_up_all(&share->quota_probe_wait);
+	else
+		wake_up_interruptible(&share->quota_probe_wait);
+	return ret;
+
+out_wait:
+	/* A cancelled or expired waiter may have consumed the only wakeup. */
+	if (waited)
+		wake_up_interruptible(&share->quota_probe_wait);
+	return ret;
+}
+
 static int ksmbd_ipc_heartbeat_request(void)
 {
 	struct ksmbd_ipc_msg *msg;
@@ -1014,7 +1560,7 @@ static int __ipc_heartbeat(void)
 	}
 	WRITE_ONCE(server_conf.state, SERVER_STATE_RESETTING);
 	server_conf.ipc_last_active = 0;
-	ksmbd_tools_pid = 0;
+	ipc_set_daemon(0, 0);
 	pr_err("No IPC daemon response for %lus\n", delta / HZ);
 	mutex_unlock(&startup_lock);
 	return -EINVAL;
@@ -1047,7 +1593,7 @@ void ksmbd_ipc_soft_reset(void)
 	mutex_lock(&startup_lock);
 	if (ksmbd_server_configurable())
 		WRITE_ONCE(server_conf.state, SERVER_STATE_RESETTING);
-	ksmbd_tools_pid = 0;
+	ipc_set_daemon(0, 0);
 	mutex_unlock(&startup_lock);
 	cancel_delayed_work_sync(&ipc_timer_work);
 }
diff --git a/fs/smb/server/transport_ipc.h b/fs/smb/server/transport_ipc.h
index e54be2a9ccd2..d1c70b49dbd6 100644
--- a/fs/smb/server/transport_ipc.h
+++ b/fs/smb/server/transport_ipc.h
@@ -6,9 +6,16 @@
 #ifndef __KSMBD_TRANSPORT_IPC_H__
 #define __KSMBD_TRANSPORT_IPC_H__
 
+#include <linux/jiffies.h>
+#include <linux/percpu-rwsem.h>
 #include <linux/wait.h>
 
 #define KSMBD_IPC_MAX_PAYLOAD	4096
+/* One deadline covers all IPC round trips belonging to an SMB quota request. */
+#define KSMBD_QUOTA_TIMEOUT		(30 * HZ)
+#define KSMBD_QUOTA_PROBE_TIMEOUT	(2 * HZ)
+
+extern struct percpu_rw_semaphore ksmbd_ipc_daemon_lock;
 
 struct ksmbd_login_response *
 ksmbd_ipc_login_request(const char *account);
@@ -20,6 +27,23 @@ struct ksmbd_session_rpc;
 struct ksmbd_share_config;
 struct ksmbd_tree_connect;
 struct sockaddr;
+struct path;
+struct ksmbd_work;
+struct ksmbd_quota_entry;
+struct ksmbd_quota_request;
+struct ksmbd_quota_response;
+
+struct ksmbd_quota_request *
+ksmbd_ipc_quota_alloc(struct ksmbd_work *work, const struct path *path);
+int ksmbd_ipc_quota_request(struct ksmbd_work *work,
+			    struct ksmbd_quota_request *req,
+			    struct ksmbd_quota_response *resp,
+			    unsigned long deadline);
+int ksmbd_ipc_quota_batch(struct ksmbd_work *work,
+			  struct ksmbd_quota_request *req,
+			  struct ksmbd_quota_entry *entries,
+			  unsigned int count, unsigned long deadline);
+int ksmbd_ipc_quota_probe(struct ksmbd_work *work);
 
 struct ksmbd_tree_connect_response *
 ksmbd_ipc_tree_connect_request(struct ksmbd_session *sess,
diff --git a/fs/smb/server/vfs_cache.c b/fs/smb/server/vfs_cache.c
index ac8a32011792..a24b929ebbd5 100644
--- a/fs/smb/server/vfs_cache.c
+++ b/fs/smb/server/vfs_cache.c
@@ -548,6 +548,7 @@ static int ksmbd_inode_init(struct ksmbd_inode *ci, struct ksmbd_file *fp)
 	atomic_set(&ci->sop_count, 0);
 	ci->m_flags = 0;
 	ci->m_fattr = 0;
+	INIT_HLIST_NODE(&ci->m_hash);
 	INIT_LIST_HEAD(&ci->m_fp_list);
 	INIT_LIST_HEAD(&ci->m_op_list);
 	init_rwsem(&ci->m_lock);
@@ -560,11 +561,13 @@ static struct ksmbd_inode *ksmbd_inode_get(struct ksmbd_file *fp)
 	struct ksmbd_inode *ci, *tmpci;
 	int rc;
 
-	read_lock(&inode_hash_lock);
-	ci = ksmbd_inode_lookup(fp);
-	read_unlock(&inode_hash_lock);
-	if (ci)
-		return ci;
+	if (!fp->is_quota) {
+		read_lock(&inode_hash_lock);
+		ci = ksmbd_inode_lookup(fp);
+		read_unlock(&inode_hash_lock);
+		if (ci)
+			return ci;
+	}
 
 	ci = kmalloc_obj(struct ksmbd_inode, KSMBD_DEFAULT_GFP);
 	if (!ci)
@@ -577,6 +580,10 @@ static struct ksmbd_inode *ksmbd_inode_get(struct ksmbd_file *fp)
 		return NULL;
 	}
 
+	/* Quota handles do not share delete or oplock state with the directory. */
+	if (fp->is_quota)
+		return ci;
+
 	write_lock(&inode_hash_lock);
 	tmpci = ksmbd_inode_lookup(fp);
 	if (!tmpci) {
@@ -591,7 +598,8 @@ static struct ksmbd_inode *ksmbd_inode_get(struct ksmbd_file *fp)
 
 static void ksmbd_inode_free(struct ksmbd_inode *ci)
 {
-	ksmbd_inode_unhash(ci);
+	if (!hlist_unhashed_lockless(&ci->m_hash))
+		ksmbd_inode_unhash(ci);
 	kfree(ci);
 }
 
@@ -1186,6 +1194,26 @@ int ksmbd_close_fd(struct ksmbd_work *work, u64 id)
 	return 0;
 }
 
+/* The caller holds a reference until after the idr-owned reference is dropped. */
+void ksmbd_close_fd_by_fp(struct ksmbd_work *work, struct ksmbd_file *fp)
+{
+	struct ksmbd_file_table *ft = &work->sess->file_table;
+	bool closed = false;
+
+	write_lock(&ft->lock);
+	if (fp->f_state == FP_INITED && has_file_id(fp->volatile_id) &&
+	    idr_find(ft->idr, fp->volatile_id) == fp) {
+		set_close_state_blocked_works(fp);
+		fp->f_state = FP_CLOSED;
+		idr_remove(ft->idr, fp->volatile_id);
+		fp->volatile_id = KSMBD_NO_FID;
+		closed = true;
+	}
+	write_unlock(&ft->lock);
+	if (closed)
+		ksmbd_fd_put(work, fp);
+}
+
 void ksmbd_fd_put(struct ksmbd_work *work, struct ksmbd_file *fp)
 {
 	if (!fp)
@@ -1205,12 +1233,7 @@ static bool __sanity_check(struct ksmbd_tree_connect *tcon, struct ksmbd_file *f
 	return true;
 }
 
-struct ksmbd_file *ksmbd_lookup_foreign_fd(struct ksmbd_work *work, u64 id)
-{
-	return __ksmbd_lookup_fd(&work->sess->file_table, id);
-}
-
-struct ksmbd_file *ksmbd_lookup_fd_fast(struct ksmbd_work *work, u64 id)
+struct ksmbd_file *ksmbd_lookup_handle_fast(struct ksmbd_work *work, u64 id)
 {
 	struct ksmbd_file *fp = __ksmbd_lookup_fd(&work->sess->file_table, id);
 
@@ -1221,8 +1244,8 @@ struct ksmbd_file *ksmbd_lookup_fd_fast(struct ksmbd_work *work, u64 id)
 	return NULL;
 }
 
-struct ksmbd_file *ksmbd_lookup_fd_slow(struct ksmbd_work *work, u64 id,
-					u64 pid)
+struct ksmbd_file *ksmbd_lookup_handle_slow(struct ksmbd_work *work, u64 id,
+					    u64 pid)
 {
 	struct ksmbd_file *fp;
 
@@ -1231,18 +1254,43 @@ struct ksmbd_file *ksmbd_lookup_fd_slow(struct ksmbd_work *work, u64 id,
 		pid = work->compound_pfid;
 	}
 
-	fp = __ksmbd_lookup_fd(&work->sess->file_table, id);
-	if (!__sanity_check(work->tcon, fp)) {
+	fp = ksmbd_lookup_handle_fast(work, id);
+	if (fp && fp->persistent_id != pid) {
 		ksmbd_fd_put(work, fp);
 		return NULL;
 	}
-	if (fp->persistent_id != pid) {
+	return fp;
+}
+
+/* Keep the share root's O_PATH file out of ordinary file operations. */
+static struct ksmbd_file *ksmbd_non_quota_fd(struct ksmbd_work *work,
+					     struct ksmbd_file *fp)
+{
+	if (fp && fp->is_quota) {
 		ksmbd_fd_put(work, fp);
 		return NULL;
 	}
 	return fp;
 }
 
+struct ksmbd_file *ksmbd_lookup_foreign_fd(struct ksmbd_work *work, u64 id)
+{
+	struct ksmbd_file *fp = __ksmbd_lookup_fd(&work->sess->file_table, id);
+
+	return ksmbd_non_quota_fd(work, fp);
+}
+
+struct ksmbd_file *ksmbd_lookup_fd_fast(struct ksmbd_work *work, u64 id)
+{
+	return ksmbd_non_quota_fd(work, ksmbd_lookup_handle_fast(work, id));
+}
+
+struct ksmbd_file *ksmbd_lookup_fd_slow(struct ksmbd_work *work, u64 id,
+					u64 pid)
+{
+	return ksmbd_non_quota_fd(work, ksmbd_lookup_handle_slow(work, id, pid));
+}
+
 struct ksmbd_file *ksmbd_lookup_global_fd(unsigned long long id)
 {
 	return __ksmbd_lookup_fd(&global_ft, id);
@@ -1466,6 +1514,8 @@ struct ksmbd_file *ksmbd_lookup_fd_cguid(char *cguid)
 
 	read_lock(&global_ft.lock);
 	idr_for_each_entry(global_ft.idr, fp, id) {
+		if (fp->is_quota)
+			continue;
 		if (!memcmp(fp->create_guid,
 			    cguid,
 			    SMB2_CREATE_GUID_SIZE)) {
@@ -1529,7 +1579,7 @@ bool ksmbd_has_other_nonposix_open(struct dentry *dentry)
 			continue;
 		if (inode != file_inode(fp->filp))
 			continue;
-		if (fp->is_posix_ctxt)
+		if (fp->is_posix_ctxt || fp->is_quota)
 			continue;
 
 		ret = true;
@@ -1553,6 +1603,8 @@ bool ksmbd_has_nonposix_open_child(struct ksmbd_file *old_fp)
 
 		if (fp->f_state != FP_INITED)
 			continue;
+		if (fp->is_quota)
+			continue;
 		if (fp_dentry == dentry)
 			continue;
 		if (old_fp->is_posix_ctxt && fp->is_posix_ctxt)
@@ -1607,7 +1659,8 @@ unsigned int ksmbd_open_durable_fd(struct ksmbd_file *fp)
 	return fp->persistent_id;
 }
 
-struct ksmbd_file *ksmbd_open_fd(struct ksmbd_work *work, struct file *filp)
+struct ksmbd_file *ksmbd_open_fd(struct ksmbd_work *work, struct file *filp,
+				 bool quota)
 {
 	struct ksmbd_file *fp;
 	int ret;
@@ -1628,6 +1681,8 @@ struct ksmbd_file *ksmbd_open_fd(struct ksmbd_work *work, struct file *filp)
 	INIT_LIST_HEAD(&fp->lock_list);
 	spin_lock_init(&fp->f_lock);
 	mutex_init(&fp->readdir_lock);
+	init_waitqueue_head(&fp->quota_wait);
+	atomic_set(&fp->quota_busy, 0);
 	atomic_set(&fp->refcount, 1);
 
 	fp->filp		= filp;
@@ -1644,6 +1699,7 @@ struct ksmbd_file *ksmbd_open_fd(struct ksmbd_work *work, struct file *filp)
 	fp->volatile_id		= KSMBD_NO_FID;
 	fp->persistent_id	= KSMBD_NO_FID;
 	fp->f_state		= FP_NEW;
+	fp->is_quota		= quota;
 	fp->f_ci		= ksmbd_inode_get(fp);
 
 	if (!fp->f_ci) {
diff --git a/fs/smb/server/vfs_cache.h b/fs/smb/server/vfs_cache.h
index 3abe70de2ce6..ced3bc6687d3 100644
--- a/fs/smb/server/vfs_cache.h
+++ b/fs/smb/server/vfs_cache.h
@@ -130,6 +130,7 @@ struct ksmbd_file {
 	__u64				open_mtime;
 
 	bool				is_nt_open;
+	bool				is_quota;
 	bool				attrib_only;
 	/* writes data on open, see ksmbd_sharing_daccess() */
 	bool				implied_write;
@@ -159,6 +160,9 @@ struct ksmbd_file {
 	/* if ls is happening on directory, below is valid*/
 	struct ksmbd_readdir_data	readdir_data;
 	struct mutex			readdir_lock;
+	wait_queue_head_t		quota_wait;
+	atomic_t			quota_busy;
+	u32				current_quota_id;
 	int				dot_dotdot[2];
 	unsigned int			f_state;
 	bool				reserve_lease_break;
@@ -207,8 +211,15 @@ static inline bool ksmbd_stream_fd(struct ksmbd_file *fp)
 int ksmbd_init_file_table(struct ksmbd_file_table *ft);
 void ksmbd_destroy_file_table(struct ksmbd_session *sess);
 int ksmbd_close_fd(struct ksmbd_work *work, u64 id);
+void ksmbd_close_fd_by_fp(struct ksmbd_work *work, struct ksmbd_file *fp);
 void ksmbd_unpublish_reopened_fd(struct ksmbd_work *work,
 				 struct ksmbd_file *fp);
+
+/* These lookups also return virtual quota handles. */
+struct ksmbd_file *ksmbd_lookup_handle_fast(struct ksmbd_work *work, u64 id);
+struct ksmbd_file *ksmbd_lookup_handle_slow(struct ksmbd_work *work, u64 id,
+					    u64 pid);
+
 struct ksmbd_file *ksmbd_lookup_fd_fast(struct ksmbd_work *work, u64 id);
 struct ksmbd_file *ksmbd_lookup_foreign_fd(struct ksmbd_work *work, u64 id);
 struct ksmbd_file *ksmbd_lookup_fd_slow(struct ksmbd_work *work, u64 id,
@@ -238,7 +249,8 @@ bool ksmbd_dir_blocks_rename(struct dentry *dir);
 bool ksmbd_has_other_nonposix_open(struct dentry *dentry);
 bool ksmbd_has_nonposix_open_child(struct ksmbd_file *old_fp);
 unsigned int ksmbd_open_durable_fd(struct ksmbd_file *fp);
-struct ksmbd_file *ksmbd_open_fd(struct ksmbd_work *work, struct file *filp);
+struct ksmbd_file *ksmbd_open_fd(struct ksmbd_work *work, struct file *filp,
+				 bool quota);
 void ksmbd_launch_ksmbd_durable_scavenger(void);
 void ksmbd_stop_durable_scavenger(void);
 bool ksmbd_durable_scavenger_active(void);
-- 
2.25.1

