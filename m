Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885888;
	b=1cmI98Y9hk9aVNy9Rdz6zhMyOCwaLCa27gCXxt3umAsyeFRdCMD+TUuER9GNt4a/+FAL
	 +WIRmCQW20A4uB2OePMzxq61k8wV+lgA+46j6QSZht0F9f4RZD9EHgPEOXzcs6G0gfimz
	 9eYhz/zuO8y/lIDtH+RYZ/vzR0mH7T+kGvzDJ1fEHt5PkQd6KhlaueiqN20zmLOOP1MZh
	 PBg+CUI6GSkvMkplY8qfvgf/17abshjDqVzgbiVtzNdT32bjSpQgFdLNzeVRy3n4elY6i
	 dVHKQ69pMh+8UnlvinnpF85zrEBzWw1eTPogUVLdEEKXou1v27Qm7bIqXzm7507VrhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NGCsF6RkARDsv9SlFzfE0KS1aviYpBWPpUHR4sSFXxs=;
	b=mUnIfkqUpv1+4gwqOSl/ILQ7vyiuC1VFU/aRfgzQPxj5IqVlfKg4TEzsshNO+NIzR0q0
	 H1Wwt7GBCx5sMkOur/AOLUVKHY1y5Q32Jsj6RTuStrzpyHWqZ6d8i/8/9XV5urWsKgINV
	 3vDc5JPwZCdgB/fuLKxX8wR17Rhb8OQJ7ZQg8zkNBmrlJEzNRNmVVrfz8NKllEFaL36V4
	 Omb6+RKRRgEZirl94AWMTa3KtWDhztng5aQkcmjTQdUn0CThllikTIRPpin0/kCF/t8vF
	 OZ1IX5MQ3s1di/Llt93gnR+Z1/5jjWQeEXgsBUkntaGx+vjyoy/nSHxthijR+uddWbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=BtgEzVqY;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D818606A33A
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 06:58:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D818606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=BtgEzVqY
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so170936f8f.0
        for <linux-cifs@vger.kernel.org>; Wed, 09 Dec 2026 22:58:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796885887; x=1797490687; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NGCsF6RkARDsv9SlFzfE0KS1aviYpBWPpUHR4sSFXxs=;
        b=BtgEzVqYY4JrfOcmkHkkhBRpjXXmLT2EtDmHla65QJ60P3b35tGS28PxpPkmmoIR/G
         0JraHX2zKR3g0iswkwwJfcf+zZwLcKDJ8h+H81y3zrpOFRxF2Af8casm2p3lmHq+1eJB
         fTAiRMMAF5farlcy83OaJR/1o0WYN4jlmM+H5GbGu13fElRMQ6G1XosVgeGTbhQPkFqC
         g3M6Y4a/lpSoK6Oc0G/y1CNQezn5AN/xwxNLRHwzsogrurtGDnnbh6X5v+A75iDzAfUF
         aeTTUE26kuTk35OmE8LnohONRiUW8ETmyAsqkin2IHhh88wk6rM2oUZ5YGHcxbJ/SCZJ
         2U+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796885887; x=1797490687;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NGCsF6RkARDsv9SlFzfE0KS1aviYpBWPpUHR4sSFXxs=;
        b=heIAGSbw+fGrOwLO2srNuPlDUJ06eZWDBws2WryD5xn90OQQeDpWPD9irMLwNu0GdO
         xOdFo+KTKhTxjsMr0P2FKvl1/EH7HxAC5xyLskBJ1rXg7spZLybZm9PYe44nL+3sIz9n
         uIkju7tPML6sttA3RJElA1+UojUj9rVPLJaMYKnD4oNPhiUx/6O03zRxRItGJgHyXPZd
         EDlNOkkjt+RRvB+ccBHl4ooIFFSbuvSpUUgtaI62zdor7wsdrAOgIywXrE4mCKVmz5oZ
         hTkGfiBK72DSK3OG1lqUMyobfkc1PA0PK0exf2fOlicJvXklrfY8kqDCgOuTANFOUKJe
         dd7w==
X-Forwarded-Encrypted: i=1; AL+hErGZ2Xj0x64C1xrcacW9JnIDqYx9MGVT0KkRSa4kYjCqlR3k7q4XSb2u959jBTcTf0dTMJxjBKduyZE6@vger.kernel.org
X-Gm-Message-State: AB4q+uFg6xaR5rZ8malyvwREb3iSdglPf41PNfJhO0B60d/dzR+NQYJ1
	G2jCPq/OOfeHCwxKPo20tq/PMbi6xkMAXt2EnxZvYjGv5vo5sULpTVNvGm397WOWywZ8
