Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798470221;
	b=5KskixcCViN2rOmLG1R66T3RzpJ0WxcFkJ7U6/l15uhsIxUftwYmPH+gSGLLV1bNvhzF
	 kcD+g3I3USHRx2N92tByQgnQYlKYGZ9KGEvtkvzlIfo7SUaSDwz4eKoB/u5+eZuFxm9kR
	 8uEDVMIpdLbbNIcDJDxkAAzBPLh5KZDInmC2seAsE2b2BsP1YES7Qa4sIIgEW7bjGcuKb
	 fMn1btuwVwfMa68MgczM06VoYnPiOY+BEbElvwHjGRuXSvcZjBy8quYbfkQYWtnX9ONrH
	 O0oWDUSUrqPogplC8Uik1tJhl3ApvDN5nvHHHMlXJxl8m3wj5NzPzPeQFjEaCv64/vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798470221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iMQ9YLMR4Onx71ssV/yEz98aMotAQ55DooWGeZxKrss=;
	b=4zJVf5QLrAy1AIQfaCMkSshviX01EW2wVnmJmw2BElaXQoJKPcZGCnPcOQtX/FBLzr1L
	 xgd108xJCscGtyQ4GsDbt7cqz+5a+Jz1fke0h9cusk04kfPnb0mwabMaATybDswjjfp6j
	 dT7C4ye9s/8LIDdKeMKF2zXBGtIIayVU7DDBJ8HSVbXaVKHITRsfOkaPr4ecGlGM+tDCj
	 0yoannthrbIjGT83XX03FFlvKnEPCQbI9KdDpdK6C05ebnkja3YNZuKvX76Kt3NSLRatU
	 VdtqhP/Yi6+mPcs0tXH49fjE5GfJEXDmWbBHNrv7WeVVIEU0NSXXu3Tn5hC/NDlghKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NFEjgoqj;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83A02606A31F
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 15:03:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83A02606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NFEjgoqj
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ccca948203aso1743237a12.3
        for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 07:03:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798470221; x=1799075021; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iMQ9YLMR4Onx71ssV/yEz98aMotAQ55DooWGeZxKrss=;
        b=NFEjgoqjBAwQ+5783KZib20zhOw0RrLLd/tVo9LFfqB85LFonv4ebUaFQFcKXFoyJ1
         z6IjK39i6VF70xYUDejP5tM+qxxRzIYo8MwJLTbyxXBO4Zij4hgeEBTqhDi4hBNtvEUc
         XvZOWGC6pYu1ReIOILGZ/YrIpsYg37StfpJh/2AiMv9w7/WqAqCWJL830J/Z3Hx9AN0l
         UGCPV5PF4tVKyz6JSyIGcTxn0vk+7jn03M6raUXLyUrp3JIvUAB3klHF7CnskGrzXpL8
         wBpYuRHE69a8uWdLabU7nGstaykehD39LWswxi3Qdq3/FTHirsWpks+hDRTxwCToNJE2
         FAIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798470221; x=1799075021;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iMQ9YLMR4Onx71ssV/yEz98aMotAQ55DooWGeZxKrss=;
        b=oUVCLKr+jkq31ZaUWIu0ldIzUd8dHwTxIVB30zlWxKkxAZeTw63sVc/OFmrMP9lEaP
         +7DFHcwKCwGcipWu/D2NxLX7w1qZS0ICqEtYism5zq5lexxfEMSdoWjlD1pDuwd1LeCZ
         n7sVuFB9rfaEM9KDPQ7CmVV0TkfUcFRJGH5A4gl/5cU62AaAmoapw05kB9mu+F5UOUSG
         4dpyDWRNWvJkH3hXOQ25rpBTfRYNPH5Jq4ppWd1IyRbWvm6nz1u8yzQodzBhhgRp1IWe
         j872k3LhAlnde1j93qvWRxU9gM+BYUSn2VLsAUbhltdcYgVV5lpSinKTUWJeARzmrwNv
         8BVw==
X-Forwarded-Encrypted: i=1; AL+hErHyCY+09NcyOQorY3nXfX/xeAq6LDvJjnCMDQvqOzhvpe9B+bFxFmPEoA+YjZjuNDLnZJet2okOGudi@vger.kernel.org
X-Gm-Message-State: AB4q+uGVWKVd7rywoXziyqYKew+PDcXcdN5k3jevznFE9q+f+X7DnMyv
	WCZh81QuKhrZ+NOA+X57G3mjFGvZ121wsEN8I9ChDgjyXFS4lj/dXFkU
