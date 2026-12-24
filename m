Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798131100;
	b=kLvC/XcmL0AYwN7AFefNKBe409N0dH4KuaeBgbVBeCkG0KCMtq9HrRTzzYEaZqEXW1VI
	 Q7xmmtoB4fsZdfMnfdRebM599xwYD7jAg2nStWjplVYJbfh2HwNs9mBg5vfwlnMtoKowI
	 NnK/m8/cUBaBmoU6bzQzu59uQsNdidJxeeOxEP0LsCnCPG8BVgKLp7WqupT4wFQadjxzA
	 S1WhsfZVJqBlcpbyOObDvfKTXqtT+FjCs8gr1CMsmDRx+tilyLmVp8Al+dHoWlL7+u4ZW
	 G7rb16I1rZA6uo/O3aO3yDJkxztIhr/XuUY9MvEWKGp+rWTw0go+jXzUBvNeuc7abLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798131100;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=0owcGo4ZiHpNzCKoEONt+Ep6zr4aUfMJhjCa67Mdj04=;
	b=SvblO1PY3/e7PTquJ/AbZ/TMIWLIznoYiCQJx6lBcY7J/QtP03K7t0NQ/DOdbtBr6vor
	 nsfwDwVk0TSnE+wGvQqvPGfJll33QnX5gejQ5USfws+mBckbBrRjmTlEqA7nH7UfS9Kk1
	 hTFf5QzJUOuODUF33eJJgfSzbPpihBlMdALfTdlP/ncNUJgNGTxYqLPWRggJ53cKcJHps
	 mISagPFbl7ne+MAM2x+wNDrlmAnnySATRaXBASZiIt8k86Qn6Rs5ypchD9UZLG58F2So6
	 Avb7g033mVWGjEEHb8NKZpThjcwBDh3vBK9hjxol7q6gxQiTOwXNQMNDEAGQg0ra13g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=recursion.wtf;
	spf=pass smtp.mailfrom=recursion.wtf;
	dkim=pass header.d=recursion.wtf header.i=@recursion.wtf header.a=rsa-sha256 header.s=fm2 header.b=SnonBxq6;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=WNXOGlGz;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18EFE606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 16:51:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18EFE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=recursion.wtf
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=recursion.wtf
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=recursion.wtf header.i=@recursion.wtf header.a=rsa-sha256 header.s=fm2 header.b=SnonBxq6;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=WNXOGlGz
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 5C67A7A016F
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 11:51:39 -0500 (EST)
Received: from phl-imap-10 ([10.202.2.85])
  by phl-compute-02.internal (MEProxy); Thu, 24 Dec 2026 11:51:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=recursion.wtf;
	 h=cc:cc:content-transfer-encoding:content-type:content-type
	:date:date:from:from:in-reply-to:message-id:mime-version
	:reply-to:subject:subject:to:to; s=fm2; t=1798131098; x=
	1798217498; bh=0owcGo4ZiHpNzCKoEONt+Ep6zr4aUfMJhjCa67Mdj04=; b=S
	nonBxq64qHeoXZBd/QTgcmuF1Ai34GKzb8WclWGzDr9/efLFGcxQBn5S7yss0Akc
	cCxRaJGoXnF2utYI4Lp6D3Ju6IacMAx1ZrLzLxaj30eoBhwEjWQbinO9WWHx0tvC
	iEtj6FJQexWPre8wTvxzjScnMat6WK3FC6PNapp12t+lE26jrmvpoa76RqFf77YL
	1IfJDMeLuDIOKWtZmX0tDidBfAc1UOYMXRoTbDN7PDVqZMioxNsLzBue6nl4OZr4
	g/MREjBdaYX0H8Z6vnnjKZEN46Cl+IZIgTpnKyAzYIlNLAgqVsJanKXfrGE3rx4N
	KhuV1ZK0MHiN8v4iMkadw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1798131098; x=1798217498; bh=0owcGo4ZiHpNzCKoEONt+Ep6zr4a
	UfMJhjCa67Mdj04=; b=WNXOGlGzDxjCdc9qVoFjQc0w07aISfUmQRKyibsNM3qe
	UyU3B5WGhA+doSdr01CAS+qRb//mA2uoCj1zxb1A9kUvPZOJaTtCDP9z/J7LvxcS
	8/WKLzq9goutBQa06FcptPhY/TGZGns/CU84lvKWn5HX6ROFWHZfsz4W+ky5oFGY
	irzcMSvqREythSaTFuGlm3DVwJgJvOycmib3Va0x/B31o7Kt5V56edNEaRcNYH0l
	Xchu+YVojDKKHarBOFStulqlZlsonmghcc/3+/zJ7hwtiDDSG5x4I5Ch6bgvocjY
	aiihBDEGsQBiHapkGdzwJxX9nhOyV6rq7IHnEtUU4A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=recursion.wtf a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798131098; d=recursion.wtf;
	mf=PGluYW5uYUByZWN1cnNpb24ud3RmPg==;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm2:rsa-sha256:X1DBlvCy17KZ3Ty86WFeAyPItShN28CtZ7bppjIUFNQo2N+
	hVRPO0rnI2BzQ/qZZgmu0XCav0x+ljgYTEm3PCEgFhgPpv0cvW4YWWnCIA7+JQaP
	zo5+23f+soAJYFoDm7YYBsMTI3KgpqIRpMCY2v6412LuGzVNC/cSW1jqQiy20SpC
	P0OT9GzmXmLsFDGSSfzY1X8A3jq+KO7qyBdloBhEJjnklAXGJCJoibjh9LmpnJAP
	AZ8FDrhWYk1eiBpA5ZJtwEpXrKwxDJKZJNhvqKESjyV33erZAGULsdNAiebQbLJc
	jzf/rOG/o526In/bESBrDl4lV/6I0sF+0qGRjeQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:NcD0TyDMyvaSHOrkOuvFWUleBiu80bpZn+C1cU+L/j0=:HKN1V8izN/9Hz5Na1lxm2EmcfNlQ/xGkDTxU2efbofw=;
