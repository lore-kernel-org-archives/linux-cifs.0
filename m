Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042483;
	b=WswwzUzA/cvaaKnJJsafkJxRAWR0uNmoPqlQFMs9tfOU0InhdFdrlH7z4PB8sgoX+ter
	 pHxRre5l05lmZ/G3Ub9ipXbsr+tWdqBLpPGoSJshzJetYxvtooA0m5Gr3PYUsZvRIrAh+
	 6d6pfa7a2gLAhvA5RvcHrUgVWEgvipPxPMYEuQb7AXb0uVxfs+WeiGPycTQSibclgh91o
	 j+xJBPuulg5y1GHXfIIKEwx0O71R8ARKccebpGkaYe2gZNDddthY624prNqXQ3X44yD97
	 QmhH0P2mv8wypIV0/53g/DYbioZugXLrRzUvYmyaJAYZOGmmod1QY9w4b8gDCQp59vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PsI9UpyuBB9f7ig01AWpDn608C19Sml+w/gj9nzIpFE=;
	b=rxm/djMs9s+ljFtiQpoQ4HFehvzKgHT84mhS7IyHBHpxpDX1IqTo06LYGjqnbhKQ7ml8
	 T0Q9se+CaEPPiKJOLhO83e76B9E6r0FA35Lp2X7qP6M0kyx5HS3y8or9oUPS6+xkPcs4l
	 KB7GAdoe/pieUDgGCe0T+jwFqYVhgoZZ/DhYLFWJe0vSmnJzWsAERGPARBwNwspwRMNEE
	 kFI+D7IBPjod27N3WZGKUmKy2RZIYnrm2ZF3Hm3Oo94zkfPJZf+RPC+3NQqeXPcm7fwpt
	 2Gy6piS2/OAQf1Hh/nrpDXeMu2eBHaHeKZprUpzgVBstiDKAw/HwD2z0WzbByjwTlnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xB6Zkv4q;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E453A606A31A
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 16:14:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E453A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xB6Zkv4q
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8f2384e6587so898160b3a.1
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 08:14:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798042482; x=1798647282; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PsI9UpyuBB9f7ig01AWpDn608C19Sml+w/gj9nzIpFE=;
        b=xB6Zkv4q/2G5gtCSnYmz8n+BA+vG8p9vHl27bwOUD9ZYrQYGNR+ZFfIooG9RzeR0n5
         5VxETLHHDO5rY0GT9kVSPx2sJVoFLLV9zucVF+vXKIEHCxz4dgY4ncK+GJkSU4uqwFDu
         Gupm7ISiHC0cg8fPBFqPjxyueOT1CgrUA+j1QIQ/4lX2nUXJM+Lnn2x63zZ1brtI2Fhk
         UVQwyNfBMz3giP8zQ9q4AnDeaQr9KtSwr/MOjXAp1WOAFJWEiwiQ4MG9fzTUYQylOhz9
         yhXotPv00Elf9eISpj039/3GE2uA9U4BgfzsFDvkCnMXePVHR6XOcmUYij73npbX+lTo
         2vBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798042482; x=1798647282;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PsI9UpyuBB9f7ig01AWpDn608C19Sml+w/gj9nzIpFE=;
        b=SM5tsjT+8vFhK6L8IPWdnl4BPiMOXMR/FAsjf1MI24m6mS55k9DGLqhdW8OJ9Ogy8c
         /YK6aR4tAwTFwhnSfrLGme2qGZHBUNyAsln1dyqwsBuEA8KHpE13jGq8gA7o9rQYYFgC
         ZhPEk3N3T3fND2fhIPqhZAZPEffNXZeDIQTKMyWjGJ1wAouidIyVOXR7RpkmNXjegky5
         /Z9t/bcLTqsbyRvydQfdvb/tq8S0OipxR0myLI9zm6dfmLGlTM0ifNQlcRP8wv0dcags
         WIqkLtDiKnTU5hapcQ918i1MNcuG4rNJuUkCfMTTgTEQTFmJAiUBNsdJEgrozwckCxZG
         Zpjg==
X-Forwarded-Encrypted: i=1; AL+hErEdv+Ppno0a8oLs9fIMIMKyWmbUld70/xpNmj2wlY4zZxJnTWCXZoaA6YBEO4GCkSE/lq69b00NREW8@vger.kernel.org
X-Gm-Message-State: AB4q+uFv0I5vZaRtP22fTTbXc3AOiZo/brFRrxDHiBF+drMGNR7oXhm1
	LitTKYWvJvJizhl4WyF+ECpqiq0l+ztqffnrHpUJ29aK6H/ZNh7fvtJJB20Y5vLg
X-Gm-Gg: AZFdTZfKUqkq5YuyYjkM/O1xJr+qynNsoi51WOMrEwZUsF11K0e97UuyMuoCs0okXLQ
	5LgCOIFNu1hRv258cDDXvPo5MhaiGD9i4dBL5QvAcQ7dozoSDwxBmu523wii8TDmsyh9aqKTHf2
	u7+I7l33rl4Ze5I26oqaKs33swrHYA/CBNbI2FA9UTUg9fD8gRp+AHhDvMkg1Q3e1A+ReKNKuSc
	EtA/+rFNh4cXpRdUJSbE6MwVsyz0uMQLrxOTgSbid3tBNBetsBWqFmyE5K7BlGQe+uqgTTe+09k
	viu3JWzDxN3cYf32ipPnJ74XoxdKjTkPd1O6i+N7+9C7h9bGnYLh7RVAdQzp8R6vZ5IYPAfogkr
	gsS1fWYtti5DtJT/r66rEKPBl7q4EIbzG1tZEIGRRkuWSn4UW2QqyUFG9antg0gsN1PThJ62pFY
	Xb3cD9sq3lbJZdaCZTcliU7wHp4XcsujHAT5Kcs/s7a1Sb+aj0xig2aT0E7GOhv2uH4dhpbFqfh
	qh9Y2DRmZFO5V9baYvGpDY9VPjqLhsEyPYpCmVo7wV6udcw94Ka2QPD0i5rVRKa5U2PipuJq/q+
	9Us7fg2LFKEh7V2c2SAhBRHBKxeApok/8cFKoTRmVDa3pYRdoXT4FD8Vs1H+vP+Ni9h3dNPYcz8
	=
