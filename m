Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885886;
	b=T2QHbG8pdWxcHVGcSWXCp6dOU8lx4na5EnIr86yQ2ZxMtYyx2ywEtjONb5ZTcnS6Yniq
	 VWlg9lpzYK03zN17ZzKjxoe3KvIcBfHNHHxeld9hqfCXLEyfWo33O3lRLGgKnoHY/B7Mo
	 WRuR+hIm/qrk9EXKACoOPKMsuzbY2iJbh3sqlRrL60ksLT+sadcn2seWBFcGxxJuUJFSd
	 PliJDWmDh7Kdkh1/eq3giw4y77xQIpjVlKF8apL2ONoc2TZQXNlkyQW33w3z5jh7gSY66
	 llx5p7fZIsFH+lHlP0IWCNuQ+r0ThrKVJk5N4zMEFQYx3Xg6WnQaLjc2YO65QYTQB2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=baX0uOuAFizNTsTDSKWrZnJ1i/LidaT/qdEz9s6Znmg=;
	b=Cok0fyN4+sU/3Pu/4Q4xSx7DTSQSMIkBhoGhgy0HA+JLAmxUNFojmzKUJG1XJsI4Qh38
	 WlsDwAHGKEN6ljwjADCmE09srThswQH6BWxD52fTHO5O0k251sMMBR8g8W0/5CKop6137
	 SGZqnBCFKxdysuqjS79WfRI8O4W0kFUrwhcJ+BGlG7N0csHn7r3xmMq7K2ADhVhJQPTXd
	 PJ4Y9GxlRlyU1t+q4T/H0G5GC07vsgrDWOPlVemWj/N/YIoz/n8s+iFI43QcLxF9DIxrY
	 h2NYxlXhmDKIYIldugNImpe40PcsQPGMpdq+I3eOayMm1VOliZsXZHNa/EjNzahWofw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=kUd2iRC0;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F084C606A32D
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 06:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F084C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=kUd2iRC0
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a357b1c649so1074893f8f.3
        for <linux-cifs@vger.kernel.org>; Wed, 09 Dec 2026 22:58:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796885884; x=1797490684; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=baX0uOuAFizNTsTDSKWrZnJ1i/LidaT/qdEz9s6Znmg=;
        b=kUd2iRC0wZLjGsCSSu4sQLXZgdkP283WxDKdyw40ohDQQRaourKUnSrQQGHor61mve
         aQm/ZUJdwKR3+O3T6wfu1OBhYxJCpehzDox1g7df3XPU73VUzb4SOw91TnOKn4Q1Kpcw
         r22gPy4XFKt4ZlOsnM7bUrFzaKCMW1XZdUH7SZwwbcu1XLvTAr2sW0ZXL5chKPMMr9L8
         SViyRWgBKZjecH8+IJMhhPUHeVzNbO1K7GXUZCEHHiQWaIlTEkJ8Ju/7Blz6Xo+daN+i
         0E1nxeCEXhL9b7iRLjKG4qC9HwCSlx4NiXdwKyOyN44qjjDn1TILm3ScrIGo5VWaTj/G
         v41Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796885884; x=1797490684;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=baX0uOuAFizNTsTDSKWrZnJ1i/LidaT/qdEz9s6Znmg=;
        b=xn3nBLmmlj1fSx9C4jjNCAgXYeIMjcwoIABriGqeDLZpYDNSUBaTnENqExRNy1a/mM
         ecld4tNUhrZYPGWsZXd3viXgWfNTlmQB91w66MA0DFRNYL6CwG3E7twIqyrxd/o4PD1W
         UcLRWGdBcBmipsKnRXsLvGFnQ3Nyqg3uz7Ldt/GfdNea0V3XNswivFmSDaNuTC+0+u9I
         Qq5Ky+zIgp8OrC2tRV0468L6M7BV4cafxmRGreO9XH294x3KE1kijOEgV15SIaEujVsB
         hcW4K6y4JupHAUL4CatdkT7rcfW412SnAqpCWmLaiusDm/ttN9ViSUeDtQDPudNTKxpW
         xmYA==
