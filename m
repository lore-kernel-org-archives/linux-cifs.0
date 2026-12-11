Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977261;
	b=bnAAN1fukj7/Phy/1JHwtJ5hMDarfpgaqRR6W2/FVPFnSSzYPomGu8kpK9ky4bAWvhnb
	 dcj3Kr02XuIHgyf5XJbZSuSfcSqb7ZjsefBmHUwj79wDXYJy3iVc/iAJ/zlolIzLDSNiJ
	 hgeE5AXrZ5YJZVnYr8YY9wbTkr6BIfUiM0Wl/1UMFQurHKEzoE+I7zxsbFmgMrdKz4D12
	 VNfuOZ0f52/kpqDjAzInlOOylQwue1Bdy75Z5N2BBxognpBcAP5TnIkrHzmU7le9sp2R3
	 76aXyh8p2JucmLCSaRrUmpWtM9unLqKKAdNR4AOS3FkxaVCz84mLu+QZT0gwAJmoZDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4UseEvtCyJjklSGKYMoKMqeZW4oQ1jVV/4R4G8ncnxs=;
	b=2GRjw3iEs8jYPehyDffF8aKH9+Mgdk+JdRwebFWb92uWHSHJySF9djUwmVSoeCf52//8
	 hq5NAp+uvFZh12Oh1orjt5V6zt/H2Ru7uBPwEDblwfBv8ISMeuQX8qKmCwAZ69xHMhznU
	 6VLkjub8C0WIZug7x20CJ2xIsC33GtAZofxlL9R6sj7RM00lrK2eMzfhIbV1eiAK0kgYv
	 4eTd1fP5JBMy1ZcQeP6JtvnwnCHG3IzdD1MH0HDjh/NxulbgL0l3wkuGJSTxtbAdQoEHP
	 zmGntMswL+1J8YXMGgXQPXBEiqiv7y06zlqP55Amk5Vt9w136U/9Y447gfLIJTUB3KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b="mK8K3h+/";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3B20606A31D
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 08:21:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3B20606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=mK8K3h+/
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so308061f8f.1
        for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 00:21:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796977259; x=1797582059; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4UseEvtCyJjklSGKYMoKMqeZW4oQ1jVV/4R4G8ncnxs=;
        b=mK8K3h+/eyF5oEt5S8wriizwTYxB4jvLuEF8qhxHD2l6wi6+BGx0m5jvAFM4t8AcVi
         TKtwctFM8x5V580VjDyWNgPjQYETd7owRRZSroL0mGBVX/N3FZUgChQZHfy/6su91rCU
         pgVU0EUwgU0z7ZVa+kAyN/3GtFAkjDEZzANHyN9k5QilmNFnYBPt4tE1U4QeUthUd5uF
         mFU3i6uCkjli8TBvpsdrrFaAmm66fb6S1YrUQ4+f10W93CDZ6FbY8VW5RVPvyCOvmx6D
         1nn5o1G/ryEvPZkCgamB9AMDoGdG24roOAzPlgSfMueebOiB4pTWwNf5L/+LThbvkNiJ
         HQtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977259; x=1797582059;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4UseEvtCyJjklSGKYMoKMqeZW4oQ1jVV/4R4G8ncnxs=;
        b=VDHZHXFq4wLM+ukV7AQu41gKojP+Dpy5GOu9RoN5Glis68KkEFPb6YD0FibAyufySq
         FeN9TwKg7iKg1VpS2S07W8ZkhHGV3ZRPKdt5i6RXsdwgB8PCxUu93QUbmTv+yuZuP+gQ
         y/ULzU5An5HnSOS6MaT8mIBW0MuV98mVfD5DCV1m9OFp5147eR2byYOJO/Xk8nTWHEtU
         fsCqDZVlnUry5Dtf7lxectXKu05BiWhWRLtJpg6EzJzOgVCM43clNFvNHlnTdBOwcpjJ
         5WxPz9suTymI9+lDJQi0+3QShbgfrv0/XND2XRNGcXjCAvcBlm3W5caU/QuGaM9l8oPW
         RGdQ==
X-Forwarded-Encrypted: i=1; AL+hErFnKgG0aSHlUyTeEKDswVhy28XX6Xr1+zC8t8/uJeiT9e9cO4wQGHqyYNKGbVUPwZwghAijACCFIU7S@vger.kernel.org
X-Gm-Message-State: AB4q+uEDJ2roPcU9JSzfyWbFubANUxEbGALc44mah5v2EWqCQVocUsdI
	6rhqLID4NigFmKhNPYeJ5g8hrSR5m1HDRN0G9FjRfskLTRg9o5lwJ+n2fx/FVvTZV6geH6w6ZfB
	8vKs3rb8y