X-ME-Sender: <xms:mE0tayG-kX2bC_CyZCDjMOQkYghzsRHK9IlgGbR71i-Z814VvC1Pmw>
    <xme:mE0ta-Jt2ieR7j13jEg-RlRThkXv1gdvlU_quwYqpzCxvHMmuqApLeihG8vzu4suH
    fMZGToYxj2GihyDayiXYFFu4eEHg328M5LesFWE4eswsxg_HWubGrgJxA>
X-ME-Proxy-Cause: dmFkZTEaGwGRFJcWVO4bf7WEbgF6TWzIUaRphWmWD62Vn4O3KdcFTnv35QDfbbDsfH5mrG
    EA1PFDa7J7L4yLA5KbrnU8KkLxaA1+TiZlvJOVcCwRF52DOqU6ZXMkBuCazNUjbA5FWRoN
    C3MVRuAvYL0MvczN2grsHNTi95QUE9Wr6kekl7vkNXNrmnTRC0GdCqkk8Hnp05RxnVlkCL
    lwWkmOGD0WuVoLSPVxmhrHHNHIR7vwOkNosmQKUGQYeZ5FrZrSV+2p8cYJz8i9Pyq/Q3yD
    4/hK/v3SbIJFrsH0GoHx4GPsKQ7AT6eHmDe5KCVKA3UH4Kwg0S9Jfq1u7YlM4S5Tz/0dln
    qfuh07Mz6FMuc3IjhHFLoxFbHu72l3brCVWTIhlMiE27lBriJqCWnK03zcfNtSI/kEaiUe
    MUqiTFwMyRcLhKV2pAgmMddx3AeeVuCy9x1RiVjIachZ9cuYYMxvbGsWNyXuiZ6Uqm1vzt
    u+9MCPpxuexev/YKee64xjXqrs6G0Fa2WgVIERNbGE30KVVzIz9j8wZU2VbC4tPhkOMUJa
    5nS/XSG0tu5h3sCkwQcVEnqI2gmLzEAPbBwTOZIm+FAt01o+rkTo6oOM7Mebdb+46WFXmO
    pHD0cP3kslqRrOT5OfyWm2thu0pqYcpaHDb9z2w/FCAyV2G2D9RVwurLseqg
X-ME-Proxy: <xmx:mE0ta3xah4jMBwfkFWCDByR_fbASG-99wBjZ1knRJPqV_VouAZTF2Q>
    <xmx:mE0ta4leKpORkBwvwFrvp44EYiOnrCyLmZr6do4K8tFR3PLhyLQPaQ>
    <xmx:mE0ta4kluxSGspvEc-tjd326qOLzZqBjI-u9L4TgUvT0c2S9NfmHSg>
    <xmx:mE0tayww5O5oxFhG1m2h_okL0n62ogicSRg9V9qF6gQUnPrDvmkyDw>
    <xmx:mk0tazH5uDFvwx9Y7BniV4oOkgXiV5FOrl48k2E5WonjUwJcML93uC_N>
Feedback-ID: i5cd146fc:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id D21F8216008A; Thu, 24 Dec 2026 11:51:36 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AJbhjcgo7uZo
Date: Thu, 24 Dec 2026 08:51:15 -0800
From: "Inanna Malick" <inanna@recursion.wtf>
To: "Namjae Jeon" <linkinjeon@kernel.org>
Cc: "Sergey Senozhatsky" <senozhatsky@chromium.org>,
 "Tom Talpey" <tom@talpey.com>, ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
 "Ian Bridges" <icb@fastmail.org>, linux-cifs@vger.kernel.org
