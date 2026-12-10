Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885887;
	b=efBl7Y0glH6AeJF+zTiYVR+7KFtD8EBQO550d8zGTmOlkYQeJo5/tNqXho2SXeH7qsD8
	 ZDRyFYWyYazFRwktrwMzJNL4ztQxFivWoH/ZJpA9R0Fb3LwM0zVYebbl/BrZsbxCDbwzR
	 QWLaeMoP9s0hw42Ah91zjvarkAlE1dIUycrXHESwneOJOIsmj7UYJkcLaoYxScIuMw1Wo
	 g/AI5EixxLdXLpWJx0z64/s6W70kLR3riRvyCcppW7Yxzr7Ll07erHXXiSSvdWfitOjII
	 y/d9aWgZspIx9WOGd7yxK5Y4cOQKgZh9w58iQBQ8geV/dFRVbVTvUetz9MXFjiDq5aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K7h3LbsHgsRmnLdPY4CoZ6+WmtIvm77oBA+Kvve1bBU=;
	b=mBYe/E54KqQY91l6q81773EfQytFfpGeogI/FIHjK8sKBawgwzYn5dycgZZGMvvJdUcu
	 xeGCS015cREPgNn4Om8l7M5q85/I3tOqGLe9Ne2c77VAET+ZtaV6/IFaH82FM71/LsuUb
	 HuZjyMrAKQeMC3xh8fxGJg82gsGVLMaDCNCFiIkQoA2/EzSsSybyACUZitHb6oNprPDw3
	 aAkrrVdzVPOJOICKM0gHP6NtUBMHPWIiKZwIAoFxjIFRxCIKrpFZAp3izAIZNqUARnbR7
	 XEk6yKF2CAO7TK3Snpbc9iTJ1jB+fHjAbLY+k3g4sxAFA2DLsT36NeH0E//i6pm948A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=S3bUTGT1;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C84B4606A32F
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 06:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C84B4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=S3bUTGT1
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48e47347279so1011973f8f.1
        for <linux-cifs@vger.kernel.org>; Wed, 09 Dec 2026 22:58:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796885885; x=1797490685; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K7h3LbsHgsRmnLdPY4CoZ6+WmtIvm77oBA+Kvve1bBU=;
        b=S3bUTGT1td/vYxlaNTqhpNhCaIKUT+8pQ4HsGAgLnSoub6iw40cT33p3H5MJ846D2L
         Ty1bKC/oKkzGaQKvwig5tng1Om4Zj9htYS+Wg2fGI3kz9YDi6/HoCSyzKlw1wELeL5de
         0yderR7d5iypeTHuoKZrNqzA/JV7cCNc7b5QLbiRkfhugoCQ/OHKXGZV547plq/4VEyp
         LKuxg/9AjG9FJM8DJbmYVJ7OeY0iwFPjUD1IGyiI7uuXcIrPAOSlxVU//7ktqvDe8ri+
         eCeum9XLYaOIeaL9sj4t3RpEXx9ekMdFdpe9Ap7P+m9LiJ1N2V1vZWCJ55HNRoOJar5p
         XSog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796885885; x=1797490685;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K7h3LbsHgsRmnLdPY4CoZ6+WmtIvm77oBA+Kvve1bBU=;
        b=GtOOiyxRrcdJCMS7F8rKffx95udCbBNDrB55WfFU6CBdSI7uTDCUcpidiTZFxBZ8Fp
         egooend9DoFZRAK7Sk/coqKH/KJDbHmXFVQaqoXessVhdWD0dljBzYvCpBY/nLaBUHzo
         dCQl0IlyW3Jgkpo0xZVJc6M+6C+eXqX2UFmqGuyB7vCO/UwpgXRutkNRqC/2cST8Kl7O
         083vBqlt44coyIF3i6JXHZPqdW8nfS+kBK8iSFa9GIHlqdO2+L3SqNznroNAWCIo4hO6
         NQF7hXt2BcBxok87snCBr0USUEM7QnrYjW5uecoxQYRLjvbhRQtit3WTTYWHsxUP58Bd
         EwVQ==
X-Forwarded-Encrypted: i=1; AL+hErHnA04zsRmomREdHB7Y2ZO+MP1+DlqEdTkkvd2KSkr0fOU/MmNW6DIekz84yfT1O5VLo84X7YZ+hS+q@vger.kernel.org
X-Gm-Message-State: AB4q+uGvmGiEII6MTqYxefAHlhIsayhaygIiffgXJf+9lCAqshLvSmyt
	7yit7kH92I4Gh/lRSrrdpntq0MqdQk6/I7wjniMZa0sJo0EygkiVzLu0woZY22klsGmt
X-Gm-Gg: AZFdTZcVh14N3bEJZurXiFM7bbcc1c91jQ4ejfHxtb5gpdcwfolvd4Qpdc8xelGpUau
	6Jsyb8lxymFVu8YoF/ObeIjy92twZjqYjD3iwt+S6coNd4QYHg1bZDseyazhQ56ETqqkD5pxUA8
	huL1kCKNGplLZx1I6+YDG8fe8zXC5zdnJ0GH3OzYC2HKI0tNmMalRa+94+7vZXuY1RU1a8GFjgX
	Ji5c9HJPLVA6qU+U6CoAUZ8Rn1Go9ThbiSblugMqN2fHseLpaRpTk4UBhTC7p6yJTHeOskvFDv6
	5LX1I8FTWZJWBsvc5lkoX7HIrYVWbc8RDFce2xXqA6GTkswptlCGy4BF5IKlirQrkJ2jvPg60sY
	pIFIq3OLPpWPV4PADOxWol0Qk6KGyYhV0zxQx/59gYYHjo2jQdogHAVvB59ai1em7VXE7tzOpSu
	6K5h8l5nY9VGE9Q/2G+X9UvA5n68fbwzuzhwumCN+OQqoAABezNiJ8DV6gDEoFhNlx58kKCNhb6
	ZzNUaXubOj2r7HrSyonn2M8kfW3Opsx8lGQLATb+QkohmPdH6bIqAjCkvY524X7BO+FqIwgSSxC
	PtD1TN62OaBODogvXotDzD3W2UzOsVUnjzp1T331Lmgw9b9D5JnHaPiQbFoShGUQo0fXn8wjKjf
	JUePeyoLIoZzAKg==
X-Received: by 2002:adf:e403:0:b0:4aa:ba0f:c1a with SMTP id ffacd0b85a97d-4e048f420b9mr6716549f8f.40.1796885885155;
        Wed, 09 Dec 2026 22:58:05 -0800 (PST)
Received: from rootsys.at (clnet-p065-070.ikbnet.co.at. [83.175.65.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa4cfsm11172458f8f.44.2026.12.09.22.58.04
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
Subject: [PATCH v5 2/7] ksmbd: check the session state with acquire semantics
Date: Thu, 10 Dec 2026 07:57:56 +0100
Message-ID: <0740c54d6d643879c130f3517a1ed50b514267b7.1796885680.git.research@rootsys.at>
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

