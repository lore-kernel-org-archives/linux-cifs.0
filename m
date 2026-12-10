Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890665;
	b=kSwYI63SEX5CXcJzGmxzhqoMqgOgbk1R0n0F51b+05wUDlMYd9aZ66E1eMo9yIYmCw8o
	 Lt0ZGV7QYCl5gF7CJ7znrdvFzTvMvXo9DAaXm9f2YKqqXUprWq7Gm8bLrhvsD1iWB6GnQ
	 C0yckmlUL1oHPG6cdbZDW5vveRbZVN9FKMGhUbwXFh5feqnydAPtB6zj6szyUwTKip06n
	 5kvnLfaDhwoq1cUde9arT0F8tjYaqzHwoIMB70mW905dKZV419bz7n521Gq/pYmPkmiHy
	 4zwrEIHkyMIbDeDWpUFk/D3uHVcAZF17eFtYy9PtzgQXxMq20Ro6X4q70nnCsInd6Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fcdOOYjYMRPAU28ivvB4/R1gxAaOfr+O7Bb00yu2Ntk=;
	b=G7S2uRpoE2xmGDFfzIqXEcOLZIFuhGQ1ROoPJ0VGzE4qVX78brM2RCxkYjQdAr5utcCu
	 4vvSErr92EKRk37QyTkdK3Rvvdnw8CR9Qw2yEpJgGYX4AfFXQEF7UYm53tUMoM4xjDxXL
	 vAK+xA28qRlruz2xmycBPrh6AT6qrpPNJ8nr1MokyielirJNl3HRXVj6Sz6z1Qp4sezyA
	 zMsfgwJQ6FRimD+yiDQaDt3wcqXGoZieWyAsGNffXNRdwsHDB9wUzy8iQ8Qy6Z4ILk8h5
	 urGBMqN2xBd3uzSUHB/wbF4xs/m8Rjz6lRyM25gdOORwurqIvofVn027JQcv7jSbfsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=LAGZZtMP;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2518C606A325
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 08:17:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2518C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=LAGZZtMP
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48e3b22e971so991634f8f.0
        for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 00:17:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796890663; x=1797495463; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fcdOOYjYMRPAU28ivvB4/R1gxAaOfr+O7Bb00yu2Ntk=;
        b=LAGZZtMPqKLuFfrHUwAY7TaKm0B8mhR6pyTzerFmb5foxzt6R9Q7zsUu/zbVCaWavm
         O4JyQC3SojNMUIUEFHEuBDrxGymQE9UbdaITI8yVMTrCoswJ8Vqf7Jg5EWOl3MDCJEFj
         APadey3NbEpCrEwWcWomDAZwdAMEl2u38OgCGmWOsTLWl6J3ecozwIe4ZqfFG2iW2P1Q
         iehhVwXQcEALdynBePPWIdTQGf5jkCBVObzkkctYQfmMXwzZZ/4etdL6QndCEJwgB7jp
         3ngfgsG+KvbTC436RhRdrxd7C8HkIzbEDDhP9iMvqRwZLDusKYDWAg+cM6yh8q350D3V
         PiwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890663; x=1797495463;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fcdOOYjYMRPAU28ivvB4/R1gxAaOfr+O7Bb00yu2Ntk=;
        b=k4npQmoUH1UGQO9M2kwBbAlwVWzcis/zBTP0Rr9sjFzkYDCbLc9/dToLrMddBKu8Wq
         DG+b8EsPfQkbV2CViiJzydXH9ii5jBYG96jAZ/iCXC72zEfThCqeWM5FZEES2H2jyH7B
         F7rWC0L6l2nizXKt6O91T2x4tFrt/LYKNyd0NOx2abinMJo6xcov/9CdE5af90vG+eFa
         IVRvqZgCqn31YLGOWZ5OWDASp62UpMoGp8ra6s1Tjbom6HJ2f2eV4/N76u6bzIXjlwvY
         N0VA823XNZBQPaBwGp2EVy7kXm8igk/257yMSxm3UZERzrlNPVkI8drSjlONMFqxQy0H
         mwoQ==
X-Forwarded-Encrypted: i=1; AL+hErGaohZEiQGjeslVd+oRt02FOFdyEk6T3NRrsbuTGdxcyB6Gz/cdSRmwJsUAufeI09YZIkihJ3ha//EZ@vger.kernel.org
X-Gm-Message-State: AB4q+uFSjO2U/UDzoyuf5lSmQGJfh/hKgBrDt3yQFddrMSaeee4drTV6
	omU19Ds3xx9j7v7NYsgtL1H9S2S3Wvob7EVT8OGstzbqxHvKJh+bNci3ckiDb07g4Yuy
