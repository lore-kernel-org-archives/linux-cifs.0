Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973439;
	b=fYfMAcqDzUlTpM3389pchEJWU3WKQk3m1FLbtFsSp0zpd+DPOZO7e9t+EHWqk6dAj6uA
	 wMxHmjU15D82E1ShWRZBhyJ0DvoIHwehlXdqMHHU9RoGnKWPjXrwtQt1CcxVcjQzbBTVY
	 LBnog66Xu6BI5hcjrBNR0uyVjmg95+vZsgLYG1rbLDsfZYPoYw+fwBV/M76PP/AVfr4pl
	 81aYjU4K/ZINrSYDAFS2Etra/q2NMcyOkvb1DRcn+fZp87ezJv2aAsEvCHWJXks60U3og
	 09E2/ZSi5SaP+aMuXBvGa+DV6QblmMl+aE5iNr0HehWWgQggR6gQuEtw39PyfgHBK2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973439;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K7h3LbsHgsRmnLdPY4CoZ6+WmtIvm77oBA+Kvve1bBU=;
	b=P+2dzEngpV2+G1SLmBh5UbcqB8TAhz+bJdcrvlTjuMc5CJhflMXFxA+MMr+NHzHg0lbs
	 hFJg1SY5H8l9r3HOWCgrvrQC4DjqBuNiqID5hgqWcG2OuEyr8PtsJO0uChBHefwnrcEhQ
	 XN92HybdQYOeNcTruGZbwPzAQ7fxPHqztkc7/sCtBXo6VBZ3rvr6OWpIEMPnI61KFptbG
	 fwzDeQOd30oWXZfjmc3pEigZAZiWfeAju1bmztochhxKOCIVStHeLFkRyrMSyVdiZDnfh
	 Pgb/wk6BzuXO3PAP+SQrQoHoBZPGT7bC7h2+z2zb3O+LYWO5E3yiPTGYGu76LHaiLow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=qIG4Cpd0;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9045606A325
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 07:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9045606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=qIG4Cpd0
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so274263f8f.1
        for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 23:17:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796973437; x=1797578237; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K7h3LbsHgsRmnLdPY4CoZ6+WmtIvm77oBA+Kvve1bBU=;
        b=qIG4Cpd0yqMxh7eiAFQtuH4Jqt1IV2bFUtrs6roYkkGwsOuM8dkP+tUZbmV+XkMXCE
         +zqw92nFtOGXKUOjOgXCq5cAytM6wznzFlh+INYj4obS4pFq8QEc+P5OCqlwa+RBW1ls
         nRSZfPQ1z2UQcjR2J0JA6VJsrllwipy2MWpst1+8ya8aUZ8wYJSBlnZIEqS4HOZ4S0b1
         jIzE+zFUn8WQDmU7QxgQWGbdTp3wrDH/mr3hbeHGRmeZea2002Uwa8XbWVXiLBE/j+O3
         la/vK/cWpcOGGtYRQWcXa7o3fiXKVXv48JtOPfzImPADl0+1QH9zNrh7zl0BTc+nQF8k
         4EGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796973437; x=1797578237;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K7h3LbsHgsRmnLdPY4CoZ6+WmtIvm77oBA+Kvve1bBU=;
        b=QdJY/CKrZSmECGS4xG5SoGjWS9ZvH2g72Mf2LkZxPFfdEckzPJtfMy8puXFxBUOJMB
         uy5j/8iOxwRCT4HOMfyaOMLnCz2/KbzUMJn7AcNES3GikwHNEsedffijZWzIIrzfuvbu
         /hjRonSAxUx+CJwXvHX3cAZ5lA4MREwCgpa5FwB+1oB1uKP7X78uLErj99uJQuSlF7NN
         NirImcthVGtw/ayDG4HMcABcv0IXK2y/q9a7Rj76bIB7/MdyVScvPLllyQrDbBQPKkmj
         ODhV43yP0kb+rMDLVPeABydnecxEBKNZgWMJmknSy7uleowcttEeb1NB0zzGe3osOTj0
         SZ5w==
X-Forwarded-Encrypted: i=1; AL+hErE0oRqnGQfOvdiHdXAs3aO07Fmw6HV00RY9mG8yDMgo9s0oSw8KNnHzUgAvopv3JeQn/4MfgrucWVJ/@vger.kernel.org
X-Gm-Message-State: AB4q+uEv84c3D0PelkhDX8sxPVb67B3LPF7oHBNskGdlcWZabuUmOPyz
	Uzv/fKeRcEW6LECG628Wr+urDBXWZ5iSq5RAVntg2TGInwybUVz7lQwx6Dz84umhQ3l1
X-Gm-Gg: AZFdTZeYvNsclpLEp2RFNN+gYUq0boeIObNdpa9yFeoN01Ck9i8N0d5geoe2BsiL2pv
	JOl4TO0hrA4yk9N+XxAkOYpFAYsD6AE8II9TGIazPs4HsMKHAdojLowOFPDBpTfWfNFWSCGyWoO
	OO6c4fXjvnHgtk5jKA0RE4kMjPZpKVMuXInMoXi0c5DW/NZfKY0F0ArbESrlb5JcR3ehfQW5Ruq
	621CWdsMYbyHKEHmMYL2oqovA4Gut7zZjgeIe2a7YBBWoHxE88Jmlz8NeYJKndMZP+SOJJmdfe0
	eBOUCEeA6E06t1Gon22ZzgBay4JrdHxCNZcBUhBobMI4ycIDP/Z3qJNgssV5drDoY3t68PjwPaJ
	OFAThEuUnyKejv9kY4ODHzSuX3eaWePpgnQEW9DJ7L5yQSIES50CZhqntxB4bbn7LFOUHS75EtP
	pHg+b8Sfe19EWPcFD2htGJyAmXYM2REAcLH5TPs8+cQHhYwORbGiZE0yYThl+kMbkoKqCg7gKvG
	5Jtp8VoHSlN5N5YYBteL7/wmcCszzDB5tpzrqbILGp/C8wVYTVBHBnIIOOnz4cwZcbEx0olX5hG
	+o+n/4jDG/Vxp583s96BdtJ1Y1Y2SZHBZZyDdtnMQBJbwieJSAXOegxk3x4V/RnygtqmQ/pIuAr
	VJ2QCY1ECkQKcsLhCuOiiLS0PYX4PrpLpmhQ=
X-Received: by 2002:a05:6000:2b92:b0:4a7:518f:bec2 with SMTP id ffacd0b85a97d-4e33f8db9a9mr1776323f8f.28.1796973437268;
        Thu, 10 Dec 2026 23:17:17 -0800 (PST)
Received: from rootsys.at (clnet-p094-053.ikbnet.co.at. [83.175.94.53])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b1e7bsm3553941f8f.10.2026.12.10.23.17.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 23:17:17 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	RootSys GmbH Research <research@rootsys.at>
Subject: [PATCH v7 2/7] ksmbd: check the session state with acquire semantics
Date: Fri, 11 Dec 2026 08:17:08 +0100
Message-ID: <0740c54d6d643879c130f3517a1ed50b514267b7.1796893705.git.research@rootsys.at>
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

