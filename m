Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796130891;
	b=Sxkh43j70xPCy/LGt7yMN/y2vJ5fhZar/heLzaDDjNeMyzRg8BYySmCxTQc8kY06cqiN
	 Pv5+HjdaCuZTsRsuwTzBPCiCBZX1RvoQu656tMoPLp9GpYwAog0ZqBgXYUu0JJVvvfkim
	 oNOl2wzxjK4rsRWHKnJqQh0wOBSMvQzs+IGdWuOGhQUY+6qW1iEU4PpYJiVCfvl3MaYAG
	 4H13TWV1eH3ATYymwkh/Jpav6h/OWysa0Vsnkx9gQCJYXSNKkWgWEGATqfaRnkvZ3oVPq
	 RxgNzxBxzJy2ntUyaKfpCI1y+gtgq3gvges5v/AnC+WgF3sB9OGDNh6P5EGbWQrHhNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130891;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qXwqw1HykS+udeD/EcoLWe3G5HBDDWWVGvXWgddgmHQ=;
	b=3qLd6ZwjEo2CDnNQJRZUNl+SBXZJmnzvNVtsZtn5h4Tvuvegq9M60rXXemm6Qpg7fKOJ
	 5n+Hfn5d/lFJfL61BR54g2drlvCAO7te2QWrLlj8Z7yHI/u45G5v8sCBUc0KMbANJTVj5
	 b5ac3wQLpf1OF71vPNUgFa8mqViXIgxaUamKZyrObP/ReJiaYZMcotHOowLHY+M4fKLte
	 MMUhBbIRGupnSqJJyqjY57KW3t3IxX8JRzayA6cVsniH2vjRgF6eXQKYcyNgd42sh6iwW
	 FxDj8dkdXqHbx2og2WNHUnsUM6HOJnm88HOpQ2mK75mBqpm0y7/zIsbIaEKesZK129g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nsca664c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C264606A31A;
	Tue,  1 Dec 2026 13:14:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nsca664c
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796130890;
	b=a1YuhIZQIl5oX6AxoFCM2YYm6BYxs9F0CPIt5gyTcXYcMaIgiYDMULSiXMMAdqGOpN3G
	 JugT0NJ3FqkwwwjEc7+CatBCmBen89rQ0UJSNkcFjMAvF8LOgGVE/MRIn1TBL4I3TWmpZ
	 ritRZjFzLP3VAGRIv1IMOJ/U2zMEgQ5F+wO0xPxwH/XXijJOXqHb8QKpv92hv/+VWm9j/
	 SMbKKmCuh3HwIlmU0IScNnLyIXUDJ5wqeaRrfypUsM2mb41zAOa6PLkNTojbSXPwRTv5U
	 stnSUllcy7MGsJZMmmao52ykEwumFMDmxVpeZsWTbDMK3xbs08hWbnYnUL8n4vdpGyw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796130890;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qXwqw1HykS+udeD/EcoLWe3G5HBDDWWVGvXWgddgmHQ=;
	b=avTPipiFwhtNAVRr/QZUMnd8/Ba2jnSPuLr/G8uGTUhvGERT3/aV0xoh3jrsEHVxzw2e
	 dbNMNoOWggPW8z/1ZOTowHRBPD5sZkrQ3znrcV/QtY0bMF/ZRjNa8ITb1V9p8/1Cj9wO1
	 gBMdwSpMKda95VNg70L0nDrMIemDWFm6T9wWyP4WBQrOzFUF0CnebK1Zrm1Df5jU+HcEX
	 nvcc+il7uYMGlNaeiiXX5vy+tQ1x731jkUOHI+G+wrGWfgUA0Ok4/r9l3fTHJjMGxiThS
	 oqQv4y+necCpkNkY4tBabdJg1z3OCyi21RSSHX1kBI44lqfuwoKuWMbskUpsp/yU1dA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8AF151F00929;
	Tue,  1 Dec 2026 13:14:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796130890;
	bh=qXwqw1HykS+udeD/EcoLWe3G5HBDDWWVGvXWgddgmHQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=nsca664cmqJarDbwQ8a/0LGV0Nxhz8QgEkRi41GFXQg4eduvdMGVu5Y3nxji6ogLo
	 8DVT3I1uWXoEyQwXpWh7HHJK9j0qZZzPo8GsMZeagtc0X22jo+cAR/Fen2x1Z9Q95x
	 VEFNu+/RKuBNrHp4gcqN5Hy8ye7cl+qxoKrgeGvkjOfgltRT+oAnqpPxHrDiqS8R4W
	 zq8O52QQ14VGsCBsPbQ+xtI4TEeCwE+eKaT+PSnVWK1PK39ZzUN3yt9BwVCC7pFar4
	 1OkLed8W8Oa6lHYaljjabumuvP1LYWX8Z7/qquJs8uEkq3EhdTdPjF1CTTMp3y5w6r
	 FhoO38zJlA0Jg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 189E84EDA1;
	Tue,  1 Dec 2026 13:14:42 +0000 (UTC)
