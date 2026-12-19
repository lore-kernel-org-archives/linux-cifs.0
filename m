Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797702608;
	b=NMPttaqau1c0JcG7fDAxRbBX0OGDpMb0crxMmNqFT/ilI52QJ/TLDGjQS8hOdR4O7YcE
	 UzQW2ssBQ3KQeVbK2eV3mYx6tq5tvIP4N4kVWD3nty8eQ4foILnddRpm0/b2WbvPXjCss
	 zQVGSLOC2njr79XuYGv8N0v0fG/bm4iQrnpbnFv6VrduPo0D82vrsHCTNRlWX/1ssO+1R
	 dLbNcHbdNCdbxfTwebficYw90Jxs17Kk/H4/1gLA4pMdzdrtwkwpjWwqoxzX8V9ci/jJa
	 T2dnf3XpKaVUdrLUaqADIFjKDIajrwcYcWDhM51MKtzwPj1se/5tyMYYWUdvjeBnxGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797702608;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=CX6cEKYcWpik7u3wei0igvmvwqx21VJCydMJQ4UqF5c=;
	b=5t9r6MdtY1zWggR/+yI7JjA4AOMQydNmpNh+MeOJnlijOAkynzwEVgJEyODJcFc3qvNL
	 8LdZXZO+MpQtnBx5dFVVLP3QEH0ky3jkLjfuZ5ruOSEnzdg/G5gWPYlO+GOp6NLfvm6Ec
	 FDjmWRb7+eggjEzBR/Bi0AsEYn7EaVoaEj58SIGMlHPAin3BuF1nQCyv06eZuS4K+MXvl
	 1UGXDjpZYYaDVXUDx8qSWQJcNOwtThrJ49s5UVcRONZsK66s5mJycGeJboybesdzIwg7b
	 fV6kBEki+dktyqxuuR1z8HMjuOAwmFKKoHXNlVnDCzPaLAE9CAXxx19hgD3Y2YC60RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=pmGWzXhs;
	arc=none smtp.remote-ip=95.215.58.25
Received: from mta1.migadu.com (out-25.mta1.migadu.com [95.215.58.25])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D4A7606A33B
	for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 17:50:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D4A7606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=pmGWzXhs
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=sb/JUItIC4zaM62IPJjOJNZvdG+2QBmw+N2aNHnw08Y=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797702605; v=1; x=1798307405;
 b=pmGWzXhsP3zZo08jtcVtl1f1PGerILZ5dYpAZdqMxMTcAvt8oO7l0vhcGqQuD6whzd4Y2wlD
 7BslnTAHN8JNPPsszKP4lx12ratVCZAsa48CgflmaSgLBo869LFkVj48cxhdUB9QRN27HMY9tTE
 tSxUYyqfZcqxKLbb+uxOC3zgt7ivsN+A7GtTq9RvaJm8+0hLFs7mCMrb2ooowG3SF81IpCceN9f
 7hH+9gsucDZwljHNkCO7NllX0Rreu1ErVy1Oo2MDh1ShjuWAZMHIzNSFYrrGsZwwg58UdavJ0hG
 5uLREBfe6/pCbfIApxoF9aTa5bihN0R/DqJc3jBksQ+Tg==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 855e2edf59b01891;
	Sat, 19 Dec 2026 17:50:03 +0000
X-Mizu-Trace-ID: 855e2edf59b01891
X-Migadu-Flow: FLOW_OUT
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
To: linkinjeon@kernel.org,
	tom@talpey.com,
	senozhatsky@chromium.org,
	chenxiaosong@chenxiaosong.com,
	metze@samba.org
Cc: linux-cifs@vger.kernel.org,
	ChenXiaoSong <chenxiaosong@kylinos.cn>
Subject: [RFC PATCH] smb/server: match literal suffixes directly in directory searches
Date: Sat, 19 Dec 2026 17:49:46 +0000
Message-ID: <20261219174946.708051-1-chenxiaosong@chenxiaosong.com>
X-Mailer: git-send-email 2.56.1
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

From: ChenXiaoSong <chenxiaosong@kylinos.cn>

