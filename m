Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247964;
	b=waNXqkQXGI4yISZG7kI1+f86lhNFmU0TL0S+x8t7MUGc2G17FxuDHb3rwfZ4gpx+ft7f
	 B7WIy0jhfRx6rqseUBkCSerHzJviKI+yPDYf1IFIi35VvaimnfTuTATIDF8fszJs0hvgV
	 ywHM1ECO81c8E8JopMKZI96+jjpA25nB9Hdhpxbh3AIrYYWAjSfhmUGWzqAmrQbDJ1N6B
	 2Ct1AwNZ9urIEx+AfXVDEIsrQsqzw2qDyg4YAcpdFOPaURA1XQj4tsApDO07vkHKs0oTF
	 iLtfh5v+lHJrBThWmMezAI9ke8V3AOil1iNnCqk/tkMS+hVYGGt36na9Ea0HwtFR6/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247964;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mdN/XfkxUevuD6maMkFeeW7zdPIJ7ndIumN0O0w1ErE=;
	b=QOOgbt53KG793t5NfY/I3wIJa7vVM31jh53PD+AD4SQM5iWOuHHTi9TAN5Gp5LE94L3U
	 sbWdOvuA+hmwN2leWkcGqMxrD7Cdu/7pqsTduu7U/oApItr+tqK/h4rvFOGUodiGtDutk
	 cbk2lPqWJ6jWsjgszHmyUanUtHQ89b93UM5lIqw5ysQVFdtTG39+PFAdWa8klitMjeIRh
	 CzKBJDZtbjsujg0Qc1JRUb5cLuZss9jORKdc9hVK5mCdLEWFl/7ydbB3ThMy/s9ND71wo
	 5YSGzkZnbxHBqe6cbEej/8DAtW7u/OSFLlj5YcEhSCr4GLyr35oAyhvVktwEdYh9JEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iJRex5x6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D7BA606A697
	for <linux-cifs@vger.kernel.org>; Mon, 14 Dec 2026 11:32:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iJRex5x6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D5C31F0156A;
	Mon, 14 Dec 2026 11:32:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797247963;
	bh=mdN/XfkxUevuD6maMkFeeW7zdPIJ7ndIumN0O0w1ErE=;
	h=From:To:Cc:Subject:Date;
	b=iJRex5x6GFeTeNlYFKS/zhglAnLznyt0824Gf2bgyR8cjhICs/UX/Dv2gdw4L3OsT
	 4aBm8f2AyqoOmmO5e4TmD+CC7E/pK5b9SDEWpE+vWY3ltDkZ5vnl3TT1wXoSN2zkS7
	 Q3gARcBxhw15jhpvDfhLjxNMheSFAakJGw3AOAodubRFC0IinpHzOvk8FeHRjkK14E
	 AGjTyK5jZ8oiOTGHt7U53+wuYkd5l8IiAVflGF+L7magrqnTVfh/6iiRnz97DSm5Ac
	 PfTSZS1TkAVEAXqqCK/CrfGKQ0Cn0eg7SgduiVLL0xNKCZhtRfdcVtPeQjsYcDT2RD
	 c+miORl+jxYpQ==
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
Subject: [PATCH v4] ksmbd: support SMB2 quotas through mountd
Date: Mon, 14 Dec 2026 20:32:27 +0900
Message-Id: <20261214113227.57080-1-linkinjeon@kernel.org>
X-Mailer: git-send-email 2.25.1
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
through ksmbd.mountd for native user quotas and configured Btrfs
qgroups. Restrict quota updates to sessions mapped to UID 0.

Negotiate quota support and volume quota state separately to maintain
compatibility with older versions of ksmbd.mountd.

Perform SMB writes with the open file's credentials and drop
CAP_SYS_RESOURCE for non-root users so that native quota limits apply.
Map EDQUOT to STATUS_QUOTA_EXCEEDED.

Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
---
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

v2(Fix Sashiko's review commments):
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

 Documentation/filesystems/smb/ksmbd.rst |  25 +
 fs/smb/common/smb2pdu.h                 |   4 +-
 fs/smb/server/ksmbd_netlink.h           |  62 +++
 fs/smb/server/mgmt/share_config.c       |   2 +
 fs/smb/server/mgmt/share_config.h       |  11 +
 fs/smb/server/smb2pdu.c                 | 691 +++++++++++++++++++++++-
 fs/smb/server/smb2pdu.h                 |  26 +
 fs/smb/server/smb_common.c              |   4 +-
 fs/smb/server/transport_ipc.c           | 442 ++++++++++++++-
 fs/smb/server/transport_ipc.h           |  16 +
 fs/smb/server/vfs.c                     |   3 +
 fs/smb/server/vfs_cache.c               | 102 +++-
 fs/smb/server/vfs_cache.h               |   6 +
 13 files changed, 1321 insertions(+), 73 deletions(-)

diff --git a/Documentation/filesystems/smb/ksmbd.rst b/Documentation/filesystems/smb/ksmbd.rst
index 728cfca13205..17c221fbf440 100644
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
@@ -164,6 +165,30 @@ How to run
 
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
+Quota queries require an authenticated session and a quota handle with read
+access. Limit updates additionally require a writable share, a quota handle
+with write access, and a session mapped to UID 0. A non-root force user on the
+share also prevents quota updates.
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
 
diff --git a/fs/smb/common/smb2pdu.h b/fs/smb/common/smb2pdu.h
index f9a8862cb3d4..a81af5d96af0 100644
--- a/fs/smb/common/smb2pdu.h
+++ b/fs/smb/common/smb2pdu.h
@@ -1137,8 +1137,8 @@ struct smb2_server_client_notification {
 #define FILE_WRITE_THROUGH_LE		cpu_to_le32(0x00000002)
 #define FILE_SEQUENTIAL_ONLY_LE		cpu_to_le32(0x00000004)
 #define FILE_NO_INTERMEDIATE_BUFFERING_LE cpu_to_le32(0x00000008)
-/* FILE_SYNCHRONOUS_IO_ALERT_LE		cpu_to_le32(0x00000010) should be zero, ignored */
-/* FILE_SYNCHRONOUS_IO_NONALERT		cpu_to_le32(0x00000020) should be zero, ignored */
+#define FILE_SYNCHRONOUS_IO_ALERT_LE	cpu_to_le32(0x00000010)
+#define FILE_SYNCHRONOUS_IO_NONALERT_LE	cpu_to_le32(0x00000020)
 #define FILE_NON_DIRECTORY_FILE_LE	cpu_to_le32(0x00000040)
 #define FILE_COMPLETE_IF_OPLOCKED_LE	cpu_to_le32(0x00000100)
 #define FILE_NO_EA_KNOWLEDGE_LE		cpu_to_le32(0x00000200)
diff --git a/fs/smb/server/ksmbd_netlink.h b/fs/smb/server/ksmbd_netlink.h
index d47ac9237bdc..1446466e9523 100644
--- a/fs/smb/server/ksmbd_netlink.h
+++ b/fs/smb/server/ksmbd_netlink.h
@@ -59,6 +59,21 @@
 #define KSMBD_GENL_NAME		"SMBD_GENL"
 #define KSMBD_GENL_VERSION		0x01
 
+/* Features advertised in ksmbd_startup_request.reserved[0]. */
+#define KSMBD_IPC_FEATURE_QUOTA		0x01
+#define KSMBD_IPC_FEATURE_QUOTA_STATE	0x02
+#define KSMBD_QUOTA_MAX_PATH		4096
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
@@ -298,6 +313,50 @@ struct ksmbd_spnego_authen_response {
 	__u8	payload[]; /* session key + AP_REP */
 };
 
+enum ksmbd_quota_command {
+	KSMBD_QUOTA_GET = 1,
+	KSMBD_QUOTA_GET_NEXT,
+	KSMBD_QUOTA_SET,
+	KSMBD_QUOTA_PROBE,
+	KSMBD_QUOTA_GET_STATE,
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
+	__u32	reserved[16];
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
+	__u32	reserved[16];
+};
+
 /*
  * This also used as NETLINK attribute type value.
  *
@@ -334,6 +393,9 @@ enum ksmbd_event {
 	KSMBD_EVENT_LOGIN_REQUEST_EXT,
 	KSMBD_EVENT_LOGIN_RESPONSE_EXT,
 
+	KSMBD_EVENT_QUOTA_REQUEST,
+	KSMBD_EVENT_QUOTA_RESPONSE,
+
 	__KSMBD_EVENT_MAX,
 	KSMBD_EVENT_MAX = __KSMBD_EVENT_MAX - 1
 };
diff --git a/fs/smb/server/mgmt/share_config.c b/fs/smb/server/mgmt/share_config.c
index 33714cbdc228..eb7f851fa0b5 100644
--- a/fs/smb/server/mgmt/share_config.c
+++ b/fs/smb/server/mgmt/share_config.c
@@ -255,6 +255,8 @@ static struct ksmbd_share_config *share_config_request(struct ksmbd_work *work,
 		goto out;
 
 	share->flags = resp->flags;
+	mutex_init(&share->quota_probe_lock);
+	init_waitqueue_head(&share->quota_probe_wait);
 	atomic_set(&share->refcount, 1);
 	ksmbd_share_tree_conn_init(share);
 	INIT_LIST_HEAD(&share->veto_list);
diff --git a/fs/smb/server/mgmt/share_config.h b/fs/smb/server/mgmt/share_config.h
index 3ed034a6725b..919e01fc3088 100644
--- a/fs/smb/server/mgmt/share_config.h
+++ b/fs/smb/server/mgmt/share_config.h
@@ -8,8 +8,10 @@
 
 #include <linux/workqueue.h>
 #include <linux/hashtable.h>
+#include <linux/mutex.h>
 #include <linux/path.h>
 #include <linux/unicode.h>
+#include <linux/wait.h>
 
 struct ksmbd_work;
 
@@ -25,6 +27,15 @@ struct ksmbd_share_config {
 
 	struct path		vfs_path;
 
+	struct mutex		quota_probe_lock;
+	wait_queue_head_t	quota_probe_wait;
+	unsigned long		quota_probe_expires;
+	unsigned long		quota_probe_seq;
+	u64			quota_probe_generation;
+	int			quota_probe_status;
+	bool			quota_probe_cached;
+	bool			quota_probe_inflight;
+
 	atomic_t		refcount;
 #ifdef CONFIG_PROC_FS
 	atomic_t		tree_connections;
diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 876b15ac990a..5ec57bfb1e2f 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -72,6 +72,8 @@ static void __wbuf(struct ksmbd_work *work, void **req, void **rsp)
 
 /* MAXFILESIZE in [MS-FSA] 2.1.5.3 Server Requests a Write. */
 #define SMB2_MAX_FILE_SIZE		0xfffffff0000ULL
+#define SMB2_QUOTA_FILE_NAME		"$Extend/$Quota:$Q:$INDEX_ALLOCATION"
+#define SMB2_QUOTA_MAX_ENTRIES		128
 
 struct channel *lookup_chann_list(struct ksmbd_session *sess, struct ksmbd_conn *conn)
 {
@@ -1144,7 +1146,8 @@ int smb2_allocate_rsp_buf(struct ksmbd_work *work)
 			  (req->FileInfoClass == FILE_FULL_EA_INFORMATION ||
 			   req->FileInfoClass == FILE_NORMALIZED_NAME_INFORMATION ||
 			   req->FileInfoClass == FILE_STREAM_INFORMATION)) ||
-			 req->InfoType == SMB2_O_INFO_SECURITY)
+			 req->InfoType == SMB2_O_INFO_SECURITY ||
+			 req->InfoType == SMB2_O_INFO_QUOTA)
 			sz = large_sz;
 	}
 