X-Forwarded-Encrypted: i=1; AL+hErE3Zg78Exdp2wI48zyB/+QSGEsXj9GvEjAZIi3cbv4lL2J+HNifr+zVvA/lcIhtyiduZTGcTRMFQEVA@vger.kernel.org
X-Gm-Message-State: APuU4Z+u6nGBiV6B2L4wCdH1nHpVxsDUnDb5sMAhVC7nMweoWUQnA7Lt
	MFEviRAGdDk2ldyQdNfw1E7jA91VzAs/dDmG/gqQnJPyxZbZq0SqeFlBf73yHmPqWyHG
X-Gm-Gg: AZFdTZcqzDQ7U6porhQxmShxF7DYJosy+HYofW4CjakjsmI3SoycjKXYyCGNCcG1/Tk
	n84u6hi8ltb5nQ9FoECMJcSnYeYgUtvROn1GdbLggidUYad75M3AzJHDeJXiOlo/i5lqFtggPE7
	bIk1qkqIjIjdEqbhsAeQsDDSHY56dmD0pmNcKfE9C1XqkzPDIHHbBgRMBYgrzd7moDn23R5Nu6Z
	E2jg5iUSFskzvejwmRqHqyiA5i4FaYi7Zch+4LPDjy2EBkMfgBCLbGB4SB7s0aD5t7ve1N9jNDK
	uKNJl3NE6FjnksVnpAYyRn15i+EE9Q2zNYIiqgQxprbg/J3/bvUhWEgsk+0kzInImJGdwNDjE7e
	VVShSAYyG9kXnmHkCH2u4L9qfmvXn6/f2BpWDThm13wR+7HbHwGzKh3UduvNhGKQ4siYYHUTKd2
	D3r0QHMsD9q+uKtcE/AHA5XxUTiH85nY+YEPMy7v5OOcmCxPZ40Vk3W8sIFOF0hfJUV4OyNeD7I
	rP+zqHLkv6XMc/ZbQ5phHOI6V1KvnUfP3zbJrxb4Y5/vq1a3zpc2wWofFKrkV23g2/dKZQGhWLP
	3PivuvbXwXF5zL+rVw+ZqNc0gJyG0VO0VD9+zhZ17J+AajP/tJzMzmZxqmaCd4S2GJjc
X-Received: by 2002:a05:600c:3553:b0:4b7:6b96:e431 with SMTP id 5b1f17b1804b1-4bc0ed2841dmr101008865e9.28.1796885884365;
        Wed, 09 Dec 2026 22:58:04 -0800 (PST)
