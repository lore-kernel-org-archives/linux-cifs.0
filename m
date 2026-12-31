Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798692459;
	b=qQ+Qyjpw5lB/iybLemmrHRZlmCYlnQjsJ41+EgiiGcTpX1/XIHcre0+dSLLfWtTABBJg
	 EEki/Zs0Vwo87Rf+PLROjM2xyqp2u14jDcd7rd38XtC4ASLHRbtuqjsvUYjtyvDY33HaJ
	 2pNq+OQsR0UjtfDXtAXl4ozgsGu5F/m5wim0RlQmt6UcdqFMgOXWjUbPIINKw9pWhWam9
	 1e7LNea/cMKPEt8zHchNnAsOEUpQzYrf4ISgTqE5G0dfY3lHsU+Ao9mMH2EATY3boelXJ
	 L73QDjxqg+EW6sEa9hNRyS0tv9kV1idpYNBx7woDbE4fn76xli1D3XCODbD6+eg+Kmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798692459;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gWlCqZ+L28NGNMziV4MIM8fBtI3RP0kL46HRHK+hEeo=;
	b=VRkcHMaBNfzeX0AdKIlQtOAAZKkkTXGqcm2qyHx23qTVM768hTKLNerf61O+YZsoES8Y
	 SuU3701FP3zC032F7vhw10YMDVxSPFC1I/7RDs8QJUhnAPVG+gUpnDQPFmmUjXGGbvXdl
	 fjrI9rlTK03IIkg2KSNT7n1mBg199nZP1fIlhOwrwUtWawNr99h8Fg4ql3HqsIf2iLlT6
	 mnsh21KUQms3b+A2GdZNk+QkCXBj7PkJAVT6kCyPl1FBigiw83y42hGbSOp3cUjA2nA71
	 SU5l89Vrpn4SyJ02HBc6UXR73BznQLl3no+8+sm2v3S2nIyEjxRGBOZaqCYmK4BABJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kgSd9c32;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE1E0606A684
	for <linux-cifs@vger.kernel.org>; Thu, 31 Dec 2026 04:47:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE1E0606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kgSd9c32
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1a2761c69fbso15625633c88.0
        for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 20:47:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798692458; x=1799297258; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gWlCqZ+L28NGNMziV4MIM8fBtI3RP0kL46HRHK+hEeo=;
        b=kgSd9c325pGs1pVzae/C/XUl8mMNt/MKxLBgr6HK1iUudA2PSbtN0RCseKQ/kAIb76
         jvTVarRWYosYPavH1wirXN4F6Rb+RKUhNA+L7yAou+oMqrZ/xiT9ryBqwj8KKFhSlEiE
         2AuG6EjidY+fUNHuDnWPNNYt4mFsemSLgnOalmIyB47QtEhCPkztLOkIRWqLBhWYdYp3
         trnR7EywoM1YMEVpTRqJx32ipZfk1x5fZXU2cD/CxKci7D8JDROhLlStAEzpnkDyrzu2
         kkY8nac0gWeOSGxoWCbJQR8Tjo1W2L+802l9l3NOmQwxx0Ecp1yCSIuz3rNI+YIIGQl+
         wJ0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798692458; x=1799297258;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gWlCqZ+L28NGNMziV4MIM8fBtI3RP0kL46HRHK+hEeo=;
        b=EKydY+Qrv+LExietOno95ATK9CGwqK1jjDyecf0f5OCm0xAK0V+dMwA9vkx8C8Esib
         KKFBHlhUyCW01j9WeK5Q+k5KU3BNOWTJrypN0lf6Pg7dZVzF7WEuuOWblSZLLKRMgYVz
         q7ojgcpldPx8j2GnqhTDt8el2l0Q1qphpmXV/sxZ12ygtZlx4ztoiI0IRu0XN2nTuSXx
         9573cnsVx5OKh/vO23rJbtpcCJMYBw8EmypOjK8ykBUEKiy8tRk1qoUpQ9uRtn+m6z/C
         92tVACDxvAVblaAT0hU/RiHBTZCuf1bVSL8wL9dUVGw6Dx1GxcDJgnUK8EwH6T0dKQyN
         wteA==
X-Forwarded-Encrypted: i=1; AL+hErGpi/ed2UTU5+5j6FTH1VEKmYHf7UV7TJBC3K1iDjJBkFSgXa5V1bjlwEuA+n7m6ppzQu0iHkhVW7xi@vger.kernel.org
X-Gm-Message-State: AB4q+uGe48M1xjjRqVvJgN//zNIxnsVHrcLNcnFnyHHr7V/rnW57h0Iv
	bKDCfWyni4IOIjUCdOV+f1oaQDaB9Cb0sru70sbDGgdt/EB7DjlzwDzG
