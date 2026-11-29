Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795963718;
	b=k6xyuMYnhcwUs8GEAX0ggC9PYCnUUiJHSovI3ANvZOlv4W4VNV/W5qe1EzQfgs7KCMao
	 Z9tgwkScOpz8m3pNsqz6qOihBr+VODBiPTA4NgpLGAP8YmgGLuyziRyOwQbj+IrwWr4Ul
	 Z2C7bazRyXSgV1SQFlKPEkbVPTIa1voA84kW4eGxkjkqHUD+KP5UFNS7GmnQVjDXO9L9r
	 b3El5OWczpXa6I3on0p2R3RxFvyB7dsz7sPwwJldi0EUd8+jexstCvkBtkLPOMhujTIDW
	 94aOqtz1Q9jgpf3rw9GJv+H8EGfOpogmU9VnAq5wmt47wbhkj0DejmCuNq0+gnzCm9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795963718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zPSCLlSjZ9kwbhrQLV8ay0vOxKotae3cfeJ+iVTGnlA=;
	b=cgIE5vTetXRBb/Mo0PN2dm6FQ1n/AXY2YXFWoGPh3q5Iv6cf1c2r6MljAtwHD/Rr8Wpp
	 ll2rrtiUp6QGEM4zZBq+ny//PARIUey1e0kNlfWc3+VbF6ynY3/pu4jAATvIw2FDP5hNn
	 Pc7sx3mk3lBXzxIwIpNC8Ozsh9ziTUJyMdBE9kyJ5laYurp5r5mhYQt5AWE+9XuX9z3C0
	 pv393MhqapMvvmf+p7Xp4jXmjRxtyGICQP9dyu8fBrxxmA2L0FV4yiRnN8aZoHdRi1hI1
	 WwXF+GZCYn6AwzUyc+YblfmShWrH8uip60cq+CMMjsbBT8ZsHV2VeVnQpwL1BGhs/Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KmuVEd9F;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68F56606A31C
	for <linux-cifs@vger.kernel.org>; Sun, 29 Nov 2026 14:48:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68F56606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KmuVEd9F
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f138cc0a18so2861065ad.1
        for <linux-cifs@vger.kernel.org>; Sun, 29 Nov 2026 06:48:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795963717; x=1796568517; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zPSCLlSjZ9kwbhrQLV8ay0vOxKotae3cfeJ+iVTGnlA=;
        b=KmuVEd9FKrMT0F6EzbfMajov4S9aj7QCA0jucc2Drp9FNKEgQdfmYFHNTgRXLWDBSW
         wrWFLqNxXzuE8E87FBFfvoNdGBZqHdfh+zyXk67HIIJ0PP2qDLCFlAORphFFOYEaP9qd
         Z6e4H5CaABDVnMNUZ2s+0Iynopm2/RYkSAps1uakSEQOMiRlQtDocCMrEkTZsnYuFpVy
         rpK0qhYX2YFzTMZZZ/Dr/60wbMkQEP1rKElBEkJrAeJVenmJhOf5TwNS8Y3K16iGmtTZ
         pe7Rxsu5pUGf6M9MbswsEvWnueycw5tEGcYfNc6FMqRIXqUwwzOSR8wAsxCbsRMnssmj
         8FBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795963717; x=1796568517;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zPSCLlSjZ9kwbhrQLV8ay0vOxKotae3cfeJ+iVTGnlA=;
        b=k6P8+4WS302ObTg74KVlC3ld/byX2woBEV8u8ugUZc6Q7DL1AkYZ7o6ptdbmACbSgC
         TqMzJOSEhdNpSONFsBESxSuwoW2WCms1cHFvmO2eUoU4U8HDKCQ0RBehS9Qtnz9QVA2p
         SnnYGngZ6RkOgoB+33M4O4DiZHQNJSm6oMEkPPrdk/UKO7yl17ppTR47LGhCBVHSikU0
         g+Y9vL/hfbtgOUjq+6ZD4Vl5RbkIgKHozyRaAxYU+XlwN57ImAC/aXdpmnpB/b9y5JOI
         +JCcSPvidg1hv0+WNIkn9o/5SDempst0t6C1j+v/LCzaPQab0aVZRGVFYKSnGIgtKSWN
         pCtw==
X-Gm-Message-State: APuU4Z81Bv9eVgS8epqHxjuNY2HRv/b5kdrArC6t46XZwJ4Kdo3HxcEF
	KYM+esI2r0nf24bm9jMY6wFcyoqEDmZVVNhuPWZrkwQPqMwos+eKahQh
