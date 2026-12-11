Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977257;
	b=BVRKJsahim0ZB6ssI8VoNl9LpZ/nQocgMjUY5pelp01UrWni5VHLTowZCPJvpz6PSNds
	 OF8a9ryj7ULALF1t3F1h2EvttcD+oY050dEO9tFfGVJBxjchaHMyQjVeLougLtDi91tI6
	 MVeu+vlJVybYpizAoZ8yog/tPQsfN3kNsBEkfUamtJ9GpH1QbydHKjaNZqJaDeRqy9TbJ
	 Qm4YjX8uO5FhBu2g6QJwO2LVCZ56jS2RJ4Azq4O4SMWj/rQ9vXasY+fPBqqF7JMTAawxr
	 +RzlegTeuFVNKuFynks4E42qWAMHtVwBBsqDNerrcU+TRqSMbOk5PBgA5IkXGRi8O6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=baX0uOuAFizNTsTDSKWrZnJ1i/LidaT/qdEz9s6Znmg=;
	b=x79Wh+NNYdeASZW5ELanq2wwP5P+liSVeg+gxQdmwEYJSmmAUO1G+Mx8JBoOqyltPeTg
	 fqJVL82d22wUacEpma/V1RIgEsW9ipMSB9mipN/jqDXN6F34j7eRXV3bhMjwYIM+3v+fd
	 LE30w5tEHkQvO14qVYc4jLYjHiZskPAJ5eFfvCB/7iIlBJF9LKInVQ2yOIUQljvET+Vnh
	 38ClFFeivpxGCXe7p9LN6nPK+y+SS4V5X7GeyOz6OdjlNh7UWOBfouqnpmNC0BAeM5ouS
	 50hH4kebkzI8KTv+uQDKg+6zbQ+HpQfBXR0BeiEENmGf7Yt9Mu067uE+b5hwsl6KJSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=fwSAie0Q;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBE39606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 08:20:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBE39606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=fwSAie0Q
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so5296315e9.1
        for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 00:20:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796977255; x=1797582055; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=baX0uOuAFizNTsTDSKWrZnJ1i/LidaT/qdEz9s6Znmg=;
        b=fwSAie0QZCK5WSUYt3UZXmzAL8H4LDquBY0NME3nC2VCs77cftLgGuj4Yuq4/HPMoQ
         PVh8YBX9+NvG98zJq0E9Nf3hZHxPiZ+QwqPNoBP2/zMtZq0KHZxRZaveLHvPLZ3vbcoG
         GoZjICVg3Op2ullQErtW0cHi6SR7Efn4PJAC1oqYh88epfXJIe+ME6hmE9JUOFk3F2Cy
         EDgnEHqO7zKMsbBvYUjj2UC7MpzoVP3OuQNrdBvKO6G6zxghS8UpmeEu1JcLAOxFxz+/
         HN6LTnq9lg4bOx+KX+TIjNkHcZrmRx/7ujE3Gz4QV3ELk/dpF1PFO+wWHJQ2c0cWdFbd
         K4ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977255; x=1797582055;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=baX0uOuAFizNTsTDSKWrZnJ1i/LidaT/qdEz9s6Znmg=;
        b=y6Xlf/rzSOaE1GPoU7TJFFMmG865IvKQhMNDyMgQEeQH49BpqVsA6X/fw5crmKSV0X
         W+uqiW/YmXlf5qCwfX1G8AsegTkls/CNQ8TkkhP0QJOPpmaq/2JSOnZD6TIplg2xQbfd
         gtO4iKNjuHjEn5YNSoTf4BVBaRGOc3OVd+8S0ltEzoXxMNgF9p4NFimUJtWvsWW2FzVp
         TP7LHeMeQQgFlEz4R7uRQbpRlS5O5hWMFYqGRZyQxbOKPe7rRpu6D2gxQGG/7fpWooOn
         +WZe1gJw4YozbUxglLy+ElIZ0qInDXi2GY/iTVaWg/4yHWEy+dky9jvWIfNyBAgz8kCB
         fZHw==
X-Forwarded-Encrypted: i=1; AL+hErEvT1T7ZnK2Bz5goYB+31wB0TLEApo7YFauGF+3E7tw6geqUc1xLhm55cyk/slSPK33TSueOORMLDmg@vger.kernel.org
X-Gm-Message-State: APuU4Z97L7kYQn7Kz8/fx0eGqPSciO2bimua3SixIzqhYBvuYuFp/l85
	nOOUS3DakhznwTTagUjSLCHHJd8wrrtUt0/Sn+FPJpRQuDpm8mS8azprKIcE11mxhGro
X-Gm-Gg: AZFdTZf5DrBJjG1CiQwXqNETOFzPs4wp0ZO5y50zLLtHovWylhm0aCL83Da6dHWA0Ld
	gv4IpwSZXqsXUrnqdQclkyEPsMpO/Xa7R1QgEXnvvbRJFger72+nMUGhppRhOCwueYFqD57nCjM
	U0f3C8J3A60mhVZK+IZ+6/rjqgBWIHNSGm4MmFpNgdA51ww8V6rRZDdqkFlTtoUsTNxMWgQFX2i
	7M+azfPHOwLzDSzDNobPa1t4ds7Ep4Q0sdEaHAAohENdEjzDUvDmvO9p2wDe4wwxl62D5DN14tg
	ItzQrwM3nnUtsqZzzz/QGpcJgqYsjPhwL5KRPwRxZMq4hVTPe7XVNrF0YX5SVAlmyoeSEeLw3sb
	+ooXZ7uuq1mjj530/SApjIufqzfEnaVD0Hu2AAqr42ELiCmvg3+9vFxoSdVuHHzXBM8D+AZZwMl
	QroQNO48H+IZ0GqvxRlJtU7ng68JS4jgr7SAXzroM8RL/8xSq2h0+zsYtl9SNlLh/yVeyr32Pet
	xQnCdpzPIO2CABrED/dIoP5G0iui0XuBdn+wwcnlcTuK8oG144LbE1P3RDJAIqx+f6gR2uaiy2Z
	RZCvn6oE+u4ed8dz5pFNFY188jZ7BHYVOFc69RwUyZrec8U90P3eCwjjtsZSqxf0DxgSr3QxhP9
	Zey4qQeMbvS1jeA==
X-Received: by 2002:a05:600c:6995:b0:4bc:268c:ba9b with SMTP id 5b1f17b1804b1-4bc27a46af9mr32647795e9.30.1796977255234;
        Fri, 11 Dec 2026 00:20:55 -0800 (PST)
Received: from rootsys.at (clnet-p094-053.ikbnet.co.at. [83.175.94.53])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34243ce3esm5301578f8f.39.2026.12.11.00.20.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 00:20:54 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	RootSys GmbH Research <research@rootsys.at>
Subject: [PATCH v8 1/7] ksmbd: keep negotiated capabilities per connection
Date: Fri, 11 Dec 2026 09:20:46 +0100
Message-ID: <9fc75f27e177ec12f1b40f353de2b9ce7eb14f0b.1796976892.git.research@rootsys.at>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <cover.1796976892.git.research@rootsys.at>
References: <cover.1796976892.git.research@rootsys.at>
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

