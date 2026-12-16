Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.241
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396130;
	b=rsypxSnnOHDXX+NhRHiz+Pib8B3wTikJM+9HAlWCvid5owbl3Ey17rZj/dgNSDrB6OJB
	 ltjseLd4yBh9H6LlrwFfFTxEDdY3Hieja0q1Vx6cjmWIEZuUS+PE0qccZMaQX86UXvyvU
	 bwef2vLYGaQiTstgYobzf5ETbPXgpEm0ksAr6bCWtKTKgG2CbNi6SHY2DZxdFk+tepz1o
	 jVoBg6PLFjZoROXnlvHK3ttUML6QSBqKeLEA9TzaID4i2CxzewDyrCgI2OKD7HiMhIZJH
	 THRQoIbKIxNZo8FdLkXZr9xAs56gba1gbglgWKlnQn75ie7G9Wj3BiOfFUsiaA674vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396130;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GcTKb7ZiJKY9OGFv9FCXshcZ69Ku4YtWRUPKqVl34b0=;
	b=K9jtdU6VNkj0+KMfj69lUmW0pvhR69sMf7KSef+3NV96cd8bgRT5Hx4smEgxXPnltnBd
	 UIPP7/8J3/Cwnmqj3GR3TTqt7XNBwMBWarzzrhrE5vrBLHsiaaOy0DFsZ0XD2sKtT0v0L
	 /C74wEEkc1KNTHL1PxiTxteZoF+Wpqba5B3mUA9TGwsjwmfN32UYqNkAhC1yyCNh/NqcD
	 XPL1lADBRKYVMVdebcrwo0IqLFZ7sdTEOemB8xOAQSWGJWIJg4AThncuBD+9N5PhlQILb
	 JQywATmNAr56g1uKp9ETN5UbVFmxmVh/2VfOiLVfmkezwdypp3VNZ1Ov5OemJ5heXjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Datp80DP;
	arc=none smtp.remote-ip=91.218.175.241
Received: from mta0.migadu.com (out-241.mta0.migadu.com [91.218.175.241])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BBDD606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:42:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BBDD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Datp80DP
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=3w1sX0Mjrl+zdm5jB78lG42SM47Gggg0YmLg4kfVot4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797396127; v=1; x=1798000927;
 b=Datp80DP5hWs3BHtAHd94Du7/7EjPhLH9W6axWeGCPvJOlWU9/8oPbQAXbaxDpIatshippPu
 6eMCecWiKyWcQuDY1o9rKXfbdRRz2bU7RZkciqkpuFQmubAj/v2dq5cEZLeKaiatI3vOHErMYK+
 3tYXWSvtIyedm+s6Z/FrFMWE=
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 27a96eed49626d6b;
	Wed, 16 Dec 2026 04:42:06 +0000
X-Mizu-Trace-ID: 27a96eed49626d6b
X-Migadu-Flow: FLOW_OUT
From: ChenXiaoSong <chen.xiaosong@linux.dev>
To: linkinjeon@kernel.org,
	pc@manguebit.org,
	ronniesahlberg@gmail.com,
	sprasad@microsoft.com,
	tom@talpey.com,
	bharathsm@microsoft.com,
	senozhatsky@chromium.org,
	metze@samba.org,
	slow@samba.org
Cc: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	tanze@kylinos.cn,
	chenxiaosong@chenxiaosong.com
Subject: [RFC PATCH RESEND 24/29] smb: client: avoid batch oplocks for reentrant POSIX EAs
Date: Wed, 16 Dec 2026 04:40:29 +0000
Message-ID: <e96b44ef27cbed476df4adfa20037b1116017885.1797337087.git.tanze@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797337087.git.tanze@kylinos.cn>
References: <cover.1797337087.git.tanze@kylinos.cn>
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
Message-ID: <20261216044029.8qIFlmL7JbyP68cE6kTFC7KA8hynui7GFEUPrayQ20A@z>

From: Ze Tan <tanze@kylinos.cn>

