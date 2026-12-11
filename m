Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973438;
	b=MZesX7VKJ55mK1otp3Jdc0wcxt7jlw3TtKAG7f6J3WCT8E1yMok07YOUfGd0eA7p/x7T
	 vGghm8PgppYJZs/AkKAHjNyjDrBKgjb9GHGPz9G9oAn6kauuNDc0MbxjM/36EnBkgAknR
	 tl8ZlX9bFxtlfzw6kf+jRpdXgEPdeyMhOWPIZDAxjqer5Kj3ncg9ZeVMVjjE2t/7bZv/f
	 12KcAX7C/+j3CIU0uHKn6dVtDao5Jaa1QXY8MW4uSy6S/fRC3lprjzmMJIQ2X/ag/JVxc
	 nsPm1OviRB9pcNvIB8aFy8gDAaxyyseaVf1tBCDpXa9GWGSStH9gnEDDbd3b+CsI3sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=baX0uOuAFizNTsTDSKWrZnJ1i/LidaT/qdEz9s6Znmg=;
	b=w4cgrvjzeFYmB+NAXHOdQGFK7tsOdmTq91p6AcLdHClPpksHr1HDtWacENFCgTpxVK8p
	 nZxPSxz0kdEz6T7Kuwnn4t+AQW3jfx4IYaSF7pf/QUMOO7YhxnQfYQNP09hU5XbJQXeBO
	 d0eGMy4QOw1C0Fbs2wmwtiaQ0jB2ykBThCLXD6l+PGqmbk10Vk0EKvp/YoW6SKvDqFQ3K
	 YD2FAgEoQL8sKxdkg7YAwg3tqDISyRmf4mz/GfHHdXgE7eTVNpx8MAPKzc2mXscy0s5/K
	 eaRiPk0s+bi9Z/ljDFCvp8jwxYQRa5CdMqRGnvDL5CZWLBDD7BZ9fVwOhsnbjrnLUiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=mt+gb1zX;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1636606A325
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 07:17:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1636606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=mt+gb1zX
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-492690dd5daso377129f8f.1
        for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 23:17:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796973436; x=1797578236; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=baX0uOuAFizNTsTDSKWrZnJ1i/LidaT/qdEz9s6Znmg=;
        b=mt+gb1zXVCeyI9UZN9dWuBzBhOk72eJI7mOdlfvZ8n7WedsheHXodHPRWn8r8N70QE
         OQUAnobdpOqNPosmTmV2lHJGVBp0KYmqNKa5G2c7G1DU6bPRPlApmLgPs9A5E4C0EEnp
         8ujOLVqCgCYzZttDqzm63F33lG8S+EPf+kE2gNarWCilLU0W9N1pSY3C/bo4DUcW0HBL
         cc3jkr8yavM3ybQ2CH3aqzPiAMug3955mi+N2qg84LA0tgK+lQYco27CCUr0jpB8VYfb
         tOO9Wo2CpSpaq77p/5eDPnmFkJiSnp2eh50/UN5Yi+0hhkt1czNAJZzxLI35viWA5UBX
         qipw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796973436; x=1797578236;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=baX0uOuAFizNTsTDSKWrZnJ1i/LidaT/qdEz9s6Znmg=;
        b=nscuPJpy3Zf4IBx6COojkrKRqvTz/4toBD3xHR/Fd4GC1XKwjdU2IBO5uD3/DTWu9j
         pbYH69CCzSaJEmTzeiXd5DglmeFPQrP8dZJ9y40brjMgR/EyzOzzz9iAmUViYoGqKzm+
         l/gUWHm5EwdBi7h+tNZ2ILRoAdNfWhxA8zhDyqENa9MZHv4B6TVcDkPc6ycR94Qwy+my
         MSAL6pSoiKAeLKbYuB0fyXH3rKpi9vq86qy0ZsoOFrtNC3bScLOef7Tg5LgsWWubkMjE
         /XSTp+xBjBkJ3J2oE9veQDHO6K6aO0qfFuVyg5qptyhG87Da4lf0MN3w6epUEF5xQjYs
         C54g==
X-Forwarded-Encrypted: i=1; AL+hErFFjy+YXuQAxvgHKoP6jY4x8EBmM4gMuFInmFlPKxnK0rjukUJDf3R04xGf5wmnrquvFchZeX6+d35p@vger.kernel.org
X-Gm-Message-State: AB4q+uGFy8E6XM3FKCnniUAFAS0z92aCIuHEi92IRokwhXdlUJruJZGD
	rqrjknFolWp8PXy2W88awhbCUgWXf+Ty9TZ9HcVzWaSTQMToVeSxX1LioH5MlTXvGLfK
X-Gm-Gg: AZFdTZfcCbhdcygqA/SPgu+T+Z9K2uFlHO+n+QWGcALpj7cBTxfvghyGqpPNLVvOQuB
	0nFoVl+KnkrDeaO5qW8b290LM2WieOYEvyW/uQ0A2xE9oqFM03IOUPv1d1SsThpmZKpvwU1dynE
	e7mZjPg6ommB2xrxz5HalEy6pAxbSiSO3PpfFWl+6rIpFoO2ERuE9usd3W1Tsw4cFk66hdMTdaI
	dA0eZcr0XB3Ybbg4H+dalSKcTefbeFWZBVnNmmeParrU7qaDCVEZeaJkSQj7ihv+21fVy/G0FEd
	quLpeyh1iQ+9SNJ+HJziEEIdpXr/Bm6zxG4PV0IJQOLbngsGhFsmBDBzpjC7EMJ/NnEsXVYoori
	FZTorOZVr0a0WHj/KMCqFvQZpuPUtKkscjC0GjlQ3sE3A4lwBkNJNJEICLKwe3PGgAEZV/xwjJj
	nnImIaNstXm6V2iikAfLUPocbLgjKm63gs1+NIpF6jAyyWnfgEv1OwH67pfyfcAGZCGgNpgLUCf
	BJp9mrx0dck4PoduDqIOOMzRSBb3Xq7ZeDJmwljNkTSrln6VIi0lpFNok1OfAQc5CIldX+2Szwc
	GN3UPDHHUhkcAQBb+qlSyQfBJ5WZlXCxjnc0qV53lAUi+uqikF6UoqSy83KXtiOmAoZscli7W2n
	YhkD6w9xPBb+0Xg==
X-Received: by 2002:adf:e012:0:20b0:4cb:c4a9:d4ba with SMTP id ffacd0b85a97d-4e339d664damr1840393f8f.2.1796973436456;
        Thu, 10 Dec 2026 23:17:16 -0800 (PST)
Received: from rootsys.at (clnet-p094-053.ikbnet.co.at. [83.175.94.53])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b1e7bsm3553941f8f.10.2026.12.10.23.17.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 23:17:16 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	RootSys GmbH Research <research@rootsys.at>
Subject: [PATCH v7 1/7] ksmbd: keep negotiated capabilities per connection
Date: Fri, 11 Dec 2026 08:17:07 +0100
Message-ID: <9fc75f27e177ec12f1b40f353de2b9ce7eb14f0b.1796893705.git.research@rootsys.at>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <cover.1796893705.git.research@rootsys.at>
References: <cover.1796893705.git.research@rootsys.at>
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

