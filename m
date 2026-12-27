Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798367086;
	b=3FOashBASUxlnvBDu3owGcCWL0OkUMNCReELV7PsCnCCNf1nRA5c3lP6bm2lIopokixN
	 Rj+sU2HeGGthCAgJQeyFYRo4Bhb6nF2BBdbKIRbGIHxcjdfBAX9J4Xi7C9RlsnyvcjjEr
	 oFJfn56J0hqBM4MjKR5Jz2IIYrRHNFJToRlSbVb4YzUZdJ21qJ+9I7mPvoA7VnV1WggrX
	 w5rwUqANkmhw5NRKmmroI2Tx8077B4WeVI5Mbd2fvv7y4ezVisVS7Bt5wzM9Ohdq4Yj/T
	 jWvtgaWgfpS8n3fdk4OsE2gUNPZtEPagy8380yukr44V4YqbG0WNZ4dwYKGKxHKOVyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798367086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gpWqjz3PLHLfyuuQpfSLOIhCn/BNvpQgqYGMt1DJUxM=;
	b=JTAx1lqRspYTcII4RJY7rhxM2CsI6qYql+lJymwzYO0vJ8kjXCl8qXA7Wsf+5q9WAnEN
	 VBkJ+OB8QEUYf/MZs4xOggZtpqv02ohCzEdhNsp/I6joKLdE+Hkzub63aMyZpNi3rmLa1
	 gD9QbQ3+YH46MGx8JokCs0jx9BegXahNKkDHz5K45SERkew0+XMXggq8aBbynl9LaU9Zk
	 /W1kUxbqxxs83oedu7VP2kS6SYz+jeRzaerIyT6Bk/HHZFJjatj4xvuDnMpwGtim6Zvtk
	 ZiJZdhuB9bPhVDOy+9JCvGEhC75rL6URVumOMdyz1JFDohyMwvDvRWVtwGeV29nHliQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zvX3nZQu;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9979606A31F
	for <linux-cifs@vger.kernel.org>; Sun, 27 Dec 2026 10:24:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9979606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zvX3nZQu
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f47a86637fso23142665ad.1
        for <linux-cifs@vger.kernel.org>; Sun, 27 Dec 2026 02:24:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798367085; x=1798971885; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gpWqjz3PLHLfyuuQpfSLOIhCn/BNvpQgqYGMt1DJUxM=;
        b=zvX3nZQuc9UsUOa/3izSaIz+cr6c8/5/xKv4FttwYXhgTP32Mfj1Zq4LMuvNqnBWO9
         CDKqOg9cGpGHnIGQFmTuPzIX45SX79JKCQc85BZ87u7TYgcZ/hDYAZ/Oxcsr79XWlfrj
         1e2b9/6ylSOp3XFS+ZnOvc2ItOdn+ac5wD3Cj+Qlb30AHtKRzNUDD9+FrSlMQYMAdVgX
         HBmJhziy2UyiILOXKUefN1MFbyRCPPnkeSM7OjJge20Upn2hMqajWXNHLeZf1WPiNip/
         27EssuN+BekKMWgpQn4EloaJYYiADuehSuhpmzG6osTnZMENfVytQlO6cRHAzUdfR9Am
         lbLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798367085; x=1798971885;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gpWqjz3PLHLfyuuQpfSLOIhCn/BNvpQgqYGMt1DJUxM=;
        b=D16PvmFRjmrtLv6UWu5J1kcrBZXDaIIUh5ihx/IZePd2GWcvRECsIL7bLwX+3bwKWm
         1U7vWHFJnt730IPwcpwOd+THeDe/m7xZaAQq9yIHhfpKpPNu7M5qLhOFwfxE9oTWft/0
         yolwyimX2sgtrW38FLeSxTK2bR/22a5fXPFTlD1PsALyMi8qEz7kbLHYNyB0xZAiXMZu
         y6UQNrZ7VWOST4+HFWKfL0Y+PRLLBieAPahBID3pdsFcX9eC6vLZxbuHsZUE1wKLA56w
         BFPEjCLv62BA+qHBk/oFhcYUSap97M5v3/op7+vj89vwVz237KbFAfkmvP0RXinNSikh
         YRlQ==
X-Forwarded-Encrypted: i=1; AL+hErGMg0R6S/icN9nWR4ISm5tUpbJHFVHFmhfgVb6P4iLFWDTvwFIKkv0gIbO2T+8K2tpeJEz2fQwQ3POC@vger.kernel.org
X-Gm-Message-State: AB4q+uEuQvyDRhRh8ElTE545R/B8FmIoAYp0Egzy8eKUn5uvElY6rgcp
	95BIawEGgdZFG06w8A0OUCHSTaPpjUezxh/3IWYDH9df09Hod5PWORjF