X-Received: by 2002:a05:6a00:4219:b0:8e2:1c28:59b4 with SMTP id d2e1a72fcca58-8f274de9b80mr5105032b3a.28.1798042482045;
        Wed, 23 Dec 2026 08:14:42 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fbafsm11285180b3a.53.2026.12.23.08.14.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 08:14:41 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH] ksmbd: do not break caller's own write oplock or lease
Date: Thu, 24 Dec 2026 00:14:37 +0800
Message-ID: <20261223161437.2826668-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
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

Unlike __smb_break_all_levII_oplock(), which skips any lease matching
the requesting open's (ClientGUID, lease_key),
smb_break_all_write_oplock() calls oplock_break() on the first
oplock_info in fp->f_ci->m_op_list whenever it is at batch or
exclusive level, without checking whether it belongs to fp itself or
shares fp's lease.

When a client holds a write lease across more than one open on the same
file (for example, a second open with a different access mode, so
ci->op_count > 1) and caches a byte-range lock, a conflicting open from
another client triggers a lease break.  Before sending the Lease Break
Acknowledgment, the Linux SMB client pushes its cached mandatory locks
via SMB2_LOCK (cifs_oplock_break() -> smb2_push_mandatory_locks() ->
smb2_lockv()).  ksmbd's smb2_lock() sees op_count > 1, calls
smb_break_all_oplock(work, fp) -> smb_break_all_write_oplock(), hits
the client's own pending lease break, and blocks in
oplock_break_pending() for the full 35-second OPLOCK_WAIT_TIME waiting
for the acknowledgment that the client cannot send until SMB2_LOCK
completes.

Reproduced on v7.4-rc5+ (d14d00a5fea1, KASAN, no out-of-tree modules
loaded, with runtime-disabled local tracing hooks) with a Linux SMB3
client and ksmbd server:

  Client (kworker/0:1+cifsoplockd):
   wait_for_response+0x1bd/0x330
   compound_send_recv+0x13a1/0x2d90
   cifs_send_recv+0x47/0x60
   smb2_lockv+0x993/0x1a20
   smb2_push_mandatory_locks+0x683/0xa90
   cifs_oplock_break+0xccf/0x15c0

  Server (kworker/0:2+ksmbd-io):
   oplock_break_pending+0x1ec/0x650
   oplock_break+0x2a5/0x15e0
   smb_break_all_oplock+0x250/0x3d0
   smb2_lock+0x33f9/0x5180

Skip breaking brk_opinfo in smb_break_all_write_oplock() when it is the
requesting file's own oplock_info or shares the same (ClientGUID,
lease_key), matching __smb_break_all_levII_oplock().  The comparison
is done under ci->m_lock, which compare_guid_key() requires for
reading opinfo->conn.  Open-time truncation callers (where
fp->f_opinfo is still NULL) are unaffected.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 fs/smb/server/oplock.c | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/fs/smb/server/oplock.c b/fs/smb/server/oplock.c
index d66baf0a8..a3661ab59 100644
--- a/fs/smb/server/oplock.c
+++ b/fs/smb/server/oplock.c
@@ -2073,7 +2073,7 @@ int smb_grant_oplock(struct ksmbd_work *work, int req_op_level, u64 pid,
 static bool smb_break_all_write_oplock(struct ksmbd_work *work,
 				       struct ksmbd_file *fp, int is_trunc)
 {
-	struct oplock_info *brk_opinfo;
+	struct oplock_info *brk_opinfo, *op;
 	bool sent_break = false;
 
 	brk_opinfo = opinfo_get_list(fp->f_ci, NULL, NULL);
@@ -2085,6 +2085,25 @@ static bool smb_break_all_write_oplock(struct ksmbd_work *work,
 		return false;
 	}
 
+	op = opinfo_get(fp);
+	if (op) {
+		bool same_owner;
+
+		/* compare_guid_key() needs ci->m_lock to read brk_opinfo->conn */
+		down_read(&fp->f_ci->m_lock);
+		same_owner = brk_opinfo == op ||
+			(op->is_lease && brk_opinfo->is_lease &&
+			 compare_guid_key(brk_opinfo, work->conn->ClientGUID,
+					  op->o_lease->lease_key));
+		up_read(&fp->f_ci->m_lock);
+
+		opinfo_put(op);
+		if (same_owner) {
+			opinfo_put(brk_opinfo);
+			return false;
+		}
+	}
+
 	brk_opinfo->open_trunc = is_trunc;
 	oplock_break(brk_opinfo, fp->f_ci, SMB2_OPLOCK_LEVEL_II, work, false, false);
 	sent_break = true;

base-commit: 14be9d75aaada119c6bf73595816040417a742dc
-- 
2.49.0

