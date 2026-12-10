Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890664;
	b=yt0WQ/ZBMZOLaYhq4ljaAfrADGONxzSn3LAFiff2F9eykezkTO+5U1Ychu23unkrAZG6
	 PfA+GMqePyHgcW+ru16qFUrpHevXkmx09uK2xG1kelVl/3tu0USv+B7f3kvGh7l4Z5h77
	 Kg1gsHiVAk88e9IUNgH/KkzOPIL7MOdYWELO9lguU8YrrbAFzRYZFP0/TF5baKY5NtmMr
	 nCCV0ExHugePCyoUX0KPqp+VdvE43kTVz70OeKR0dDLFFvLXwE/Oa5o81vep7k/vVenN8
	 Jl+rTvZMbicPJAwOUT11Oxx1Cv4K4BztohK3Ewb4PsioPGA8LALh/IZIBoYBdf6A2zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K7h3LbsHgsRmnLdPY4CoZ6+WmtIvm77oBA+Kvve1bBU=;
	b=iFhmWZxd0zMuQD0kCaH+ThsmWxPryI079kg7SRJbih4BWZse2gTq35bOR3Kb7G7Tn26y
	 yBBZXT+0pj3klJq+Q0rpNkhSSIV3CGQA0yiejDh3tLqMjUA4xWcO1SwGDdL7boD84YfGj
	 9n/DmRHX8hKw4mCo7WB+AII45YMacIYiDaS3o8nW3mUVU8I2aV7DpH/ouU+oLhQKnuS4Q
	 9mnQDPOrx9odQEkBWbyEa0eGNeKjPVT53nZTx41hkKJBaaB4gA+fDK8j/gvtMtNFC3LTB
	 XrxwIQ5Ghg7LPfYvK/85pQ4RBkyite9KZiT6eTHwVt6SgLyrF6jhRTzsy+B/GNYIEgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=KlLGde3c;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59397606A329
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 08:17:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59397606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=KlLGde3c
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so11855885e9.3
        for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 00:17:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796890663; x=1797495463; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K7h3LbsHgsRmnLdPY4CoZ6+WmtIvm77oBA+Kvve1bBU=;
        b=KlLGde3cmbbbt6bmiRzWeXW/IagZRYnp6YTyw5nI+nqNv//l92YuoQ2GdNgCci+2f2
         H8hLGKoNoolpkx5vtTK6v9YzSoCco6mblwJ/mHAdNLxuTENKRCBvAJOR2Dk/ZbM6zbti
         +XfEUB7ZTQf9WnZUWRcj+Sd/VkDaK38PNRKb48j5d+LO4Z2ocEaSAYOx/NZeMtmzFV3s
         h89hMny3tycZG9gxPqZ5oVlf4O72QyOiUXA8kPP2KjrwIHDPm9k16ytWnqyqwYJa2YK9
         s7e5hUxfzty3ONkQEWmOVDv2N5fT4EMY7v+p+DUmYhqKHvP2xSkXZIaegHt1/jDzv0QV
         Ax3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890663; x=1797495463;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K7h3LbsHgsRmnLdPY4CoZ6+WmtIvm77oBA+Kvve1bBU=;
        b=cDFfS/Iptp8bFu9OvlXh4CtCekc7Mxba/vcyR+ZpAW6z+1Lju5JseSSl0sRPZV8aY0
         xnczP7LKXcfJIOB3urzeFR2VaMf8VeBw0QjZthmPcOH/9OVI6ym9fLFbknHXI8Xo1Vnn
         nmasIBbfuHSARFgF3kV0H0GC5pt/t+28SR5cmwp0smLvXY3L8o9nzDUIVPys9Ch0E8Tz
         E2da4Hhk9le+OU1xxAoFK2nT0W4qPQRpUPuYli61CwUZsMZE5PMDGuhvSvG0mbBj5LTc
         V67m+0+YuE/VA7+aBzfvKe1qaIgfWrn0LI8L5rViqf7yEwaNzoEOVhvezlHJ21ahDt3v
         04XQ==
X-Forwarded-Encrypted: i=1; AL+hErH8NzpA6h3fJputMPlfXdLBaAYnhEdFxv5ZrcV5sZXYEyyavU6B19uniGL1adDZXsY5cgys7zhOPl9Q@vger.kernel.org
X-Gm-Message-State: APuU4Z80fVmgyxZ+JB5Cvf51zQ+8ryyWNKEKonSqI/UF1xeq5spimiuA
	2noNmx6x9++ijN38hSu/6EhlcCTcg1OX6/TuUtiV/3GN7spsAtxkkuVWrYyYuGFiMZDw
X-Gm-Gg: AZFdTZeGlHvhFY7IFzT9Oax768KC13Cr6RKjqn0MHBgbTASRmIFYoGoSu7cbsB3mSwD
	+r97+zW8LccWesHz3c7S98MzonQTsgEP0StI1vG+glMLQaS6xY4t3DlFLdXagGKHnfFCTj8o+3s
	z2mZRIDwTVLHsZy7kMFqddwJ0WhJ24jZ4Qa5SoMU0QDREbUwmvS6DYN1rA78T4Eu7+gu5RUVpsh
	uo1921PpXudLfCgldBu/PdQ9wobYD3vAFzxiegZ4ocmd4JS4wn1X+UpJM8euowLX89MTi7X0Wbg
	dQdQP8TTadSsilUtM1vu6PH5yq0mkASQ7ZZmpujPXt4yCf+g2lONbWqlHXefm747R7tJTcXnXWJ
	L9FFzLltmaCp/cHpWbSb7bitK7/OxKlZlgtMKTFfbdz0wbPyJtHUJ8L9vq7AIb4YmPxT0Rkijxw
	NzOV53jfzzwOIWPO0sJ+ETbAXa9iLqhRnNlMO707UPOW5Y/LWij4iiLJqC8OIC9lyI4Zfg0Qfsw
	+w3jAdlOowXNPMT2QOdW8DJZyVIb4BCg8yq1oV9txYvMYOcwfTXXtQ/NkMMEalu0tOTDHTXUUKL
	R27RV9E61glADt1DbBKcjfqOJBRv2GhAkRs32oYunLJysU+wW3QbmuquloKgW7F2dh5+
X-Received: by 2002:a05:600c:3b89:b0:4bb:e287:f4ca with SMTP id 5b1f17b1804b1-4bc19d9d88cmr29432165e9.19.1796890662778;
        Thu, 10 Dec 2026 00:17:42 -0800 (PST)
Received: from rootsys.at (clnet-p065-070.ikbnet.co.at. [83.175.65.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e167dce64dsm6244001f8f.15.2026.12.10.00.17.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 00:17:42 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	RootSys GmbH Research <research@rootsys.at>
Subject: [PATCH v6 2/7] ksmbd: check the session state with acquire semantics
Date: Thu, 10 Dec 2026 09:17:34 +0100
Message-ID: <0740c54d6d643879c130f3517a1ed50b514267b7.1796889999.git.research@rootsys.at>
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