X-Gm-Gg: AZFdTZdQrexKnvWcQGd0AjwOPtkOegwi694QLO3hPFZ0SOVYgWv40ivU3Lq2n4FWFhr
	UwLBAFKDLfHS3BTOy0OMUhwHUcXxf5wpCRYLhjKsDGH4kBqo0+nqZ7hInuIe1J0YW/116pHMnzN
	jrUxkTTJ/FKzrHgRPzhlUx2Zo1D6Fj0KyAM6J1y+EwnpHcHXcvVAW8tBrS75Lbkq8op80dFSDdJ
	QhlDQb78+NKdARPEBUG2WrQ/38QafX8nLdBt3pWcoRMVMHwyLgLlQz9nRfPn5C0M1NeyYJmlKr6
	FRpT6qLY7VkbYNvCqu3ukDo6hVCnlXllK08YkTKa3jg3FnDX1sTwWF4V4rFINvNX9M/Ub3vUpq2
	9Mv9BgxdC40O7BxBIYxzbNBqdWmCU+HHBecKUNhNaR5kEc7//TBnYb+8tya+5ue5sZlPKSh+6i2
	7TlKKmB/O4smPfIO+YV6MOIg/M2sPzQDNQM6fzTmWH5N4VBzmuwO8vtnqWalMyw4o1/ujGYS4tC
	Q20KedWBVnDQv9ELl0dujxIJ1e2/dN0BPzc7D9mHyCmR98MqWNsbnTsHxvDPdpLAEuGcD+Y709S
	/I7StMaOub2o7ghuFV1+qVjBn4S/5x3wA6+4gGuibbq5wAHIHXv6eXQr1m4kShELKj1X
X-Received: by 2002:a05:6000:27dc:b0:4cd:ce7d:f3c with SMTP id ffacd0b85a97d-4e0453c72e7mr7138795f8f.9.1796890663551;
        Thu, 10 Dec 2026 00:17:43 -0800 (PST)
