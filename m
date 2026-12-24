Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.250.60.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798116322;
	b=t8+wS7Oi9PK5jTL20M+g330fmp0UwWwQk0/wRohNALQj4oodeXm56Yg2JVN8kA7Vl9m6
	 R/xS7cMsitftU7ui+zdW/wIp8NielkO3+ZtJrNUwJ/KJMMAfoWbbWdG3TvPaDgqceatav
	 kL1/HR1qddtlExoAsSzOOBF850BUmedOaLrTtpeVVEHITXT8IRtaBIyTgGTBy0+0yrix6
	 T7w3kTFMXqK+aJTHk+hdPJYXt/yI210r2ll7M3hqRn2GITQalBxLPfKgqG93izYf5CGMO
	 4SNGyrk0Z3SC88YeCnm+9Lcv5zQF5K01iSGiFjJTnZqCFI/kib5DiUwDDgGHMU6G5Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116322;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9qgJJH0ci66kSJ3/lszcdexgvcM2++8tD88urIMvn88=;
	b=OjNfxDZDVGrLz+1bGXZw/lx/l9NZHmWn5M2HkatlsZcKxto2SPE3/jIm7hdHYwP+Z1G2
	 54StqK5EmiFMgnULzZ9lDON26JDCBg0FRN991WNc+Db1xH3twlE/IXH6ZnmTTZO3EDd5Q
	 aqB0gljbgNVRHDorZ2jFBYkVS9H9+6zDjEOFUM1s/qYjWcH38EDf7t6uvcH27vMCRkevY
	 L4NhriHJw+xBqXtAGMmWeichsLJHGeEPoeVYlQYLSSXyfNjfA1ukvrbrbgRIkhcxs8TSa
	 ghKoIZUNDqtnXfNm7WIcdHWlXFT3hxQBJFXa3WCTSxSOTsfX8wvBnYhyn7DgvaZC0fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex.ru;
	spf=pass smtp.mailfrom=yandex.ru;
	dkim=pass header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=HrLu0LmZ;
	arc=none smtp.remote-ip=51.250.60.163
Received: from forward103d.mail.yandex.net (forward103d.mail.yandex.net [51.250.60.163])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6C53606A322
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 12:45:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6C53606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=HrLu0LmZ
Received: from mail-nwsmtp-smtp-production-main-62 (mail-nwsmtp-smtp-production-main-62.yp-c.yandex.net)
	by forward103d.mail.yandex.net (postfix) with ESMTPS id AA9CDC00E9;
	Thu, 24 Dec 2026 15:45:11 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-62 with ESMTPSA id 9jgLNPARE4Y0-tuQuTkxZ;
	Thu, 24 Dec 2026 15:45:11 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1798116311; bh=9qgJJH0ci66kSJ3/lszcdexgvcM2++8tD88urIMvn88=;
	h=Message-ID:Date:Cc:Subject:To:From;
	b=HrLu0LmZWUmkbKXW6xLmFRYSmaoNpX8uAOxejJV6xXJ8O7IQFSMek9WaLOCrcm5vW
	 TynJQN7Ppq5s57btNsAxDjLo7Csiqbgj71f91wyGiEPa0GJT5vuoREU0BX3Npm0HEV
	 Lh9ePz4Y/jmLyyCxaOSdLfVz2yDCDt49FYs7wN6g=
Authentication-Results: mail-nwsmtp-smtp-production-main-62; dkim=pass header.i=@yandex.ru
From: Dmitry Antipov <dmantipov@yandex.ru>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>
Cc: linux-cifs@vger.kernel.org,
	lvc-project@linuxtesting.org,
	Dmitry Antipov <dmantipov@yandex.ru>,
	syzbot+ee68e8ce9c27df02a299@syzkaller.appspotmail.com
Subject: [PATCH] smb: client: do not pass uninitialized value to free_rsp_buf()
Date: Thu, 24 Dec 2026 15:44:35 +0300
Message-ID: <20261224124435.422021-1-dmantipov@yandex.ru>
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

In SMB2_negotiate(), 'rsp' may point inside an uninitialized 'rsp_iov'
which remains uninitialized in case of cifs_send_recv() failure. To fix
this, initialize 'rsp' to NULL, use it to handle the data returned by
cifs_send_recv() only if the latter returns no error, and do not pass
NULL value to free_rsp_buf().

Reported-by: syzbot+ee68e8ce9c27df02a299@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=ee68e8ce9c27df02a299
Fixes: da502f7df03d ("CIFS: Make SendReceive2() takes resp iov")
Signed-off-by: Dmitry Antipov <dmantipov@yandex.ru>
---
 fs/smb/client/smb2pdu.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/fs/smb/client/smb2pdu.c b/fs/smb/client/smb2pdu.c
index 4870b8815020..a31ab0a20f5f 100644
--- a/fs/smb/client/smb2pdu.c
+++ b/fs/smb/client/smb2pdu.c
@@ -1149,7 +1149,7 @@ SMB2_negotiate(const unsigned int xid,
 {
 	struct smb_rqst rqst;
 	struct smb2_negotiate_req *req;
-	struct smb2_negotiate_rsp *rsp;
+	struct smb2_negotiate_rsp *rsp = NULL;
 	struct kvec iov[1];
 	struct kvec rsp_iov;
 	int rc;
@@ -1232,7 +1232,6 @@ SMB2_negotiate(const unsigned int xid,
 	rc = cifs_send_recv(xid, ses, server,
 			    &rqst, &resp_buftype, flags, &rsp_iov);
 	cifs_small_buf_release(req);
-	rsp = (struct smb2_negotiate_rsp *)rsp_iov.iov_base;
 	/*
 	 * No tcon so can't do
 	 * cifs_stats_inc(&tcon->stats.smb2_stats.smb2_com_fail[SMB2...]);
@@ -1243,6 +1242,7 @@ SMB2_negotiate(const unsigned int xid,
 	} else if (rc != 0)
 		goto neg_exit;
 
+	rsp = (struct smb2_negotiate_rsp *)rsp_iov.iov_base;
 	u16 dialect = le16_to_cpu(rsp->DialectRevision);
 	if (strcmp(server->vals->version_string,
 		   SMB3ANY_VERSION_STRING) == 0) {
@@ -1391,7 +1391,8 @@ SMB2_negotiate(const unsigned int xid,
 	if (server->cipher_type && !rc)
 		rc = smb3_crypto_aead_allocate(server);
 neg_exit:
-	free_rsp_buf(resp_buftype, rsp);
+	if (rsp)
+		free_rsp_buf(resp_buftype, rsp);
 	return rc;
 }
 
-- 
2.56.1

