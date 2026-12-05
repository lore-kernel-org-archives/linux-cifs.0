Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796465865;
	b=JOI+twNoum42qRpAi9HGeZ5o8nsbRt5UKjtqv13QBKVTHb+VSadBebhrTvFEDODOIno8
	 4jvKaHbRKcdymUs+WzXleoBqu1wqYtf2HM4f8rpFoZOLI0UNfrdGuWEJhrV8Y3+srOgjh
	 yrry0V3h3w6oXZzyJPOuRaEhqyHjLQoZWWeCg9W31uxpOOVJdAZslDZmbSdAv9QgZiOg/
	 YdMJlNDFv9y7GiluoIrXCYcb9mir1GVUNJWuFqZ79tH0fdW8zuw/CsLhpdFQsz4VJ5yZG
	 JCA8m2jh9yS3Nk4rgoqeilXB0kFG46ws0GUAssO18K1URKwZ3kq/kz/ouhDWxgasLbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796465865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4E88mIt2H49+hQskUrhd5xLvcnGSFw+2II9jZK6sWG8=;
	b=IMQrNBbgHndnKvOM0Y6/qjILV1WE3pY/mTPXc4qTZ3tdcV5CcdN9raAISs8VYL2O9MYq
	 0yGtff1IrlNS0dWh7h99ACbS5sTT30WQ7D60IJ0h27O/NmHbwazcjsGzE1mwFwppsVWMY
	 LGWzkmQGiKPFFUUS+wUevTT0Nz5pYCR31rxgEXIgEGbgH+ua3b1bP7/MBWBcFASe3enKo
	 Jhy5NYIEBJsYuLdsW73nahf6cVSu+kx+USZy/NI7QjgFaztiAXM6GvkAr7VK4BKWFa19E
	 oIBDewQwDnC/nGemukKKVjWssUDkvRUxyD1FQXP0t85azUdACblZAo2Xh8m4n4CgU4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=K+7ZloX2;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE59A606A32F
	for <linux-cifs@vger.kernel.org>; Sat,  5 Dec 2026 10:17:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE59A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=K+7ZloX2
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-33fb4680717so215129eec.1
        for <linux-cifs@vger.kernel.org>; Sat, 05 Dec 2026 02:17:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796465864; x=1797070664; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4E88mIt2H49+hQskUrhd5xLvcnGSFw+2II9jZK6sWG8=;
        b=K+7ZloX261OJrpYZEf7BRgwapnutdK/m7M+bY+kjM0Lp+GTF0DdAzRYezeB0Uxm67H
         9W8pVUz8Gvc4AZsoo8X98fauoLyuxQKg3aLEFJcvk7Ed2PHa38hFG9xphZLO4qtxVSb8
         CsBN0dSU7i+Cn+2q/IdPsfz4JUqrCry7h9lVA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796465864; x=1797070664;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4E88mIt2H49+hQskUrhd5xLvcnGSFw+2II9jZK6sWG8=;
        b=Q2RiNh0f03Kjj4wuWzRuZoct4JN0glK+PggHU1wMVQIiNqYfup7SsFT2ZGMiTXLpD8
         xUD2fNHhss8xBdxQzbM9XJrg9okrc+KU2ZucDXdHufsaF87710+RS+1BprbthHzBwQI1
         9HtkxhnPP1VRmzBMQmt0e/qRZeGNY3gacnAc3XMLy2Q/T/A8z3frr1CgoGCNxKuHLPaZ
         PHp6HHIY+n5ua61j9Hm37toOgLs2U6PttSp1umGkjyTRcTELL4NPcMr1JYF9b2XSrnK5
         O9kAvrhYDQ6PYPAZbL+Vqm2yAAuxNYBjUpxzDs6Y3uexwU3utb4t9cRxoGYblqOa8nPG
         s+og==