X-Gm-Gg: AZFdTZcApKRMVbOnfeTXySd5CZ6zWuzE9Bsfc934745lZW9sWfKjPPxoSDSdu/T9t5Q
	1tSFIOmLo6JmPgfNfSS9K812XvRfqYzoWAOzTICqvek7AAqT5HHxEMOWh2HBxNRqRMDapXSKNzk
	x4cshNokBEN4e0z5wkn0ajno816Hi+H4+rDAi2r9l/Qf2Vz496ZCtgZKSpBddRSF5hi01GgyTcT
	xMiQPIT91EsQ1041bdxVC94mslgVBLwwC9j5Std/bCRr8gOPo3wXp3KSmrkwiziG8SLAtqfvvA+
	cNv0TtkBJtWQxpbSHvF61NBf8Ahg5meVtWxTTy//dqnOB7PT/Xa/cLr0TnPPihO51URjROBBecb
	nQEE4L3ZGZv4ZhjeyzwJWcEJlFpbW8sIrUaQjEZN0DZXFLZs77s09Ri6IslbH/bWOOBs6zhKk/Q
	2M3l5YKcdZ32wl5+FdIXXiBIkAbuEzzHaB3WfLDOLMY14JhDiStPHjHLe17nTCrbPR907uS3heM
	Xi18DYkvo/68OfaHe1miDWGJQHnhjAEMPSiMxDCbCHxIDZR5r/puAra8wVlc+Svt0WS2g8bjd+2
	3nWy9LdItxMqhO1thnERKhayTbZs1/icTMFwrgEkrbEJ0nEK5nlcrI9uraqXBi40rhLX
X-Received: by 2002:a5d:5888:0:b0:4ac:a772:6485 with SMTP id ffacd0b85a97d-4e047286791mr9173559f8f.31.1796885886789;
        Wed, 09 Dec 2026 22:58:06 -0800 (PST)
