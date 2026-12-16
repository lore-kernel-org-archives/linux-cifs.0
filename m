Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454645;
	b=Xx1TCSiH2QjFFtvV1nIQZ2LPDXRQ7T+Fd5gO7xAGIsACzmgcsyaWivOO1Y0dV+1S26jY
	 3jbVSTgnLuG3wUqHzGp1aukUI+U2Tt2AOeFX2lHfWqlHpLVJ5ypNIANIZ3kSUwpBi3Q4Z
	 +JHQa4pjrLm9CYBRUMYAMmMkWU/L83MC+sa3JSE5V2QYUkiGyXItaGwq3leZGjot88Wbk
	 AMmNj6H9VnAFMd6bmfZtPCPzT2kk9qluiemnr6ALysNqutKdw0qG3s46aKI4K0H9f3AaO
	 XKtIPiHbOLH9RAaP6MZp1/P5yvmJL6Zc7La0s1sLB85K6Xgw+5/5kZbV9P2WQQZ8AIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454645;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/RhnlRStp48v0XXd9OefYzjAkJYM8qNXZM2WwwoPVwU=;
	b=PHBCqFQthk3h90lE018OFeJGOscqZge1Uf5gNOEp2VP1Q1M6DbYoKiLFAs/m0hh25oiE
	 q94SVBHOPKYvDF5q8uYrhITqFXkiTMS+Y9XEYLxUQkFV9Eya/e4o2KKo7SUcGdjh2EXmR
	 sKfVI3zgXPvrtx7PJ6Xc9C1BH/K8FzPfGl906bnCCXAPp87ekeIvuPd0wmh9JbyEP1si5
	 V8JWvXgQs6h4/C7FJB/xN4BMgU0R+l8sM1nABz/mVPw1HJej7E4II2AakCsMb4ZIkw2ox
	 4K6Vn/Gtq8bzJOXFP0KfP2CgJ6qCnf6iSrq0LF9UnlsJQFdPhWBIjAzr1dgpGASLaUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b="3DAX/17b";
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38A75606A6A9;
	Wed, 16 Dec 2026 20:57:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38A75606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=3DAX/17b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=/RhnlRStp48v0XXd9OefYzjAkJYM8qNXZM2WwwoPVwU=; b=3DAX/17bfAB1J+5lqYs1npdsEw
	xqTk8+vs6mQW9D+hd+fhTYqJmodKA7KBqM9OQi/R00nv3L6EGtrRKEGTSH8dQcVbryB9VWYESa2xK
	0YxZZrtNgIxyVlm4mYfPK23OLQGHF9+9JcaijxMt7DMqGuBEyDZ2rQCNd2hq8275nw1z480NVeQLF
	5Tj11mmYVfw8/QY8fUJUBG7kNHMWCsDSoyhNJthtAc4olOayP0QLKY1U+J7IPyatdA13oz04yu+Mc
	YSAoQPIMECTIUuQizhjTbukI8TlBxzgFRveIHyd1ezMvasUIc2U6VFa3CbhyqrMAua6fyYBXnzVdX
	+CcDokBMOnv8pkxPfUyUZcOzPe7qoMDPLOdszOmzzUfnSmzY6qu5TzIoG0Wv3NC4ycpdtqgUbeaKH
	XeA5y4m/GcQmliCkKl7kXvktz+q0jsgc1IpZ6A8xiXJtdqAbalHE3y1f17XpbqtuLvWdZnH1a9JP9
	qFBDaGn9lrCsqC0HBt6B0h3C;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xdw3q-00000003pRI-0Oik;
	Wed, 16 Dec 2026 20:57:18 +0000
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
	Enzo Matsumiya <ematsumiya@suse.de>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v9 23/24] smb: client: don't share a byte between the mid flags
Date: Wed, 16 Dec 2026 21:54:15 +0100
Message-ID: <684cf4e0f48bd9de5478224023b2017fd12eca84.1797453368.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797453367.git.metze@samba.org>
References: <cover.1797453367.git.metze@samba.org>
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
Cc: Enzo Matsumiya <ematsumiya@suse.de>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Cc: linux-kernel@vger.kernel.org
Signed-off-by: Stefan Metzmacher <metze@samba.org>
---
 fs/smb/client/cifsglob.h | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/fs/smb/client/cifsglob.h b/fs/smb/client/cifsglob.h
index 7a51e1277cea..78bcd3526590 100644
--- a/fs/smb/client/cifsglob.h
+++ b/fs/smb/client/cifsglob.h
@@ -1779,12 +1779,17 @@ struct mid_q_entry {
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

