Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196303;
	b=gLe6x0PdJytNX1ev/6DBL1BC9eotFnzMOC498x3P76R5DHyqY76WUlO7biogmk5DEBPk
	 hA8RD6K0RQSnv4PSrE18pIc3nPMjvYoj1iqznUUDNgvQae8odRWmonA8XdvyaPjbgGfW3
	 HGFnLLB4eHBckEcXIzODik+nuH3+FwYzENNCtzTMuAjKY3irpr4/CC3xC/JJr/T8qSBs2
	 7+T5kgIUAyRJMq+PE9ep67GM6Fimj8aMdNtevoFEisLxhKOUG4NhTDQMlpA2YhBWKn/d2
	 zRKX0oYPs2vwaLmXROpprfG59tZyFdJeZnT9QVtYvq1RODELIEFzGy54/kGFa2LzhCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xn60fILwOAIYsqxEST0alZZGot57VPSfEBRFu8DdfQY=;
	b=3hyoJ49VnqE7hVlq6+UAZeamQKc49jmok6kL4LNHQrlhs/VYeo7jciiqjWw7yY8uqyP8
	 o3NnOr9XsThubTFM7plR5u2Ftb0AMhunwpduXrLHpnlKoPWlD3AOVSodK7dNaygAABmMJ
	 Ljv1w6zxZJiQ5z5FLoYAoptKOdENL3pchps+FCpVpwq32VqtoEErCJRHhoxfbTAwJBWHP
	 BuP3Wt+dTh4F6K/PjPok8E3ARS8uYMN+v2AAHJTnIQQSrwQfHfJkcte8K0l6iyCmTWiS0
	 PCFTn2qmrZFsd1hFwfKRRt4hd39veKtn5Dy2XIcnXrhvMwEy8VLrW0eETYCeVQGz36Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n+FSIkzj;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82EC360A2613
	for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 21:11:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82EC360A2613
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n+FSIkzj
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55eafee7931so13860531cf.3
        for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 13:11:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797196302; x=1797801102; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xn60fILwOAIYsqxEST0alZZGot57VPSfEBRFu8DdfQY=;
        b=n+FSIkzje56MBrvgbBd+1Y5cPgeZxd/CXkxN+mfju0oJo1hlU2/Lq4hPopK32bmNwh
         M765llbEzpuvfrhH9deUPirqWk5F/nJ4W/tLnrXTg74DVCTeSECqzMIs2pjKdqxdqBh+
         RJWQWfUt7Vh73k2y2y9r/WNb+L214MRhXI0pXIeSKvuM1tgXSwmEE0eZLoys3Z3qglKY
         /iSzNbmODBM44Q9olZ1t7M0tSarOxP1uBWPKxLJ7OQyxSzIhSQi9v59py0tDe0wxA03L
         ZF2fYrgbO3PhcI6j65THofc1TMcGVop1cMtmG9GGQNy4eDQ+GGf/Y/Q2dUic0KW4coYG
         GQYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797196302; x=1797801102;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xn60fILwOAIYsqxEST0alZZGot57VPSfEBRFu8DdfQY=;
        b=WPoUcAnSPz498/zCUl5sqnVuXumxZMsTiHwLNZnFylYUzo0jQPHnifm/rZ0vMrj+Cw
         DIGh91JFd1+dY3ecDEjUDO475pVGHnEcMasRV9AgV3d1G88EzS8NgXx0MIOcTnqKPnUS
         xoxMc0xV+ObImmowag6flHgHQB2aIuK6fXtCK7HCB5w5QVr5ZsIxo1nqeWctfIg5STwN
         oxvdE2HxWsWKDbMkSFA6v8weMddNvm2wWCbwzJ3nMPfqx7locMkdeoZssAS4OeE7/aHf
         VMk7ZTxvGEWbJZME+ifijqqLihBQCVfjz7lJJmuhQMGE4QpEoLlBn5mAd6xjstnRVAa9
         npZg==
X-Forwarded-Encrypted: i=1; AL+hErGmhyRArqX7qShZqgZF9d1HV4Rivcu8gg/H7cEM3FcJb9dTxKjXy+2M3Hm4I8oSuFD/PGFYBJq3i0/R@vger.kernel.org
X-Gm-Message-State: APuU4Z+CVubUgt+z1+E0NM0/VwusnJEywVAIlxPVmYoD5A5wOsVN+Bnn
	bGUcjxPd7jplBLwQ2CnqtGD7zZh2KCWObzCjEH9KSfZwHcWAxhqLSJGo