From: Andreas Claesson via B4 Relay <devnull+andreas.aclaesson.com@kernel.org>
Date: Tue, 01 Dec 2026 13:14:41 +0000
Subject: [PATCH] ksmbd: build a response when the connection state stops a
 request
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-ksmbd-conn-state-rsp-v1-1-9a38d57ab0d5@aclaesson.com>
X-B4-Tracking: v=1; b=H4sIAEDIDmsC/yXMTQqDMBBA4avIrDuQpPhDr1K6iMnYjmKUTCyCe
 HejLr/FexsIRSaBV7FBpD8LTyFDPwpwPxu+hOyzwShTaaM0DjK2Ht0UAkqyiTDKjM/adL4pq9q
 SgpzOkTper+37c1uWtieXzhfs+wE3zr3qeAAAAA==
X-Change-ID: 20261201-ksmbd-conn-state-rsp-372fd8567ae0
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Tom Talpey <tom@talpey.com>, linux-kernel@vger.kernel.org, 
 Sergey Senozhatsky <senozhatsky@chromium.org>, linux-cifs@vger.kernel.org, 
 ChenXiaoSong <chenxiaosong@chenxiaosong.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796130881; l=4549;
 i=andreas@aclaesson.com; s=20261109; h=from:subject:message-id;
 bh=kmdvq49ay591HH28fu0r2PEOaCruc5iEoBf09C4P1BI=;
 b=ensusTU1NwoO/kywsv4SVpgZ6Ne7uDlj5qH0PVakxtMKkACHqEWfph3mn6Xmwv4tSu/EczsTV
 Pya4nU6r3JHCYcnee+fKP88vnH2ZAXEWOnFJ6v8Tf7tbvnj46cEQsG0
X-Developer-Key: i=andreas@aclaesson.com; a=ed25519;
 pk=oC+38UX0rqcrEjNMgnKAF1zmrTUMbQ2aH/P5Z4TZOIQ=
X-Endpoint-Received: by B4 Relay for andreas@aclaesson.com/20261109 with
 auth_id=1465
X-Original-From: Andreas Claesson <andreas@aclaesson.com>
Reply-To: andreas@aclaesson.com
Content-Transfer-Encoding: 7bit

From: Andreas Claesson <andreas@aclaesson.com>

__process_request() does not run a request when the connection is
exiting or needs to reconnect. check_conn_state() then writes
STATUS_CONNECTION_DISCONNECTED at the start of the response buffer,
through a struct smb_hdr, which is the SMB1 header, and
__process_request() returns SERVER_HANDLER_CONTINUE, so
__handle_ksmbd_work() goes on to set the credits and to decide whether
to sign the response.

Since commit e2b76ab8b5c9 ("ksmbd: add support for read compound") a
response is only sent if it is pinned with ksmbd_iov_pin_rsp(), and
check_conn_state() does not pin one.

