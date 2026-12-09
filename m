Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804854;
	b=gUHSYM888vJ7MIaFmJv01MEXcbY73qSYLs34FG95FF2Ua3niivV9skgXig4zWeBsy3Dx
	 WtXyyPI5JeI8mFbxPzPyGt9CnrDvIKl/oGOcvtyJPXonxrz6E/SiKG0pXsaRd+yHxgIrx
	 15dsFIn6gPbP80S23PE9MP2QXJyxmWJp+Cn72iNfKqKtDN6I6niPlJvEJF+n7DALnpvp4
	 DH5i7z25sIKNtgrQ7W4kV9ZljgZ2YMMu9gcfg67RKKnHaMggK7fNqIc7BzArRE5bwDzrF
	 ZASor2uXFm/fVQxN/rhg7zJnLV6egbNi81oqRtQYAwZRUO7pYzrnFJ6VVxRsyu4JF2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=baX0uOuAFizNTsTDSKWrZnJ1i/LidaT/qdEz9s6Znmg=;
	b=wVULlbTeGCJx+JQHsR/b0DA7vehjZeXCNIBNnwCZ7G83JZhCv5C0A9/vPbW8mPNkbkGu
	 azQg+qjWkEjvqjrge9pC0W5Ha0vTaNk3Kc90+XhwpsjVWfDPDSGGVGqmZIsO/Hzm7wqno
	 mASxGAKjcxM74Osf8hHadp3aHNNFmDDltGGJ9lpoNcMLq3uam0Bh1cFOUXglNWsfLMiqM
	 Ym/sJ1eNpNzawS98KKrTVeJ2xohtvZi/BhATl6sqNrOmoBxvFrrPXtjy2LTcREzGvA2HC
	 r9DbfGA5PFvDvRAsG0R2xWJD8/yYzb02xnbq1pxKOijeahM6s7c2maFnhYFKUYnlyRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=OYkCJl3a;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFF1E606A336
	for <linux-cifs@vger.kernel.org>; Wed,  9 Dec 2026 08:27:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFF1E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=OYkCJl3a
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so2107205e9.1
        for <linux-cifs@vger.kernel.org>; Wed, 09 Dec 2026 00:27:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796804852; x=1797409652; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=baX0uOuAFizNTsTDSKWrZnJ1i/LidaT/qdEz9s6Znmg=;
        b=OYkCJl3aHPvrV8s3tUCdPZz5heiurUWzjbnQwdN8bz0JlLf0G/KfBN3gdE0VPAIW3Q
         hgpUkgW6QpELSajjYGXA63KEBaY/4ZbtZi/MjWmzUUPS3b7vrFW+a9HBkMQjwKi0vr75
         Ff3/VkHMDbkKWM4RYwzvpZg1rqAqHSj7CgwWCkcb7bYxHn17Vrx57fYtNiG9DkBdtooX
         ZD2f6vsYlHN0rqkQFT+CQgYSVyakSoPLHr11XvVPJp2cVHuLi2E/+vWmqrny0veHHyvQ
         A4Riz525dJw44R9XqWeDbUhT72EsaUj9IO4PM0A2putCevl6ppgGbvtLUyjP9LVVU98J
         9fBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804852; x=1797409652;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=baX0uOuAFizNTsTDSKWrZnJ1i/LidaT/qdEz9s6Znmg=;
        b=SX+F+zhAdGtVGJpJN9uUsnpWDUww9ekelnCZRfX4JLSF1rFHNvVlyO3MVZUpkYZHz8
         6yBXlVk6BMHDvbrea+MPO3dGV0R5aqGDhFKoZ+JXStqkDnzsm3AIKQ5wSvp0Q5qtSk1H
         AFfm2RYtNXDFnxyhyzNkcc7tPuhSQUUAq9+J1Uk+xkTpytFdSuWs4AS48uTxu6xltxAQ
         thB+txbTqASkP4OJ83Oeye4iqDQfJrl5PBeTFy51IB6D9xf/XXsJr9eewB0dFzcin7Eg
         pTxCceE392DbUV6U4UAuWC5KfP4xLwszElhtrL5JG67sQUdHlYeempSAuZfhO/MqG9ue
         wj4Q==
X-Forwarded-Encrypted: i=1; AL+hErEswhgwv9ZdmZm729poVdrUGKvTCff88NzlZDKLjIrzfECTVy/NGZoe4n1RcJccrHsZ4gcb9bUSIms/@vger.kernel.org
X-Gm-Message-State: APuU4Z8H85wRIc0XnkwB81ZLBac4cscCh9wxlIaFUyILejz/NjJNc7ko
	2vA/g9dRmdizBi7i4AuhnH4bKwiA0BBsy0EwvVezHRX7YDQT/ayv/4fg5kuU2dk/bqcw
X-Gm-Gg: AZFdTZdAv/xA6w1yJCUQjzbSBf3Ish/xLxelO+dPu3g9a95A7d85522A6iZigaxjuzS
	sl6trI/J57DnHjswK8RUNEOibEFE/o5K1EfOHIp4OisXTxXVRt8IMb+ZFHHPMmQJSn4czCa3i+e
	pWN/rktEFVHz/DCYTrNn+CMOYAtuppNkFjyYtIUj7rYk4Lw2/6GvcwUN+JNcwHCEgDsMP6BHGNn
	jQmpOnZMWcFH0DQVmazDs0IPbjP6X7zPjmALGaBALdE8t1HUKAIzKEKnpMPDDnMTErduqK85j/1
	Gn0oxc/TyVSvAqlW91BxwjbtpH1y3hVPZWy6EdSCUCS3SrWn/QJAdzOkesetXiqBX6NWto7ZD+H
	ogBTmG512/ZQgvWUhjdVICeqYRBNrzPnTUMEzDqTQCiirpLeOkwVdliVevlGjS0GmEkg79nF+Tm
	9ujXORcfHPSblT/uWXpuxPSrKO4CAJcTF6FWKgHY5t754jEhj6rUcM8sekug0hOolzrUDw75kV0
	1hVi9PPwXvPfrJ5kYDUSuxz7hBdP2OM5oZa86C8D0htj3ox9hVt/Mfi5wm1KVFaDRDJXXq0l5bL
	XDFg02yBDg6OPxiVuyPo6VWXlANstdUQz2QFL8gJbepg75p6hz9lJKouo6H1ctMaCiI1ya0iRhb
	aSsKE4C7vFh1NqQ==
X-Received: by 2002:a05:600c:8b01:b0:4bc:aa2:3079 with SMTP id 5b1f17b1804b1-4bc0ec703c4mr40875455e9.0.1796804852018;
        Wed, 09 Dec 2026 00:27:32 -0800 (PST)
Received: from rootsys.at (clnet-p065-070.ikbnet.co.at. [83.175.65.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e031b150adsm4416037f8f.21.2026.12.09.00.27.31
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 00:27:31 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	RootSys GmbH Research <research@rootsys.at>
Subject: [PATCH v4 1/7] ksmbd: keep negotiated capabilities per connection
Date: Wed,  9 Dec 2026 09:27:23 +0100
Message-ID: <9fc75f27e177ec12f1b40f353de2b9ce7eb14f0b.1796796235.git.research@rootsys.at>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <cover.1796796235.git.research@rootsys.at>
References: <cover.1796796235.git.research@rootsys.at>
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