X-Forwarded-Encrypted: i=1; AL+hErESD5fcOYlaBGdj+bS1l8nilImsbCwWByh/1VPLm2qkYwfXf+qkYjNOmJi4J9yH+m0C4Bt3D3F8G09z@vger.kernel.org
X-Gm-Message-State: APuU4Z/MGzEjHlljAw9otnR/7RPVwGxPwvKkW3+jmJuhdpjWxBd9Zk+q
	47F3iHL7vqUpblvj9fSOQLYu+RBXziGvHhWRHboG3tV1tGZ6AaVMnv4YrrsIya+bpeRUmi2jZ1R
	b/rbVgJxP6g==
X-Gm-Gg: AZFdTZfs2/vaGXwCCK95874pwv4+6badXH74mU+1yte6lAyqPvofL9MEiUVFIMwAtcd
	m9JarJ1PbKu8XyWInHlGvgQczxnotLKbBE/UUTfD2lIjcwR4Xtfq5n6S1pIbS75M1gfPKOwEEVW
	n9lWB9f50ev4IPuZyKgdVwWcNyGrp5brlnkqs0yE8wEA0tEgLn1f+1KWSxX8vUL0Z2kwqwVKQZj
	quOom8t2QM+fkzztKfC5YyvJbTwiK6fl9Yi6FrumDLaAcBmjKplFDVtK/4vbhVRwvbKiydJXMRL
	4f5sPeAKroTTV5IG7nCWEhH49UrDBd1Wi944v6Av3aozQJFO6OtcFMQLeQiy3WWz7+ZOLQVgsRN
	g1AK4zrhC174aOwPEsaldd06NCPwxLBWKKHcOfuPwVFYYuLOf8ljJtp9Gb7/kDMZgdN3zTn4nl0
	uTMfVuO+EwOsIngCCIti9R8YzxWp4Ch9Mwn/4tiXZnQgm7InuuviMZPKyEzQtfbNJmEebIL5JTf
	J0D/6P2BBRTCMhX5oiE83RygW9CuDTu5UQpRRhYnjXnz2YkPMS55ThXLAatnoZl6mb9CBBQFLJb
	Rnqtd/ZNpwAwYIoSY0/i2h5zlb/aGLaLIaGxkvxiPlWu57606qu3ET4G/rQFCmgKZ7MSH3pUE4i
	XZ2Z123iWBmgesggV5/w2deIF3lOUrt7WHkIsM0Nt7iiz+CbI8NH0sBkp8B6KzBo5EYfwzlxtNz
	taUvucMLuNhA==
X-Received: by 2002:a05:693c:87d1:10b0:386:b566:85e with SMTP id 5a478bee46e88-3875211403bmr4515553eec.16.1796465864062;
        Sat, 05 Dec 2026 02:17:44 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm17105767eec.24.2026.12.05.02.17.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 02:17:43 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Namjae Jeon <linkinjeon@kernel.org>,
	linux-cifs@vger.kernel.org
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] ksmbd: do not read past a directory entry name in __query_dir()
Date: Sat,  5 Dec 2026 15:47:38 +0530
Message-Id: <20261205101738.229603-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <ksmbd-match-pattern-overread.20261205@iiitd.ac.in>
References: <ksmbd-match-pattern-overread.20261205@iiitd.ac.in>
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

__query_dir(), the iterate_dir() actor of SMB2 QUERY_DIRECTORY, gets
each entry as a name and a length, and the name need not be
NUL-terminated: ext2, ext4 without dir_index, xfs, btrfs, f2fs and fuse
pass a pointer into their own directory buffers.  Three of its checks
read it as a C string:

 - strcmp() against "." and "..";

 - ksmbd_share_veto_filename(), whose match_wildcard() walks the name
   up to a NUL;

 - match_pattern(), which is given the length but walks
   while (*s && len), and decrements len only when a character is
   consumed by a match.  A mismatch after a '*' restarts the comparison
   one character further on (str++; s = str;) and leaves len alone, so
   after a mismatch at the first character of an attempt len
   overstates what is left, and the walk goes on to a NUL; after a
   partial match of two or more characters it understates it, and the
   walk stops early.

