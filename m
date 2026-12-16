Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417399;
	b=EckzEqJTe7BWZ1bXyMxPOt8oeLyMe2uiPD/gv2ArnKSnIS7BV/TYljueY35gNbsviocm
	 g7mN9q8/ppF3X/a4kIE32+m6cR4Cn5MucGo5y9kJiCsCJWxqai59hwOOwQbDmHjh6eMX3
	 r7yWrh31vronXpnfTDZ41TzyW5MeLrS5VZKYEmm4GO11eRF1tDj7uN9EH0mrYnVqYIUuv
	 WLXXGYjJrMWWuMQolUl/eeNg9VTaoKSdmJ7C7ghGNxJmo0+QTWFGRGdQK8mif8BjPTzOJ
	 FoNQWyy1KlfP0dA1OJbOiEvYzFedXujPz2OxZbqZmLkdDOYRpvMHHsAdEh0VJB9znnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417399;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+eEc7NnQwHkw7nJYXDpXegUbt8+BiHc8FtkC0YLp8qg=;
	b=h73df8u4+Wz1qxD877wiAYq9iQfPtFetCtmklp5xlhVVs2SBrdpvkx55OeLRsm+PZekn
	 75lC2tcrjnQX01NvJWO9tsWKdnKgIAbTv9Hx143JqEFLlkAfIiGN8YAWQ8dVBlJAd9zcA
	 UopgQRFFMfuxzu1o5taG7/t5lH3Q737KmdBedyPU8XIWkIPJPnFTa+ok9iCeitMBWnqjc
	 4xbg4qEbrvk3iUBbCskUABcGoGawcBXBw9oevOHluZknwrmJioRgTwdCkvLJXtzf9Yr3B
	 4vuiwyd/W4KOf9PZapoJSd/HleAHl7p+I2gQxwTFjg3cETutm82dRtAMY8ft6+JytIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=xhWDzDwW;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28880606A683;
	Wed, 16 Dec 2026 10:36:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28880606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=xhWDzDwW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=+eEc7NnQwHkw7nJYXDpXegUbt8+BiHc8FtkC0YLp8qg=; b=xhWDzDwW5LD+7ni6FkKXMHlfpU
	1mTxxx7XvMzOtxZFbFXfBz8aj58WuTiKrfhUNWcSkw2aBkPcdvGtqiQaSvovI1Ih0Y6XWCYH41qhp
	5HAv5w6c2PyOkpLXv73eJJXyRgP/erhIZWq9+PJOVGbaO2egh8P1Kne1dPyezBB7JlJbV/cf+mB+3
	udv39LRI3ebsQ36nR3BaWKv85cwIiADziBJ9ncHpaH12kyYFMDjOMOnORtNDEhL6P37PN5VdJpFJC
	PCumBzdbcDpROQ0EzfrODdCs9gn5U0B3dn5/rwWIiBtNYNPdbo6izhje5C/bxnVfkY4x3AhUz5G6z
	x0it4jSaT8aktwGGr4QgPf5A+sgs8xRde4DhUvEJzwWzT1e7BfroVdk/hyHXxQFKdo3/UP0cFTPto
	9osmD4cv4FykLhwKxhg6BEKo9WHXqiU2ACj9ovk5CxPjcG1wc3a0WnM/Y2mc3CHNvEpK4DtLTtWzv
	RhKGJf1vIVCgNLynqk1zF5BI;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xdmK0-00000003Wwe-44Re;
	Wed, 16 Dec 2026 10:33:21 +0000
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
Subject: [PATCH v8 22/23] smb: client: don't share a byte between the mid flags
Date: Wed, 16 Dec 2026 11:29:41 +0100
Message-ID: <2e3a9410dfe386bcd0f8a51292a7c38dd8fd8424.1797416283.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797416283.git.metze@samba.org>
References: <cover.1797416283.git.metze@samba.org>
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
index 2ad4f58aa520..bf6d6f697442 100644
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

