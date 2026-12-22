Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797905981;
	b=F6AusD7qbKoYjxUcSZ+ZzAfB115ayLlJCilSJcaR7Y/Hv6nOvjxvUjazqk8P3LnIZrjW
	 eqXVKauA8aqJ5tEXMHnakHAueElDabakkm+fpSLGk/4JROAXGJydIdMf5zatJYcMz9JG1
	 zJ+7u0BzVQ9zyXxZO5OZ+W/hCL9nCP0fyOsqCv82KpOD9ebuyvEC67ThPgt9QHPZSL/16
	 ljgf7IcLuL07KSPMXkdSIjGPxbVc+Iquogh5gsuFQkhYxfYANTkkWNJsk1qguQ2Sqis5D
	 MMOQL/dpN41s0UiB+/FmdtFhM4EVF3/m28v2wu5JS2sytcIup6yS4Omu2AvT/jlChoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797905981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4YTFAy3h25IMVCjEmDcjJHYJpCS/cVxQMwqnIYMra7g=;
	b=2AN+qM0YafgFrrThcLWl5fbeZk/6wIJFEPfhw/C4N2z1kVlRu4SmleIeeGDrkusD/SGe
	 qCewPAZx3/RJt6E8gRL8uCzcysHwaot+EKuHAcpJEsR79QFS6QdGk5Y3LaNuaG7nOAamT
	 X9hv0QgJbobP0U9erKZf8KfOH4wH8AkH1IQ6/4h6QDUn/4sfFVCt1nXPMbzkRcxI1QOCS
	 0H0Eirg0fpFKmPrmjxAaNtbHkjK3ziax7bsSV6cwPoolXWRfSSvf7nkqaSC7E2Rh8gQLB
	 Qz+txZnRpQa0QBetPmm3LvXKGnH0ssWp0TUjIqX9eiZHNU7KznVpwbyhcn+yW3nMx5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FIray9fL;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3FDD606A31A
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 02:19:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3FDD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FIray9fL
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce1525052a1so95753a12.2
        for <linux-cifs@vger.kernel.org>; Mon, 21 Dec 2026 18:19:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797905980; x=1798510780; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4YTFAy3h25IMVCjEmDcjJHYJpCS/cVxQMwqnIYMra7g=;
        b=FIray9fL1XricIQQy/TTBdI6Um5ho922Cd2r+1WfvmTPbEesoVy1EQiCvdJKligtBK
         KC6mz4MQERTREZAG4O+duUnQyjlOkSi+TOSC2Y74UWjLw71byWFokgxl5sOdMTAb0Uam
         Ut8uTkSFnSYy/X1be3GDSh+FJ6/T89/y1UYvOxHN5lEftRitbqPoOgxDQHJ7oAEONrOd
         TgoT1PR6g9Gg3qs8/u4umid0MrGTU/cwTJgpmbWoFnm/J49W+wywlEuXXOmHnAx2EZGO
         XvkRZqEeZn5nDv1bWLDhXZW1UW1avrSGTK+2pgVOQo0UB5/A0xPaU2f8rClO528vNFtf
         cLmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797905980; x=1798510780;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4YTFAy3h25IMVCjEmDcjJHYJpCS/cVxQMwqnIYMra7g=;
        b=BDYpA3xwt3emDgMLPP3Jn6G2g+QNdngQV1CDHw0iLRA/1m0BWTYZOsmY1JXIWaI0i+
         RUHPRLP+1uVeNUC/M7ttlbVEQI0upkRlcph2y2QCKkrFod4MWXgdQNpPWu1WCp6WXfdP
         eQTIWwg3jijMREk8Rq/kdZqzGzZxv/7KVs8JeaKoC1sjGJi84nRefFCZcwsUZLDKT/mr
         1w4uLmwXOpHMHHOXzwf2E4AfJkDElK3V4QU4oaQxYYN0FD2VxtYXpS8N16XsjY5kpgj5
         Wp2LG4/Ga/CTe0X2p/8+ilk9ZOltlwhyWNf2lqCwQCl+DWqzD9Rs7ePPlKo7pW3CzWhJ
         9kOw==
X-Forwarded-Encrypted: i=1; AL+hErFg9IDu+iZ7PhjBLASxvVmrEVNhVbURULG6hVBLHJkEbygQT7ASA2QMJnqoMlgF2Xaxk503OH+5mPvR@vger.kernel.org
X-Gm-Message-State: AB4q+uHNJDJUC1G/2XV7beZTyUzOQ+wgQ5S4dFQIqx8dIhc30vqrK5zE
	9RtUQVBtUnvoLOeECsEO/c2vq+JHg1HkaW1FZMka2jpJ8zJCd13Soo0wWA6Q9LkbPc4=