X-Gm-Gg: AZFdTZfAzmLG9vgg7PYZV7Qyi21FN1Krjn+VCm0jMQC1TJGIVw+7Jwq6MKZD9vVzpFF
	LVpHxtbygMe5BZCGSPK5kPHYbe69nwmthfNyixkwMzI69aqFqpbBoVtB5Gom1n+7EmYU334WF7D
	WhcYhjwR3p79SFvQImpe/N4yI8/Wjy2sUSadj7/1T7+6EbQTHNabUfcl4uTjxBAEl4rNIell9Ha
	+O49JeVYvM25SGBvcnDX1Bdb4h15JtROBUM7qFDxE6E8LK9izawGVJ2a2MFwC5F4VNcY/HEgKK3
	CF51zWKWV/eQfgJT7ErkPBadX/3+AUxc2LeNEf35Bx2CJN00WwZGZbgqB1I0nklRplt7lCeTSAN
	YbNb7m3BXHDprilio9n98HIy+KA1NQJ4pwPIP1B1Rp2lUvBiTTAlt9OtoDyvv8g6ZS0TKW5SKDI
	bYZSnB5m9nTDoSj/NttCJyOUGVNcLAeS5KxsTcLlKBmE7bG+GQsHvYAl4Is3LQvNwZw8omwYh/2
	OEay4sS2fri8ByLH27D5B9sBdQegbzduBoSjD7jgCVPxD+SxojW40i9BPL31HoQw2ewCQa3CGVs
	few0j8OqrGf/RozNwZ6NFGguDo6w3IQ6aSK062INi8m5Pg==
X-Received: by 2002:a17:903:46c8:b0:2f7:61a8:24ef with SMTP id d9443c01a7336-2f7722fc8b7mr147879155ad.15.1798367085064;
        Sun, 27 Dec 2026 02:24:45 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f749003e7fsm130262565ad.64.2026.12.27.02.24.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 02:24:44 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Steve French <smfrench@gmail.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] ksmbd: validate startup interface list size and bound string parsing
Date: Sun, 27 Dec 2026 17:24:36 +0700
Message-Id: <20261227102438.177048-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

handle_startup_event() passes the KSMBD_EVENT_STARTING_UP netlink payload
to ipc_server_config_on_startup() without checking that req->ifc_list_sz
fits within nla_len(attr) - sizeof(*req). In addition,
ksmbd_tcp_set_interfaces() parses ifc_list with unbounded kstrdup() and
strlen(), which reads past the end of the netlink attribute if ifc_list_sz
exceeds the attribute payload or if the list is not NUL-terminated.

Validate req->ifc_list_sz against the netlink attribute length in
ipc_server_config_on_startup(), and bound interface name parsing in
ksmbd_tcp_set_interfaces() with strnlen() and kstrndup().

Verified in QEMU: a KSMBD_EVENT_STARTING_UP message with an oversized
ifc_list_sz and non-NUL-terminated payload is accepted before the fix
and rejected with -EINVAL after.

Fixes: 0626e6641f6b ("cifsd: add server handler for central processing and tranport layers")
Cc: stable@vger.kernel.org
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 fs/smb/server/transport_ipc.c | 12 ++++++++----
 fs/smb/server/transport_tcp.c |  9 ++++++---
 2 files changed, 14 insertions(+), 7 deletions(-)

diff --git a/fs/smb/server/transport_ipc.c b/fs/smb/server/transport_ipc.c
index 4b0b572a3e1b..f121928d7e25 100644
--- a/fs/smb/server/transport_ipc.c
+++ b/fs/smb/server/transport_ipc.c
@@ -307,10 +307,14 @@ static int handle_response(int type, void *payload, size_t sz)
 	return ret;
 }
 
-static int ipc_server_config_on_startup(struct ksmbd_startup_request *req)
+static int ipc_server_config_on_startup(struct ksmbd_startup_request *req,
+					size_t sz)
 {
 	int ret;
 
+	if (sz < sizeof(*req) || req->ifc_list_sz > sz - sizeof(*req))
+		return -EINVAL;
+
 	ksmbd_set_fd_limit(req->file_max);
 	server_conf.flags = req->flags;
 	server_conf.signing = req->signing;
@@ -413,10 +417,10 @@ static int handle_startup_event(struct sk_buff *skb, struct genl_info *info)
 
 		pr_err("Reconnect to a new user space daemon\n");
 	} else {
-		struct ksmbd_startup_request *req;
+		struct nlattr *attr = info->attrs[info->genlhdr->cmd];
+		struct ksmbd_startup_request *req = nla_data(attr);
 
-		req = nla_data(info->attrs[info->genlhdr->cmd]);
-		ret = ipc_server_config_on_startup(req);
+		ret = ipc_server_config_on_startup(req, nla_len(attr));
 		if (ret)
 			goto out;
 		server_queue_ctrl_init_work();
diff --git a/fs/smb/server/transport_tcp.c b/fs/smb/server/transport_tcp.c
index 1045eca581c3..5c7f0817817a 100644
--- a/fs/smb/server/transport_tcp.c
+++ b/fs/smb/server/transport_tcp.c
@@ -661,11 +661,14 @@ int ksmbd_tcp_set_interfaces(char *ifc_list, int ifc_list_sz)
 	}
 
 	while (ifc_list_sz > 0) {
-		if (!alloc_iface(kstrdup(ifc_list, KSMBD_DEFAULT_GFP)))
+		sz = strnlen(ifc_list, ifc_list_sz);
+		if (!sz)
+			break;
+
+		if (!alloc_iface(kstrndup(ifc_list, sz, KSMBD_DEFAULT_GFP)))
 			return -ENOMEM;
 
-		sz = strlen(ifc_list);
-		if (!sz)
+		if (sz == ifc_list_sz)
 			break;
 
 		ifc_list += sz + 1;
-- 
2.25.1

