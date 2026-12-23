Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042489;
	b=qNJifzNZKW4tiyQvfv7S2VOB8yueivTS8vD1bW9W/US8PEn//3/AOVyvAOD4quTjaiR2
	 geFigvD2BcwGTiN7d2lvtSI5NYLEmPKS1MfqK/iroB+oQyJVCJR4275r6s8sq0lfHiCyP
	 1c58pBnIzR1QjH0NX1FXn6hCvxr3pbD5ynnUjzenpUXdEb3sUI4BMEuTrmM/kWAMEPpGQ
	 8/bbXpUyDf981fBhjfmADdEvFr5X7u+JZGJ2AQHnktnSZU7IhgHiEe3NbcOarGVcKzqfE
	 NZ5+HrFYh29aREBaeughqzfT6HQyd+RwMkbA32/u7sJXYY0S5/9niSxEFEOg/QA5INw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FmY3nrn8Mzjamz4e6dihpn6Qn/2BizCqXDQhYf6dFvg=;
	b=5EEZvpgIT+7Iy3kDwn579vSj5zuFZelFfsADC1EjANzEnno754sxYfmbDMv5TDKM3GNq
	 xV3zfNAyOMAN9hptt+UtHxFJAEq56q3IexWf737m68GdzsNxtEeE0kz7DMaDNIgyNk0Mc
	 xeiyFxV3w6OtwHbszM/Y4xt4GjrET6A8+CvMX+VTDomJQTB9V60PdKrbo3FbeENNsLETu
	 KvAFdp4XzIr2pW5a2+oXR4TyV9we+pJoO0+t34mG8rQYF/IL9BiweNHOhc/JSCSkpDkjY
	 2siHKjZRiR1rFJybo8MW77WqDaW9mFIXiKv94JFIOtH4G8LoRfsJiN3XOGwsV3uhq4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JovBlxmD;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 331EF606A33E
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 16:14:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 331EF606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JovBlxmD
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso1388611a12.2
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 08:14:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798042488; x=1798647288; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FmY3nrn8Mzjamz4e6dihpn6Qn/2BizCqXDQhYf6dFvg=;
        b=JovBlxmDBQD/sEXyuJgo59ibBFcUl/FwKTtyZ39ItKaqVugtKEpHlhRf5txLGG1Ft8
         cslPT66Sucvabp/FYLnH21vKEtx/v80TkEdoeoO951UX3rPd1DnVc+rJMkWvgPJigedS
         xttJdnmdyybxAO1Pdl1yIFr+xcg7fuG0rVzEFOf3HCgw0+fBlZMqUKIb7RlbOpVwMwb+
         OBdsgxZoFrtbO4X2DN5kg1Ed1ujGllBH128yYpUMbCw4mAh1cVNTZi/siKhho+vbjk+x
         Uu5JnQ1LWTmb+whipc8vpu+mojlYQPeRcxI9iUPP+Uezh6XpT228DWRt1hXmk21IDga2
         Gswg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798042488; x=1798647288;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FmY3nrn8Mzjamz4e6dihpn6Qn/2BizCqXDQhYf6dFvg=;
        b=VegG48d/nECfM6iiL4yLyXkSVoaUkRTSST3szhJxNzZZWF10DuJ/ON1I43nVcxR2k1
         bascv+bZscBiABTm66+GndEDGO9tT8twYsLaqRqWy2dI/CLRnXrt80QIapVtfvVTQfLr
         cCdVU1e2ZQaQL/8T3wSDbf2oCv8HnwufQlAgOHlMV0+WB/rlVgmF+qalQgOzYDEWFfB9
         geqIfIU+9pmlsLjtIUdWlriLa2eSJT5dmmKPKkFNjN+bCocZSRgeNELF32WCcM+yJ60m
         AqGHcya9ylfLy9EGl3Dl37ef7lmp8AkTjoXtFcAcqcSqif2K2L4IoABXgBORiMCLebht
         T+5A==
X-Forwarded-Encrypted: i=1; AL+hErFNrc+8MmCOUTUX7CIJPGIn3x3+9vrDc2o09J/I+HmjPVFBSxSQa1+MbaYojX5hpx4SrzgDK7qgcR1g@vger.kernel.org
X-Gm-Message-State: AB4q+uHsh5gR4VflVsPGJhMoKolT/khC9e9+6Zh6sQ6nsYO7EX5Lq31r
	ah1Iw0rWyH8FUrfJ8jg6VeIfc0Tzi56fECwi0WGUMjvBKT0xqMBZcpKJ
