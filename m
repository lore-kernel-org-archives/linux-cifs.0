Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=93.77.172.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798121808;
	b=zV6EnBS92PlE8PwgIwSsC1B/wDcBXu2BC5C5gaYGggYPQtEjm7KuT5eapa/mLWVqlR1m
	 99AUgVMaMbqLql9rRnNa48ltVX9WbQPKg1vZex20LQKV+9ATndyPnmfp+bjUwMUeyglzr
	 9neho1UmtHnrqH/fhuMXOMsVJoHAUpgoTsG6/kHngviQHyGYjK5SYfBV7JnX8dJScTwGZ
	 AZ5K9SgbIdsziEbMiJqhlhQ4Y9QuuLcfTgdI2LwyP/WadprJJml5c+nYXx/LVPa6cFAgl
	 brxmSlsNEUpQlfkaXpfU6dB1cJLC8tJGuMOUohNiAZpnpw3gq+Umh2LGw29Aq3kvO7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121808;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FDPQHuV5ZYFG+jaM05TEGLB33IJhICxbHXI7wTq5NS0=;
	b=1xrWIUKexGvQV9uIkOy/iLZhggRfQhihJqLIcgDgfG37P2kofNyi2b62NnMRuDIdq6Qd
	 YLJcJ2oGihCRHmI4pA2wEZrwFA30thxRrdDoQnC0A4E/XjDSN0zwvhG6VOroOIqWPVTBg
	 prwEYVw9TFpK0qO6pyWS1/wXH00V2k7Oecn5dVZEukIc93YJCI+tVVqD/oEqyWTxbJlRb
	 2pwzvD3hDGYH/kR/1EQA2lpsWNzKdUAsrZguwXXtQE/2YLb2AGhrUd7VnaLaW/63aoK0E
	 CpgeLcPhGYvfvJSuAKg4494tXEa8W9DfJRJmK5xDNM1NzazpgRrHDq5PCnVY7vmX4mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex.ru;
	spf=pass smtp.mailfrom=yandex.ru;
	dkim=pass header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=FTEyqVU+;
	arc=none smtp.remote-ip=93.77.172.69
Received: from forward105e.mail.yandex.net (forward105e.mail.yandex.net [93.77.172.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7493D606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 14:16:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7493D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=FTEyqVU+
Received: from mail-nwsmtp-smtp-production-main-80 (mail-nwsmtp-smtp-production-main-80.yp-c.yandex.net)
	by forward105e.mail.yandex.net (postfix) with ESMTPS id 1B1E5C0175;
	Thu, 24 Dec 2026 17:16:42 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-80 with ESMTPSA id cGiNK6B1CmI0-OlUfCOgF;
	Thu, 24 Dec 2026 17:16:41 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1798121801; bh=FDPQHuV5ZYFG+jaM05TEGLB33IJhICxbHXI7wTq5NS0=;
	h=Message-ID:Date:Cc:Subject:To:From;
	b=FTEyqVU+jfpD6jTZSq3zpWpvKPrac7UA811E6rMZEXwXCaeRNKCMLe0FwEFYU99mF
	 1FjJmHkoXUVbpZX2wy4XQpMlVmFZZf+slLmIjHeW8NhCwiY3IMgz5rAwZdOpm4/wgG
	 SRKkF8/PV/YzR000nPh7C5gIAaSG/fIGqHY7rIfo=
Authentication-Results: mail-nwsmtp-smtp-production-main-80; dkim=pass header.i=@yandex.ru
From: Dmitry Antipov <dmantipov@yandex.ru>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>
Cc: linux-cifs@vger.kernel.org,
	lvc-project@linuxtesting.org,
	Dmitry Antipov <dmantipov@yandex.ru>,
	syzbot+ee68e8ce9c27df02a299@syzkaller.appspotmail.com
Subject: [PATCH v2] smb: client: do not pass uninitialized value to free_rsp_buf()
Date: Thu, 24 Dec 2026 17:16:37 +0300
Message-ID: <20261224141637.434261-1-dmantipov@yandex.ru>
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

In SMB2_negotiate(), 'rsp' may point inside an uninitialized
'rsp_iov' where 'iov_base' member may or may not be initialized
in case of cifs_send_recv() failure. To ensure that free_rsp_buf()
always receives either NULL or valid pointer assigned by the former,
initialize 'rsp_iov' with the convenient '{ NULL, 0 }'.

Reported-by: syzbot+ee68e8ce9c27df02a299@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=ee68e8ce9c27df02a299
Fixes: da502f7df03d ("CIFS: Make SendReceive2() takes resp iov")
Signed-off-by: Dmitry Antipov <dmantipov@yandex.ru>
---
v2: initialize 'rsp_iov' to ensure that free_rsp_buf() always
    sees either NULL or valid data from cifs_send_recv() (Sashiko)
---
 fs/smb/client/smb2pdu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/smb/client/smb2pdu.c b/fs/smb/client/smb2pdu.c
index 4870b8815020..60411c05e126 100644
--- a/fs/smb/client/smb2pdu.c
+++ b/fs/smb/client/smb2pdu.c
@@ -1151,7 +1151,7 @@ SMB2_negotiate(const unsigned int xid,
 	struct smb2_negotiate_req *req;
 	struct smb2_negotiate_rsp *rsp;
 	struct kvec iov[1];
-	struct kvec rsp_iov;
+	struct kvec rsp_iov = { NULL, 0 };
 	int rc;
 	int resp_buftype;
 	int blob_offset, blob_length;
-- 
2.56.1