Received: from rootsys.at (clnet-p065-070.ikbnet.co.at. [83.175.65.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa4cfsm11172458f8f.44.2026.12.09.22.58.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 22:58:04 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	RootSys GmbH Research <research@rootsys.at>
Subject: [PATCH v5 1/7] ksmbd: keep negotiated capabilities per connection
Date: Thu, 10 Dec 2026 07:57:55 +0100
Message-ID: <9fc75f27e177ec12f1b40f353de2b9ce7eb14f0b.1796885680.git.research@rootsys.at>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <cover.1796885680.git.research@rootsys.at>
References: <cover.1796885680.git.research@rootsys.at>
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

From: RootSys GmbH Research <research@rootsys.at>

init_smb2_1_server(), init_smb3_0_server(), init_smb3_02_server() and
init_smb3_11_server() point conn->vals at the static
smb21/smb30/smb302/smb311_server_values tables and then OR capability
bits into conn->vals->req_capabilities. Those bits therefore land in
the table shared by every connection of that dialect and are never
cleared, not even by restarting the server or changing its
configuration; later NEGOTIATE responses advertise them.

For SMB 3.0 and 3.0.2 this changes security decisions:
smb3_encryption_negotiated() tests req_capabilities, so once a single
client has offered SMB2_GLOBAL_CAP_ENCRYPTION, every later session of
that dialect is treated as having negotiated encryption, including
sessions of clients that never offered it. An attacker can trigger this
with one NEGOTIATE.

In the default "smb3 encryption = auto" mode, such a later SMB 3.0
client that offered no encryption gets sess->enc set and sess->sign
cleared in SESSION_SETUP, but is not told to encrypt. With mandatory
signing, its unsigned plaintext requests then pass __process_request(),
which only checks sess->sign. That is the gap "ksmbd: require signing
on sessions that negotiated encryption" closes for clients that do
offer a cipher; here it opens for a client that never did.

Give each connection its own copy of its dialect's table and set the
capability bits there.

Found with AI-assisted code review and testing.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Cc: stable@vger.kernel.org
Tested-by: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
Signed-off-by: RootSys GmbH Research <research@rootsys.at>
---
 fs/smb/server/connection.h |  2 ++
 fs/smb/server/smb2ops.c    | 19 +++++++++++++++----
 2 files changed, 17 insertions(+), 4 deletions(-)

diff --git a/fs/smb/server/connection.h b/fs/smb/server/connection.h
index 891612382d0f..adddcda735c6 100644
--- a/fs/smb/server/connection.h
+++ b/fs/smb/server/connection.h
@@ -55,6 +55,8 @@ struct ksmbd_transport;
 
 struct ksmbd_conn {
 	struct smb_version_values	*vals;
+	/* this connection's copy of its dialect's values, see smb2ops.c */
+	struct smb_version_values	vals_copy;
 	struct smb_version_ops		*ops;
 	struct smb_version_cmds		*cmds;
 	unsigned int			max_cmds;
diff --git a/fs/smb/server/smb2ops.c b/fs/smb/server/smb2ops.c
index c5b3cf34494e..4a69c8832820 100644
--- a/fs/smb/server/smb2ops.c
+++ b/fs/smb/server/smb2ops.c
@@ -231,6 +231,17 @@ static struct smb_version_cmds smb2_0_server_cmds[NUMBER_OF_SMB2_COMMANDS] = {
 	[SMB2_CHANGE_NOTIFY_HE]	=	{ .proc = smb2_notify},
 };
 
+/*
+ * The capability bits depend on the client and the configuration, so set
+ * them on a copy owned by the connection instead of on the shared table.
+ */
+static void ksmbd_conn_init_vals(struct ksmbd_conn *conn,
+				 const struct smb_version_values *vals)
+{
+	conn->vals_copy = *vals;
+	conn->vals = &conn->vals_copy;
+}
+
 /**
  * init_smb2_1_server() - initialize a smb server connection with smb2.1
  *			command dispatcher
@@ -238,7 +249,7 @@ static struct smb_version_cmds smb2_0_server_cmds[NUMBER_OF_SMB2_COMMANDS] = {
  */
 void init_smb2_1_server(struct ksmbd_conn *conn)
 {
-	conn->vals = &smb21_server_values;
+	ksmbd_conn_init_vals(conn, &smb21_server_values);
 	conn->ops = &smb2_0_server_ops;
 	conn->cmds = smb2_0_server_cmds;
 	conn->max_cmds = ARRAY_SIZE(smb2_0_server_cmds);
@@ -255,7 +266,7 @@ void init_smb2_1_server(struct ksmbd_conn *conn)
  */
 void init_smb3_0_server(struct ksmbd_conn *conn)
 {
-	conn->vals = &smb30_server_values;
+	ksmbd_conn_init_vals(conn, &smb30_server_values);
 	conn->ops = &smb3_0_server_ops;
 	conn->cmds = smb2_0_server_cmds;
 	conn->max_cmds = ARRAY_SIZE(smb2_0_server_cmds);
@@ -285,7 +296,7 @@ void init_smb3_0_server(struct ksmbd_conn *conn)
  */
 void init_smb3_02_server(struct ksmbd_conn *conn)
 {
-	conn->vals = &smb302_server_values;
+	ksmbd_conn_init_vals(conn, &smb302_server_values);
 	conn->ops = &smb3_0_server_ops;
 	conn->cmds = smb2_0_server_cmds;
 	conn->max_cmds = ARRAY_SIZE(smb2_0_server_cmds);
@@ -316,7 +327,7 @@ void init_smb3_02_server(struct ksmbd_conn *conn)
  */
 int init_smb3_11_server(struct ksmbd_conn *conn)
 {
-	conn->vals = &smb311_server_values;
+	ksmbd_conn_init_vals(conn, &smb311_server_values);
 	conn->ops = &smb3_11_server_ops;
 	conn->cmds = smb2_0_server_cmds;
 	conn->max_cmds = ARRAY_SIZE(smb2_0_server_cmds);
-- 
2.43.0

