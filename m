Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.249
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396137;
	b=n2qHSVliJ14t/8pRitjUJ+9ZY6qc1n54xyxUUJfJD8Ab58W/UqNVYP02ZHBBBAm0aFmM
	 0tQqH91A+fzSGOh1feSZGSehB171Tj1qBPdbpYKcDJsKoZbJvf+0qqUEtVjgOstxMPWwS
	 ccTCJWP+ZJmbJenqJ+xzCiB5PxGvzejwGNOD13UP1gUG3MIWz6ZTWPyr5ZwbIWM2JWQ2v
	 INtlSY96ozRtHC5TWsKmduAYp2o2pYfzuXeltF9SGOERT5MgHdwgl21j94q50gXNDfTCI
	 9BHQZjx05rK4VWRNkQykXOTLWzkKsZTFFUAckBmG2uMNKsWk8IphSuqu1Rbac2COd8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396137;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YqGzodtG65Qc33iATuBjUqqg0saxGVwX4S276EgpE5I=;
	b=haLqsUo1aVS38nfyurPl0t/GSgUitf5RXn636+k0dbikk73nSoSH7B3ChfIMyDvfOcwc
	 9Okyek7Yn/GsVE8q+mzal9hB/31y8Fmnadxqk/2l9DpSktozXtrmq0X96Zuq0ObBpiW84
	 HhPsfRiuUPKLo/RrqRFV2UHXULeLC2mCK2cA3s0zDZyRtC2dvgkBNAkN3Bz6tQiUGzzEy
	 IUZauPBEnvzNgS3P4m+nKFVK4z4cuNBBytw21pe1eqIR8DtkqhuZHlhklKl0K0LYveg0K
	 Pbrd/GieNTKwFiB5BpmcMpAUhSLxL4ZWetFh5fWR+liMd+aNDdjCiPyAqS5tab6EUBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UCGwj7dp;
	arc=none smtp.remote-ip=91.218.175.249
Received: from mta0.migadu.com (out-249.mta0.migadu.com [91.218.175.249])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 696B0606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:42:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 696B0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UCGwj7dp
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=PrWwfsiTfDQdK0A/YY9ytQ/sfosi3UHI6Kdb/G32yQU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797396134; v=1; x=1798000934;
 b=UCGwj7dpMmMJZvCqWYsEt7cN9K+ukDuP30LT/h/AsrZUPd0rvhmAVwwRS/siNdQq6XHFPP2Y
 nZFvP/fspbRjSzqqpOs3g2VSeN2PU2VcANT0eM856CG6IRTtrGn1GWzIJ/8cWS+isomyeRVUEEc
 SEg1cq+bGd0HuIaqyJNjSyBY=
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id cc351fcae5e7cbdb;
	Wed, 16 Dec 2026 04:42:13 +0000
X-Mizu-Trace-ID: cc351fcae5e7cbdb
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
Subject: [RFC PATCH RESEND 26/29] smb: client: reject EA values that cannot be sent
Date: Wed, 16 Dec 2026 04:40:31 +0000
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
Message-ID: <20261216044031.9T-ipajnkQ7R3oiJ0bFwLrf5_UCPFx_dPGDdfgtB4PA@z>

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

