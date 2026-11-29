Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795920416;
	b=BaQGvdaHOSKHRN8LRQA7237k4UWzSf3Sft/oYIdVqZgdThkXSmHkInfqvQnlxB9kvyP8
	 biB0i8jKMVpPR8N5BzTma4OnOcsy1JXez+or0i+fxyBJWKnaq+OpoQl4gWWx0UId2l/n+
	 u9bewRa/fB8aqK4ytl8w9ruzxY2ds05shLCPfpnxRBPxSiaP99Oid0zfWbSj2CjwpLrDh
	 TpD6LgKkwCi4Y3ysrey7gGYR7IxX1BwRDKWXEnZGRJygnKTZ/ZRMuBfD3E4KTugZQHE/b
	 EZn7dW3PUcgSQHSbW3/nE5JpL44lMf78WGtYzkgxFBzhQVpx/dHDs3HkXewz6n96HUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795920416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=m7PnjrdlHDPOzX/tzLpce+PODel8QD0xh/YmWOAjkz0=;
	b=wrHnix4GNaf2yQWHFvSIu1OldesPMrW5uRP1jTRFDhDgBnJDYr29KX2Khy9KX5whwmPR
	 xnUjnI7ZwYYSekEpI5JctAqqopt7sQfnqUoHpoQkMkmyCoD3XtRRD1I76odiXOAcNZ/A2
	 rljxp48U0hPNurRbt4XLjxBWGjdd//Clg5uitfPRo3wLqC6Jno1K/JADSdHGUp3/+4Wzz
	 uX0gq+r2Z41McFzzqtM9l0tjzqzMN/sfR+baAPH2vvsQNvO01Hf0ZXlBMnFx3L+vsSAer
	 TJicBt8dc42ak2eP+3Zeuocpf/KiLkF/CU7PhuWETDyMgYLOIkMKz3UzGhxj9Ku39xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ebkLNYWU;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0C95606A323
	for <linux-cifs@vger.kernel.org>; Sun, 29 Nov 2026 02:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0C95606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ebkLNYWU
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b42ebf632cso6780174a91.2
        for <linux-cifs@vger.kernel.org>; Sat, 28 Nov 2026 18:46:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795920415; x=1796525215; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m7PnjrdlHDPOzX/tzLpce+PODel8QD0xh/YmWOAjkz0=;
        b=ebkLNYWUau4kYBZSLX889KpwyVu6leWOW1N3Wf3nWaJt7Y2WqbLL6lFr9K1/5+SKCK
         EyU4ngsvngsrX0MoGIkpz+RxROJY08cVg4nhFgKbo7YsUDycchtZE1tDiug0e55rTraK
         vLsQ9uRr4fYggRZXTjky8WY9pNfjAm6YPVeNV9rikAX/IkNxln2UOV5vIvx08dbleVeF
         1DwdYpnCmBL0jT7v8nPc/nsuHDMd9MOY6q5PxKFgGUJOJquG//HMbRDGwe8Z6HlvI1u/
         lG9q0dx7fry1d7sAAt2IDCGMSPLbBqoa2LTxJtHppRd0i68a6tn5ZTe0lEIWqaxGopTB
         sKCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795920415; x=1796525215;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m7PnjrdlHDPOzX/tzLpce+PODel8QD0xh/YmWOAjkz0=;
        b=BE+e3qYvqz5Yi3tXzS9adXJEZSit6NSjVcW5hrYbExKD39gl0xoo5ktaLoWkw5CSGo
         kPetWnjCZws08OJMw9pYDnxMJu/a5VExuvtkc9GUox05N7KfmeQJ9Ic7ztbkql7ZxBOB
         Qepi+vvIKWFlKZsag0ouNT/0HP/bghW5qKdT4jDA6BpNcwLPMbyPdGVK3K2JWx+dsxXn
         AL7L1GPwmRe6BI7F1iP5ZtxEU7QUTCWFEHLJTj+eNFQMFSBLyj9N+3p2kifuK+412gU9
         cMSZepWvcEJF20jN2Aw5jwXcQAnvnF4GB2qpxMq5J71zgiqe6Pe2QJF6uYpicNyRTyQs
         QxpA==
X-Forwarded-Encrypted: i=1; AL+hErEcuOX1zAJMeShjvM7Rw7HepXfZQMUQS6CnDcth42ayMHtV85sfNWgfA4OCgYPABVsfvZp3qAq/c9Q2@vger.kernel.org
X-Gm-Message-State: APuU4Z9HzbcSkqS5RfG5MmwAKqGZ/3Xd5gHqmxvq4042JydT3/SBGqzi
	bt1yhvyFG4/OT/AUNsCjsSC4ZedZ2TIcHYzrakp7mBS6RU9ZMBhfatLc6I0Frj7KEMAamzJDdiO
	dlDxDRVSSIQAghZXOM1SiSdBsX54m5w==
X-Received: from pjv12.prod.google.com ([2002:a17:90b:564c:b0:3b3:ada0:c008])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:268f:b0:3b3:afdc:2e5 with SMTP id 98e67ed59e1d1-3b41c9cf56bmr23179618a91.30.1795920414741;
 Sat, 28 Nov 2026 18:46:54 -0800 (PST)