@@ -4686,6 +4689,141 @@ static int smb2_handle_app_instance_id(struct ksmbd_work *work,
 	return ksmbd_close_fd_app_instance_id(work, old_fp, closed);
 }
 
+static int smb2_open_quota(struct ksmbd_work *work)
+{
+	struct smb2_create_req *req;
+	struct smb2_create_rsp *rsp;
+	struct ksmbd_file *fp = NULL;
+	struct file *filp;
+	int rc;
+
+	WORK_BUFFERS(work, req, rsp);
+
+	/*
+	 * SMB2 servers must ignore synchronous I/O create options. This was
+	 * tested with WindowsProtocolTestSuites.
+	 */
+	req->CreateOptions &= ~(FILE_SYNCHRONOUS_IO_ALERT_LE |
+				FILE_SYNCHRONOUS_IO_NONALERT_LE);
+
+	if (!ksmbd_user_authenticated(work->sess->user) ||
+	    test_tree_conn_flag(work->tcon, KSMBD_TREE_CONN_FLAG_GUEST_ACCOUNT)) {
+		rc = -EACCES;
+		goto out;
+	}
+	if (le32_to_cpu(req->ImpersonationLevel) > le32_to_cpu(IL_DELEGATE) ||
+	    !req->DesiredAccess || (req->DesiredAccess & ~DESIRED_ACCESS_MASK) ||
+	    (req->ShareAccess & ~(FILE_SHARE_READ_LE | FILE_SHARE_WRITE_LE |
+				 FILE_SHARE_DELETE_LE))) {
+		rc = -EINVAL;
+		goto out;
+	}
+	if (req->CreateDisposition != FILE_OPEN_LE ||
+	    (req->CreateOptions & ~FILE_NON_DIRECTORY_FILE_LE) ||
+	    (req->FileAttributes & ~FILE_ATTRIBUTE_NORMAL_LE) ||
+	    (req->RequestedOplockLevel != SMB2_OPLOCK_LEVEL_NONE &&
+	     req->RequestedOplockLevel != SMB2_OPLOCK_LEVEL_II &&
+	     req->RequestedOplockLevel != SMB2_OPLOCK_LEVEL_EXCLUSIVE &&
+	     req->RequestedOplockLevel != SMB2_OPLOCK_LEVEL_BATCH) ||
+	    req->CreateContextsOffset || req->CreateContextsLength) {
+		rc = -EOPNOTSUPP;
+		goto out;
+	}
+
+	/* Use the directory only to identify the quota filesystem. */
+	rc = ksmbd_override_fsids(work);
+	if (rc)
+		goto out;
+	filp = dentry_open(&work->tcon->share_conf->vfs_path, O_PATH,
+			  current_cred());
+	ksmbd_revert_fsids(work);
+	if (IS_ERR(filp)) {
+		rc = PTR_ERR(filp);
+		goto out;
+	}
+	rc = ksmbd_ipc_quota_probe(work);
+	if (rc) {
+		fput(filp);
+		goto out;
+	}
+
+	fp = ksmbd_open_quota_fd(work, filp);
+	if (IS_ERR(fp)) {
+		rc = PTR_ERR(fp);
+		fp = NULL;
+		fput(filp);
+		goto out;
+	}
+	ksmbd_open_durable_fd(fp);
+	if (!has_file_id(fp->persistent_id)) {
+		rc = -ENOMEM;
+		goto out;
+	}
+	fp->daccess = smb_map_generic_desired_access(req->DesiredAccess);
+	if (fp->daccess & FILE_MAXIMAL_ACCESS_LE) {
+		fp->daccess &= ~FILE_MAXIMAL_ACCESS_LE;
+		fp->daccess |= cpu_to_le32(GENERIC_READ_FLAGS);
+		if (!user_uid(work->sess->user) &&
+		    uid_eq(filp->f_cred->fsuid, GLOBAL_ROOT_UID) &&
+		    test_tree_conn_flag(work->tcon, KSMBD_TREE_CONN_FLAG_WRITABLE))
+			fp->daccess |= cpu_to_le32(GENERIC_WRITE_FLAGS);
+	}
+	fp->saccess = req->ShareAccess;
+	fp->cdoption = FILE_OPEN_LE;
+	fp->coption = req->CreateOptions;
+	fp->f_ci->m_fattr = FILE_ATTRIBUTE_NORMAL_LE;
+
+	memset((char *)rsp + sizeof(rsp->hdr), 0,
+	       offsetof(struct smb2_create_rsp, Buffer) - sizeof(rsp->hdr));
+	rsp->StructureSize = cpu_to_le16(89);
+	/* Quota handles never grant an oplock. */
+	rsp->OplockLevel = SMB2_OPLOCK_LEVEL_NONE;
+	rsp->CreateAction = cpu_to_le32(FILE_OPENED);
+	rsp->FileAttributes = FILE_ATTRIBUTE_NORMAL_LE;
+	rsp->PersistentFileId = fp->persistent_id;
+	read_lock(&work->sess->file_table.lock);
+	rsp->VolatileFileId = fp->volatile_id;
+	read_unlock(&work->sess->file_table.lock);
+	smb2_complete_request_open(work);
+	rc = ksmbd_update_fstate(&work->sess->file_table, fp, FP_INITED);
+	if (rc == -ENOENT)
+		rsp->hdr.Status = STATUS_NETWORK_NAME_DELETED;
+	if (!rc) {
+		work->request_open = fp;
+		work->request_open_chseq = smb3_hdr_channel_sequence(&req->hdr);
+	}
+	if (!rc)
+		rc = ksmbd_iov_pin_rsp(work, rsp,
+				       offsetof(struct smb2_create_rsp, Buffer));
+out:
+	if (rc) {
+		if (fp && work->request_open == fp) {
+			ksmbd_close_fd_by_fp(work, fp);
+			smb2_complete_request_open(work);
+		} else {
+			ksmbd_fd_put(work, fp);
+		}
+		if (rc == -ENOTCONN)
+			rsp->hdr.Status = STATUS_NETWORK_NAME_DELETED;
+		else if (rc == -EACCES || rc == -EPERM)
+			rsp->hdr.Status = STATUS_ACCESS_DENIED;
+		else if (rc == -EINVAL)
+			rsp->hdr.Status = STATUS_INVALID_PARAMETER;
+		else if (rc == -ENOMEM || rc == -EMFILE)
+			rsp->hdr.Status = STATUS_INSUFFICIENT_RESOURCES;
+		else if (rc == -ECANCELED)
+			rsp->hdr.Status = STATUS_CANCELLED;
+		else if (rc == -ESHUTDOWN)
+			rsp->hdr.Status = STATUS_CONNECTION_DISCONNECTED;
+		else if (rc == -ETIMEDOUT)
+			rsp->hdr.Status = STATUS_IO_TIMEOUT;
+		else if (!rsp->hdr.Status)
+			rsp->hdr.Status = STATUS_NOT_SUPPORTED;
+		smb2_set_err_rsp(work);
+	}
+	return rc;
+}
+
 /**
  * smb2_open() - handler for smb file open request
  * @work:	smb work containing request buffer
@@ -4791,6 +4929,13 @@ int smb2_open(struct ksmbd_work *work)
 
 		ksmbd_debug(SMB, "converted name = %s\n", name);
 
+		if (!posix_ctxt &&
+		    !strcasecmp(name, SMB2_QUOTA_FILE_NAME)) {
+			rc = smb2_open_quota(work);
+			kfree(name);
+			return rc;
+		}
+
 		if (posix_ctxt == false) {
 			if (strchr(name, ':')) {
 				if (!test_share_config_flag(work->tcon->share_conf,
@@ -6077,6 +6222,8 @@ int smb2_open(struct ksmbd_work *work)
 			rsp->hdr.Status = STATUS_OBJECT_NAME_COLLISION;
 		else if (rc == -EMFILE)
 			rsp->hdr.Status = STATUS_INSUFFICIENT_RESOURCES;
+		else if (rc == -EDQUOT)
+			rsp->hdr.Status = STATUS_QUOTA_EXCEEDED;
 		else if (rc == -EINPROGRESS)
 			rsp->hdr.Status = STATUS_FILE_NOT_AVAILABLE;
 		else if (rc == -EAGAIN)
@@ -8423,16 +8570,22 @@ static int smb2_get_info_filesystem(struct ksmbd_work *work,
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
@@ -8445,7 +8598,7 @@ static int smb2_get_info_filesystem(struct ksmbd_work *work,
 		fp = ksmbd_lookup_fd_slow(work, id, pid);
 		if (!fp)
 			return -ENOENT;
-		if (!fp->is_posix_ctxt) {
+		if (posix && !fp->is_posix_ctxt) {
 			ksmbd_fd_put(work, fp);
 			rsp->hdr.Status = STATUS_INVALID_INFO_CLASS;
 			return -EOPNOTSUPP;
@@ -8472,8 +8625,6 @@ static int smb2_get_info_filesystem(struct ksmbd_work *work,
 		return -EIO;
 	}
 
-	fsinfoclass = req->FileInfoClass;
-
 	switch (fsinfoclass) {
 	case FS_DEVICE_INFORMATION:
 	{
@@ -8523,6 +8674,8 @@ static int smb2_get_info_filesystem(struct ksmbd_work *work,
 		if (!(fa.fsx_xflags & FS_XFLAG_CASENONPRESERVING))
 			attrs |= FILE_CASE_PRESERVED_NAMES;
 
+		if (!ksmbd_ipc_quota_probe(work))
+			attrs |= FILE_VOLUME_QUOTAS;
 		info->Attributes = cpu_to_le32(attrs);
 		info->Attributes |= cpu_to_le32(server_conf.share_fake_fscaps);
 
@@ -8651,13 +8804,25 @@ static int smb2_get_info_filesystem(struct ksmbd_work *work,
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
@@ -8665,7 +8830,7 @@ static int smb2_get_info_filesystem(struct ksmbd_work *work,
 		info->FreeSpaceStopFiltering = 0;
 		info->DefaultQuotaThreshold = cpu_to_le64(SMB2_NO_FID);
 		info->DefaultQuotaLimit = cpu_to_le64(SMB2_NO_FID);
-		info->FileSystemControlFlags = 0;
+		info->FileSystemControlFlags = cpu_to_le32(quota_resp.flags);
 		info->Padding = 0;
 		rsp->OutputBufferLength = cpu_to_le32(48);
 		fixed_len = 48;
@@ -8838,6 +9003,336 @@ static int smb2_get_info_sec(struct ksmbd_work *work,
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
+static int smb2_quota_check_list(const u8 *buf, u32 len, bool set)
+{
+	u32 pos = 0, base = set ? sizeof(struct smb2_file_quota_info) :
+				  sizeof(struct smb2_get_quota_info);
+	u32 align = set ? 8 : 4;
+	unsigned int count = 0;
+
+	if (!len || (!set && !IS_ALIGNED(len, 4)))
+		return -EINVAL;
+	while (pos < len) {
+		u32 next;
+		u32 sid_len;
+
+		if (++count > SMB2_QUOTA_MAX_ENTRIES || len - pos < base)
+			return -EINVAL;
+		next = get_unaligned_le32(buf + pos);
+		sid_len = get_unaligned_le32(buf + pos + sizeof(__le32));
+		if (sid_len > len - pos - base ||
+		    smb2_quota_sid_len(buf + pos + base, sid_len) != sid_len)
+			return -EINVAL;
+		if (!next)
+			return len - pos - base - sid_len < align ? 0 : -EINVAL;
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
+			     const u8 *sid, u32 sid_len,
+			     const struct ksmbd_quota_response *dq)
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
+	if (dq) {
+		entry->QuotaUsed = cpu_to_le64(dq->used);
+		entry->QuotaThreshold = cpu_to_le64(dq->threshold);
+		entry->QuotaLimit = cpu_to_le64(dq->limit);
+	}
+	memcpy(entry->Sid, sid, sid_len);
+	*used = pos + sizeof(*entry) + sid_len;
+	*last = entry;
+	return 0;
+}
+
+static int smb2_check_quota_access(struct ksmbd_work *work,
+				   struct ksmbd_file *fp, bool write)
+{
+	if (!fp->is_quota)
+		return -EBADF;
+	if (!ksmbd_user_authenticated(work->sess->user) ||
+	    test_tree_conn_flag(work->tcon, KSMBD_TREE_CONN_FLAG_GUEST_ACCOUNT) ||
+	    !(fp->daccess & (write ? FILE_WRITE_DATA_LE : FILE_READ_DATA_LE)))
+		return -EACCES;
+	if (write && (user_uid(work->sess->user) ||
+		      !uid_eq(fp->filp->f_cred->fsuid, GLOBAL_ROOT_UID)))
+		return -EACCES;
+	return 0;
+}
+
+static int smb2_get_info_quota(struct ksmbd_work *work,
+			       struct smb2_query_info_req *req,
+			       struct smb2_query_info_rsp *rsp)
+{
+	struct ksmbd_file *fp;
+	struct smb2_query_quota_info *query;
+	struct smb2_file_quota_info *last = NULL;
+	struct ksmbd_quota_request *ipc_req = NULL;
+	struct ksmbd_quota_response dq;
+	struct smb_sid sid;
+	const u8 *list;
+	unsigned long deadline = jiffies + KSMBD_QUOTA_TIMEOUT;
+	u32 in_len = le32_to_cpu(req->InputBufferLength);
+	u32 list_len, start_len, start_off, used = 0, pos = 0, next_id = 0;
+	u32 uid, sid_len, entry_len;
+	u32 sid_type, count;
+	int max_len, rc = 0;
+	bool explicit_list, scan;
+
+	if (req->hdr.Flags & SMB2_FLAGS_RELATED_OPERATIONS &&
+	    !has_file_id(req->VolatileFileId))
+		fp = ksmbd_lookup_fd_slow(work, work->compound_fid,
+					  work->compound_pfid);
+	else
+		fp = ksmbd_lookup_fd_slow(work, req->VolatileFileId,
+					  req->PersistentFileId);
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
+		if (list_len != in_len - sizeof(*query) ||
+		    smb2_quota_check_list(query->SidBuffer, list_len, false)) {
+			rc = -EINVAL;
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
+	explicit_list = list_len != 0;
+	scan = !explicit_list;
+	list = query->SidBuffer;
+	if (scan) {
+		sid_type = server_conf.domain_sid.num_subauth <
+			SID_MAX_SUB_AUTHORITIES ? SIDOWNER : SIDUNIX_USER;
+		id_to_sid(0, sid_type, &sid);
+		sid_len = CIFS_SID_BASE_SIZE + sid.num_subauth * sizeof(__le32);
+		if (max_len < sizeof(struct smb2_file_quota_info) + sid_len) {
+			rc = -ENOSPC;
+			goto out_fd;
+		}
+		mutex_lock(&fp->quota_lock);
+		if (start_len) {
+			rc = smb2_quota_sid_to_uid(query->SidBuffer + start_off,
+						 start_len, &uid);
+			if (rc || uid == U32_MAX) {
+				rc = -EINVAL;
+				goto out_scan;
+			}
+			/* StartSid must identify an existing quota entry. */
+			ipc_req->command = KSMBD_QUOTA_GET;
+			ipc_req->uid = uid;
+			rc = ksmbd_ipc_quota_request(work, ipc_req, &dq, deadline);
+			if (rc == -ENOENT)
+				rc = -EINVAL;
+			if (rc)
+				goto out_scan;
+			next_id = uid + 1;
+		} else {
+			next_id = query->RestartScan ? 0 :
+				  fp->current_quota_id;
+		}
+	}
+
+	for (count = 0; count < SMB2_QUOTA_MAX_ENTRIES; count++) {
+		if (explicit_list) {
+			const struct smb2_get_quota_info *item =
+				(const void *)(list + pos);
+			bool found = false;
+
+			sid_len = le32_to_cpu(item->SidLength);
+			rc = smb2_quota_sid_to_uid(item->Sid, sid_len, &uid);
+			if (rc == -EINVAL)
+				goto out_scan;
+			entry_len = sizeof(struct smb2_file_quota_info) + sid_len;
+			if (ALIGN(used, 8) + entry_len > max_len) {
+				rc = used ? 0 : -ENOSPC;
+				break;
+			}
+			if (!rc) {
+				ipc_req->command = KSMBD_QUOTA_GET;
+				ipc_req->uid = uid;
+				rc = ksmbd_ipc_quota_request(work, ipc_req, &dq, deadline);
+				if (rc == -ENOENT)
+					rc = 0;
+				else if (rc)
+					goto out_scan;
+				else
+					found = dq.uid == uid;
+			} else if (rc == -ENOENT) {
+				rc = 0;
+			}
+			rc = smb2_quota_append(rsp, max_len, &used, &last,
+						item->Sid, sid_len,
+						found ? &dq : NULL);
+			if (rc)
+				goto out_scan;
+			if (!item->NextEntryOffset || query->ReturnSingle)
+				break;
+			pos += le32_to_cpu(item->NextEntryOffset);
+		} else {
+			if (next_id == U32_MAX)
+				break;
+			if (ALIGN(used, 8) + sizeof(struct smb2_file_quota_info) +
+			    sid_len > max_len)
+				break;
+			ipc_req->command = KSMBD_QUOTA_GET_NEXT;
+			ipc_req->uid = next_id;
+			rc = ksmbd_ipc_quota_request(work, ipc_req, &dq, deadline);
+			if (rc == -ENOENT) {
+				rc = 0;
+				break;
+			}
+			if (rc)
+				goto out_scan;
+			uid = dq.uid;
+			if (uid < next_id) {
+				rc = -EIO;
+				goto out_scan;
+			}
+			id_to_sid(uid, sid_type, &sid);
+			rc = smb2_quota_append(rsp, max_len, &used, &last,
+						(const u8 *)&sid, sid_len, &dq);
+			if (rc)
+				goto out_scan;
+			next_id = uid == U32_MAX ? U32_MAX : uid + 1;
+			if (uid == U32_MAX || query->ReturnSingle)
+				break;
+		}
+	}
+out_scan:
+	if (rc)
+		goto out_scan_done;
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
+	if (scan) {
+		if (!rc)
+			fp->current_quota_id = next_id;
+		mutex_unlock(&fp->quota_lock);
+	}
+out_fd:
+	kfree(ipc_req);
+	ksmbd_fd_put(work, fp);
+	return rc;
+}
+
 /**
  * smb2_query_info() - handler for smb2 query info command
  * @work:	smb work containing query info request buffer
@@ -8878,6 +9373,9 @@ int smb2_query_info(struct ksmbd_work *work)
 		ksmbd_debug(SMB, "GOT SMB2_O_INFO_SECURITY\n");
 		rc = smb2_get_info_sec(work, req, rsp);
 		break;
+	case SMB2_O_INFO_QUOTA:
+		rc = smb2_get_info_quota(work, req, rsp);
+		break;
 	default:
 		ksmbd_debug(SMB, "InfoType %d not supported yet\n",
 			    req->InfoType);
@@ -8891,13 +9389,35 @@ int smb2_query_info(struct ksmbd_work *work)
 			rsp->hdr.Status = STATUS_ACCESS_DENIED;
 		else if (rc == -ENOENT)
 			rsp->hdr.Status = STATUS_FILE_CLOSED;
+		else if (rc == -EBADF)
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
+			    rc == -ESRCH)
+				rsp->hdr.Status = STATUS_NOT_SUPPORTED;
+			else if (req->InfoType == SMB2_O_INFO_QUOTA &&
+				 rc == -ENOSPC)
+				rsp->hdr.Status = STATUS_BUFFER_TOO_SMALL;
+			else if (rc == -ETIMEDOUT)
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
 
@@ -9010,6 +9530,14 @@ int smb2_close(struct ksmbd_work *work)
 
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
@@ -9020,6 +9548,12 @@ int smb2_close(struct ksmbd_work *work)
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
@@ -9042,17 +9576,9 @@ int smb2_close(struct ksmbd_work *work)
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
@@ -9470,7 +9996,7 @@ static int set_end_of_file_info(struct ksmbd_work *work, struct ksmbd_file *fp,
 		rc = ksmbd_vfs_truncate(work, fp, newsize);
 		if (rc) {
 			ksmbd_debug(SMB, "truncate failed!, err %d\n", rc);
-			if (rc != -EAGAIN)
+			if (rc != -EAGAIN && rc != -EDQUOT)
 				rc = -EBADF;
 			return rc;
 		}
@@ -9715,6 +10241,85 @@ static int smb2_set_info_sec(struct ksmbd_file *fp, int addition_info,
 			addition_info & DACL_SECINFO);
 }
 
+static int smb2_set_info_quota(struct ksmbd_work *work, struct ksmbd_file *fp,
+			       struct smb2_set_info_req *req)
+{
+	struct ksmbd_quota_request *ipc_req;
+	struct ksmbd_quota_response resp;
+	const u8 *buf;
+	unsigned long deadline = jiffies + KSMBD_QUOTA_TIMEOUT;
+	u32 len = le32_to_cpu(req->BufferLength);
+	u32 pos = 0, uid, next;
+	int rc;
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
+	rc = smb2_quota_check_list(buf, len, true);
+	if (rc)
+		return rc;
+
+	/* Validate the whole list before applying any of its entries. */
+	while (true) {
+		const struct smb2_file_quota_info *item =
+			(const void *)(buf + pos);
+		s64 soft = (s64)le64_to_cpu(item->QuotaThreshold);
+		s64 hard = (s64)le64_to_cpu(item->QuotaLimit);
+
+		rc = smb2_quota_sid_to_uid(item->Sid,
+					le32_to_cpu(item->SidLength), &uid);
+		if (rc)
+			return rc == -ENOENT ? -EOPNOTSUPP : rc;
+		if (soft < -1 || hard < -2)
+			return -EINVAL;
+		/* Deleting a quota entry is not supported by these backends. */
+		if (hard == -2)
+			return -EOPNOTSUPP;
+		next = le32_to_cpu(item->NextEntryOffset);
+		if (!next)
+			break;
+		pos += next;
+	}
+
+	ipc_req = ksmbd_ipc_quota_alloc(work, &fp->filp->f_path);
+	if (IS_ERR(ipc_req))
+		return PTR_ERR(ipc_req);
+	ipc_req->command = KSMBD_QUOTA_SET;
+	pos = 0;
+	while (true) {
+		const struct smb2_file_quota_info *item =
+			(const void *)(buf + pos);
+		s64 soft = (s64)le64_to_cpu(item->QuotaThreshold);
+		s64 hard = (s64)le64_to_cpu(item->QuotaLimit);
+
+		rc = smb2_quota_sid_to_uid(item->Sid,
+					le32_to_cpu(item->SidLength), &uid);
+		if (rc) {
+			rc = rc == -ENOENT ? -EOPNOTSUPP : rc;
+			break;
+		}
+		ipc_req->uid = uid;
+		ipc_req->threshold = soft;
+		ipc_req->limit = hard;
+		rc = ksmbd_ipc_quota_request(work, ipc_req, &resp, deadline);
+		if (rc)
+			break;
+		next = le32_to_cpu(item->NextEntryOffset);
+		if (!next)
+			break;
+		pos += next;
+	}
+	kfree(ipc_req);
+	return rc;
+}
+
 /**
  * smb2_set_info() - handler for smb2 set info command handler
  * @work:	smb work containing set info request buffer
@@ -9788,6 +10393,9 @@ int smb2_set_info(struct ksmbd_work *work)
 				       (char *)req + le16_to_cpu(req->BufferOffset),
 				       le32_to_cpu(req->BufferLength));
 		break;
+	case SMB2_O_INFO_QUOTA:
+		rc = smb2_set_info_quota(work, fp, req);
+		break;
 	default:
 		rc = -EOPNOTSUPP;
 	}
@@ -9817,10 +10425,14 @@ int smb2_set_info(struct ksmbd_work *work)
 		rsp->hdr.Status = STATUS_INFO_LENGTH_MISMATCH;
 	else if (rc == -ENOSPC || rc == -EFBIG || rc == -E2BIG)
 		rsp->hdr.Status = STATUS_DISK_FULL;
+	else if (rc == -EDQUOT)
+		rsp->hdr.Status = STATUS_QUOTA_EXCEEDED;
 	else if (rc == -ENOMEM)
 		rsp->hdr.Status = STATUS_INSUFFICIENT_RESOURCES;
 	else if (rc == -ESHARE)
 		rsp->hdr.Status = STATUS_SHARING_VIOLATION;
+	else if (rc == -ENOENT && req->InfoType == SMB2_O_INFO_QUOTA)
+		rsp->hdr.Status = fp ? STATUS_NOT_FOUND : STATUS_FILE_CLOSED;
 	else if (rc == -ENOENT)
 		rsp->hdr.Status = STATUS_OBJECT_NAME_INVALID;
 	else if (rc == -EBUSY || rc == -ENOTEMPTY)
@@ -9831,6 +10443,21 @@ int smb2_set_info(struct ksmbd_work *work)
 		rsp->hdr.Status = STATUS_INVALID_HANDLE;
 	else if (rc == -EEXIST)
 		rsp->hdr.Status = STATUS_OBJECT_NAME_COLLISION;
+	else if (req->InfoType == SMB2_O_INFO_QUOTA && !rsp->hdr.Status) {
+		if (rc == -EOPNOTSUPP || rc == -ENOSYS ||
+		    rc == -ESRCH)
+			rsp->hdr.Status = STATUS_NOT_SUPPORTED;
+		else if (rc == -EROFS)
+			rsp->hdr.Status = STATUS_MEDIA_WRITE_PROTECTED;
+		else if (rc == -ETIMEDOUT)
+			rsp->hdr.Status = STATUS_IO_TIMEOUT;
+		else if (rc == -ECANCELED)
+			rsp->hdr.Status = STATUS_CANCELLED;
+		else if (rc == -ESHUTDOWN)
+			rsp->hdr.Status = STATUS_CONNECTION_DISCONNECTED;
+		else
+			rsp->hdr.Status = STATUS_UNEXPECTED_IO_ERROR;
+	}
 	else if (rsp->hdr.Status == 0 || rc == -EOPNOTSUPP)
 		rsp->hdr.Status = STATUS_INVALID_INFO_CLASS;
 	smb2_set_err_rsp(work);
@@ -10956,6 +11583,8 @@ int smb2_write(struct ksmbd_work *work)
 
 	if (err == -EAGAIN && !chseq_err)
 		rsp->hdr.Status = STATUS_FILE_LOCK_CONFLICT;
+	else if (err == -EDQUOT)
+		rsp->hdr.Status = STATUS_QUOTA_EXCEEDED;
 	else if (err == -ENOSPC || err == -EFBIG)
 		rsp->hdr.Status = STATUS_DISK_FULL;
 	else if (err == -ENOENT)
@@ -11732,6 +12361,7 @@ static int fsctl_copychunk(struct ksmbd_work *work,
 			   unsigned long long persistent_id,
 			   struct smb2_ioctl_rsp *rsp)
 {
+	const struct cred *saved_cred;
 	struct copychunk_ioctl_rsp *ci_rsp;
 	struct ksmbd_file *src_fp = NULL, *dst_fp = NULL;
 	struct srv_copychunk *chunks;
@@ -11823,11 +12453,13 @@ static int fsctl_copychunk(struct ksmbd_work *work,
 		goto out;
 	}
 
+	saved_cred = override_creds(dst_fp->filp->f_cred);
 	ret = ksmbd_vfs_copy_file_ranges(work, src_fp, dst_fp,
 					 chunks, chunk_count,
 					 &chunk_count_written,
 					 &chunk_size_written,
 					 &total_size_written);
+	revert_creds(saved_cred);
 	if (ret < 0) {
 		if (ret == -EACCES)
 			rsp->hdr.Status = STATUS_ACCESS_DENIED;
@@ -11837,6 +12469,8 @@ static int fsctl_copychunk(struct ksmbd_work *work,
 			rsp->hdr.Status = STATUS_INVALID_HANDLE;
 		else if (ret == -EFBIG || ret == -ENOSPC)
 			rsp->hdr.Status = STATUS_DISK_FULL;
+		else if (ret == -EDQUOT)
+			rsp->hdr.Status = STATUS_QUOTA_EXCEEDED;
 		else if (ret == -EINVAL)
 			rsp->hdr.Status = STATUS_INVALID_PARAMETER;
 		else if (ret == -EISDIR)
@@ -12794,6 +13428,7 @@ int smb2_ioctl(struct ksmbd_work *work)
 	}
 	case FSCTL_DUPLICATE_EXTENTS_TO_FILE:
 	{
+		const struct cred *saved_cred;
 		struct ksmbd_file *fp_in, *fp_out = NULL;
 		struct duplicate_extents_to_file *dup_ext;
 		loff_t src_off, dst_off, length, cloned;
@@ -12864,6 +13499,7 @@ int smb2_ioctl(struct ksmbd_work *work)
 			goto dup_ext_out;
 		}
 
+		saved_cred = override_creds(fp_out->filp->f_cred);
 		cloned = vfs_clone_file_range(fp_in->filp, src_off,
 					      fp_out->filp, dst_off, length, 0);
 		if (cloned != length) {
@@ -12877,6 +13513,7 @@ int smb2_ioctl(struct ksmbd_work *work)
 					ret = -EINVAL;
 			}
 		}
+		revert_creds(saved_cred);
 
 dup_ext_out:
 		ksmbd_fd_put(work, fp_in);
@@ -12905,6 +13542,8 @@ int smb2_ioctl(struct ksmbd_work *work)
 		rsp->hdr.Status = STATUS_NOT_SUPPORTED;
 	else if (ret == -ENOSPC)
 		rsp->hdr.Status = STATUS_BUFFER_TOO_SMALL;
+	else if (ret == -EDQUOT)
+		rsp->hdr.Status = STATUS_QUOTA_EXCEEDED;
 	else if (!chseq_err && (ret < 0 || rsp->hdr.Status == 0))
 		rsp->hdr.Status = STATUS_INVALID_PARAMETER;
 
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
index 6595d40b06bc..59a8102e9113 100644
--- a/fs/smb/server/smb_common.c
+++ b/fs/smb/server/smb_common.c
@@ -862,8 +862,10 @@ int __ksmbd_override_fsids(struct ksmbd_work *work,
 	set_groups(cred, gi);
 	put_group_info(gi);
 
-	if (!uid_eq(cred->fsuid, GLOBAL_ROOT_UID))
+	if (!uid_eq(cred->fsuid, GLOBAL_ROOT_UID)) {
 		cred->cap_effective = cap_drop_fs_set(cred->cap_effective);
+		cap_lower(cred->cap_effective, CAP_SYS_RESOURCE);
+	}
 
 	WARN_ON(work->saved_cred);
 	work->saved_cred = override_creds(cred);
diff --git a/fs/smb/server/transport_ipc.c b/fs/smb/server/transport_ipc.c
index f2335145edaf..d8a114b578a1 100644
--- a/fs/smb/server/transport_ipc.c
+++ b/fs/smb/server/transport_ipc.c
@@ -14,11 +14,17 @@
 #include <linux/socket.h>
 #include <linux/workqueue.h>
 #include <linux/overflow.h>
+#include <linux/statfs.h>
+#include <linux/kdev_t.h>
+#include <linux/fs_struct.h>
+#include <linux/mnt_idmapping.h>
+#include <linux/mount.h>
 
 #include "vfs_cache.h"
 #include "transport_ipc.h"
 #include "server.h"
 #include "smb_common.h"
+#include "ksmbd_work.h"
 
 #include "mgmt/user_config.h"
 #include "mgmt/share_config.h"
@@ -30,15 +36,44 @@
 #include "transport_rdma.h"
 
 #define IPC_WAIT_TIMEOUT	(2 * HZ)
+#define QUOTA_PROBE_CACHE_TIMEOUT	(5 * HZ)
+#define QUOTA_PROBE_RETRY_TIMEOUT	HZ
 
 #define IPC_MSG_HASH_BITS	3
 static DEFINE_HASHTABLE(ipc_msg_table, IPC_MSG_HASH_BITS);
 static DECLARE_RWSEM(ipc_msg_table_lock);
 static DEFINE_MUTEX(startup_lock);
+/* Serialize daemon replacement with feature checks and message delivery. */
+static DECLARE_RWSEM(ipc_daemon_lock);
 
 static DEFINE_IDA(ipc_ida);
 
 static unsigned int ksmbd_tools_pid;
