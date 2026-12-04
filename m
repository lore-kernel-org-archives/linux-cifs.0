Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796367212;
	b=c0Ma3KCRoCkWGuePTLxhLg7S1eNTkdhJJfH9oelp9QTAcEwuu8s7WFDyWhzL37JB2J6u
	 NcI31YOJ8+kzRqu5M4s/oMT/IfXMo+FQYu3I0EK+hGrTovjricZyyfW7+4PhOGoFbfGsx
	 mBS1avfEgP5JQRR1wr1qAzlYE0O8+p6g1f0xGNhCSbO0Rgiw1LI8WLqtdlZnmnzcR1K1t
	 ebgRJ5EAZ3wzSE1mWGROW5m6eI25JsfxoxhNcHlLbOPex+7YdeW4VlXOWJbm3WYbcqzu+
	 bwS8dTVShrNSmOU7YqO5j7BOsP64EaFgRT9W+pmvZwMIT0r69xvqKPpGNDfq+/H3QQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796367212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=baX0uOuAFizNTsTDSKWrZnJ1i/LidaT/qdEz9s6Znmg=;
	b=QtPghVCuTRElPs2LiTjxsLG4HYhoJNAn5mVVr4WSrJdATZrf9u+upcvbvLQcBrDSunzL
	 QMZ3jmKyIDN2AnFKgPHzcc43ovweEIZWprDBamf9QLP1EGwLI6VGV7tlL4aQfrBF6R+4w
	 BonHeuNB4gP+y88TEDgs/GNCpcaUcgVuyaLwxdAvAkUC8Jjp94kVTsHon0Mrr0O3HAHnh
	 +VymXod6jvXIo3wwppjy6Fw2sD0TGIkQBvd64c0zy6Q02U5n0SHYRMUnG0n8LDVO6KX4L
	 SzlHbWwayQtgTVMfh+MYB8FjS8xuhbtd8g1ukfsQMn9yBL3sS2tYVwKj1Vzt8mDz9TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=hxjZD0EO;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75115606A33E
	for <linux-cifs@vger.kernel.org>; Fri,  4 Dec 2026 06:53:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75115606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=hxjZD0EO
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso4023065e9.1
        for <linux-cifs@vger.kernel.org>; Thu, 03 Dec 2026 22:53:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796367211; x=1796972011; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=baX0uOuAFizNTsTDSKWrZnJ1i/LidaT/qdEz9s6Znmg=;
        b=hxjZD0EOsUiL+VBCEPeUMUb2ZDw1HxpBdxrlQrB3ofK6a5lAECneSMBEUdBfmx89wA
         O2qBfFursxqlvOlhmGvWOovIHnqFZtV3eQF3+G/uq9cGFADtnXoOSpvTC3sK4MYU8YLS
         ImNtfuH5le2M7ilAY+JwAnommHqkkOujEoOdsh8gOS5EWLbqjasQ+oCgrW9JUCyLuM/Z
         r1Y9fpKLJCPfyqxLjoXyK1edZ/jtDhEmhU4ZBDMoppykT+2hpviA44xLU7u3hIqs/jzy
         eELR8DlU5peETdUmTu0LpWypxTZjLTwokuvsu2ONzYgtm8bEMVP9cohDwIKZzuG1G1oU
         ROIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796367211; x=1796972011;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=baX0uOuAFizNTsTDSKWrZnJ1i/LidaT/qdEz9s6Znmg=;
        b=xYWCv+ct5UKhLZ1+jousWXV8jHNuD3B9kSftTtslUJBx/fGR6O6cqRm8/93EoNru9C
         gAnLZtOhld4VaLDBqbucE2Nuhoygce/PJY5QXt1RRnYq461qN8VmVXjhEwz3xSCzjFaM
         KN0iIhOaHMm8eypsjDzIc216FILeZJOLLiRPqjdi2/0j2muhX8fmsPKTlEfDOw5c9aIu
         OzHaXugWLdbONByr/FIdrC8Okk6HYYd7PhVtpt+PPpCAjvmhLG4adju7fwHhxGUSb5bo
         1cFl3YGTKhG9Xo4VTxrWA4ntSKCp4bFQIhy5Z/Poq1grXyW3S/omy9+Lo2xOWARJOwXA
         M9eQ==
X-Forwarded-Encrypted: i=1; AL+hErEhOvbLEfouBkOesTnhUd6Ya0ZONQyOwk/VOgzTkrlVWVQEfRQYBJ3QIayxrDXMPYW+i91XVFqgdf9Y@vger.kernel.org
X-Gm-Message-State: APuU4Z9mrVvtsHkXjHcSszwbhlkxsNjOGbEuQWbMhEeyzWMc0IcypAkG
	9tH6epES+2etmLecoikTE2sB+KmAywdUFxfyLnRXU/hYcovmymJ8Qnm2blV4C8F+exA7
X-Gm-Gg: AZFdTZcH8V/4+yMUe6dIcBOfHuDy/oX5csF0f0b/gKpE+lZf8Rfz0DWSX6aROJek96l
	X2OjikrRf+31jOZRSsSNeebD81TUD3qxj6q5kRY/fPnynYto2l7vUbokZCsMgFNB0X3rFAPRwnF
	VnLzzgYftzbkrc05svODKf9loy3ec4I+1DtIAY7Ibj4um69cebfR/71N704BNU1/igU8FZlQwFL
	4+Yoylk1xemncGl0m6dnb2pwV5FDgrypQ1zP2syieu60WLwuCOLpUW/2zz5+vpSE/UHIMvylLEC
	NkmrojlxLnGALp+3aUFyrsYMaputpKNMR2ST6tJl56nBDV9H6y3vyUsapVNliG5ZMVOVwASPUsS
	9P+xzZrbRNlQE1zpG1pQH/vpS7LBO1dwJOdKG0Ox2DNobawbnoJVkEwr4JgP/QLj5NyTXHdAfqv
	oKHLxuW2x4pjcQf15egk1DeE8ThTBN110T39GorcL+1z/bDcbsYboga6F1CCWHg4jrqrTJQLRpd
	T5438deUafWxEtoZUoHQuf6ytq/XO5moCB5sqHgrMET+MvNbGfIC5EvR68LI8OBxruTaOqNKHZI
	x1U8/jmpYPnBylv//6r0LujDz09T7OgNG2+KNL4FpNtGfPn+9iT96ChGQORGS6E=
X-Received: by 2002:a05:600c:a086:b0:4a2:526b:d410 with SMTP id 5b1f17b1804b1-4bbeb8c8e84mr15826705e9.13.1796367210993;
        Thu, 03 Dec 2026 22:53:30 -0800 (PST)
Received: from rootsys.at (clnet-p094-053.ikbnet.co.at. [83.175.94.53])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435dbccsm3637349f8f.47.2026.12.03.22.53.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 22:53:30 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	RootSys GmbH Research <research@rootsys.at>
Subject: [PATCH v3 1/5] ksmbd: keep negotiated capabilities per connection
Date: Fri,  4 Dec 2026 07:53:23 +0100
Message-ID: <fe646a4b9fc7a62c8ebf92bd6ca30c5808e356a9.1796365947.git.research@rootsys.at>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <cover.1796365947.git.research@rootsys.at>
References: <cover.1796365947.git.research@rootsys.at>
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