X-Gm-Gg: AZFdTZfIH7VzcRu2dQsmFPj4sHITso64dt/YlsKkXjqlwCa9VitJX8BK37gA8Ai+mVa
	jWlg609+HzhpjQAxBsidPtz8tIP/B9mcGQ/R5y0hBTjir42e0I6xuOeKpV0gqiPP9A/4Zt38gg9
	LXjqHZGfYBya+1n8hPxepk5W7UF5GqN23KF2sl6opIdU+AsRhu33pCH5bfb8kkTxK1K7P2XYX9o
	7YOtFNr2iEElYok9Wxc1/OPukm2xcxu8XafozwOKFhChnfZfXB6aYkhoSSGSIMMaUO6p9XGEnAy
	6COw9QpCEJ46ZAGfhWsFqAmgvFP1kLDB8emOh/5xqlN/KkqiDh1vX0qFZLge0KCBhoQ8TlFE5nr
	smeT2mEONfbHOzEHAEWgFAzK5wU3IvuKg46wu7CDGbtUU9/LzvpO6fQrMUPah9QDJLlPA5Tz7oY
	VsnE39ZKZKNFjwAPGQFPlVAJMrjIm2PHh6kJcTi+p6gWBM3KI29oPIL5XmpfDgIQkMunuTxjVfY
	nXnKB3Z5mq2+utwMAqhaKYPwWbIy2GeEJEqqI4iHpd1yEpgn6wCy0uqlqvDrB9AErxFj8cudf8j
	imf5ospiYGvrhRHdjKYpuyTT6AKeSSqQYkKknAGU+s9D5WxrR+1IyB1xXK/nQBwUtH3/At1VIpm
	dM/gS/JfVbE37Cw==
X-Received: by 2002:a05:6000:12c6:b0:4c0:a100:dc7f with SMTP id ffacd0b85a97d-4e3404755c7mr2184105f8f.43.1796977259226;
        Fri, 11 Dec 2026 00:20:59 -0800 (PST)
Received: from rootsys.at (clnet-p094-053.ikbnet.co.at. [83.175.94.53])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34243ce3esm5301578f8f.39.2026.12.11.00.20.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 00:20:58 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	RootSys GmbH Research <research@rootsys.at>
Subject: [PATCH v8 6/7] ksmbd: refuse session setup without encryption when it is mandatory
Date: Fri, 11 Dec 2026 09:20:51 +0100
Message-ID: <702a1d488e303bf06c834e1eaeef5bc8e84d423a.1796976892.git.research@rootsys.at>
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

ksmbd.conf(5) documents "smb3 encryption = mandatory" as "clients that
do not support encryption will be denied access to all shares". The
kernel does not do that: KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION only makes
the server advertise the capability and set
SMB2_SESSION_FLAG_ENCRYPT_DATA on sessions that negotiated encryption.
A client that cannot encrypt (SMB 2.1, or SMB 3.1.1 without an
encryption context) gets an ordinary plaintext session and can use
every share. That includes an attacker relaying a victim's NTLM
authentication, who chooses the dialect and NEGOTIATE contexts itself.

MS-SMB2 3.3.5.5 stops such a client at SESSION_SETUP, before it
authenticates:

  If the server implements the SMB 3.x dialect family,
  Connection.Dialect does not belong to the SMB 3.x dialect family,
  EncryptData is TRUE, and RejectUnencryptedAccess is TRUE, the server
  MUST fail the request with STATUS_ACCESS_DENIED.

  If Connection.Dialect belongs to the SMB 3.x dialect family,
  EncryptData is TRUE, RejectUnencryptedAccess is TRUE, and
  Connection.ClientCapabilities does not include the
  SMB2_GLOBAL_CAP_ENCRYPTION bit, the server MUST fail the request with
  STATUS_ACCESS_DENIED.

Do the same: when encryption is mandatory, fail every SESSION_SETUP
with STATUS_ACCESS_DENIED on SMB 2.x, on SMB 3.0 and 3.0.2 when the
client's NEGOTIATE did not offer SMB2_GLOBAL_CAP_ENCRYPTION, and on SMB
3.1.1 when no common cipher was negotiated. smb3_encryption_negotiated()
does not tell this yet: init_smb3_0_server() and init_smb3_02_server()
set SMB2_GLOBAL_CAP_ENCRYPTION in the server's capabilities
unconditionally when encryption is mandatory, so it holds on SMB 3.0
and 3.0.2 whatever the client offered. Make it require the bit in the
client's capabilities as well. That changes its result only where the
server set the bit and the client did not, which is when encryption is
mandatory, and such a client now gets no session, so its other callers
(the NTLM SEAL flag, the session key setup and the share encryption
check) are not affected.