Message-Id: <60bca7de-af32-441e-bb35-4618e650b888@slotpi10m24>
Subject: [PATCH] ksmbd: drop inherited tcon on compound SESSION_SETUP switch
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

When a non-binding SMB2_SESSION_SETUP appears after an earlier command
in a compound PDU, smb2_check_user_session() returns 0 and
__handle_ksmbd_work() skips smb2_get_ksmbd_tcon(). Commit 03bd8f5279e4
("ksmbd: fix session reference leak on compounded SESSION_SETUP")
updated smb2_sess_setup() to drop the inherited prev_sess reference
when installing a new session or clearing work->sess, while leaving any
inherited work->tcon reference in place.

If a subsequent compound command specifies SMB2_FLAGS_RELATED_OPERATIONS
(SessionId = ULLONG_MAX, TreeId = UINT_MAX) and the newly installed
session holds any tree connection so !xa_empty(&work->sess->tree_conns)
is true, smb2_get_ksmbd_tcon() reuses the prior session's work->tcon
without verifying that it belongs to work->sess->tree_conns, leaving
the compound validation from commit 5005bcb42191
("ksmbd: validate session id and tree id in the compound request")
incomplete when a compound request switches sessions.

Release and clear work->tcon in smb2_sess_setup() whenever prev_sess is
dropped and work->sess != prev_sess (preserving work->tcon when a
session reauthenticates itself in place), and verify under
work->sess->tree_conns_lock in smb2_get_ksmbd_tcon() that the inherited
compound work->tcon is present in work->sess->tree_conns and remains in
state TREE_CONNECTED.

AI assistance disclosure (Documentation/process/generated-content.rst):
Gemini and DeepSeek were used during static audit of compound session
and tree-connect state transitions, patch drafting, and cold-context
diff review. Tested by compiling fs/smb/server/smb2pdu.o and
fs/smb/server/server.o with CONFIG_SMB_SERVER=y and CONFIG_WERROR=y and
running scripts/checkpatch.pl --strict.

Fixes: 5005bcb42191 ("ksmbd: validate session id and tree id in the compound request")
Fixes: 03bd8f5279e4 ("ksmbd: fix session reference leak on compounded SESSION_SETUP")
Signed-off-by: Inanna Malick <inanna@recursion.wtf>
---
Based on linkinjeon/smb.git ksmbd-for-next (be8a00e8dd1c); also applies
cleanly (0 offset) to mainline 19ccdec18fd3.

 fs/smb/server/smb2pdu.c | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 54c955c401..86238f20c0 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -175,12 +175,19 @@ int smb2_get_ksmbd_tcon(struct ksmbd_work *work)
 	 * Just validate tree id in header with work->tcon->id.
 	 */
 	if (work->next_smb2_rcv_hdr_off) {
+		struct ksmbd_tree_connect *tcon;
+
 		if (!work->tcon) {
 			pr_err("The first operation in the compound does not have tcon\n");
 			return -EINVAL;
 		}
-		if (work->tcon->t_state != TREE_CONNECTED)
+		down_read(&work->sess->tree_conns_lock);
+		tcon = xa_load(&work->sess->tree_conns, work->tcon->id);
+		if (tcon != work->tcon || tcon->t_state != TREE_CONNECTED) {
+			up_read(&work->sess->tree_conns_lock);
 			return -ENOENT;
+		}
+		up_read(&work->sess->tree_conns_lock);
 		if (tree_id != UINT_MAX && work->tcon->id != tree_id) {
 			pr_err("tree id(%u) is different with id(%u) in first operation\n",
 					tree_id, work->tcon->id);
@@ -3218,12 +3225,18 @@ int smb2_sess_setup(struct ksmbd_work *work)
 	ksmbd_conn_unlock(conn);
 
 	/*
-	 * Later in a compound, work->sess holds the reference that an
-	 * earlier command took. Drop it once this request has installed
-	 * its own session there or cleared it.
+	 * Later in a compound, work->sess and work->tcon hold references
+	 * taken by an earlier command. Drop prev_sess once this request
+	 * installs its own session or clears work->sess, and drop any
+	 * inherited tree connection when the active session changes.
 	 */
-	if (prev_sess && (installed || !work->sess))
+	if (prev_sess && (installed || !work->sess)) {
+		if (work->tcon && work->sess != prev_sess) {
+			ksmbd_tree_connect_put(work->tcon);
+			work->tcon = NULL;
+		}
 		ksmbd_user_session_put(prev_sess);
+	}
 	return rc;
 }
 
-- 
2.54.0