Date: Sun, 29 Nov 2026 02:46:54 +0000
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261129024654.276556-1-zhenwenliang@google.com>
Subject: [PATCH] smb: client: use clear_and_wake_up_bit() for the inode flag bits
From: Zhenwen Liang <zhenwenliang@google.com>
To: Paulo Alcantara <pc@manguebit.org>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>, Shyam Prasad N <sprasad@microsoft.com>, 
	Tom Talpey <tom@talpey.com>, Bharath SM <bharathsm@microsoft.com>, NeilBrown <neil@brown.name>, 
	linux-cifs@vger.kernel.org, samba-technical@lists.samba.org
Content-Type: text/plain; charset="UTF-8"

cifs_done_oplock_break() clears CIFS_INODE_PENDING_OPLOCK_BREAK with
clear_bit() and then calls wake_up_bit(). clear_bit() does not return a
value and is unordered, and wake_up_bit() checks for waiters with a
lockless waitqueue_active(). The comment on wake_up_bit() requires a full
barrier after the bit is cleared and before wake_up_bit() is called; the
comment on waitqueue_active() explains why: without it, the
waitqueue_active() load can be satisfied before the cleared bit is
visible. The waiter, wait_on_bit() in cifs_get_writer(), adds itself to
the wait queue, sets its task state (a full barrier) and then tests the
bit. The waker can therefore see an empty wait queue while the waiter
still sees the bit set, and the wakeup is lost. The writer then sleeps in
TASK_KILLABLE, with no timeout, until it gets a fatal signal or until
another oplock break completes on the inode.

cifs_get_writer() and cifs_put_writer() clear and wake
CIFS_INODE_PENDING_WRITERS in the same way, for the wait_on_bit() in
cifs_oplock_break(). Holding writers_lock does not help there, because
the waiter does not take it.

Use clear_and_wake_up_bit(), which is clear_bit_unlock(), then
smp_mb__after_atomic(), then wake_up_bit(). This also makes the clear a
release operation, which pairs with the acquire semantics of a
successful wait_on_bit().

A 2024 RFC series converted these three sites in "[PATCH 9/9] Use
clear_and_wake_up_bit() where appropriate." (link below), but that patch
was dropped from later versions of the series; this completes the change
from that RFC that was not merged.

The outcome is allowed by the Linux kernel memory model for a litmus test
derived from the code, and by the AArch64 and PPC models for a litmus
test of the same pattern. The fix was checked with herd7 on these litmus
tests with the barrier added (LKMM, AArch64, PPC models: forbidden).

The problem was found, and this patch prepared, with the help of a
formal analysis tool we are developing that uses AI assistance; I have
reviewed the analysis and the patch.

Compile-tested on arm64 (clang) and x86-64 (gcc) with W=1; not
runtime-tested.

The three sites date from 2014; maintainers may want this change for
stable.

Fixes: c11f1df5003d ("cifs: Wait for writebacks to complete before attempting write.")
Link: https://lore.kernel.org/all/20240819053605.11706-10-neilb@suse.de/
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
 fs/smb/client/misc.c | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/fs/smb/client/misc.c b/fs/smb/client/misc.c
index a8f4c8644562..d36799b6fc5a 100644
--- a/fs/smb/client/misc.c
+++ b/fs/smb/client/misc.c
@@ -338,8 +338,8 @@ start:
 	if (test_bit(CIFS_INODE_PENDING_OPLOCK_BREAK, &cinode->flags)) {
 		cinode->writers--;
 		if (cinode->writers == 0) {
-			clear_bit(CIFS_INODE_PENDING_WRITERS, &cinode->flags);
-			wake_up_bit(&cinode->flags, CIFS_INODE_PENDING_WRITERS);
+			clear_and_wake_up_bit(CIFS_INODE_PENDING_WRITERS,
+					      &cinode->flags);
 		}
 		spin_unlock(&cinode->writers_lock);
 		goto start;
@@ -352,10 +352,9 @@ void cifs_put_writer(struct cifsInodeInfo *cinode)
 {
 	spin_lock(&cinode->writers_lock);
 	cinode->writers--;
-	if (cinode->writers == 0) {
-		clear_bit(CIFS_INODE_PENDING_WRITERS, &cinode->flags);
-		wake_up_bit(&cinode->flags, CIFS_INODE_PENDING_WRITERS);
-	}
+	if (cinode->writers == 0)
+		clear_and_wake_up_bit(CIFS_INODE_PENDING_WRITERS,
+				      &cinode->flags);
 	spin_unlock(&cinode->writers_lock);
 }
 
@@ -389,8 +388,7 @@ void cifs_queue_oplock_break(struct cifsFileInfo *cfile)
 
 void cifs_done_oplock_break(struct cifsInodeInfo *cinode)
 {
-	clear_bit(CIFS_INODE_PENDING_OPLOCK_BREAK, &cinode->flags);
-	wake_up_bit(&cinode->flags, CIFS_INODE_PENDING_OPLOCK_BREAK);
+	clear_and_wake_up_bit(CIFS_INODE_PENDING_OPLOCK_BREAK, &cinode->flags);
 }
 
 bool
-- 
2.56.1.839.g22a8290db9-goog

