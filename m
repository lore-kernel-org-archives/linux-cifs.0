Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804855;
	b=aTHH+pM2r7guoI4acQjlY0dC4S4AJ1euAUvB54PmqMZnplEglUzFkgBcLcXsdGEMckQU
	 8dhiRQzpNsRaFyd0R/SaAZNxqL17gdyfLEiT8tuDJH4t4xZWnDZUyWlSc/Sj+OyYcBhIJ
	 RTvCxkCV8vzBFz2tO5BlDY0bTwtL0ji1eEgL8nS77JmDVo1fvEy58kExe8QbpeG8ltMqX
	 6mgsOQo4nF1rplwbyfPttqsJDK57WWLMwU98HiknOdpDot5FqnO9Sf7Yiy6i5rCShiX9T
	 dO44Dwxw5WYOS1OgUE6gNRoA8vQKqAAZiRla273/QDZtgZG3mvqZwrrln0w5DDKesXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Gd1IjhlyhXG6iNdvSNr6Ktu8m0p7SifR8+GRbMshxUc=;
	b=5L8u483phC9L7su3Z3zpNBRNPPNK0Ac9ZcKuST3Y+ky2ChO8Cwb5d5JN45OrJU6V8eac
	 1USSZRzSPqVRiOGOagSXpinsfh7Jv6l/Dx6Q/yeuwAEEBkypgs32SJ8JRw8SqSdY2AAha
	 M0tRVP8W12dN0tOTAiIAHRXDO0NK68WnQaB4issS4x9kIWyPHvw9yoz0G6NncWWGB+LJ6
	 Ij06caRpAUUQHmUcVxLwXLvAUC/j3l4nFgLU4Tk0ApB3f8isuh0rwRXBTyZ0rPYCPhK26
	 gAg/yevm7ftsyN9sxZQQ4glv1g/78P7HMDjQAC8nCjj2rcJfQpGuJL0I1OMM8V2W+BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=ZhPfLctG;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E33A606A688
	for <linux-cifs@vger.kernel.org>; Wed,  9 Dec 2026 08:27:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E33A606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=ZhPfLctG
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-49d05d51553so3929275e9.2
        for <linux-cifs@vger.kernel.org>; Wed, 09 Dec 2026 00:27:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796804853; x=1797409653; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gd1IjhlyhXG6iNdvSNr6Ktu8m0p7SifR8+GRbMshxUc=;
        b=ZhPfLctGCABIptZG/AbqRGZAITD1tLIVf1+JivJk7PYr18qesWRrAQIvzkmvHHU35J
         m72Lwq7e6SFKOJHc6tz9FH2zf5tO1BMHe+Jl2urj6AMkmZY1SCdPV/KYf54/Ncv9BcQW
         aPd9vPhc0G0uooNpSvvVCUh2wVGtHHdtJ31ELWWnzERDpOefugKUcbcIUl5NZWCRLyNx
         BOoxTd0H2TIEr+aagyoze3BL9jiwF+tlXwlA+IOBce/Vmf7rF8vrbdA5/tfHPw5Kd7NR
         V8fgGdwuJeUBG6aJEe5ZQW8k5ezcckCjh13z1A0rhmYUN2f7AKRlRVNh1sAPd7xvLwBO
         eCmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804853; x=1797409653;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gd1IjhlyhXG6iNdvSNr6Ktu8m0p7SifR8+GRbMshxUc=;
        b=d0QetwW4ky6iarhPimGn+jUQnHJhbZRtt1Q6zaArG4PO0wvltUZTXsYrTn5Gg5ksn6
         h/YaUenZ3IdIN3EGO6kIEtstN4rytoanNP3b07IwWST4RfNWedcr++grKslV7/z9/E0q
         6JEBDOgAPRK2noTcc+NHCNEtjmH0UDiEcnB4h3Zx1ZlhGrgSvyWQSNVDgdH6g2vQeked
         slRxarw6ChIdx33+f+DMD+LpQOIf0AJASUYbXIms7IWRbCNyQ5nzIb++K/f8jvp/Xf7+
         buOhW2cLtAgRe+dJ3wGp4SoChDFdGawmWOo6BbDMcS8mVBqAjOXyW4zuID4Lqr68THli
         wAZg==