For patterns like "*.pdf", only the end of each file name can match.
Compare the suffix directly to avoid scanning the whole name.

Across 88 pairs of runs, full directory scans with "*" showed no
repeatable slowdown.

Key Test Steps:

  # Server (ksmbd exports /tmp/s_test as "test")
  # Use tmpfs or a warm ext4 directory on a RAM-backed loop device.
  python: d = Path("/tmp/s_test/dir-bench")
          d.mkdir()
          for i in range(20000):
              ext = ("jpg", "csv", "xlsx", "txt")[i % 4]
              if i % 100 == 0:
                  ext = "PDF" if i % 200 else "pdf"
              name = f"project-{i%47:02d}-2026-12-{1+i%28:02d}-"
              (d / f"{name}report-revision-{i:06d}.{ext}").touch()

  # Client (libsmb2, one connection per batch)
  # Each scan opens dir-bench, queries until NO_MORE_FILES and closes.
  C program: smb2_set_version(ctx, SMB2_VERSION_0311);
             smb2_connect_share(ctx, server, "test", "root");
             o.name = "dir-bench";
             o.create_options = SMB2_FILE_DIRECTORY_FILE;
             o.desired_access = SMB2_GENERIC_READ;
             o.create_disposition = SMB2_FILE_OPEN;
             wait_for(smb2_cmd_create_async(ctx, &o, result,
                                            (void *)OPEN));
             q.file_information_class =
                     SMB2_FILE_ID_FULL_DIRECTORY_INFORMATION;
             q.name = pattern;  /* "*" or "*.pdf" */
             q.output_buffer_length = 65536;
             memcpy(q.file_id, fid, sizeof(fid));
             wait_for(smb2_cmd_query_directory_async(ctx, &q,
                                                     result,
                                                     (void *)QUERY));
             memcpy(c.file_id, fid, sizeof(fid));
             wait_for(smb2_cmd_close_async(ctx, &c, result,
                                           (void *)CLOSE));

Test Results (two 4-vCPU VMs):

  Mode        Pattern Pairs Scans Before (scans/s) After (scans/s) Gain
  tmpfs       *.pdf   8     250   163.85           236.89          +44.58%
  ext4        *.pdf   8     250   159.40           216.71          +35.95%

Signed-off-by: ChenXiaoSong <chenxiaosong@kylinos.cn>
---
 fs/smb/server/smb2pdu.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 3a52f00b1d40..bcbbedb54240 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -6810,6 +6810,7 @@ struct smb2_query_dir_private {
 
 	struct ksmbd_dir_info	*d_info;
 	int			info_level;
+	int			suffix_len;
 };
 
 static int process_query_dir_entries(struct smb2_query_dir_private *priv)
@@ -7067,8 +7068,15 @@ static bool __query_dir(struct dir_context *ctx, const char *name, int namlen,
 	if (ksmbd_share_veto_filename_len(priv->work->tcon->share_conf, name,
 					  namlen))
 		return true;
-	if (!match_pattern(name, namlen, priv->search_pattern))
+	if (priv->suffix_len) {
+		int len = priv->suffix_len;
+
+		if (namlen < len ||
+		    strncasecmp(name + (namlen - len), priv->search_pattern + 1, len))
+			return true;
+	} else if (!match_pattern(name, namlen, priv->search_pattern)) {
 		return true;
+	}
 
 	d_info->name		= name;
 	d_info->name_len	= namlen;
@@ -7256,6 +7264,9 @@ int smb2_query_dir(struct ksmbd_work *work)
 	query_dir_private.dir_fp		= dir_fp;
 	query_dir_private.d_info		= &d_info;
 	query_dir_private.info_level		= req->FileInformationClass;
+	/* A single leading '*' anchors the literal suffix at the end. */
+	if (srch_ptr[0] == '*' && !strpbrk(srch_ptr + 1, "*?"))
+		query_dir_private.suffix_len = strlen(srch_ptr + 1);
 	dir_fp->readdir_data.private		= &query_dir_private;
 	set_ctx_actor(&dir_fp->readdir_data.ctx, __query_dir);
 again:
-- 
2.56.1