Received: from rootsys.at (clnet-p065-070.ikbnet.co.at. [83.175.65.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e167dce64dsm6244001f8f.15.2026.12.10.00.17.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 00:17:43 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	RootSys GmbH Research <research@rootsys.at>
Subject: [PATCH v6 3/7] ksmbd: treat a request as encrypted only for the session that encrypted it
Date: Thu, 10 Dec 2026 09:17:35 +0100
Message-ID: <a590bf33e4d0bbf814ef89d99b4bc8f9c4267bfc.1796889999.git.research@rootsys.at>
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

A compound in a transform is decrypted with the key of the session named
in the transform header, and ksmbd_check_transform_session() makes the
first and every unrelated operation name that session. A related
operation goes on in the session of the operation before it, so after a
related SESSION_SETUP that authenticates another session, the rest of the
compound runs in that session although its key never protected them.

The signing check in __process_request() and the share encryption check
in __handle_ksmbd_work() accept any request with work->encrypted set, so
they accept these. A client with a session of its own can thus relay
another user's NTLM authentication in such a compound and act as that
user on a share that requires encryption or with signing required, which
both settings exist to prevent.

Accept an encrypted request in place of a signed one only if it was
encrypted with the key of the session it runs in, as
smb2_sess_encrypted_req() already checks for a reauthentication, and
export that helper for server.c.

smb2_sess_encrypted_req() compares the SessionId of the first header
with the id of the session, which is not enough within one compound: a
LOGOFF and a failing SESSION_SETUP can release the id of the session
that encrypted the compound, and a later related SESSION_SETUP can give
it to another session, whose requests then pass. Keep the reference to
the session whose key decrypted the request in the work until the
request has been handled, and compare that session instead.

Found with AI-assisted code review and testing.

Fixes: 2bebf2470af1 ("ksmbd: enforce signing required by the session")
Fixes: 50a400cff59f ("ksmbd: add per-share SMB3 encryption enforcement")
Cc: stable@vger.kernel.org # 7.2.x: 4e23a40e3e69: ksmbd: use the channel signing key for session setup on a bound channel
Cc: stable@vger.kernel.org # 7.2.x
Signed-off-by: RootSys GmbH Research <research@rootsys.at>
---
 fs/smb/server/auth.c       |  2 +-
 fs/smb/server/ksmbd_work.h |  2 ++
 fs/smb/server/server.c     |  8 +++++---
 fs/smb/server/smb2pdu.c    | 18 +++++++++---------
 fs/smb/server/smb2pdu.h    |  2 ++
 5 files changed, 19 insertions(+), 13 deletions(-)

diff --git a/fs/smb/server/auth.c b/fs/smb/server/auth.c
index 9c143ac43042..73f4fa42ea40 100644
--- a/fs/smb/server/auth.c
+++ b/fs/smb/server/auth.c
@@ -817,7 +817,7 @@ static int ksmbd_get_encryption_key(struct ksmbd_work *work, __u64 ses_id,
 		sess->smb3decryptionkey;
 	memcpy(key, ses_enc_key, SMB3_ENC_DEC_KEY_SIZE);
 	if (!enc)
-		ksmbd_user_session_put(sess);
+		work->tr_sess = sess;
 
 	return 0;
 }
diff --git a/fs/smb/server/ksmbd_work.h b/fs/smb/server/ksmbd_work.h
index ef9fd66f3f7f..44dda5d1bf51 100644
--- a/fs/smb/server/ksmbd_work.h
+++ b/fs/smb/server/ksmbd_work.h
@@ -35,6 +35,8 @@ struct ksmbd_work {
 	struct ksmbd_conn               *conn;
 	struct ksmbd_session            *sess;
 	struct ksmbd_tree_connect       *tcon;
+	/* Session whose key decrypted the request, held until it is handled */
+	struct ksmbd_session            *tr_sess;
 
 	/* Pointer to received SMB header */
 	void                            *request_buf;
diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
index a376e2bed59b..9ebb1202e0c7 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -203,8 +203,8 @@ static int __process_request(struct ksmbd_work *work, struct ksmbd_conn *conn,
 	}
 
 	signed_req = conn->ops->is_sign_req && conn->ops->is_sign_req(work, command);
-	if (work->sess && work->sess->sign && !work->encrypted &&
-	    !signed_req) {
+	if (work->sess && work->sess->sign &&
+	    !smb2_sess_encrypted_req(work, work->sess) && !signed_req) {
 		conn->ops->set_rsp_status(work, STATUS_ACCESS_DENIED);
 		return SERVER_HANDLER_ABORT;
 	}
@@ -382,7 +382,7 @@ static void __handle_ksmbd_work(struct ksmbd_work *work,
 				if (work->tcon &&
 				    test_share_config_flag(work->tcon->share_conf,
 							   KSMBD_SHARE_FLAG_ENCRYPT_DATA) &&
-				    !work->encrypted) {
+				    !smb2_sess_encrypted_req(work, work->sess)) {
 					conn->ops->set_rsp_status(work,
 								  STATUS_ACCESS_DENIED);
 					goto send;
@@ -501,6 +501,8 @@ static void handle_ksmbd_work(struct work_struct *wk)
 	atomic64_inc(&conn->stats.request_served);
 
 	__handle_ksmbd_work(work, conn);
+	if (work->tr_sess)
+		ksmbd_user_session_put(work->tr_sess);
 
 	ksmbd_conn_try_dequeue_request(work);
 	ksmbd_free_work_struct(work);
diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 38ef980fcfe8..5b2bdab10983 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -2652,17 +2652,17 @@ static bool smb2_sess_needs_protection(struct ksmbd_session *sess)
 
 /*
  * Was the request encrypted with this session's key? It was decrypted
- * with the key of the session in the transform header, which
- * ksmbd_check_transform_session() matched with the first header. A
- * related operation later in the compound may name another session.
+ * with the key of work->tr_sess, the session in the transform header,
+ * which ksmbd_check_transform_session() matched with the first header. A
+ * related operation later in the compound may name another session, such
+ * as one that a SESSION_SETUP earlier in the compound has authenticated.
+ * Compare the sessions, not their SessionIds: a LOGOFF earlier in the
+ * compound can release the id, and a SESSION_SETUP can then reuse it.
  */
-static bool smb2_sess_encrypted_req(struct ksmbd_work *work,
-				    struct ksmbd_session *sess)
+bool smb2_sess_encrypted_req(struct ksmbd_work *work,
+			     struct ksmbd_session *sess)
 {
-	struct smb2_hdr *hdr = smb_get_msg(work->request_buf);
-
-	return work->encrypted && sess->enc &&
-	       le64_to_cpu(hdr->SessionId) == sess->id;
+	return work->encrypted && work->tr_sess == sess;
 }
 
 int smb2_sess_setup(struct ksmbd_work *work)
diff --git a/fs/smb/server/smb2pdu.h b/fs/smb/server/smb2pdu.h
index 3edd7747b96f..49e7be19d83c 100644
--- a/fs/smb/server/smb2pdu.h
+++ b/fs/smb/server/smb2pdu.h
@@ -412,6 +412,8 @@ int smb3_encrypt_resp(struct ksmbd_work *work);
 bool smb3_11_final_sess_setup_resp(struct ksmbd_work *work);
 int smb2_set_rsp_credits(struct ksmbd_work *work);
 bool smb3_encryption_negotiated(struct ksmbd_conn *conn);
+bool smb2_sess_encrypted_req(struct ksmbd_work *work,
+			     struct ksmbd_session *sess);
 
 /* smb2 misc functions */
 int ksmbd_smb2_check_message(struct ksmbd_work *work);
-- 
2.43.0