On ext4 without dir_index, an inline directory's names are emitted
from a kmalloc()ed copy of the inline data, and a 48-byte name ends at
the end of that 60-byte buffer.  A search pattern of "*Z" then reads
past it in match_pattern(), and on a share with a veto list such as
"*.tmp" any QUERY_DIRECTORY reads past it in match_wildcard():

  BUG: KASAN: slab-out-of-bounds in match_pattern (fs/smb/server/misc.c:36)
  Read of size 1 at addr ffff88801bbff8bc by task kworker/0:2/55
  Workqueue: ksmbd-io handle_ksmbd_work
   match_pattern (fs/smb/server/misc.c:36)
   __query_dir (fs/smb/server/smb2pdu.c:6841)
   ext4_read_inline_dir (fs/ext4/inline.c:1539)
   ext4_readdir (fs/ext4/dir.c:165)
   iterate_dir (fs/readdir.c:114)
   smb2_query_dir (fs/smb/server/smb2pdu.c:7034)

  BUG: KASAN: slab-out-of-bounds in match_wildcard (lib/parser.c:290)
  Read of size 1 at addr ffff888048c3823c by task kworker/1:1/53
  Workqueue: ksmbd-io handle_ksmbd_work
   match_wildcard (lib/parser.c:290)
   ksmbd_share_veto_filename (fs/smb/server/mgmt/share_config.c:370)
   __query_dir (fs/smb/server/smb2pdu.c:6839)
   ext4_read_inline_dir (fs/ext4/inline.c:1539)

  (both: 0 bytes to the right of a 60-byte region in kmalloc-64,
   allocated by ext4_read_inline_dir() at fs/ext4/inline.c:1439)

What lies past the name also decides the answer: in an ext4 directory
without dir_index, "file.txt" followed by another entry is not listed
for "*.txt", because the walk takes in the next entry's inode number.
And the miscount gets terminated names wrong as well: "aaab" does not
match "*aab", and "aaaaab" matches "aa*aa".

Give the checks a NUL-terminated copy of the name, in a PATH_MAX buffer
allocated once per request (a fuse name can be up to PATH_MAX - 1
bytes long).  match_wildcard() takes no length, so a copy covers it
without a bounded variant of it.  And bound match_pattern() by a
pointer to the end of the name instead of a count, so that restarting
the comparison needs no bookkeeping.

We found this with a syzkaller-based fuzzing harness driven by an AI tool.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Closes: https://lore.kernel.org/linux-cifs/ksmbd-match-pattern-overread.20261205@iiitd.ac.in/
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested on ksmbd-for-next (d70570cf8003) with KASAN, the same config and
image before and after, only this change between the two builds.  The
reproducer formats an ext4 image with -O inline_data,^dir_index, plays
the ksmbd user-space daemon and, as an SMB 3.1.1 guest over loopback,
lists a directory whose one entry has a 48-byte name, which ends at the
end of the 60-byte inline buffer:

  before   "*Z", no veto list: KASAN in match_pattern, 4 of 4 runs
           "*", veto list "*.tmp": KASAN in match_wildcard, 3 of 3 runs
           both with a 44-byte name instead: no report
  after    "*Z": no report, 4 of 4 runs, STATUS_NO_MORE_FILES as before
           "*", veto list "*.tmp": no report, 3 of 3 runs, the file
           listed as before, and x.tmp in another directory still
           vetoed (checked in 2 of the runs)

The 44-byte controls were not run on the patched kernel.  Of 13
listing queries on the same filesystem, compared with a plain '*'/'?'
matcher, 5 were answered wrong before ("file.txt" missing from "*.txt"
and listed for "*.txt?" and "*.txt\x0f", "aaab" missing from "*aab",
"aaaaab" listed for "aa*aa") and none after.  With only the
match_pattern() half, the match_wildcard() read remained (1 run).