Native killpriv handling can reopen a path for EA queries or removal
while a write handle is active. Without lease support, a batch oplock
cannot identify the temporary EA open as the same caching owner and can
deadlock while breaking against the blocked write path.

Request no oplock for data-writing opens when POSIX extension v2 and
xattrs are enabled but leasing is unavailable. Leave read opens,
non-POSIX and POSIX v1 mounts, and servers with lease support unchanged.

After applying the native EA patches, configure the server with oplocks
enabled and SMB2 leases disabled. Use an SMB account that maps to root
or an admin account on the server.

Mount both the TEST and SCRATCH shares with SMB3 POSIX extensions and
SID-encoded Unix IDs:

  $ TEST_USER=fsgqa
  $ TEST_UID=$(id -u "$TEST_USER")
  $ TEST_GID=$(id -g "$TEST_USER")
  $ MOUNT_OPTS="credentials=/path/to/credentials,vers=3.1.1"
  $ MOUNT_OPTS="$MOUNT_OPTS,posix,idsfromsid"
  $ MOUNT_OPTS="$MOUNT_OPTS,uid=$TEST_UID,gid=$TEST_GID"
  $ export TEST_FS_MOUNT_OPTS="-o $MOUNT_OPTS"
  $ export MOUNT_OPTIONS="-o $MOUNT_OPTS"

Then run:

  $ su root
  $ XFSTESTS_DIR=/path/to/xfstests
  $ cd "$XFSTESTS_DIR"
  $ ./check generic/093

Signed-off-by: Ze Tan <tanze@kylinos.cn>
---
 fs/smb/client/smb2file.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/fs/smb/client/smb2file.c b/fs/smb/client/smb2file.c
index 764cfd894ad0..d42fc3a1e848 100644
--- a/fs/smb/client/smb2file.c
+++ b/fs/smb/client/smb2file.c
@@ -163,6 +163,13 @@ int smb2_parse_symlink_response(struct cifs_sb_info *cifs_sb, const struct kvec
 					 cifs_sb);
 }
 
+static bool smb2_open_writes_data(const struct cifs_open_parms *oparms)
+{
+	return oparms->desired_access &
+		(FILE_WRITE_DATA | FILE_APPEND_DATA |
+		 GENERIC_WRITE | GENERIC_ALL);
+}
+
 int smb2_open_file(const unsigned int xid, struct cifs_open_parms *oparms,
 		   __u32 *oplock, void *buf)
 {
@@ -173,6 +180,8 @@ int smb2_open_file(const unsigned int xid, struct cifs_open_parms *oparms,
 	struct kvec err_iov = {};
 	int err_buftype = CIFS_NO_BUFFER;
 	struct cifs_fid *fid = oparms->fid;
+	struct cifs_tcon *tcon = oparms->tcon;
+	struct TCP_Server_Info *server = tcon->ses->server;
 	struct network_resiliency_req nr_ioctl_req;
 	bool retry_without_read_attributes = false;
 	bool reconnect = oparms->reconnect;
@@ -200,6 +209,17 @@ int smb2_open_file(const unsigned int xid, struct cifs_open_parms *oparms,
 		}
 	}
 	smb2_oplock = SMB2_OPLOCK_LEVEL_BATCH;
+	/*
+	 * A killpriv EA reopen without a lease can break this write's batch
+	 * oplock and deadlock against itself.
+	 */
+	if (IS_ENABLED(CONFIG_CIFS_XATTR) && oparms->cifs_sb &&
+	    !(cifs_sb_flags(oparms->cifs_sb) & CIFS_MOUNT_NO_XATTR) &&
+	    tcon->posix_extensions &&
+	    server->posix_ext_version >= SMB2_POSIX_VERSION_2 &&
+	    !(server->capabilities & SMB2_GLOBAL_CAP_LEASING) &&
+	    smb2_open_writes_data(oparms))
+		smb2_oplock = SMB2_OPLOCK_LEVEL_NONE;
 
 	rc = SMB2_open(xid, oparms, smb2_path, &smb2_oplock, data, NULL, &err_iov,
 		       &err_buftype);
-- 
2.43.0