smb3_encryption_negotiated() also holds whenever conn->cipher_type is
set, on any dialect, and only decode_encrypt_ctxt() sets it. A 3.1.1
NEGOTIATE that fails after its encryption context was decoded, for
example because it has no preauth integrity context, leaves the cipher
there, and the connection accepts another NEGOTIATE. That one inherited
the cipher and passed the check without offering encryption, on SMB 3.0
as well as on 3.1.1. Clear conn->cipher_type at the start of
smb2_handle_negotiate(), as deassemble_neg_contexts() already does for
conn->signing_negotiated.

Clients that worked before are refused now where they cannot encrypt:
for example, a cifs mount with vers=2.1 succeeds under "smb3 encryption
= mandatory" today and fails with EACCES with this change.

A guest session cannot be encrypted either: no session key comes out
of a guest login, and 3.3.5.5.3 derives encryption keys only for a
session that is neither anonymous nor guest. ksmbd still derived them,
from an all-zero session key, and replaced SMB2_SESSION_FLAG_IS_GUEST
with SMB2_SESSION_FLAG_ENCRYPT_DATA in the response. Fail a guest login
with STATUS_ACCESS_DENIED when encryption is mandatory, as Samba does.

Found with AI-assisted code review and testing.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Cc: stable@vger.kernel.org
Signed-off-by: RootSys GmbH Research <research@rootsys.at>
---
 fs/smb/server/smb2pdu.c | 28 ++++++++++++++++++++++++----
 1 file changed, 24 insertions(+), 4 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 955f20d8a4bf..0741d54e0816 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1729,11 +1729,13 @@ bool smb3_encryption_negotiated(struct ksmbd_conn *conn)
 		return false;
 
 	/*
-	 * SMB 3.0 and 3.0.2 dialects use the SMB2_GLOBAL_CAP_ENCRYPTION flag.
-	 * SMB 3.1.1 uses the cipher_type field.
+	 * SMB 3.0 and 3.0.2 dialects use the SMB2_GLOBAL_CAP_ENCRYPTION flag,
+	 * which the server also sets when encryption is mandatory, so the
+	 * client must have offered it too. SMB 3.1.1 uses the cipher_type
+	 * field.
 	 */
-	return (conn->vals->req_capabilities & SMB2_GLOBAL_CAP_ENCRYPTION) ||
-	    conn->cipher_type;
+	return (conn->vals->req_capabilities & conn->cli_cap &
+		SMB2_GLOBAL_CAP_ENCRYPTION) || conn->cipher_type;
 }
 
 static __le32 decode_compress_ctxt(struct ksmbd_conn *conn,
@@ -2003,6 +2005,8 @@ int smb2_handle_negotiate(struct ksmbd_work *work)
 
 	ksmbd_debug(SMB, "Received negotiate request\n");
 	conn->need_neg = false;
+	/* A previous, failed NEGOTIATE must not leave its cipher behind */
+	conn->cipher_type = 0;
 	smb2_buf_len = get_rfc1002_len(work->request_buf);
 	smb2_neg_size = offsetof(struct smb2_negotiate_req, Dialects);
 	if (smb2_neg_size > smb2_buf_len) {
@@ -2423,6 +2427,12 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 	}
 
 	if (conn->binding == false && user_guest(sess->user)) {
+		/*
+		 * A guest session has no session key to derive encryption
+		 * keys from (MS-SMB2 3.3.5.5.3), so it cannot be encrypted.
+		 */
+		if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION)
+			return -EKEYREJECTED;
 		rsp->SessionFlags = SMB2_SESSION_FLAG_IS_GUEST_LE;
 	} else {
 		struct authenticate_message *authblob;
@@ -2707,6 +2717,16 @@ int smb2_sess_setup(struct ksmbd_work *work)
 	rsp->SecurityBufferLength = 0;
 
 	ksmbd_conn_lock(conn);
+	/*
+	 * MS-SMB2 3.3.5.5: when encryption is mandatory, a client that cannot
+	 * encrypt gets no session.
+	 */
+	if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION &&
+	    !smb3_encryption_negotiated(conn)) {
+		rc = -EKEYREJECTED;
+		goto out_err;
+	}
+
 	/*
 	 * A binding request names the session it binds to. Without one, the
 	 * request would set up a new session as if it were binding, skipping
-- 
2.43.0