X-Gm-Gg: AZFdTZe2B2srruWsW0qR+Dyh6EEKh+IhmSg+g9VNxaxZtzs9vgg6i1BP+8PWL2adQEN
	1bRgYVZxpwASLrxihx3iCWIuro2TQgGehNzGa+QZlL1zACppgJE+TJF/7jar9mxdxq4o1kIHHkW
	ABaXJ2MmsMuutmWqqeBbKGAAU1O83LvLzARNILQADYfZIl2TTGjaisVEOIAHmxXT712hwPF/xIn
	xgREUzO4BJI3Ln2O2FP4rO80UH3czVa4XX/AI4jtoz9spe9onjOSiUEdBv2+NzT8eVY/PifWI66
	OgTfv0I3Ool6sNzoyaNEkP7yB6FAdj+y6bixBOCdlzpHYsx20Rj6jUq/RKqF4zgyuIYfkZNPXCV
	hnbtfVEk5lqdcFPnACMU3G6014if45eGb+f2QptWBtn8BlZTQI4UVtzJq5LHIRXmJtlYlOMo8BR
	wiy/4h+wU+GZ8CYvZrJb/ceAlMYWxJP5LI+AoTRhsb874tTaYe+thx3+6tZaNBk+2Hp7DR7VbZh
	XdjGxAfV+xlH2L+b2vr3meqQOAUrx7xo/jOcZr2+QRAZzAsoV+K27goytVXZEvWdviWY8nmIRCH
	tdtV5jG/x4bt3DrLSBoAhxNndJ/Nf7zIjvE=
X-Received: by 2002:a05:622a:3c7:b0:535:942:4e0 with SMTP id d75a77b69052e-55eab5836ccmr91625501cf.12.1797196302199;
        Sun, 13 Dec 2026 13:11:42 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id d75a77b69052e-55f2fd875fesm24151561cf.26.2026.12.13.13.11.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 13:11:41 -0800 (PST)
From: "Peter Graham" <petegeeg@gmail.com>
To: "Paulo Alcantara" <pc@manguebit.org>,
 "Namjae Jeon" <linkinjeon@kernel.org>
Cc: "Ronnie Sahlberg" <ronniesahlberg@gmail.com>,
 "Shyam Prasad N" <sprasad@microsoft.com>, "Tom Talpey" <tom@talpey.com>,
 "Bharath SM" <bharathsm@microsoft.com>, <linux-cifs@vger.kernel.org>,
 <stable@vger.kernel.org>
Subject: [PATCH v2 1/3] smb: client: flush dirty pages on writable handle release
Date: Sun, 13 Dec 2026 16:08:26 -0500
Message-ID: <20261213210826.0845c072c1ea52d5@gmail.com>
In-Reply-To: <20261213210826.8512c0d642c0a504@gmail.com>
References: <20261213210826.8512c0d642c0a504@gmail.com>
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When a writable file is closed while MAP_SHARED pages are still dirty,
later writeback finds no writable handle and fails with -EBADF, so the
data is lost on munmap, process exit or unmount. Flush and wait for
writeback in cifs_close() before the writable handle is released or
deferred. The wait is killable and skipped when a fatal signal is
pending, as in cifs_flush(), so a task killed on a hard mount to an
unreachable server does not hang in D state. From a kernel thread such
as delayed_fput_work, only start writeback with filemap_flush(), so a
hung hard mount cannot stall the global delayed fput work. That flush
is best effort and can miss pages if writeback is already in flight.

Found, written, and tested with AI assistance.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Peter Graham <petegeeg@gmail.com>
---
 fs/smb/client/file.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index 0e96ed8801..ecec1a7a3b 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -44,6 +44,8 @@
 
 static int cifs_reopen_file(struct cifsFileInfo *cfile, bool can_flush,
 			    unsigned int flags);
+static int cifs_wait_writeback_killable(struct address_space *mapping,
+					loff_t start, loff_t end);
 
 bool cifs_io_stopped(struct cifs_io_subrequest *subreq)
 {
@@ -2032,6 +2034,18 @@ int cifs_close(struct inode *inode, struct file *file)
 	struct cifs_deferred_close *dclose;
 	struct cifs_tcon *tcon;
 
+	if (file->private_data && (file->f_mode & FMODE_WRITE) &&
+	    !fatal_signal_pending(current) &&
+	    filemap_range_needs_writeback(inode->i_mapping, 0, LLONG_MAX)) {
+		if (current->flags & PF_KTHREAD) {
+			filemap_flush(inode->i_mapping);
+		} else {
+			filemap_fdatawrite(inode->i_mapping);
+			cifs_wait_writeback_killable(inode->i_mapping, 0,
+						     LLONG_MAX);
+		}
+	}
+
 	cifs_fscache_unuse_inode_cookie(inode, file->f_mode & FMODE_WRITE);
 
 	if (file->private_data != NULL) {
-- 
2.53.0