X-Gm-Gg: AZFdTZdvZLQmiszb9EZOPkGsWZVjPxvo48jGdUjVu49Exbt+0IxADCVYKxUfpCYNpDG
	PrAZrs9bj2FkXp52/uHq6tLWjvFYSbgOcx9ljKDj+QDP9nHproqBYr6BhU9yGO42d6Yl4guxhTG
	MEQ3e5Iwpgc4RUavCZMPLWocmwB6xrEqjWP0PCL1F70k8ft4zfeFJ56Q7DFS89mZruK5+wrRGTk
	to6Ol7EdIK5VyL55Du3NAjEwG46uCg+NOitilYQ423dHAK6Tdq+/Ll57w3+YSXVfL8mPloBJbKx
	NZIQpAwNc51Ucs/FjDnrtun8EW6NquLQbJ/tXJ/MOlcKNaZW0JlnTSQRdifkSJ0Sy1dpNJIt/9/
	0ke57uQG1xugSNrfBbs2y7Im49esqcA58ipxGZvNRqABVH4mDD3x9rislb7/Zu+I+BGsEa7TPB1
	Wh3nFJp3PpANR9gMWf/NBQE/I52gCXFt4Da7A5DXuFwtSfbOSCUX0Yhw632FPuaeloB/eGL7ZtN
	ZIA8ybZ2xYvIE2QoIzca6hdKiHMO3xb6qeYMfUd6AHYoc59lg1YXPlM0mGSXanCJzKbEjRtY6Rx
	dr0nP91wtbQEWcVnFZVqtm1ctKIeMqeF7Iem5roQPpuPFg70TFJJMfHXRRlDy1FzTkSFjx+3yz8
	=
X-Received: by 2002:a17:90b:4403:b0:3b9:c279:8b64 with SMTP id 98e67ed59e1d1-3bbbb7c79cbmr5327650a91.50.1798042488267;
        Wed, 23 Dec 2026 08:14:48 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fba4sm11307381b3a.55.2026.12.23.08.14.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 08:14:48 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH] ksmbd: allow overlapping shared locks in a single SMB2_LOCK request
Date: Thu, 24 Dec 2026 00:14:44 +0800
Message-ID: <20261223161444.2826706-1-zong.carry@gmail.com>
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

In smb2_lock(), the per-request conflict check rejects a lock element
whose range lies within the range of an earlier non-unlock element of
the same request with -EINVAL (STATUS_INVALID_PARAMETER, "conflict two
locks in one request"), even when both elements are shared locks
(SMB2_LOCKFLAG_SHARED / F_RDLCK).

Shared byte-range locks do not conflict with each other under the
MS-FSA byte-range lock rules (section 2.1.4.10), and
ksmbd_file_lock_check() already permits overlapping shared locks when
submitted in separate SMB2_LOCK requests.  Rejecting batched shared
locks breaks clients that push multiple shared locks in a single
SMB2_LOCK request on lease break (for example, two processes sharing an
open file or repeated shared locks pushed via
smb2_push_mand_fdlocks()), causing the entire lock batch to fail and
leaving no locks held on the server.

Reproduced on v7.4-rc5+ (d14d00a5fea1, Linux SMB3 client against ksmbd,
vers=3.1.1 and otherwise default mount options, no out-of-tree modules
loaded, with local coverage instrumentation enabled) by taking the same
shared byte-range lock on [0, 4095] twice on a leased file and then
reading the file from a second client: the lease break pushes both
locks in one SMB2_LOCK request, which this check refuses, and the
server ends up holding neither lock while the client still reports
both as held.

Only treat such a pair of lock elements in the same SMB2_LOCK request
as conflicting when at least one of them is an exclusive lock
(F_WRLCK).

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 fs/smb/server/smb2pdu.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 7539955cc..6d3fd2078 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -11449,7 +11449,9 @@ int smb2_lock(struct ksmbd_work *work)
 			if (cmp_lock->start <= lock_start &&
 			    cmp_lock->end >= lock_end) {
 				if (cmp_lock->fl->c.flc_type != F_UNLCK &&
-				    flock->c.flc_type != F_UNLCK) {
+				    flock->c.flc_type != F_UNLCK &&
+				    (cmp_lock->fl->c.flc_type == F_WRLCK ||
+				     flock->c.flc_type == F_WRLCK)) {
 					pr_err("conflict two locks in one request\n");
 					err = -EINVAL;
 					locks_free_lock(flock);

base-commit: 14be9d75aaada119c6bf73595816040417a742dc
-- 
2.49.0