X-Gm-Gg: AZFdTZfdjnk2kL8VN45TKus24YRZCyYpA34NrvAQYcPPbZ2iCwDmijN+MK+jh3rV954
	QYe95HCqp5/4DeZb3iTHmMAcqSNnxK5/x20akW4xksuT+/t6EINJHwGcGTQtoXJvc0s1yOG7zNQ
	7D9Y0tGac5oq4G8tXHZ3pJkMX46YMonrQLx6ZFgehTEGNvaZBoql7Jqt7O95EokQvj7+1nz9MsE
	Ay9IcM9NUucPRWXM7VJU5+8WMmGNgK++zw6EHQ+LDLe5UEjdgCNIy5FTnW9y2Dnuo2JXD5d3e7U
	6XI0xdVhYuCvZ+sOk0vJ/pG1SXDAXCHF2/ivukUFwWqMecc0L5P9y6cTeDQt36m1t3B6nKRizmc
	ot2q/WEbRbht2rntlICCfO6MZEZLvac6JzlxYlfOl1lCbNH0lPSzvxMTDpV16wPSwTSTYQSJJT0
	ouAd4KGm1nH2Jf+N8C7eFqeYLa9AVIaMUgRSRphduK0ZLvlUr2MPaorH4Ppdmt7IQtKY4XmmorT
	5zY6Grw+BPTdn+245+4MQXsmR+U4Y8DFvabHhB9DIK4DCEDQYVF2YdI48L4JDEcLprbNHib3xxq
	9RN7QA1yjDuvv3gCTVMdE/Roy5bWbYh8cAr/pP6AgA1IKqaKDyR8W4/GfQqo8J9aJ0Hx+0BvJXn
	rM/hYzwa5JjNTG/dS72Bdf1QCASP0dugXkuqVZDL16Gv9hlzTXTDA9CelSoINjMCE4HGKVMYLvc
	H4cpww1M8L5RI9LqlyhiR6ERzDCJFzVcr0sk8ODMb54HsMylAzdzAY9JhFwbs=
X-Received: by 2002:a05:693c:2202:20b0:38c:ff4f:45a7 with SMTP id 5a478bee46e88-38cff4f46f4mr30882964eec.1.1798692457621;
        Wed, 30 Dec 2026 20:47:37 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d065532a6sm73628888eec.25.2026.12.30.20.47.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 20:47:36 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Steve French <stfrench@microsoft.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ksmbd: pass the client address to userspace again
Date: Wed, 30 Dec 2026 20:47:23 -0800
Message-ID: <20261231044723.429369-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.98.0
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

ksmbd passes the address of the client to ksmbd.mountd in the tree connect
request, so that it can check "hosts allow" and "hosts deny" of the share.

Commit 5da92a251e41 ("ksmbd: make ksmbd thread names distinct by client
IP") removed the kernel_getpeername() call which stored that address in
conn->peer_addr, but ksmbd_tree_conn_connect() still uses it. It is now all
zeroes, so userspace gets "(einval)" from "%pIS" instead of an address, and
KSMBD_TREE_CONN_FLAG_REQUEST_IPV6 is never set.

Released versions of ksmbd-tools ignore both parameters. With support for
them added, access to every share using either one is denied, as the client
can't be identified.

Set peer_addr along with the other copies of the address when the
transport is allocated. Unlike kernel_getpeername(), this can't fail.

Tested with User-Mode Linux, by mounting shares over loopback from
different IPv4 and IPv6 source addresses, with ksmbd-tools patched to
support the parameters. Without this change, no client can access a share
with either parameter. With it, only the intended clients can.

Fixes: 5da92a251e41 ("ksmbd: make ksmbd thread names distinct by client IP")
Cc: stable@vger.kernel.org
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 fs/smb/server/transport_tcp.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/smb/server/transport_tcp.c b/fs/smb/server/transport_tcp.c
index 3b9033c12d75..b06c27eedcb5 100644
--- a/fs/smb/server/transport_tcp.c
+++ b/fs/smb/server/transport_tcp.c
@@ -93,6 +93,7 @@ static inline void ksmbd_tcp_reuseaddr(struct socket *sock)
 
 static struct tcp_transport *alloc_transport(struct socket *client_sk)
 {
+	struct sockaddr_storage *peer_addr;
 	struct tcp_transport *t;
 	struct ksmbd_conn *conn;
 
@@ -111,17 +112,24 @@ static struct tcp_transport *alloc_transport(struct socket *client_sk)
 		return NULL;
 	}
 
+	peer_addr = &conn->peer_addr;
 #if IS_ENABLED(CONFIG_IPV6)
 	if (client_sk->sk->sk_family == AF_INET6) {
 		memcpy(&conn->inet6_addr, &client_sk->sk->sk_v6_daddr, 16);
+		peer_addr->ss_family = AF_INET6;
+		((struct sockaddr_in6 *)peer_addr)->sin6_addr = client_sk->sk->sk_v6_daddr;
 		conn->inet_hash = ipv6_addr_hash(&client_sk->sk->sk_v6_daddr);
 		conn->is_ipv6 = true;
 	} else {
 		conn->inet_addr = inet_sk(client_sk->sk)->inet_daddr;
+		peer_addr->ss_family = AF_INET;
+		((struct sockaddr_in *)peer_addr)->sin_addr.s_addr = conn->inet_addr;
 		conn->inet_hash = ipv4_addr_hash(inet_sk(client_sk->sk)->inet_daddr);
 	}
 #else
 	conn->inet_addr = inet_sk(client_sk->sk)->inet_daddr;
+	peer_addr->ss_family = AF_INET;
+	((struct sockaddr_in *)peer_addr)->sin_addr.s_addr = conn->inet_addr;
 	conn->inet_hash = ipv4_addr_hash(inet_sk(client_sk->sk)->inet_daddr);
 #endif
 	conn->transport = KSMBD_TRANS(t);
-- 
2.98.0

