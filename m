Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797018043;
	b=4oJcdL40YXt8FEhS3ttvZGErHRpbQQmdLr5AqEQVIBywrd9Aus2iHjpjE3gC8osgPIVV
	 UdR9bjLUzxOl9yuxiHJMH2l72R1YpWBBAYcCIpksA06x1HdT1f7urWTEppZPPBrW+s+vu
	 jiVYCQIwEEOg4IpqwU+8euk4Mt7J9dp4D7wXtUtgRT9EzTvKrV78B2dTpYjgERAMgiO7J
	 lSAg1XU1l/pvUDG8oLACFKlJuAfo9vIcGOdBKlrEncatvrW5dEdA1kTpbEm2wq7nFS78O
	 8LBHF++/wW58NxZ+5yRGvOR7MFTGrzFK57A+wMwkE+oXqA9SHi/4u1dBHimGREVLKlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018043;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZWjswxzj+qrr/hIl2H8vMi/1xCGLwSevUEJvNpY2Zts=;
	b=hTfrD16YEplgPQnYNy5oXFoROtJyFfKSCIxXkPpOsgoEjVkPP2FDX+ratpGUVeAA4S7z
	 IBOVk0K7rBA59YZjFgTrJAQW9BCQXvvm0181/ZSv8vSX0KJrv5JtbYPLidExwdDDrXDfv
	 +GgL9y1tmVWGh8IziZP/qMstYkq6qHdYjAqf65IdjFTJuoY28arD+y9W+BYkfM6dIQL3o
	 MnrDUOe25qfYh2PlxT4H1nskkEBWlVwgkQ+gOiua3pC6CjEy4EmlUAsHoTX4jABDNlr+V
	 +fAngg3k/XPHritxqdSIcbRmEqKy+jwFfyioUkefEy4odb8ZSwlwc5bH/hZMwScd9TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=qhaxuTDq;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24D6E606A31A;
	Fri, 11 Dec 2026 19:40:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24D6E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=qhaxuTDq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=ZWjswxzj+qrr/hIl2H8vMi/1xCGLwSevUEJvNpY2Zts=; b=qhaxuTDq+a6PQdIjbzoF/Mqi1f
	2Kwt6zuE/7ywF7KJExkGNDOTLDc35RzlPGJhAef5UUjfQ3upjpjXSgayLyBumGfzG024v5Jim7tht
	AsH7eoQhTAN66fQRTf9KdPj8F0caq1ENZHUL1J902/RZ0jyjKzzDwhsFD6tVScs9M8LjGZ6L0N6I1
	h3ihfluEH27p3a35XCkic6Y8QrzYQGwcJgusjELN0DMBayEF7tK3JKptyzEOupXk4IJJ1i/xm7Xx4
	zq2yo0XzrKMdZ1yGrjbOfsWC/syYqZkxtPyjd1KMKruxzN+JBzILMakyUpunMAACMkXH1bf19JBdu
	3B2nL7reAqje+LdhWS0qs5C6Ef+aL/mqP0Bxm+zdX76jOcAkhFlk1tmaorbDQ2pc5bCHpBs7mkP0P
	y4aAD1acO2tjMpcpYHxyB/pg5okGoHi+9XImiBmDJGvD2v+YIR8YDf1VhMo7vnrJSi5DsnD7g2LPJ
	eqnxI0D5y7dJotDloyrLGYUR;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xc6Ts-00000002HzI-0Pd5;
	Fri, 11 Dec 2026 19:40:36 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Cc: metze@samba.org,
	stable@vger.kernel.org,
	Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	Wang Zhaolong <wangzhaolong3@outlook.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 19/19] smb: client: don't share a byte between the mid flags
Date: Fri, 11 Dec 2026 20:38:17 +0100
Message-ID: <2148b6b38be4ad1cf140269efc2b2b0f8349b49a.1797017646.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797017646.git.metze@samba.org>
References: <cover.1797017646.git.metze@samba.org>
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

The flags of struct mid_q_entry are bitfields, which share one byte,
but they are written under different locks: wait_cancelled under
mid_lock, deleted_from_q under mid_queue_lock, large_buf, multiRsp,
multiEnd and decrypted by the demultiplex thread or the decrypt offload
work without a lock. Each write is a read-modify-write of the whole
byte, so a concurrent write of another flag can be lost, e.g. when a
request is interrupted while the connection is reconnected:

CPU0                              cifsd
__compound_send_recv()
  wait_for_response() interrupted
  spin_lock(&mid->mid_lock)
  load byte (deleted_from_q=0)
                                  cifs_abort_connection()
                                    spin_lock(&server->mid_queue_lock)
                                    list_move(&mid->qhead, &retry_list)
                                    mid->deleted_from_q = true
  store byte (wait_cancelled=1,
              deleted_from_q=0)
  spin_unlock(&mid->mid_lock)
  delete_mid()
    list_del_init(&mid->qhead)    <-- removes it from retry_list,
                                      which cifsd walks without a lock

Or a lost large_buf lets __release_mid() free a large response buffer
as a small one, a lost wait_cancelled skips handle_cancelled_mid(),
which leaks the handle of a cancelled open on the server.

Use plain bools, which are written separately.

Fixes: 3fd8ec2fc93b ("smb: client: smb: client: eliminate mid_flags field")
Fixes: e3835731e169 ("smb: client: fix mid_q_entry memleak leak with per-mid locking")
Cc: stable@vger.kernel.org
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>
Cc: Shyam Prasad N <sprasad@microsoft.com>
Cc: Tom Talpey <tom@talpey.com>
Cc: Bharath SM <bharathsm@microsoft.com>
Cc: Wang Zhaolong <wangzhaolong3@outlook.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Cc: linux-kernel@vger.kernel.org
Signed-off-by: Stefan Metzmacher <metze@samba.org>
---
 fs/smb/client/cifsglob.h | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/fs/smb/client/cifsglob.h b/fs/smb/client/cifsglob.h
index c9d6fe90a3a1..438c63a938d5 100644
--- a/fs/smb/client/cifsglob.h
+++ b/fs/smb/client/cifsglob.h
@@ -1781,12 +1781,17 @@ struct mid_q_entry {
 	spinlock_t mid_lock;
 	/* got an interim response, under mid_queue_lock */
 	bool interim_received;
-	bool wait_cancelled:1;  /* Cancelled while waiting for response */
-	bool deleted_from_q:1;  /* Whether Mid has been dequeued frem pending_mid_q */
-	bool large_buf:1;	/* if valid response, is pointer to large buf */
-	bool multiRsp:1;	/* multiple trans2 responses for one request  */
-	bool multiEnd:1;	/* both received */
-	bool decrypted:1;	/* decrypted entry */
+	/*
+	 * No bitfields, they are written under different locks or
+	 * none, a read-modify-write of a shared byte could lose the
+	 * update of another one.
+	 */
+	bool wait_cancelled;	/* Cancelled while waiting for response */
+	bool deleted_from_q;	/* Whether Mid has been dequeued from pending_mid_q */
+	bool large_buf;		/* if valid response, is pointer to large buf */
+	bool multiRsp;		/* multiple trans2 responses for one request  */
+	bool multiEnd;		/* both received */
+	bool decrypted;		/* decrypted entry */
 };
 
 struct close_cancelled_open {
-- 
2.43.0