For a single request nothing is sent. On a session that does not
require signing nothing is signed either, because the command value
that is passed to is_sign_req() has not been read yet and is still
zero, which smb2_is_sign_req() takes for a NEGOTIATE.

For a later command of a compound, that value is still the one of the
previous command, so a signed compound is signed. The status is not in
the response of that command either: with the SMB1 layout it overwrites
part of StructureSize, CreditCharge and the low byte of Status in the
header of the first response. The signing code then does not find the
response it is asked to sign:

  WARNING: fs/smb/server/smb2pdu.c:13151 at smb2_get_sign_rsp_iov+0x13d/0x260
  Workqueue: ksmbd-io handle_ksmbd_work
  Call Trace:
   smb3_set_sign_rsp+0x2ba/0x510
   handle_ksmbd_work+0x10a2/0x27a0

A client with a session can trigger this. One connection sends a signed
compound of a LOCK that blocks and a NEGOTIATE. A second connection
then sends a SESSION_SETUP with the PreviousSessionId of that session.
destroy_previous_session() marks the first connection as
KSMBD_SESS_NEED_RECONNECT and wakes the blocked LOCK, and the NEGOTIATE
that follows it is stopped by check_conn_state(). A second NEGOTIATE on
the connection of the compound, which sets it exiting, has the same
effect on the command after the blocked LOCK.

Use the set_rsp_status() operation, as the other early error paths of
__process_request() do. It writes the status into the response of the
current command and pins an error response, so there is a response to
sign.

A single request that is stopped this way now gets a
STATUS_CONNECTION_DISCONNECTED response where it got none. Whether that
response is signed is decided as before, so on a session that does not
require signing it is not signed even if the request was. This is left
as it is, since the connection is being torn down.

Fixes: e2b76ab8b5c9 ("ksmbd: add support for read compound")
Assisted-by: Claude:claude-mythos-5-2
Signed-off-by: Andreas Claesson <andreas@aclaesson.com>
---
Found with syzkaller, using local descriptions for ksmbd.

Tested on ksmbd-for-next (87ff512becd4) in QEMU with KASAN, with the
PreviousSessionId reproducer from the commit message, on a session that
does not require signing.

Without the patch: the warning above. The compound response carries
only the LOCK response, with status 0xc00000c0 instead of 0xc000007e:
with the SMB1 layout the last byte of STATUS_CONNECTION_DISCONNECTED
lands in the first byte of Status.

With the patch: no warning. The LOCK response has status 0xc000007e and
is followed by a signed NEGOTIATE response with
STATUS_CONNECTION_DISCONNECTED.

Not tested: a single request that is stopped this way on a session that
requires signing. From the code the new error response is signed there
like any other response, but I have no reproducer for that case.
---
 fs/smb/server/server.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
index 962f12e969ba6..4405e717737dc 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -96,12 +96,10 @@ char *ksmbd_work_group(void)
  */
 static inline int check_conn_state(struct ksmbd_work *work)
 {
-	struct smb_hdr *rsp_hdr;
+	struct ksmbd_conn *conn = work->conn;
 
-	if (ksmbd_conn_exiting(work->conn) ||
-	    ksmbd_conn_need_reconnect(work->conn)) {
-		rsp_hdr = smb_get_msg(work->response_buf);
-		rsp_hdr->Status.CifsError = STATUS_CONNECTION_DISCONNECTED;
+	if (ksmbd_conn_exiting(conn) || ksmbd_conn_need_reconnect(conn)) {
+		conn->ops->set_rsp_status(work, STATUS_CONNECTION_DISCONNECTED);
 		return 1;
 	}
 	return 0;

---
base-commit: 87ff512becd45a08c44fd47a9f03e607af9ef6bd
change-id: 20261201-ksmbd-conn-state-rsp-372fd8567ae0

Best regards,
--  
Andreas Claesson <andreas@aclaesson.com>


