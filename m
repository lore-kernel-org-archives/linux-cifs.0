Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795920403;
	b=hQg//TrJCUv75ELKB9lO/EcgjOfgptmpXXLXywXGWiTdLbtca0eWE81AzfNTl68kwKm2
	 ZTz6kslg///ZwsbVWCGeeABWWC7i3UYL5wuQSxFnF32jKuziS0vV/R/V+3HN4NvvNqDSL
	 P4L43FHuU026tJe/Ow/9YtkOyT8gpGOXWPmkIUwtfMq/zYm82R/qo05J5jTI68l8jh400
	 cyvdsyOQ6fUwXzolLQrQR8JW9KUjQvGWIcQH0F2H0gOEWBpg97UlLxaDQE6GFomVJg/11
	 +Z06Jj99SAWvPe4UgN44psorjTWuG3n7u4KGlUjnna1XI2FcW+HYcMeKqQA2q9USwSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795920403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=0eTTsfa7EgX6VUIuZohyKvi9I1BULH9Oj7KUvT0XXvs=;
	b=pOyxHqWU8aUCAonA0h9vA2lvrdSwZ3ZT7Hm4Mk/T2VtVzOnv5QzqIFMwVWBksGe51J8t
	 vgPNve7WuiiMt0+6sM4bsYOj36JTv9DaoByqaKBjZq5MCNCrItJ8LUxnyuk4vA6nI1SAW
	 rKNIrrttt+bSBBB0DYdXpo86CjTpZjx1DA+7eTAygLgnEPLNqdEcgSZQrJ2lBVegFbxP+
	 GKDmGGh4/9ECAkYbktZoW+clw+dX6Dj/tl1B3qSLejE7IVZNagEMyaJN/cbj59rKBDXk9
	 vAYSCcW+TuxB51Mt99g7uBoMuBJUNp2/X/6pzlOC4X1YAPo5XwhSGwok9/xuVTIvLxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TdtbmZod;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A03A606A31C
	for <linux-cifs@vger.kernel.org>; Sun, 29 Nov 2026 02:46:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A03A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TdtbmZod
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f033dc37cfso86565485ad.0
        for <linux-cifs@vger.kernel.org>; Sat, 28 Nov 2026 18:46:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795920402; x=1796525202; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0eTTsfa7EgX6VUIuZohyKvi9I1BULH9Oj7KUvT0XXvs=;
        b=TdtbmZody+1PSw5WoH6jau6AoVlDShv9u2QKKEp1OH58Y55UcWnwpZ7ZMEJtlx2J9q
         rWOyfuuDj6zZm5udmL6zTkdg6ExlsJ1tcxr0p2dL9mE9qgIbDHpKltR8nWiQnDRB6f1f
         FlNeop9MT5Hx5qklkGfl7/bu+sqb0zZ4XxTkhnnJynzjrQiduSfkhQbszlx9cUAu3n5z
         TZZU1s+gYMnFWaHtYUPEAEjMut8qbSleHFSrnRUn0rcJ/H/dN21SdeEZHywws/IDbOue
         V4lO1wzRD7Q7zBjl80/hQe5+4q8u9KpYOxGVVTO6hPSWR5WQ0eVrJvwqLuuF35/4qguR
         dVJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795920402; x=1796525202;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0eTTsfa7EgX6VUIuZohyKvi9I1BULH9Oj7KUvT0XXvs=;
        b=lTWFQMSTpBQuf57k9BK1HLCyiSLk+Qey6PLsGignDXB1Lq7PGRAHho18nqwFf/IWAJ
         dDirOgbWocTQKtbPwgwZEbVmK9o1Zz7dRsWCvaVhp7jk4Cl6Cyxf1krEqCXGYL7HnNrD
         oh1qHBkYUN6tEefaOBSy7K714jtVsRjzOf6WM+2Rr3jaPA620NYlUkVDEEsKATi1iPT6
         RCphHZzgroGlDeMJfNXdCtjJYsBMWeLf+G+PED5C9h2OLkqKSQYvnalV3B78hc1HEYHS
         yBmi/DGbyIWKVHJFlax46yuwWK08HS8eCbjOnKXWUe9FYDZTm3/6iPHf/mzV2zYPyaF7
         6RYg==
