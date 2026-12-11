Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977258;
	b=FJnpCLQ+Z3dV9zl5RZYDOAQZt/Bj5g1kns/lUkqzkX/N9I1SKghWoXnoN2rDg/XWjFgN
	 aarVy3EZ3C9cjGBpbieXeUZU5E6cKfhBL0qk8M7pqqzjQavPJ3mgG+mjSnjEmUu9ZDbyw
	 rYn+VJ0EqIKYwTyvb6vDqn8rZqo0EosULE/yiVcbg9vj2XrVoZ2/mitMX7vXBO2KZb7Ou
	 JOxpEagL22GR+/DyK+K4UO2300ZxZUzcfz59m/CGGKICzdbGodR5u+e49Yzkv99/fdZGn
	 47DZQ6i19bibZvxHf8UyH9zVj8LON8rmiOeAeV2OSUflQuuSTtAIGSCKRX6r1jRLoiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K7h3LbsHgsRmnLdPY4CoZ6+WmtIvm77oBA+Kvve1bBU=;
	b=ARfjDDmOD6saiTSGJ1+VwIaZftbsOxwF4QER5a0h8yWfA+E3Lk4kRIcppTOx0g/dSlhE
	 +cy6yB44GQsph94VduHIAmCzzT9XtiJj+wBlfSb9X96hXVEIQFuRXqNHzD9HVlr2Be0Y6
	 ofqjjoO/1Oq0kLHdftLuDeJLlZMKrRLy7NheYnAQ6WyS4RxSkQ8NtX4lI6TEqGOrF+3Ck
	 lYroqeSPBB0/Ikvx3B3zFJU1mxmR1Nol3QVfTrAG69o6t2fUBl1OFVJE3M3SU3U5hoioL
	 stHkwjDzDlEhqsx9nTQZQqGRr+vkqGSdFPjZBaYn0YL54esrGxn37Sfk3iQNJBs7NcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b="k5cenhA/";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B209E606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 08:20:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B209E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=k5cenhA/
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-48dee593f18so396707f8f.3
        for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 00:20:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796977256; x=1797582056; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K7h3LbsHgsRmnLdPY4CoZ6+WmtIvm77oBA+Kvve1bBU=;
        b=k5cenhA/96FjtErXfc9tZJFQfyuAtVU8unm11brpZ4m+ZlqIBbJGVuSmPUVfAERtMl
         3QyEa7X4r8aUfnrBYSc1CyUwvwGnUnK3Qs5hjHmvQBrcJdfA3P8IPaqsqy03m7lwnr41
         sxdoKGkArnj7uFeZyVBgAjAZCY57BkGHuw2nTFWOeTMe9aXh8I2PG2cJglYArP3WWX6U
         i9dh86+K1SznNPo4ip0R8ngsbAfq6SG7hJ5+qJ511GPT6DuwxJ4xmZo+LhLCQxdXImGQ
         PDmUYn/L/e96IZyh9rII/RYcvQ2hwvFPZaOfzOdGfM4WpUwIxiyDys09XpN4I4qgJrRc
         fG3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977256; x=1797582056;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K7h3LbsHgsRmnLdPY4CoZ6+WmtIvm77oBA+Kvve1bBU=;
        b=XOVhB5BQpnV+k3bed7ql4TnrXwRNJVetf5QL2hvFPTXsXDfJPF8rr++pv0o9+EM4iP
         qTtVDKr04XZ0qe+B3o4IS0m5XH/vOG4yf/AdtGz8UnjNJ1JpXf3yJ4YsArRKYTClpUhA
         jaVA5HmXBDNdm/+7YWNjtDxvuCxWje8Ij7XV680DxhbFWJwo42xWtzrsQBhU5t7Tzpvj
         4Em3RRMoaT4/ndxHBmcxnbvBzkWUERn7jPXmXDFddhHLstJg2ZU4E52Y1tSS2MQs0LT3
         pdntpXFijJLYP5+13W+dNo3dRAAhAeX5dMLNmv8SaKknZ3X2AqtyKcVlHLv0h/devwSt
         3Jjg==
X-Forwarded-Encrypted: i=1; AL+hErFva4RpnwYVcUex4eFKY3fqPUKG1CEnSL2AiAyJwTPyTclVREyQYplVk6lan/xRWXtpCS55APrB1KUg@vger.kernel.org
X-Gm-Message-State: AB4q+uFtOnph6M3UDL68sCv2aPyhlWNmZMnVm8q9Pag8IHF2eSKKCvgQ
	LC7HC94ENNKp52cNuXI8cxkzK8CK1zTQ7ah8mwZxEk0AzbDxyTfdvxHCgJfA52RAO8kS
X-Gm-Gg: AZFdTZdg9taHKUd3Atq3EcbI6wOwq2e9g+8hNse5FKoL6jdKbXNLskwoBfxRnhzqpFM
	s1LFrzhsgluDMpIUQeZoSwsHaO0vf36WFGIN8jF8B/R0uqIDkUEv0g7n797TxVopCcau7CEV9ZY
	63SFTl6X0+im1zDd+7E98C93Nxx+z4S2+DoMN/Z5ELjpkh/tMf5ECWA0X907C5uOVgC14tXb0kR
	ISDU7A74i4RjdSG2kkq6PT9+dYUsIplxFuGYzjeDu/rtpZ3VjRCUdMNxq+p2X5UCNNsJnL1B1xu
	eczSDkJ6FRzPtpLXPr0RkpcBB0gxHur9vBhK23J6mcYyiV41aVzomAik/ioG43fZXj7gvLMY9rP
	F9Njsufct1hx8MFd4srdI57rvGbx5LkPHn2f9JlD+npfIwkaECOlTG6wmnYpBqYzyzHsnFBSvxZ
	GJaFr0BpJq5Y8KbriIUtmlx4hx1JMbjyuZgWuy0/eYxkL3T4lNeeo3M9eiixQWWT8YIWdOtg0Y4
	NiiPTtgnaNM6x8I7Tec5uu7iPeQFgIUbfQ5brz3mR4cNNhA9J/1fKH0kR7sZER4MZdnOfEYteKk
	65sV2VhmaD5PxwzLYm/brEMgFAhNKSvnZ/tIPkGP1WEnPL/I6bv4pe/zAko7/U2MdLuDS1XNSOS
	gKG4AIpeYov5PxQ==
X-Received: by 2002:a05:6000:2087:b0:48f:88ad:7b54 with SMTP id ffacd0b85a97d-4e33e2bf246mr2870039f8f.19.1796977256081;
        Fri, 11 Dec 2026 00:20:56 -0800 (PST)
Received: from rootsys.at (clnet-p094-053.ikbnet.co.at. [83.175.94.53])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34243ce3esm5301578f8f.39.2026.12.11.00.20.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 00:20:55 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	RootSys GmbH Research <research@rootsys.at>
Subject: [PATCH v8 2/7] ksmbd: check the session state with acquire semantics
Date: Fri, 11 Dec 2026 09:20:47 +0100
Message-ID: <0740c54d6d643879c130f3517a1ed50b514267b7.1796976892.git.research@rootsys.at>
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