X-Gm-Gg: AZFdTZc2KezN2Pg33DtsVfKiZm+UMNXAKZpl5jVnMRhIcaEM1bQXOKoUUxZu2bUun9l
	r+uM1kV1WfTxKIQCyldKck6gReH4pneW3fzwmiPH899biR2t+Kc/fcijVEttLdhg/VhbACvejs1
	PzkRJFpAgega7T95PXwQ+px9ON7YWox9yOXeVxQ6bKZJ91y4pzUcgfbNrZeKyK0muTlpaBu22pF
	vM0H85A4L411elarWVXXygeMT5iv8LpXjb/v+mbklP/8osfTocoGVJ/z8Aq0ygtDaeZCg/owSpe
	GkxcvsJ1mxXL5fLAkG9o4Bnc81H6mrEErQP8pJg3l1W+gIcyGntswGG1EkEoG2lJqpHdD2QYb8W
	oh17uY1q5SSTTytAQMrpN8HWXgnwVBPTy8TdDwJ/uxVBCU+ZqB4m2ef8VdRpWzGV7LI11vgo3vu
	9An5sXx+bPvya1ux6mwDwB0enCKaGQcyM8LYjcqTJgcMAM/8a3t6z2WUZga/EmqejvHI3KoYBIo
	kuQxZIf6Nuwo+zL7XStbZ7PyHZRWSD7m+xecyD8t8/1tNAq/u71/D1n5p/Oz8l41v4zdC8ZDOkv
	w0+bsyaXz5qstChXkW7I7eFGOvgKg3WdZo4Emautqdk09R0=
X-Received: by 2002:a17:90b:4b85:b0:3b4:ab19:ae09 with SMTP id 98e67ed59e1d1-3bbbb7bcb26mr14821253a91.52.1798470220588;
        Mon, 28 Dec 2026 07:03:40 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c5242847sm45104586a91.9.2026.12.28.07.03.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 07:03:40 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Steve French <smfrench@gmail.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] ksmbd: validate startup interface list size and bound string parsing
Date: Mon, 28 Dec 2026 22:03:32 +0700
Message-Id: <20261228150332.421597-1-congnt264@gmail.com>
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
fits within nla_len(attr) - sizeof(*req) or that a non-empty interface
list is NUL-terminated. In addition, ksmbd_tcp_set_interfaces() parses
ifc_list with unbounded kstrdup() and strlen(), which reads past the end
of the netlink attribute if ifc_list_sz exceeds the attribute payload or
if the list is not NUL-terminated.

Validate req->ifc_list_sz against the netlink attribute length and verify
that the last byte of a non-empty interface list is NUL in
ipc_server_config_on_startup(). Also bound interface name parsing in
ksmbd_tcp_set_interfaces() with strnlen() and kstrndup().

Verified in QEMU: a KSMBD_EVENT_STARTING_UP message with an oversized
ifc_list_sz or a non-NUL-terminated interface list is accepted before the
fix and rejected with -EINVAL after.

Fixes: 0626e6641f6b ("cifsd: add server handler for central processing and tranport layers")
Cc: stable@vger.kernel.org
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
Changes in v2:
- Check that the last byte of the interface list is NUL when
  req->ifc_list_sz is nonzero (Namjae Jeon).
- Drop patches 2/3 and 3/3 from v1, already fixed in ksmbd-for-next by
  commits 30cd94afaeff and ca360c9fa254.
---
 fs/smb/server/transport_ipc.c | 15 +++++++++++----
 fs/smb/server/transport_tcp.c |  9 ++++++---
 2 files changed, 17 insertions(+), 7 deletions(-)

diff --git a/fs/smb/server/transport_ipc.c b/fs/smb/server/transport_ipc.c
index 4b0b572a3e1b..fef7a2a2ab28 100644
--- a/fs/smb/server/transport_ipc.c
+++ b/fs/smb/server/transport_ipc.c
@@ -307,10 +307,17 @@ static int handle_response(int type, void *payload, size_t sz)
 	return ret;
 }
 
-static int ipc_server_config_on_startup(struct ksmbd_startup_request *req)
+static int ipc_server_config_on_startup(struct ksmbd_startup_request *req,
+					size_t sz)
 {
 	int ret;
 
+	if (sz < sizeof(*req) || req->ifc_list_sz > sz - sizeof(*req))
+		return -EINVAL;
+	if (req->ifc_list_sz &&
+	    KSMBD_STARTUP_CONFIG_INTERFACES(req)[req->ifc_list_sz - 1] != '\0')
+		return -EINVAL;
+
 	ksmbd_set_fd_limit(req->file_max);
 	server_conf.flags = req->flags;
 	server_conf.signing = req->signing;
@@ -413,10 +420,10 @@ static int handle_startup_event(struct sk_buff *skb, struct genl_info *info)
 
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