In userspace, the old and new match_pattern() on 24.3 million
NUL-terminated (name, pattern) pairs answer differently only where the
old one disagrees with a plain recursive matcher.

 fs/smb/server/misc.c    |  7 +++----
 fs/smb/server/smb2pdu.c | 19 +++++++++++++++++++
 2 files changed, 22 insertions(+), 4 deletions(-)

diff --git a/fs/smb/server/misc.c b/fs/smb/server/misc.c
index 94781246b4d6..9cc73735759c 100644
--- a/fs/smb/server/misc.c
+++ b/fs/smb/server/misc.c
@@ -22,22 +22,22 @@
  * TODO : implement consideration about DOS_DOT, DOS_QM and DOS_STAR
  *
  * @str:	string to compare with a pattern
- * @len:	string length
+ * @len:	string length; @str need not be NUL-terminated
  * @pattern:	pattern string which might include wildcard '*' and '?'
  *
  * Return:	0 if pattern matched with the string, otherwise non zero value
  */
 int match_pattern(const char *str, size_t len, const char *pattern)
 {
+	const char *end = str + len;
 	const char *s = str;
 	const char *p = pattern;
 	bool star = false;
 
-	while (*s && len) {
+	while (s < end && *s) {
 		switch (*p) {
 		case '?':
 			s++;
-			len--;
 			p++;
 			break;
 		case '*':
@@ -50,7 +50,6 @@ int match_pattern(const char *str, size_t len, const char *pattern)
 		default:
 			if (tolower(*s) == tolower(*p)) {
 				s++;
-				len--;
 				p++;
 			} else {
 				if (!star)
diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index a7bf61a6fd6a..ea534c4919a8 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -6582,6 +6582,7 @@ struct smb2_query_dir_private {
 
 	struct ksmbd_dir_info	*d_info;
 	int			info_level;
+	char			*name_buf;	/* PATH_MAX, for __query_dir() */
 };
 
 static int process_query_dir_entries(struct smb2_query_dir_private *priv)
@@ -6832,6 +6833,16 @@ static bool __query_dir(struct dir_context *ctx, const char *name, int namlen,
 	priv	= buf->private;
 	d_info	= priv->d_info;
 
+	/*
+	 * The filesystem need not NUL-terminate name, and the checks below
+	 * read it as a string: give them a terminated copy.
+	 */
+	if (namlen >= PATH_MAX)
+		return true;
+	memcpy(priv->name_buf, name, namlen);
+	priv->name_buf[namlen] = '\0';
+	name = priv->name_buf;
+
 	/* dot and dotdot entries are already reserved */
 	if (!strcmp(".", name) || !strcmp("..", name))
 		return true;
@@ -6987,6 +6998,12 @@ int smb2_query_dir(struct ksmbd_work *work)
 
 	mutex_lock(&dir_fp->readdir_lock);
 
+	query_dir_private.name_buf = kmalloc(PATH_MAX, KSMBD_DEFAULT_GFP);
+	if (!query_dir_private.name_buf) {
+		rc = -ENOMEM;
+		goto err_out;
+	}
+
 	if (srch_flag & SMB2_REOPEN || srch_flag & SMB2_RESTART_SCANS) {
 		ksmbd_debug(SMB, "Restart directory scan\n");
 		generic_file_llseek(dir_fp->filp, 0, SEEK_SET);
@@ -7093,6 +7110,7 @@ int smb2_query_dir(struct ksmbd_work *work)
 
 	mutex_unlock(&dir_fp->readdir_lock);
 	kfree(srch_ptr);
+	kfree(query_dir_private.name_buf);
 	ksmbd_fd_put(work, dir_fp);
 	ksmbd_revert_fsids(work);
 	return 0;
@@ -7101,6 +7119,7 @@ int smb2_query_dir(struct ksmbd_work *work)
 	pr_err("error while processing smb2 query dir rc = %d\n", rc);
 	mutex_unlock(&dir_fp->readdir_lock);
 	kfree(srch_ptr);
+	kfree(query_dir_private.name_buf);
 
 err_out2:
 	if (rc == -EINVAL)
-- 
2.34.1