X-Gm-Gg: AZFdTZeS2MmEtce09oOfYU1KmkeYw5iDVOGeGHDgQeSMbIJi9OqwSla2CzFW8RhLIrW
	ThP+T3SitE0NgTx/v+jfEL9+WOozJYmLhbiQ11LuhMs7GNM6kSeqDx1g1/iMBu2Lm72sZsRTkd1
	T4ffgj15cNUl7mcvShqz/NZCNwDEP6mD6YKPte1/5j0EvfDSIXI8csiD2+iFV5PTNmdmIVRoepl
	f5lwM9DLlgx3PMNzGoZwaulvfS9TjDiq/Ff3aKQoT9YsahrkZzmwbpbFFOBL3kXH3sWvIVPgBs4
	eRD8hY9gq8/6WpRHIesvKUjiEmqsApN5tzhZK7atrr0f+WLLKyFHbGplXitU8qqMDnzZBk+4LGY
	M67FBeVTAtDiwcN+008qc3ouei1t+a9sU4VJDVixUrgYe09NIwvCscmHciOVRPGRBxIIy3kKj+X
	/4R628Wr1pQ4OuvV9isJJri1AN+RV1FDQCim7qYvweOpY62yvlDuSiX09Cto/s5ry04bs971gZT
	wbX/RRc4pzoOxJGjGx8tmT8QK6WOZd7xi+dScs5rtzkyeami93vsyMcUOCPjYehe/B/8MISyeQ3
	hr72eJC60S8nBa+e+VN3GlDBLIFrh3bKULadBzq2fP06qD0dtWw36sAsApgUkLOw+ziELWbTOnQ
	49GpyOITh9hYteIXemK9VtFeLDu4N4/wIGgbIpp2SIMxocYWxk9RUBgI=
X-Received: by 2002:a17:90b:17c2:b0:3bb:818d:35e8 with SMTP id 98e67ed59e1d1-3bbbb7c763bmr632805a91.35.1797905980190;
        Mon, 21 Dec 2026 18:19:40 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba839b713sm2173930a91.4.2026.12.21.18.19.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 18:19:39 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	security@kernel.org,
	Hyeonwoo So <sid753855@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 1/2] ksmbd: restrict POSIX mode ACEs to actual POSIX open contexts
Date: Tue, 22 Dec 2026 11:19:25 +0900
Message-ID: <20261222021926.503-2-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222021926.503-1-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
 <20261222021926.503-1-sid753855@gmail.com>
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

smb2_create_sd_buffer() unconditionally passes posix_open=true to
set_info_sec(), which allows any authenticated SMB2 client to set
SUID/SGID/sticky bits on newly created files via the SD_BUFFER create
context, even without negotiating POSIX extensions.

Thread the actual posix_ctxt from the POSIX extensions negotiation
through smb2_create_sd_buffer() to set_info_sec(), so the 07777 mask
is used only when the client has negotiated POSIX extensions.

Tested on ksmbd-for-next at kernel.org
(commit 14be9d75aaad ("ksmbd: do not overwrite a delivered ipc response")).

Cc: stable@vger.kernel.org
Fixes: cb19d0ef4513 ("ksmbd: apply POSIX mode ACEs in security updates")
Signed-off-by: Hyeonwoo So <sid753855@gmail.com>
---
 fs/smb/server/smb2pdu.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 7539955cc29..9a3f673200c 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -4128,7 +4128,8 @@ static int smb2_creat(struct ksmbd_work *work,
 
 static int smb2_create_sd_buffer(struct ksmbd_work *work,
 				 struct smb2_create_req *req,
-				 const struct path *path)
+				 const struct path *path,
+				 bool posix_open)
 {
 	struct create_context *context;
 	struct smb_ntsd *pntsd;
@@ -4148,7 +4149,7 @@ static int smb2_create_sd_buffer(struct ksmbd_work *work,
 	/* parse_sec_desc() refuses a length shorter than the SD header */
 	pntsd = smb2_context_data(context);
 	return set_info_sec(work->conn, work->tcon, path, pntsd,
-			    le32_to_cpu(context->DataLength), true, true, true);
+			    le32_to_cpu(context->DataLength), true, posix_open, true);
 }
 
 static int ksmbd_acls_fattr(struct smb_fattr *fattr,
@@ -5480,7 +5481,7 @@ int smb2_open(struct ksmbd_work *work)
 		if (posix_acl_rc)
 			ksmbd_debug(SMB, "inherit posix acl failed : %d\n", posix_acl_rc);
 
-		rc = smb2_create_sd_buffer(work, req, &path);
+		rc = smb2_create_sd_buffer(work, req, &path, posix_ctxt);
 		if (rc && rc != -ENOENT)
 			goto err_out;
 
-- 
2.53.0