+static unsigned int ksmbd_tools_features;
+static u64 ksmbd_tools_generation;
+static atomic64_t quota_cookie = ATOMIC64_INIT(0);
+
+static bool ipc_has_features(unsigned int features)
+{
+	bool supported;
+
+	down_read(&ipc_daemon_lock);
+	supported = ksmbd_tools_pid &&
+		    (ksmbd_tools_features & features) == features;
+	up_read(&ipc_daemon_lock);
+	return supported;
+}
+
+static u64 ipc_quota_generation(void)
+{
+	u64 generation = 0;
+
+	down_read(&ipc_daemon_lock);
+	if (ksmbd_tools_pid && (ksmbd_tools_features & KSMBD_IPC_FEATURE_QUOTA))
+		generation = ksmbd_tools_generation;
+	up_read(&ipc_daemon_lock);
+	return generation;
+}
 
 static bool ksmbd_ipc_validate_version(struct genl_info *m)
 {
@@ -62,6 +97,7 @@ struct ksmbd_ipc_msg {
 struct ipc_msg_table_entry {
 	unsigned int		handle;
 	unsigned int		type;
+	u64			quota_cookie;
 	wait_queue_head_t	wait;
 	struct hlist_node	ipc_table_hlist;
 
@@ -127,6 +163,10 @@ static const struct nla_policy ksmbd_nl_policy[KSMBD_EVENT_MAX + 1] = {
 	[KSMBD_EVENT_LOGIN_RESPONSE_EXT] = {
 		.len = sizeof(struct ksmbd_login_response_ext),
 	},
+	[KSMBD_EVENT_QUOTA_REQUEST] =
+		NLA_POLICY_MIN_LEN(sizeof(struct ksmbd_quota_request)),
+	[KSMBD_EVENT_QUOTA_RESPONSE] =
+		NLA_POLICY_EXACT_LEN(sizeof(struct ksmbd_quota_response)),
 };
 
 static struct genl_ops ksmbd_genl_ops[] = {
@@ -202,6 +242,14 @@ static struct genl_ops ksmbd_genl_ops[] = {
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
@@ -220,9 +268,13 @@ static void ksmbd_nl_init_fixup(void)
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
@@ -274,12 +326,11 @@ static int handle_response(int type, void *payload, size_t sz)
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
@@ -290,6 +341,24 @@ static int handle_response(int type, void *payload, size_t sz)
 			continue;
 		}
 
+		if (entry->type == KSMBD_EVENT_QUOTA_REQUEST) {
+			struct ksmbd_quota_response resp;
+
+			if (sz != sizeof(resp)) {
+				ret = -EINVAL;
+				break;
+			}
+			memcpy(&resp, payload, sizeof(resp));
+			if (resp.cookie != entry->quota_cookie) {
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
@@ -302,7 +371,7 @@ static int handle_response(int type, void *payload, size_t sz)
 		ret = 0;
 		break;
 	}
-	up_read(&ipc_msg_table_lock);
+	up_write(&ipc_msg_table_lock);
 
 	return ret;
 }
@@ -404,6 +473,8 @@ static int ipc_server_config_on_startup(struct ksmbd_startup_request *req)
 
 static int handle_startup_event(struct sk_buff *skb, struct genl_info *info)
 {
+	struct ksmbd_startup_request *req;
+	bool init_server = false;
 	int ret = 0;
 
 #ifdef CONFIG_SMB_SERVER_CHECK_CAP_NET_ADMIN
@@ -416,6 +487,7 @@ static int handle_startup_event(struct sk_buff *skb, struct genl_info *info)
 
 	if (!info->attrs[KSMBD_EVENT_STARTING_UP])
 		return -EINVAL;
+	req = nla_data(info->attrs[KSMBD_EVENT_STARTING_UP]);
 
 	mutex_lock(&startup_lock);
 	if (!ksmbd_server_configurable()) {
@@ -424,7 +496,7 @@ static int handle_startup_event(struct sk_buff *skb, struct genl_info *info)
 		return -EINVAL;
 	}
 
-	if (ksmbd_tools_pid) {
+	if (READ_ONCE(ksmbd_tools_pid)) {
 		if (ksmbd_ipc_heartbeat_request() == 0) {
 			ret = -EINVAL;
 			goto out;
@@ -432,17 +504,20 @@ static int handle_startup_event(struct sk_buff *skb, struct genl_info *info)
 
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
+	down_write(&ipc_daemon_lock);
+	ksmbd_tools_features = (u8)req->reserved[0];
+	WRITE_ONCE(ksmbd_tools_pid, info->snd_portid);
+	ksmbd_tools_generation++;
+	up_write(&ipc_daemon_lock);
 	ipc_update_last_active();
+	if (init_server)
+		server_queue_ctrl_init_work();
 
 out:
 	mutex_unlock(&startup_lock);
@@ -460,6 +535,7 @@ static int handle_generic_event(struct sk_buff *skb, struct genl_info *info)
 	void *payload;
 	int sz;
 	int type = info->genlhdr->cmd;
+	int ret;
 
 #ifdef CONFIG_SMB_SERVER_CHECK_CAP_NET_ADMIN
 	if (!netlink_capable(skb, CAP_NET_ADMIN))
@@ -479,6 +555,17 @@ static int handle_generic_event(struct sk_buff *skb, struct genl_info *info)
 
 	payload = nla_data(info->attrs[info->genlhdr->cmd]);
 	sz = nla_len(info->attrs[info->genlhdr->cmd]);
+	if (type == KSMBD_EVENT_QUOTA_RESPONSE) {
+		if (!net_eq(genl_info_net(info), &init_net))
+			return -EPERM;
+		down_read(&ipc_daemon_lock);
+		if (info->snd_portid != ksmbd_tools_pid)
+			ret = -EPERM;
+		else
+			ret = handle_response(type, payload, sz);
+		up_read(&ipc_daemon_lock);
+		return ret;
+	}
 	return handle_response(type, payload, sz);
 }
 
@@ -488,9 +575,6 @@ static int ipc_msg_send(struct ksmbd_ipc_msg *msg)
 	struct sk_buff *skb;
 	int ret = -EINVAL;
 
-	if (!ksmbd_tools_pid)
-		return ret;
-
 	skb = genlmsg_new(msg->sz, KSMBD_DEFAULT_GFP);
 	if (!skb)
 		return -ENOMEM;
@@ -506,11 +590,30 @@ static int ipc_msg_send(struct ksmbd_ipc_msg *msg)
 	}
 
 	genlmsg_end(skb, nlh);
+	down_read(&ipc_daemon_lock);
+	if (!ksmbd_tools_pid) {
+		ret = -EINVAL;
+		goto out_unlock;
+	}
+	if (msg->type == KSMBD_EVENT_QUOTA_REQUEST) {
+		struct ksmbd_quota_request *req = (void *)msg->payload;
+		unsigned int features = KSMBD_IPC_FEATURE_QUOTA;
+
+		if (req->command == KSMBD_QUOTA_GET_STATE)
+			features |= KSMBD_IPC_FEATURE_QUOTA_STATE;
+		if ((ksmbd_tools_features & features) != features) {
+			ret = -EOPNOTSUPP;
+			goto out_unlock;
+		}
+	}
 	ret = genlmsg_unicast(&init_net, skb, ksmbd_tools_pid);
+	up_read(&ipc_daemon_lock);
 	if (!ret)
 		ipc_update_last_active();
 	return ret;
 
+out_unlock:
+	up_read(&ipc_daemon_lock);
 out:
 	nlmsg_free(skb);
 	return ret;
@@ -605,16 +708,71 @@ static int ipc_validate_msg(struct ipc_msg_table_entry *entry)
 	return entry->msg_sz != msg_sz ? -EINVAL : 0;
 }
 
-static void *ipc_msg_send_request(struct ksmbd_ipc_msg *msg, unsigned int handle)
+static int ipc_request_status(const struct ksmbd_work *work)
+{
+	if (!work)
+		return 0;
+	if (READ_ONCE(work->state) != KSMBD_WORK_ACTIVE)
+		return -ECANCELED;
+	if (ksmbd_conn_exiting(work->conn) ||
+	    ksmbd_conn_releasing(work->conn) ||
+	    ksmbd_conn_need_reconnect(work->conn))
+		return -ESHUTDOWN;
+	return 0;
+}
+
+static long ipc_wait_response(struct ipc_msg_table_entry *entry,
+			      const struct ksmbd_work *work,
+			      unsigned long deadline)
+{
+	long ret, timeout;
+
+	for (;;) {
+		unsigned long now = jiffies;
+
+		ret = ipc_request_status(work);
+		if (ret)
+			return ret;
+		if (READ_ONCE(entry->response))
+			return 1;
+		if (time_after_eq(now, deadline))
+			return 0;
+		timeout = deadline - now;
+		/* Connection teardown and CANCEL do not wake the IPC waitqueue. */
+		if (work)
+			timeout = min_t(long, timeout, max_t(long, HZ / 10, 1));
+		ret = wait_event_interruptible_timeout(entry->wait,
+				READ_ONCE(entry->response) ||
+				ipc_request_status(work), timeout);
+		if (ret < 0)
+			return ret;
+	}
+}
+
+static void *ipc_msg_send_request_timeout(struct ksmbd_ipc_msg *msg,
+					  unsigned int handle,
+					  const struct ksmbd_work *work,
+					  unsigned long deadline, int *error)
 {
-	struct ipc_msg_table_entry entry;
+	struct ipc_msg_table_entry entry = {};
 	int ret;
 
-	if ((int)handle < 0)
+	if ((int)handle < 0) {
+		*error = -EINVAL;
+		return NULL;
+	}
+	ret = ipc_request_status(work);
+	if (!ret && time_after_eq(jiffies, deadline))
+		ret = -ETIMEDOUT;
+	if (ret) {
+		*error = ret;
 		return NULL;
+	}
 
 	entry.type = msg->type;
-	entry.response = NULL;
+	if (entry.type == KSMBD_EVENT_QUOTA_REQUEST)
+		entry.quota_cookie =
+			((struct ksmbd_quota_request *)msg->payload)->cookie;
 	init_waitqueue_head(&entry.wait);
 
 	down_write(&ipc_msg_table_lock);
@@ -622,30 +780,246 @@ static void *ipc_msg_send_request(struct ksmbd_ipc_msg *msg, unsigned int handle
 	hash_add(ipc_msg_table, &entry.ipc_table_hlist, entry.handle);
 	up_write(&ipc_msg_table_lock);
 
-	ret = ipc_msg_send(msg);
+	ret = ipc_request_status(work);
+	if (!ret)
+		ret = time_after_eq(jiffies, deadline) ? -ETIMEDOUT :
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
+	if (ret < 0)
+		goto out_free;
 	if (entry.response) {
 		ret = ipc_validate_msg(&entry);
-		if (ret) {
-			kvfree(entry.response);
-			entry.response = NULL;
-		}
+	} else if (!ret) {
+		ret = -ETIMEDOUT;
+	}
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
+	return resp->uid == req->uid;
+}
+
+int ksmbd_ipc_quota_request(struct ksmbd_work *work,
+			    struct ksmbd_quota_request *req,
+			    struct ksmbd_quota_response *resp,
+			    unsigned long deadline)
+{
+	struct ksmbd_quota_response *reply;
+	struct ksmbd_ipc_msg *msg;
+	int handle, ret;
+
+	ret = ipc_request_status(work);
+	if (ret)
+		return ret;
+	if (time_after_eq(jiffies, deadline))
+		return -ETIMEDOUT;
+	if (!ipc_has_features(KSMBD_IPC_FEATURE_QUOTA))
+		return -EOPNOTSUPP;
+	if (req->command == KSMBD_QUOTA_GET_STATE &&
+	    !ipc_has_features(KSMBD_IPC_FEATURE_QUOTA_STATE))
+		return -EOPNOTSUPP;
+	handle = ksmbd_ipc_id_alloc();
+	if (handle < 0)
+		return handle;
+	msg = ipc_msg_alloc(sizeof(*req) + req->path_len);
+	if (!msg) {
+		ret = -ENOMEM;
+		goto out_handle;
+	}
+	req->handle = handle;
+	req->cookie = atomic64_inc_return(&quota_cookie);
+	msg->type = KSMBD_EVENT_QUOTA_REQUEST;
+	memcpy(msg->payload, req, msg->sz);
+	reply = ipc_msg_send_request_timeout(msg, handle, work, deadline, &ret);
+	if (reply) {
+		if (!quota_response_valid(req, reply)) {
+			ret = -EIO;
+		} else {
+			*resp = *reply;
+			ret = reply->status;
+		}
+		kvfree(reply);
+	}
+	ipc_msg_free(msg);
+out_handle:
+	ipc_msg_handle_free(handle);
+	return ret;
+}
+
+static long ipc_wait_quota_probe(struct ksmbd_share_config *share,
+				 const struct ksmbd_work *work,
+				 unsigned long seq, long timeout)
+{
+	return wait_event_interruptible_timeout(share->quota_probe_wait,
+						READ_ONCE(share->quota_probe_seq) != seq ||
+						ipc_request_status(work), timeout);
+}
+
+int ksmbd_ipc_quota_probe(struct ksmbd_work *work)
+{
+	struct ksmbd_share_config *share = work->tcon->share_conf;
+	struct ksmbd_quota_request *req;
+	struct ksmbd_quota_response resp;
+	unsigned long deadline = jiffies + KSMBD_QUOTA_PROBE_TIMEOUT;
+	unsigned long seq;
+	u64 generation;
+	long timeout, waited;
+	int ret;
+
+	for (;;) {
+		ret = ipc_request_status(work);
+		if (ret)
+			return ret;
+		/* The daemon's quota IDs do not account for mount idmapping. */
+		if (is_valid_mnt_idmap(mnt_idmap(share->vfs_path.mnt)))
+			return -EOPNOTSUPP;
+		generation = ipc_quota_generation();
+		if (!generation)
+			return -EOPNOTSUPP;
+
+		mutex_lock(&share->quota_probe_lock);
+		if (share->quota_probe_cached &&
+		    share->quota_probe_generation == generation &&
+		    time_before(jiffies, share->quota_probe_expires)) {
+			ret = share->quota_probe_status;
+			mutex_unlock(&share->quota_probe_lock);
+			return ret;
+		}
+		if (!share->quota_probe_inflight) {
+			share->quota_probe_inflight = true;
+			mutex_unlock(&share->quota_probe_lock);
+			break;
+		}
+		seq = share->quota_probe_seq;
+		mutex_unlock(&share->quota_probe_lock);
+		for (;;) {
+			ret = ipc_request_status(work);
+			if (ret)
+				return ret;
+			if (READ_ONCE(share->quota_probe_seq) != seq)
+				break;
+			if (time_after_eq(jiffies, deadline))
+				return -ETIMEDOUT;
+			timeout = min_t(long, deadline - jiffies,
+					max_t(long, HZ / 10, 1));
+			waited = ipc_wait_quota_probe(share, work, seq, timeout);
+			if (waited < 0)
+				return waited;
+		}
+	}
+
+	req = ksmbd_ipc_quota_alloc(work, &share->vfs_path);
+	if (IS_ERR(req)) {
+		ret = PTR_ERR(req);
+	} else {
+		req->command = KSMBD_QUOTA_PROBE;
+		ret = ksmbd_ipc_quota_request(work, req, &resp, deadline);
+		kfree(req);
+	}
+	mutex_lock(&share->quota_probe_lock);
+	if (ret != -ECANCELED && ret != -ESHUTDOWN &&
+	    generation == ipc_quota_generation()) {
+		share->quota_probe_status = ret;
+		share->quota_probe_generation = generation;
+		share->quota_probe_expires = jiffies +
+			(!ret || ret == -EOPNOTSUPP || ret == -ESRCH ?
+			 QUOTA_PROBE_CACHE_TIMEOUT : QUOTA_PROBE_RETRY_TIMEOUT);
+		share->quota_probe_cached = true;
+	}
+	share->quota_probe_inflight = false;
+	share->quota_probe_seq++;
+	mutex_unlock(&share->quota_probe_lock);
+	wake_up_all(&share->quota_probe_wait);
+	return ret;
+}
+
 static int ksmbd_ipc_heartbeat_request(void)
 {
 	struct ksmbd_ipc_msg *msg;
@@ -1013,7 +1387,11 @@ static int __ipc_heartbeat(void)
 	}
 	WRITE_ONCE(server_conf.state, SERVER_STATE_RESETTING);
 	server_conf.ipc_last_active = 0;
-	ksmbd_tools_pid = 0;
+	down_write(&ipc_daemon_lock);
+	WRITE_ONCE(ksmbd_tools_pid, 0);
+	ksmbd_tools_features = 0;
+	ksmbd_tools_generation++;
+	up_write(&ipc_daemon_lock);
 	pr_err("No IPC daemon response for %lus\n", delta / HZ);
 	mutex_unlock(&startup_lock);
 	return -EINVAL;
@@ -1046,7 +1424,11 @@ void ksmbd_ipc_soft_reset(void)
 	mutex_lock(&startup_lock);
 	if (ksmbd_server_configurable())
 		WRITE_ONCE(server_conf.state, SERVER_STATE_RESETTING);
-	ksmbd_tools_pid = 0;
+	down_write(&ipc_daemon_lock);
+	WRITE_ONCE(ksmbd_tools_pid, 0);
+	ksmbd_tools_features = 0;
+	ksmbd_tools_generation++;
+	up_write(&ipc_daemon_lock);
 	mutex_unlock(&startup_lock);
 	cancel_delayed_work_sync(&ipc_timer_work);
 }
diff --git a/fs/smb/server/transport_ipc.h b/fs/smb/server/transport_ipc.h
index df94ba116d43..af5abac605dc 100644
--- a/fs/smb/server/transport_ipc.h
+++ b/fs/smb/server/transport_ipc.h
@@ -6,9 +6,13 @@
 #ifndef __KSMBD_TRANSPORT_IPC_H__
 #define __KSMBD_TRANSPORT_IPC_H__
 
+#include <linux/jiffies.h>
 #include <linux/wait.h>
 
 #define KSMBD_IPC_MAX_PAYLOAD	4096
+/* One deadline covers all IPC round trips belonging to an SMB quota request. */
+#define KSMBD_QUOTA_TIMEOUT		(30 * HZ)
+#define KSMBD_QUOTA_PROBE_TIMEOUT	(2 * HZ)
 
 struct ksmbd_login_response *
 ksmbd_ipc_login_request(const char *account);
@@ -20,6 +24,18 @@ struct ksmbd_session_rpc;
 struct ksmbd_share_config;
 struct ksmbd_tree_connect;
 struct sockaddr;
+struct path;
+struct ksmbd_work;
+struct ksmbd_quota_request;
+struct ksmbd_quota_response;
+
+struct ksmbd_quota_request *
+ksmbd_ipc_quota_alloc(struct ksmbd_work *work, const struct path *path);
+int ksmbd_ipc_quota_request(struct ksmbd_work *work,
+			    struct ksmbd_quota_request *req,
+			    struct ksmbd_quota_response *resp,
+			    unsigned long deadline);
+int ksmbd_ipc_quota_probe(struct ksmbd_work *work);
 
 struct ksmbd_tree_connect_response *
 ksmbd_ipc_tree_connect_request(struct ksmbd_session *sess,
diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
index 47681d3f3be2..57174a01a2d5 100644
--- a/fs/smb/server/vfs.c
+++ b/fs/smb/server/vfs.c
@@ -543,6 +543,7 @@ int ksmbd_vfs_write(struct ksmbd_work *work, struct ksmbd_file *fp,
 		    char *buf, size_t count, loff_t *pos, bool sync,
 		    ssize_t *written)
 {
+	const struct cred *saved_cred;
 	struct file *filp;
 	int err = 0;
 
@@ -586,7 +587,9 @@ int ksmbd_vfs_write(struct ksmbd_work *work, struct ksmbd_file *fp,
 	/* Do we need to break any of a levelII oplock? */
 	smb_break_all_levII_oplock(work, fp, 1);
 
+	saved_cred = override_creds(filp->f_cred);
 	err = kernel_write(filp, buf, count, pos);
+	revert_creds(saved_cred);
 	if (err < 0) {
 		ksmbd_debug(VFS, "smb write failed, err = %d\n", err);
 		goto out;
diff --git a/fs/smb/server/vfs_cache.c b/fs/smb/server/vfs_cache.c
index 6d237a304195..9defa4f77c1b 100644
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
+	if (!hlist_unhashed(&ci->m_hash))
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
@@ -1196,25 +1224,54 @@ void ksmbd_fd_put(struct ksmbd_work *work, struct ksmbd_file *fp)
 	__put_fd_final(work, fp);
 }
 
-static bool __sanity_check(struct ksmbd_tree_connect *tcon, struct ksmbd_file *fp)
+static bool __sanity_check(struct ksmbd_work *work, struct ksmbd_file *fp)
 {
+	struct smb2_hdr *hdr;
+
 	if (!fp)
 		return false;
-	if (fp->tcon != tcon)
+	if (fp->tcon != work->tcon)
 		return false;
-	return true;
+	if (!fp->is_quota)
+		return true;
+
+	hdr = work->next_smb2_rcv_hdr_off ? ksmbd_req_buf_next(work) :
+		smb_get_msg(work->request_buf);
+	switch (hdr->Command) {
+	case SMB2_CLOSE:
+		return true;
+	case SMB2_QUERY_INFO: {
+		struct smb2_query_info_req *req = (void *)hdr;
+
+		return req->InfoType == SMB2_O_INFO_QUOTA ||
+		       req->InfoType == SMB2_O_INFO_FILESYSTEM;
+	}
+	case SMB2_SET_INFO: {
+		struct smb2_set_info_req *req = (void *)hdr;
+
+		return req->InfoType == SMB2_O_INFO_QUOTA;
+	}
+	default:
+		return false;
+	}
 }
 
 struct ksmbd_file *ksmbd_lookup_foreign_fd(struct ksmbd_work *work, u64 id)
 {
-	return __ksmbd_lookup_fd(&work->sess->file_table, id);
+	struct ksmbd_file *fp = __ksmbd_lookup_fd(&work->sess->file_table, id);
+
+	if (fp && fp->is_quota) {
+		ksmbd_fd_put(work, fp);
+		return NULL;
+	}
+	return fp;
 }
 
 struct ksmbd_file *ksmbd_lookup_fd_fast(struct ksmbd_work *work, u64 id)
 {
 	struct ksmbd_file *fp = __ksmbd_lookup_fd(&work->sess->file_table, id);
 
-	if (__sanity_check(work->tcon, fp))
+	if (__sanity_check(work, fp))
 		return fp;
 
 	ksmbd_fd_put(work, fp);
@@ -1232,7 +1289,7 @@ struct ksmbd_file *ksmbd_lookup_fd_slow(struct ksmbd_work *work, u64 id,
 	}
 
 	fp = __ksmbd_lookup_fd(&work->sess->file_table, id);
-	if (!__sanity_check(work->tcon, fp)) {
+	if (!__sanity_check(work, fp)) {
 		ksmbd_fd_put(work, fp);
 		return NULL;
 	}
@@ -1466,6 +1523,8 @@ struct ksmbd_file *ksmbd_lookup_fd_cguid(char *cguid)
 
 	read_lock(&global_ft.lock);
 	idr_for_each_entry(global_ft.idr, fp, id) {
+		if (fp->is_quota)
+			continue;
 		if (!memcmp(fp->create_guid,
 			    cguid,
 			    SMB2_CREATE_GUID_SIZE)) {
@@ -1529,7 +1588,7 @@ bool ksmbd_has_other_nonposix_open(struct dentry *dentry)
 			continue;
 		if (inode != file_inode(fp->filp))
 			continue;
-		if (fp->is_posix_ctxt)
+		if (fp->is_posix_ctxt || fp->is_quota)
 			continue;
 
 		ret = true;
@@ -1553,6 +1612,8 @@ bool ksmbd_has_nonposix_open_child(struct ksmbd_file *old_fp)
 
 		if (fp->f_state != FP_INITED)
 			continue;
+		if (fp->is_quota)
+			continue;
 		if (fp_dentry == dentry)
 			continue;
 		if (old_fp->is_posix_ctxt && fp->is_posix_ctxt)
@@ -1607,7 +1668,8 @@ unsigned int ksmbd_open_durable_fd(struct ksmbd_file *fp)
 	return fp->persistent_id;
 }
 
-struct ksmbd_file *ksmbd_open_fd(struct ksmbd_work *work, struct file *filp)
+static struct ksmbd_file *__ksmbd_open_fd(struct ksmbd_work *work,
+					struct file *filp, bool quota)
 {
 	struct ksmbd_file *fp;
 	int ret;
@@ -1628,6 +1690,7 @@ struct ksmbd_file *ksmbd_open_fd(struct ksmbd_work *work, struct file *filp)
 	INIT_LIST_HEAD(&fp->lock_list);
 	spin_lock_init(&fp->f_lock);
 	mutex_init(&fp->readdir_lock);
+	mutex_init(&fp->quota_lock);
 	atomic_set(&fp->refcount, 1);
 
 	fp->filp		= filp;
@@ -1644,6 +1707,7 @@ struct ksmbd_file *ksmbd_open_fd(struct ksmbd_work *work, struct file *filp)
 	fp->volatile_id		= KSMBD_NO_FID;
 	fp->persistent_id	= KSMBD_NO_FID;
 	fp->f_state		= FP_NEW;
+	fp->is_quota		= quota;
 	fp->f_ci		= ksmbd_inode_get(fp);
 
 	if (!fp->f_ci) {
@@ -1677,6 +1741,16 @@ struct ksmbd_file *ksmbd_open_fd(struct ksmbd_work *work, struct file *filp)
 	return ERR_PTR(ret);
 }
 
+struct ksmbd_file *ksmbd_open_fd(struct ksmbd_work *work, struct file *filp)
+{
+	return __ksmbd_open_fd(work, filp, false);
+}
+
+struct ksmbd_file *ksmbd_open_quota_fd(struct ksmbd_work *work, struct file *filp)
+{
+	return __ksmbd_open_fd(work, filp, true);
+}
+
 /**
  * ksmbd_update_fstate() - update an fp state under the file-table lock
  * @ft: file table that publishes @fp's volatile id
diff --git a/fs/smb/server/vfs_cache.h b/fs/smb/server/vfs_cache.h
index 54b5b65ee9e5..032088302088 100644
--- a/fs/smb/server/vfs_cache.h
+++ b/fs/smb/server/vfs_cache.h
@@ -130,6 +130,7 @@ struct ksmbd_file {
 	__u64				open_mtime;
 
 	bool				is_nt_open;
+	bool				is_quota;
 	bool				attrib_only;
 	/* writes data on open, see ksmbd_sharing_daccess() */
 	bool				implied_write;
@@ -159,6 +160,8 @@ struct ksmbd_file {
 	/* if ls is happening on directory, below is valid*/
 	struct ksmbd_readdir_data	readdir_data;
 	struct mutex			readdir_lock;
+	struct mutex			quota_lock;
+	u32				current_quota_id;
 	int				dot_dotdot[2];
 	unsigned int			f_state;
 	bool				reserve_lease_break;
@@ -207,6 +210,7 @@ static inline bool ksmbd_stream_fd(struct ksmbd_file *fp)
 int ksmbd_init_file_table(struct ksmbd_file_table *ft);
 void ksmbd_destroy_file_table(struct ksmbd_session *sess);
 int ksmbd_close_fd(struct ksmbd_work *work, u64 id);
+void ksmbd_close_fd_by_fp(struct ksmbd_work *work, struct ksmbd_file *fp);
 void ksmbd_unpublish_reopened_fd(struct ksmbd_work *work,
 				 struct ksmbd_file *fp);
 struct ksmbd_file *ksmbd_lookup_fd_fast(struct ksmbd_work *work, u64 id);
@@ -239,6 +243,8 @@ bool ksmbd_has_other_nonposix_open(struct dentry *dentry);
 bool ksmbd_has_nonposix_open_child(struct ksmbd_file *old_fp);
 unsigned int ksmbd_open_durable_fd(struct ksmbd_file *fp);
 struct ksmbd_file *ksmbd_open_fd(struct ksmbd_work *work, struct file *filp);
+struct ksmbd_file *ksmbd_open_quota_fd(struct ksmbd_work *work,
+				      struct file *filp);
 void ksmbd_launch_ksmbd_durable_scavenger(void);
 void ksmbd_stop_durable_scavenger(void);
 bool ksmbd_durable_scavenger_active(void);
-- 
2.25.1