X-Gm-Gg: AZFdTZeUdF/AR+oZ6SD4dHcXlFTrZISRBZqbH8DMWXsuQO8Bctq1SgSB/c/00Ghk1M/
	G3t+q4QJDTB16LSIIFpEMv3VV3E+FjhxvjxMKcp81rL6KfionLe8AmDzohbiqUiW3h4YIAZgHo5
	1fIsXCbSoBzC7aZcFoHPZXq4gXPltmhV2aLz/uPpjfQCYgyj0YAyazc7FnnJVr47QZZglcL3bD5
	OivIayQVHdd2WgmAfircDGE4bpfJh7JUTWGzB4g59Z8rnlBOV50bcsirqeq0mV9T/kEPakOK3eV
	u6ppevWFP7FOcAvF6zYICJQSbedWnX4VPM9d0S39q5QkFGicVsvKURfE6lqi+v3fHnl2TmWq2VV
	ykgTXcIKnpZ3LycgHfkRBb6fr0KhF9l7lSVdxfHLcuMsUgAcoMDWrARuN9+/HDWR5jffmQvwQnr
	L15XfmfVI59RbHF9AxwIswA8PW5fcY9KMIqiKtRy5/yeVULZqlgV8gCAl/1cJdzOl7TTLoiS8tm
	cnoiVO6yiS5AADeLp0pcTsgtRzdvPLMfPmFdUQ+QMqcSZhVhRx3Bwh83z66ZxJQt2PjnXWlxmAX
	iVLZv6aXgXUJp3g+5lXeMo+uBrRiu3ZTiBrngF1P
X-Received: by 2002:a17:903:41cd:b0:2ed:1b26:2bf2 with SMTP id d9443c01a7336-2f03ef5a3ebmr314216595ad.3.1795963716749;
        Sun, 29 Nov 2026 06:48:36 -0800 (PST)
Received: from localhost.localdomain ([111.55.8.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f04f8aca00sm140895425ad.38.2026.11.29.06.48.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 06:48:36 -0800 (PST)
From: Hang Nan <nanx95726@gmail.com>
To: smfrench@gmail.com,
	linkinjeon@kernel.org,
	tom@talpey.com,
	senozhatsky@chromium.org,
	chenxiaosong@kylinos.cn
Cc: linux-cifs@vger.kernel.org,
	Hang Nan <nanx95726@gmail.com>
Subject: [PATCH 2/2] ksmbd: validate the startup string fields from the IPC payload
Date: Sun, 29 Nov 2026 22:46:48 +0800
Message-ID: <20261129144648.393564-3-nanx95726@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129144648.393564-1-nanx95726@gmail.com>
References: <20261129144648.393564-1-nanx95726@gmail.com>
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

min_prot, max_prot, netbios_name, work_group and server_string are
fixed-size arrays inside struct ksmbd_startup_request and are used as C
strings right away: ksmbd_set_netbios_name() and friends kstrdup() them,
ksmbd_lookup_protocol_idx() strcmp()s min_prot and max_prot.

The netlink policy only checks the minimum attribute length, so a daemon
that does not terminate a field makes those helpers read into the
neighbouring fields and, if the whole attribute lacks a NUL, past its
end.  An unterminated netbios_name is worse: strlen() keeps counting
through work_group and server_string, and the resulting over-long name
is repeated in every NTLMSSP challenge field.

Require a NUL inside each field before the payload is used.  For
netbios_name this also enforces the 15 character NetBIOS limit.

Signed-off-by: Hang Nan <nanx95726@gmail.com>
---
 fs/smb/server/transport_ipc.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/fs/smb/server/transport_ipc.c b/fs/smb/server/transport_ipc.c
index e8dfc42a1d08..a65293e55fc7 100644
--- a/fs/smb/server/transport_ipc.c
+++ b/fs/smb/server/transport_ipc.c
@@ -307,10 +307,29 @@ static int handle_response(int type, void *payload, size_t sz)
 	return ret;
 }
 
+static int ksmbd_startup_strings_valid(struct ksmbd_startup_request *req)
+{
+	/* fixed-size fields: each one needs its own NUL */
+	if (!memchr(req->min_prot, 0, sizeof(req->min_prot)) ||
+	    !memchr(req->max_prot, 0, sizeof(req->max_prot)) ||
+	    !memchr(req->netbios_name, 0, sizeof(req->netbios_name)) ||
+	    !memchr(req->work_group, 0, sizeof(req->work_group)) ||
+	    !memchr(req->server_string, 0, sizeof(req->server_string))) {
+		pr_err("Server configuration error: unterminated string\n");
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
 static int ipc_server_config_on_startup(struct ksmbd_startup_request *req)
 {
 	int ret;
 
+	ret = ksmbd_startup_strings_valid(req);
+	if (ret)
+		return ret;
+
 	ksmbd_set_fd_limit(req->file_max);
 	server_conf.flags = req->flags;
 	server_conf.signing = req->signing;
-- 
2.56.1

