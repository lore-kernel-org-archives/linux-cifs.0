Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804854;
	b=IdEa3Evv1TFjtjqigvr9lQOwxXzqlG8M1bZib3tkbbNb2Of1XK7sJyVTGrEO1uZLjNV/
	 FUSfFeUbAxzix8Dw0yAjeCWe0tY7TU6p0oFwEG6nBNGHkahT6A/RokdGLi0r5xy+XtUuO
	 gvm3Rp6Xa1xMzoT19Qe0vFklMbT87eq8BRasnjt4a5dIx69s3QaM19ug1NSMiEfDuilUi
	 TgQKNv6H5dq8glgowgc5vb1qkEdwquXbfJm1kh++5I1ce7XmLSaLH2RQoFJfg8cGEHRWS
	 1wIqSk9VqjkqV+4BKf17EIVXr7pSYI/AJgwSK/RrM7okr2KiBGxl9d3H6Y/zx/XUviw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K7h3LbsHgsRmnLdPY4CoZ6+WmtIvm77oBA+Kvve1bBU=;
	b=wGIkMgascYIwyCEof+2sfRuDdOs9h6dD4VlGfNo56D/EnDSp7B3TQN1mfLI0n+OXqqec
	 4MvpMxdnoYanmj7LinAPV3KRgx08buDLCHZM8fuU+avGslc7uiIj9qbfcH2uxdBudPX0Y
	 EQglUpvJCc7SO/Uq/2lL5sw1Vc0ndPUakGHH2rTzhFhBpMUK9M7bPRizfxGzr8t1huM+D
	 m7YF2w8PDLM9sr4V8t1QYoYn4ppc9MpOg2b/YmA/aObvyaA1elaoIrnenJ6ydywImd/82
	 /CahfcMP0lvDkCJsPzwaSSfz8tfqugIGy237xgbA52vP9+DDR1D85ssV8TRyrjUmMvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=ZIvbznXE;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 700DF606A682
	for <linux-cifs@vger.kernel.org>; Wed,  9 Dec 2026 08:27:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 700DF606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=ZIvbznXE
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so1007520f8f.0
        for <linux-cifs@vger.kernel.org>; Wed, 09 Dec 2026 00:27:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796804853; x=1797409653; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K7h3LbsHgsRmnLdPY4CoZ6+WmtIvm77oBA+Kvve1bBU=;
        b=ZIvbznXECRTKaVWu3ERoXsvwNYqb0Oso7JX8gW54LICdOfVKGmJDT5FWilf8rRlzza
         pk5j0A1Y2X0WkSmdBcBt0SH4zSgn3CorwdroXLoMuxAJNUuFTeSy6wxwAHjBQ4aBROld
         n/zqLwh1qTFqNMz0ruT727A8/D/M2cQflKLDumA1rVoLefPcaPZAC1r/IBMIDKpIAO/T
         NpuXoIVVQ5rXUPqxlH+mgAt6iRoCW5JeY4b65XBe1Rpnh8Qx7ogy7ReuVGYPDq7juqHR
         xKP4GPXmn3h3UCS3kEK87LPw6C31V6LI9xTUS0mLBoogpBrs6BH1GzFiNlskSqVj0N2O
         d2HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804853; x=1797409653;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K7h3LbsHgsRmnLdPY4CoZ6+WmtIvm77oBA+Kvve1bBU=;
        b=YY9jgIiCvBuYo7+oXi236ZL9YwvPsSkFdp/StJ2u1i4Dy8lbwUUkVwPU5meSMoSSdl
         zrMQM9XcW3eVDiWnzQzvqvhQniOa2jJZ0epjIAZE4ccKayweBY4FAGJnr+P7ycLgrU5g
         0g4IIDH8LGucV4JxiKI++op2VN/sZPYqulyYlf1scb2/i8DrJfb1sotss+7sn2sB+SDT
         Hh/o7PCc0IXQRD0lK8oZy0UUn3FBI86bCx6JVSkLxTxzTgAcIcbSJ822Jr9EZjc1lZlt
         wQ2m4gqG9rV4J7BF6Y9GrXoB1ikQ/dUiCvS8U613tYwCsn9clo7mpy0JBU0gfbXfKd7d
         u9yg==
X-Forwarded-Encrypted: i=1; AL+hErGOR2bKIjcmjcRhJ1sZvrXMdA3h5rKqK0DGALQjUOICpLEFe9AahMetZPTui4nA2C7nWJDuISUbKiJL@vger.kernel.org
X-Gm-Message-State: AB4q+uHoyob+lSCbaJb/NgrwfbKIzghTWcIeRkMKzipMo5OWVYgG+7tX
	zvGEXgGLkby6bmf3SJl0nzGEiJocW73i1CbiLBE1E8sypRl77VrDra3okJpK7F1yVstH
