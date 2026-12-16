Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.248
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797394952;
	b=ZkinYVB/UYQiq7nTQt+NVVZuS2LDOYTWTy3OtoNWduZq9i0j7pwBIRlG1ifZx3+wPHnQ
	 4Lb+6xDqNdjFomIFFsASS7ukYuFA9QPR95pDl+zbqpP+OFt4iu6ndy8qrUXkqSpM53fd3
	 f/1DBgpdei1aEh+vMfeeDGn5/h0CsZ2acRfN2wzJ9lBAV08ETnFK4cDTZjswO/Uym0y1N
	 +30WnPSUBty31DJsXOYEdqhIb/skgRAgqs0GsVP9aOTWuaOIG9KypZnryHlTeCFwukQWo
	 Q833wOTcNNbfYR+rviKVAOPzA1Cx4N1W9di3uqLAypiqEmDEihCFFQAAxy750xqksPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394952;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YqGzodtG65Qc33iATuBjUqqg0saxGVwX4S276EgpE5I=;
	b=vL8DLjs1U/vrfqS89dukEVed2vZeV8LJ3+3m/CWu4lcx3NyMImmYFJkllhYybTYtBwSr
	 DB+0SzVcWD2ZHmWkOcEZ7tsSTrWP0aDTF611Qak3JCLyBs5sWUQ/9wCbv5LM67utgcqz4
	 lOn4I7NDXYiJG+ffH0bSUC6H3bb9zMz8yiQSZz3vwASzIhpMhHzrpflI4h71BNXdzXGaB
	 juf5YamOzCx5wOhU8+n6S6qVXLFLBHEmClztsLNhgNlowFP90uQg0v3N+4LrwUnK+SW4A
	 2kSmUgevZ+SCL8k0rOwwHMM1/B9+dokj6r8T/6cHyfG0vKTnPg97KFPSOJsOulTPN8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=WnQUS6lq;
	arc=none smtp.remote-ip=91.218.175.248
Received: from mta0.migadu.com (out-248.mta0.migadu.com [91.218.175.248])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC8DB606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:22:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC8DB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=WnQUS6lq
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=PrWwfsiTfDQdK0A/YY9ytQ/sfosi3UHI6Kdb/G32yQU=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797394949; v=1; x=1797999749;
 b=WnQUS6lqPsT532XCS8vk0CQt4Fs5u3YU53YQCw4bVy8OrAtsQXrt7QfvSEDzLmSUfcOah+t2
 e5ylhvEOjei8ZQEmKlgxGwYILYDFHXhR0oG/PgJ27KqOyUS3ohkm4rnY4gqJqYDE/Jk6neOUU/G
 9k4ji/HgmaztUbb2dWv/zb+prajk6OkQlAmQJKGdRjBLR1TYX9mryfdPhU06Pk121mCExBwnwdx
 XCz4ldelmxzZu9J7pv38N8eS5paWI4NddH75Qpw8o4P/vn+lZ0TfM5XNZqteHK79KKhFHqty8KG
 JYR74XEMmMHiL2jEDflK7hxzi24EIUnoVM8IjRJXmjzdg==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1fb4d5dd8bbb7c0e;
	Wed, 16 Dec 2026 04:22:29 +0000
X-Mizu-Trace-ID: 1fb4d5dd8bbb7c0e
X-Migadu-Flow: FLOW_OUT
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
To: linkinjeon@kernel.org,
	pc@manguebit.org,
	ronniesahlberg@gmail.com,
	sprasad@microsoft.com,
	tom@talpey.com,
	bharathsm@microsoft.com,
	senozhatsky@chromium.org,
	slow@samba.org
Cc: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	chenxiaosong@chenxiaosong.com,
	Ze Tan <tanze@kylinos.cn>
Subject: [RFC PATCH 26/29] smb: client: reject EA values that cannot be sent
Date: Wed, 16 Dec 2026 04:21:54 +0000
Message-ID: <d93effdbd81ba1df13834ab48a332df281dc5994.1797337087.git.tanze@kylinos.cn>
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

From: Ze Tan <tanze@kylinos.cn>

Reject oversized values before converting to the 16-bit wire length
and keep empty setxattr requests from turning into deletions. Preserve
the DOS attribute and creation time aliases when handling OS/2 names.

On a writable POSIX v2 mount with the full series, run

  $ touch ea-test
  $ setfattr -n user.review -v keep ea-test
  $ setfattr -n user.review -v "" ea-test
  $ getfattr -n user.review ea-test
  $ setfattr -x user.review ea-test

Expect the empty set to fail with EOPNOTSUPP, the read to return
keep and the explicit removal to succeed.

Signed-off-by: Ze Tan <tanze@kylinos.cn>
---
 fs/smb/client/xattr.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/fs/smb/client/xattr.c b/fs/smb/client/xattr.c
index a893fb6d292f..daacc90ce5b0 100644
--- a/fs/smb/client/xattr.c
+++ b/fs/smb/client/xattr.c
@@ -183,13 +183,8 @@ static int cifs_xattr_set(const struct xattr_handler *handler,
 	/* if proc/fs/cifs/streamstoxattr is set then
 		search server for EAs or streams to
 		returns as xattrs */
-	if (size > MAX_EA_VALUE_SIZE) {
-		cifs_dbg(FYI, "size of EA value too large\n");
-		rc = -EOPNOTSUPP;
-		goto out;
-	}
-
 	switch (handler->flags) {
+	case XATTR_OS2:
 	case XATTR_USER:
 		cifs_dbg(FYI, "%s:setting user xattr %s\n", __func__, name);
 		if ((strcmp(name, CIFS_XATTR_ATTRIB) == 0) ||
@@ -208,12 +203,18 @@ static int cifs_xattr_set(const struct xattr_handler *handler,
 			break;
 		}
 		fallthrough;
-	case XATTR_OS2:
 	case XATTR_POSIX:
 
 		if (cifs_sb_flags(cifs_sb) & CIFS_MOUNT_NO_XATTR)
 			goto out;
 
+		if (size > U16_MAX) {
+			rc = -E2BIG;
+			break;
+		}
+		if (size > MAX_EA_VALUE_SIZE || (value && !size))
+			break;
+
 		ea_name = cifs_xattr_wire_name(handler, name, pTcon,
 					       &allocated_name);
 		if (IS_ERR(ea_name)) {
@@ -238,7 +239,7 @@ static int cifs_xattr_set(const struct xattr_handler *handler,
 	case XATTR_CIFS_NTSD_FULL: {
 		struct smb_ntsd *pacl;
 
-		if (!value)
+		if (!value || size > MAX_EA_VALUE_SIZE)
 			goto out;
 		pacl = kmalloc(size, GFP_KERNEL);
 		if (!pacl) {
@@ -369,6 +370,7 @@ static int cifs_xattr_get(const struct xattr_handler *handler,
 
 	/* return alt name if available as pseudo attr */
 	switch (handler->flags) {
+	case XATTR_OS2:
 	case XATTR_USER:
 		cifs_dbg(FYI, "%s:querying user xattr %s\n", __func__, name);
 		if ((strcmp(name, CIFS_XATTR_ATTRIB) == 0) ||
@@ -381,7 +383,6 @@ static int cifs_xattr_get(const struct xattr_handler *handler,
 			break;
 		}
 		fallthrough;
-	case XATTR_OS2:
 	case XATTR_POSIX:
 
 		if (cifs_sb_flags(cifs_sb) & CIFS_MOUNT_NO_XATTR)
-- 
2.43.0

