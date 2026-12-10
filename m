Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890664;
	b=LjyfPO5UnmjVyKU+iLHUryT1NOtVnHHkNm+whpjRGGTB30qJXIz9yP4wc7OL14QcO339
	 I4B2kEcx9vVRlH7ZskYeVNxfqTVpw5kUS7lNVnduH1YhfJK+rRwSNAaaneEsR75twQm7G
	 hYnffZN7bjcksA1fygryMuvtuYjJgd2vmqXpmmqJylrYQ/97wv8zrmBjmzrHpFIMpuyRv
	 b+3gEopCsuFefbKWkbELCYOfP0FDZ+X83JgcAHYcDedZRXSJLtiv/LmQ1cY2EBativsmP
	 cRl+KLdGrERHa1f5RdxC5+aA5KyCzkcrVkg9TTzBAscljxnNmjCy2q0uJRCYYXonH7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=baX0uOuAFizNTsTDSKWrZnJ1i/LidaT/qdEz9s6Znmg=;
	b=1NMWROUHhSkOB4VC/TfX+GBU/W1xiCIEEJMzXQnXzS8Ul62PseH9B0664gaPaMOHXVkv
	 foBa477kMx3uZFao3JMT/J1iukfuUrVyxMVwy8wlqyoOVd3bBbpCBld6URIAeUHIFI/JG
	 3RpMQn65XlIqVO3uNEUd+qESg3uRrZK2IG+KbqsrvEnqDeugkgaeqkMGbzfO83pGuDjmy
	 zqHRTt/j6lyMuqBXThZBRS1U2uENm+/vxUykOeQ5qmtaa2XN4b2wfofK/fchhYHtxwtVa
	 9TIqz/vYmLvAo5P7KvePwvgZkwEVldiy49WQXBpRxV7Psgb5ImGI+KFgmyWXIj+uYhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=manEkTWL;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF873606A325
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 08:17:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF873606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=manEkTWL
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c84abcb549so1487870f8f.1
        for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 00:17:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796890662; x=1797495462; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=baX0uOuAFizNTsTDSKWrZnJ1i/LidaT/qdEz9s6Znmg=;
        b=manEkTWLQRcNev/sidGiGbiuY3/MBy/DX78wLHiSMD5+u61RPK9IXYNRpl3yA1Je/C
         0ZtqkC+HZsVqEUosRgOjNVeBbeUu8fDm7BKG7aCNZO3NZFB5dH90TZokXQUwGReZX1ES
         7fwUHiNuyEAYoxyiF6wgvGccZdFyUNI+L1JEYqB3/p+7qA16JbKo2KK/svonR1hjoRVX
         yWkJGqoJgaNc15y41naiYANAzlHiMLt778kAvOAN6MNSxSEEGSJ8dDL455i27MSPsSzu
         ThFat8HpfmV2YlJqhs3gX/7Yn3RULWxHcqoscWkuirNh62z8LCOCOEyMEGO5boUepTvz
         Tb6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890662; x=1797495462;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=baX0uOuAFizNTsTDSKWrZnJ1i/LidaT/qdEz9s6Znmg=;
        b=XRcFiGsEPIsALW6NOEX3467qv3JiPy7iu0WEbUaDG2FDWjhSAVZko5B7hfCez1hG7H
         HhrAH8unbUryPv07s7TFElzwJC8ZzUZ526QBPsFLrqYfdoy70SZAdMBdLB6nr4rD1Wlr
         9+GuFh6rdFSckoyXKXdZuXLr20MjT1n8Mzi4uGRDKPsEXB4rvtSmQrMK3yQip4Aq9TCp
         41LkS0L9d0dpuPouMCtmxd/7DRRQNKOme4sxD3021nfYKDv4/weK8z8CEsDnwvOBIt92
         pE3QXwUbz0RNUq7yN7WSBTvwlTnd9YYgzaxtriApUzyzKEXgWy7fFUsM94tm6kVHZv6a
         eO7Q==
X-Forwarded-Encrypted: i=1; AL+hErEv+gNCK6iVmy4Py0OlXzk9hgwgI4Bnu0FGl4cI4Eex00m9OE4LajuEvoh7VqmOLrju6N16YSXYegZV@vger.kernel.org
X-Gm-Message-State: AB4q+uEQk4BJ9dX66dnOfITOs0r5A20/lIyHuOiqLTkDiccux1GSjy/l
	rczfi/Uku7jHNlkL8lEAnIpHivuq/yfov27t/6vqvZzcAta4ppwEz5tCdDiTxARNZ6x/3BxaOoF
	LnK4mXEvk
X-Gm-Gg: AZFdTZcpBbf90psbfpZRHEXV+nSPd4LU8ueZxmS6Vte68HKO3LKqymLrPArlf4LY7Vb
	VtdAcHC39X/nzGjqIZX0q7D03CqIT21JdLMAbBX6/Se0rvhI19x6TGmlF3rfBk3fyeO57KMyPom
	uzG3DgOcx/TXxnAsK3YcQcjfD5mYlEsZJ0v/TAuE0H14BtGm2DM2lwolLYFF6mfgsg8AxzsAaes
	FizZNvLvyKFdiqGR5d7VCkl4hICHwP1+Hp387xciTIzPaygybeUUWtQxDpMnMpqWf3/zDHtu5XU
	Iu5yUEUAf7yvmP6vvhU98ZpPTkKLowUPDgUpMRfwGhvyCDBu8M0YeXclHJq5r1+CrbO2Zxfn4Bd
	EbrO6cKadu8OI3xijXxcwYfp9SErU42PunPtqhEP8PDtFwtUVBITLoct6gqxJ4sB2gAkWMHNRcS
	Zgo2zDiKCjA+pAjbTeleVs5tLvxwehcC4bIABj97+3fM2gs6Yok/63Ycfp4amymm2+wtRK+HHht
	6WoGGAI65tWOEcmpzLV2FW+E0VFa584ATvcpdj/2czVsOfFK3ILeV+vOR8dlW8LN2S9EZiW+vZT
	MsHe9uAT1XBxEMes99svZs3nv1ujwKK168XnPzEcfCOy2FoRgYjOavx7RSOb0RL1CkFj
X-Received: by 2002:a05:6000:61e:b0:48f:fcac:a5e2 with SMTP id ffacd0b85a97d-4e04c2ff25dmr9644712f8f.38.1796890662052;
        Thu, 10 Dec 2026 00:17:42 -0800 (PST)
Received: from rootsys.at (clnet-p065-070.ikbnet.co.at. [83.175.65.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e167dce64dsm6244001f8f.15.2026.12.10.00.17.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 00:17:41 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	RootSys GmbH Research <research@rootsys.at>
Subject: [PATCH v6 1/7] ksmbd: keep negotiated capabilities per connection
Date: Thu, 10 Dec 2026 09:17:33 +0100
Message-ID: <9fc75f27e177ec12f1b40f353de2b9ce7eb14f0b.1796889999.git.research@rootsys.at>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <cover.1796889999.git.research@rootsys.at>
References: <cover.1796889999.git.research@rootsys.at>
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