X-Gm-Gg: AZFdTZdp4E7cL+O+b5JwOALazxlVfhvg7OELjfFqpcnpGxRpQfdUXcyr0KzjfQ+rTla
	cAgU1O4BR2wa8f3G/ieWuyRNlVVSI4RzXQ/TQyCS+MkqlAcQplC2rXMT9eSldCH1FCvKDrVlN2Q
	6068F/b52mDf72Cmmu9o7NNxl+McWBvk0Iq0//iaE7wBlzgYzKuYT+fERk1RMLnSTHerIi8RCxQ
	6qlEcK/1bcduhqoYLjbWTUmJaoliNkosJb8u4kSZv5137IhAPrA89LmRvecnzK9EgbPcjGxs3o1
	KeDAHrAQjQCmga3V4NC+Lgk4hsLjWhUxfDax8NETRXgYokDOqBdkvbVSO/HrGjvBGxec3EtD7UE
	0qQ/bb9loSe2fNCyRho46AA1ohT0mzSvPtPzyyzoLGvwfTZAmpfu99h4zXv3qF44hSABeiNXgSK
	85VK0Rm1cGypbiYd9z52ZESPrW+U9Wuuxs2IdEsvryF46UN03JAByiTb0n5euSByT+XLH2Bgecs
	YxRxDqKuoHXKXG6JijoFmUNrUbmYDCP0u0IrdXtERs2dkp8/0xqIJ7D/QTnZzU7ppbvHF1FD22G
	aMobf61to1AKa2PdGU8otsRG9GP+jrH6VSjF7ts2DtDEbTtU9qtIgILPyS7nVrXXrDvt
X-Received: by 2002:a05:6000:1acb:b0:4e0:24a1:6428 with SMTP id ffacd0b85a97d-4e024a16476mr4502212f8f.26.1796804852783;
        Wed, 09 Dec 2026 00:27:32 -0800 (PST)
Received: from rootsys.at (clnet-p065-070.ikbnet.co.at. [83.175.65.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e031b150adsm4416037f8f.21.2026.12.09.00.27.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 00:27:32 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	RootSys GmbH Research <research@rootsys.at>
Subject: [PATCH v4 2/7] ksmbd: check the session state with acquire semantics
Date: Wed,  9 Dec 2026 09:27:24 +0100
Message-ID: <0740c54d6d643879c130f3517a1ed50b514267b7.1796796235.git.research@rootsys.at>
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

smb2_sess_setup() publishes an authenticated session with
smp_store_release(&sess->state, SMB2_SESSION_VALID), after generating
its keys and setting sess->sign, sess->sign_required and sess->enc.
smb2_check_user_session() tests the state with plain loads, so a request
on the same connection that is processed concurrently with the final
SESSION_SETUP, which ksmbd allows, can see the session valid on a weakly
ordered CPU and still read the requirements from before they were set.
The checks in __process_request() then treat a session that requires
signing as one that does not.

Read the state with smp_load_acquire() in smb2_check_user_session(), as
the binding paths of smb2_sess_setup() already do.

Found with AI-assisted code review.

Fixes: e1b357794105 ("ksmbd: verify the signature of session binding requests")
Signed-off-by: RootSys GmbH Research <research@rootsys.at>
---
 fs/smb/server/smb2pdu.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 44b4f4b277e2..38ef980fcfe8 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1108,9 +1108,10 @@ int smb2_check_user_session(struct ksmbd_work *work)
 		 */
 		if (!work->next_smb2_rcv_hdr_off && sess_id)
 			work->sess = ksmbd_session_lookup_all_states(conn, sess_id);
-		if (work->sess) {
-			if (!smb2_session_kerberos_expired(work->sess) &&
-			    work->sess->state != SMB2_SESSION_VALID) {
+		if (work->sess && !smb2_session_kerberos_expired(work->sess)) {
+			/* Pairs with smp_store_release() in smb2_sess_setup(). */
+			if (smp_load_acquire(&work->sess->state) !=
+			    SMB2_SESSION_VALID) {
 				ksmbd_user_session_put(work->sess);
 				work->sess = NULL;
 			}
@@ -1136,7 +1137,8 @@ int smb2_check_user_session(struct ksmbd_work *work)
 			return -EINVAL;
 		}
 		smb2_session_kerberos_expired(work->sess);
-		if (work->sess->state != SMB2_SESSION_VALID) {
+		/* Pairs with smp_store_release() in smb2_sess_setup(). */
+		if (smp_load_acquire(&work->sess->state) != SMB2_SESSION_VALID) {
 			pr_err("compound request on a non-valid session (state %d)\n",
 					work->sess->state);
 			if (smb2_session_kerberos_expired(work->sess) &&
@@ -1155,7 +1157,12 @@ int smb2_check_user_session(struct ksmbd_work *work)
 			return smb2_session_expired_cmd_allowed(cmd) ?
 				1 : -EKEYEXPIRED;
 		}
-		if (work->sess->state != SMB2_SESSION_VALID) {
+		/*
+		 * Pairs with smp_store_release() in smb2_sess_setup(), so that
+		 * a request that sees the session valid also sees the keys and
+		 * the signing and encryption requirements set up with it.
+		 */
+		if (smp_load_acquire(&work->sess->state) != SMB2_SESSION_VALID) {
 			/*
 			 * Keep the reference for an encrypted request so the caller can
 			 * return STATUS_USER_SESSION_DELETED encrypted with the old key.
@@ -3097,7 +3104,7 @@ int smb2_sess_setup(struct ksmbd_work *work)
 			/*
 			 * The session's keys are generated by now. Pairs with
 			 * smp_load_acquire() where a binding request is
-			 * verified with them.
+			 * verified with them, and in smb2_check_user_session().
 			 */
 			smp_store_release(&sess->state, SMB2_SESSION_VALID);
 		}
-- 
2.43.0