X-Forwarded-Encrypted: i=1; AL+hErHZ3sZvlaUNWbNL6Q7b39GbG7sbo0xWrajjkcm13sH8G+EWe9xeTwTHiuyOKBowfdLGyRPfqrzup4qy@vger.kernel.org
X-Gm-Message-State: APuU4Z90DtdfU5kr5+p2Li/YvPsAbLexMhRPS/hQB6o6QEmIHAfXIqtl
	EFf4YEq+5YLX9iN2FXIfZ40bGQmGyxdRlzD8ds0ttkvZsFTppCmODvQt1l7d4QOdt0vGV02CR8J
	KkAv9wxeg0bseGr5KJOK4sQLEXCsUIw==
X-Received: from plfp11.prod.google.com ([2002:a17:902:e74b:b0:2f0:40fe:b59])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:4586:b0:2dd:ad73:5b6d with SMTP id d9443c01a7336-2f03f1452bemr279887715ad.29.1795920402227;
 Sat, 28 Nov 2026 18:46:42 -0800 (PST)
Date: Sun, 29 Nov 2026 02:46:41 +0000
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
Message-ID: <20261129024641.273645-1-zhenwenliang@google.com>
Subject: [PATCH] ksmbd: add a barrier between atomic_dec() and waitqueue_active()
From: Zhenwen Liang <zhenwenliang@google.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, Marios Makassikis <mmakassikis@freebox.fr>, 
	linux-cifs@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

ksmbd_conn_try_dequeue_request() decrements conn->req_running with
atomic_dec() and then calls waitqueue_active() without holding the wait
queue lock. atomic_dec() does not return a value and is unordered, so the
load in waitqueue_active() can be satisfied before the decrement is
visible to other CPUs. The waiter, ksmbd_conn_wait_idle(), adds itself to
req_running_q, sets its task state (a full barrier) and then checks
req_running. The waker can therefore see an empty wait queue while the
waiter still sees the old value of req_running, and the wakeup is lost.

Only requests that are not on the request list, such as SMB2_CANCEL, are
affected: for them the function returns right after the conditional
wake_up(). Requests on the list are woken again by the wake_up_all() at
the end of the function, which takes the wait queue lock.

When the wakeup is lost, the logoff waiter blocks until another request
on the same connection completes or the connection is aborted; if the
client is itself waiting for the logoff reply and sends nothing else, it
stays blocked.

Add smp_mb__after_atomic() between atomic_dec() and waitqueue_active().
The comment on waitqueue_active() in include/linux/wait.h requires a full
barrier here, and the comment on wake_up_var() in kernel/sched/wait_bit.c
names smp_mb__after_atomic() for a condition updated by atomic_dec(). It
pairs with the barrier in set_current_state() in the waiter. On x86 it
compiles to nothing, since atomic_dec() is already fully ordered there.

A litmus test abstracted from a machine-checked witness execution showed
the lost wakeup on arm64 in 145093 of 10^8 runs. The fix was checked
with herd7 on a litmus test derived from the patched code (LKMM and
AArch64 models: forbidden), and the outcome was not observed in 10^8
runs of the patched litmus test on the same machine.

The problem was found, and this patch prepared, with the help of a
formal analysis tool we are developing that uses AI assistance; I have
reviewed the analysis and the patch.

Compile-tested on arm64 (clang) and x86-64 (gcc) with W=1; not
runtime-tested beyond litmus7 runs of litmus tests on arm64 hardware.

Fixes: 43fb7bce8866 ("ksmbd: fix broken transfers when exceeding max simultaneous operations")
Cc: stable@vger.kernel.org
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
 fs/smb/server/connection.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/fs/smb/server/connection.c b/fs/smb/server/connection.c
index 0fcf90b877ae..e3bad5dbf533 100644
--- a/fs/smb/server/connection.c
+++ b/fs/smb/server/connection.c
@@ -373,6 +373,11 @@ void ksmbd_conn_try_dequeue_request(struct ksmbd_work *work)
 	struct ksmbd_conn *conn = work->conn;
 
 	atomic_dec(&conn->req_running);
+	/*
+	 * Order the decrement before the lockless waitqueue_active() check.
+	 * Pairs with the barrier in set_current_state() in the waiter.
+	 */
+	smp_mb__after_atomic();
 	if (waitqueue_active(&conn->req_running_q))
 		wake_up(&conn->req_running_q);
 
-- 
2.56.1.839.g22a8290db9-goog