Received: from rootsys.at (clnet-p065-070.ikbnet.co.at. [83.175.65.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa4cfsm11172458f8f.44.2026.12.09.22.58.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 22:58:06 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	RootSys GmbH Research <research@rootsys.at>
Subject: [PATCH v5 4/7] ksmbd: require signing on sessions that negotiated encryption
Date: Thu, 10 Dec 2026 07:57:58 +0100
Message-ID: <5648566675151aed62151deebb6472b733095204.1796885680.git.research@rootsys.at>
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

ntlm_authenticate() and krb5_authenticate() clear sess->sign whenever
smb3_encryption_negotiated() is true, that is whenever the client
offered a cipher in NEGOTIATE. Offering a cipher does not mean the
client will encrypt: unless the server sets
SMB2_SESSION_FLAG_ENCRYPT_DATA, the client keeps sending plaintext
requests and signs them because signing is required.

__process_request() only refuses an unsigned plaintext request when
sess->sign is set, so on a server with "server signing = mandatory",
or for a client that sent SMB2_NEGOTIATE_SIGNING_REQUIRED, unsigned
plaintext requests are executed as soon as the client offered a
cipher. The Linux client always offers one, and so do current Windows
clients. An attacker on the path between client and server can then
inject requests that run with the victim's session and tree
connections, which mandatory signing is meant to prevent; commit
2bebf2470af1 ("ksmbd: enforce signing required by the session") closed
this only for sessions that did not negotiate encryption.

sess->sign_required already records that signing was required when
the session was set up. Use it in the request gate too.

A guest or anonymous session got sess->sign and sess->sign_required
whenever the client sent SMB2_NEGOTIATE_SIGNING_REQUIRED, although it
has no key the client could sign with; the Linux client sends the bit
for a guest mount when the server requires signing, and does not sign
on a guest session. On SMB 3.x this was hidden by the cleared
sess->sign and would now refuse every request of such a guest session.
Set neither for a guest or anonymous session, whatever the client
sends, as Samba does. A guest then gets an unsigned session under
"server signing = mandatory", as before, whether or not it sent the
bit.

Leave an unsigned SMB2 CANCEL to smb2_cancel(): MS-SMB2 3.3.5.16
verifies the session of a CANCEL only when it is signed, and a CANCEL
is never answered, so refusing it would send a response that the
client does not expect and leave the request it cancels pending. This
also applies to sessions that keep sess->sign, which so far refused an
unsigned CANCEL as well.

Check an ECHO only against a session it names, in its own SessionId or
as a related operation (MS-SMB2 3.3.5.17): smb2_check_user_session()
does not look up the session of an ECHO later in a compound, so an
unrelated ECHO with SessionId 0 after a signed request was refused
under the session of that request. An unsigned plaintext ECHO that
names a session which requires signing is still refused, as 3.3.5.17
and 3.3.5.2.4 require.

Found with AI-assisted code review and testing.

Fixes: 2bebf2470af1 ("ksmbd: enforce signing required by the session")
Cc: stable@vger.kernel.org # 7.2.x: e1b357794105: ksmbd: verify the signature of session binding requests
Cc: stable@vger.kernel.org # 7.2.x: 9834c8c44feb: ksmbd: sign with the negotiated SMB 3.1.1 signing algorithm
Cc: stable@vger.kernel.org # 7.2.x: 4e23a40e3e69: ksmbd: use the channel signing key for session setup on a bound channel
Cc: stable@vger.kernel.org # 7.2.x
Signed-off-by: RootSys GmbH Research <research@rootsys.at>
---
 fs/smb/server/server.c  | 24 +++++++++++++++++++++++-
 fs/smb/server/smb2pdu.c | 20 ++++++++++++++------
 2 files changed, 37 insertions(+), 7 deletions(-)

diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
index 9ebb1202e0c7..25a8c051de0c 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -170,6 +170,20 @@ static int ksmbd_set_failed_rsp_credits(struct ksmbd_work *work)
 #define SERVER_HANDLER_CONTINUE		0
 #define SERVER_HANDLER_ABORT		1
 
+/*
+ * An ECHO is verified only against a session it names, in its own
+ * SessionId or, when it is related, as the previous operation's (MS-SMB2
+ * 3.3.5.17, 3.3.5.2.7.2): smb2_check_user_session() does not look up the
+ * session of a later ECHO in a compound, so work->sess may be another one.
+ */
+static bool ksmbd_echo_names_sess(struct ksmbd_work *work)
+{
+	struct smb2_hdr *hdr = ksmbd_req_buf_next(work);
+
+	return (hdr->Flags & SMB2_FLAGS_RELATED_OPERATIONS) ||
+	       le64_to_cpu(hdr->SessionId) == work->sess->id;
+}
+
 static int __process_request(struct ksmbd_work *work, struct ksmbd_conn *conn,
 			     u16 *cmd)
 {
@@ -203,7 +217,15 @@ static int __process_request(struct ksmbd_work *work, struct ksmbd_conn *conn,
 	}
 
 	signed_req = conn->ops->is_sign_req && conn->ops->is_sign_req(work, command);
-	if (work->sess && work->sess->sign &&
+	/*
+	 * sess->sign is cleared once encryption is negotiated, even when the
+	 * client does not encrypt, so check sess->sign_required as well. A
+	 * CANCEL is not verified unless it is signed (MS-SMB2 3.3.5.16), nor
+	 * an ECHO that names no session.
+	 */
+	if (work->sess && (work->sess->sign || work->sess->sign_required) &&
+	    command != SMB2_CANCEL_HE &&
+	    (command != SMB2_ECHO_HE || ksmbd_echo_names_sess(work)) &&
 	    !smb2_sess_encrypted_req(work, work->sess) && !signed_req) {
 		conn->ops->set_rsp_status(work, STATUS_ACCESS_DENIED);
 		return SERVER_HANDLER_ABORT;
diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 5b2bdab10983..d15fe71b1905 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -2448,9 +2448,13 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 		return 0;
 	}
 
-	if ((rsp->SessionFlags != SMB2_SESSION_FLAG_IS_GUEST_LE &&
-	     (conn->sign || server_conf.enforced_signing)) ||
-	    (req->SecurityMode & SMB2_NEGOTIATE_SIGNING_REQUIRED)) {
+	/*
+	 * A guest or anonymous session has no key that the client could sign
+	 * with, so it is never required to sign, whatever the client asks for.
+	 */
+	if (ksmbd_user_authenticated(sess->user) &&
+	    (conn->sign || server_conf.enforced_signing ||
+	     (req->SecurityMode & SMB2_NEGOTIATE_SIGNING_REQUIRED))) {
 		sess->sign = true;
 		sess->sign_required = true;
 	}
@@ -2554,9 +2558,13 @@ static int krb5_authenticate(struct ksmbd_work *work,
 		goto out;
 	}
 
-	if ((rsp->SessionFlags != SMB2_SESSION_FLAG_IS_GUEST_LE &&
-	    (conn->sign || server_conf.enforced_signing)) ||
-	    (req->SecurityMode & SMB2_NEGOTIATE_SIGNING_REQUIRED)) {
+	/*
+	 * A guest or anonymous session has no key that the client could sign
+	 * with, so it is never required to sign, whatever the client asks for.
+	 */
+	if (ksmbd_user_authenticated(sess->user) &&
+	    (conn->sign || server_conf.enforced_signing ||
+	     (req->SecurityMode & SMB2_NEGOTIATE_SIGNING_REQUIRED))) {
 		sess->sign = true;
 		sess->sign_required = true;
 	}
-- 
2.43.0