X-Forwarded-Encrypted: i=1; AL+hErFOh8sEaSKj2YpspymPv+iKlDRwvkOcqQY5eO6ys6ukk/QD6fIzWHY8kZ78kVMgFnndQnojpMMtQCrQ@vger.kernel.org
X-Gm-Message-State: APuU4Z/bQLYJKNzZm9LK1dSVVWsSnXoqDBdF8gD5B9xc39ndssirHQEi
	lsuIBQpat335ySnhgPxJTurRYFi6B9KTiBaF76b4fpSnxPfi7dvnYMsTIqUW4TDnqx37
X-Gm-Gg: AZFdTZeffSX9K7oSNjUSJaj1mOI/MFd2lXXgn7AS53ds8e8v7MBA+vwjOnUBYIu2vgy
	QSJ1dhGFom4GWxO+MP9cdmwE/mZDoS/c5w/z49Io9Mx2lli8IJExQHHBJnjGBCN0d3oh7Yh1Lsh
	TP5veI7h3eWVE2mrIRoA7hTkRTQSgf16+8jO9E94dJrOs4rlmgt7Q0VcfwaxlnO1fqIoYnRn54k
	9Je+13qke8EzKl5PkU+yP0axX0i8N6piL/LlYWKhpPixfvX6yhiC4EXmRIzI4GI7MW76IVRlSNZ
	m49XcDrjq4JIZmsRCg2tWXfMgp/XIRPlLs/CPaRXBg1LNAC1jDTLzHmq6NxRA5hQjWgEN9NOOkE
	BIexu5zHR5iEvKmsZPDPK00QCqTR4wIXz+8gk8dyOm6/G/x7nLG1wXUly8JBaOVcvBBGOjkGVHG
	AdiSKRmb+nGrjWZF+m9Tiph+/dHhxQjgSunVmhnVZcA76SMUbrZCQ7/QyOUpz72VIff2psQB30c
	W5xuVfHfQ/kOt9LZZDW0U/AGpDGJuVV1d6Bia9MPu8dAWpHxVeUxaS9DZr56BAbXyNQp6WynrmA
	QLKL6ZdbSNvDB7YvbJSvvJehgzZbOzRAtP19odosbiU5I1fCzQvqLyyjZkJeptrFXppF
X-Received: by 2002:a05:600c:c11c:b0:4bc:450:d973 with SMTP id 5b1f17b1804b1-4bc0ed22ff8mr29271415e9.13.1796804853589;
        Wed, 09 Dec 2026 00:27:33 -0800 (PST)
Received: from rootsys.at (clnet-p065-070.ikbnet.co.at. [83.175.65.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e031b150adsm4416037f8f.21.2026.12.09.00.27.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 00:27:33 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	RootSys GmbH Research <research@rootsys.at>
Subject: [PATCH v4 3/7] ksmbd: treat a request as encrypted only for the session that encrypted it
Date: Wed,  9 Dec 2026 09:27:25 +0100
Message-ID: <32adcf3e617ac1023bde1846256f0c42bb59a9df.1796796235.git.research@rootsys.at>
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

Found with AI-assisted code review and testing.

Fixes: 2bebf2470af1 ("ksmbd: enforce signing required by the session")
Fixes: 50a400cff59f ("ksmbd: add per-share SMB3 encryption enforcement")
Cc: stable@vger.kernel.org # 7.2.x: 4e23a40e3e69: ksmbd: use the channel signing key for session setup on a bound channel
Cc: stable@vger.kernel.org # 7.2.x
Signed-off-by: RootSys GmbH Research <research@rootsys.at>
---
 fs/smb/server/server.c  | 6 +++---
 fs/smb/server/smb2pdu.c | 7 ++++---
 fs/smb/server/smb2pdu.h | 2 ++
 3 files changed, 9 insertions(+), 6 deletions(-)

diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
index a376e2bed59b..f3eb275b38f6 100644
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
diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 38ef980fcfe8..14cf17385afd 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -2654,10 +2654,11 @@ static bool smb2_sess_needs_protection(struct ksmbd_session *sess)
  * Was the request encrypted with this session's key? It was decrypted
  * with the key of the session in the transform header, which
  * ksmbd_check_transform_session() matched with the first header. A
- * related operation later in the compound may name another session.
+ * related operation later in the compound may name another session, such
+ * as one that a SESSION_SETUP earlier in the compound has authenticated.
  */
-static bool smb2_sess_encrypted_req(struct ksmbd_work *work,
-				    struct ksmbd_session *sess)
+bool smb2_sess_encrypted_req(struct ksmbd_work *work,
+			     struct ksmbd_session *sess)
 {
 	struct smb2_hdr *hdr = smb_get_msg(work->request_buf);
 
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

