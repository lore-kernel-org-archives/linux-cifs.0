Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796197524;
	b=I6bgXCvbAiu+pZ6Q8XD9TTwQJ8ydeF+o2+QBK6IzhDh5mKyJBr4joQaZpbQjTKNDpt8d
	 kpjAL2B6XsYM5vQFF7hsqd9FPfQVqj7FPK03lpSZfxyX7B8fbIB5ISbNRyuDv4VFFIzQP
	 GGPy6EGzWlpm6U+ybiSn+KRG1GNn+3JOWW4g2WlocjyPKHqvwmaULP9eYlz+ltMd1x0M1
	 pvHHQyIbvwM6ZEmc3QRphZ5GEGOYwzxYAphs5tG8/Fiu+EVMiWlT/a6YQ/gSBDuquywEJ
	 h9GfvBhMwMcQiwvgyhsNK9klpoejROf7Ry11Y4sU3gfsLNfAUuIZNkssX/lN5PUd0aA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796197524;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=R/BNIQl2pKQkaOYZBMVi43jouCVlnM38Q5wQPrZcNwg=;
	b=FlrWMcOwlhqn2oR+5jQ/oJcnUVXb3y/w/3cXedL3hS9HKzlMAvu/8Wzn6xK7VuDf72df
	 7JbHI8OjUtJl/130tyaNki+UZVJT0kVIU4vedQPAQT5Mw8AE8bvXw3HTtQH4703Ad9zzf
	 BxdI9VvDfqyKce2Iu2eVAq5LY/i6W2STw2wJ2eidUw0sanOqzgXlrgKLx5OlkfPm/5Ao6
	 R9+Jf766iSVm0hMy+gM5YtB+ls1srTiuoVL9pOW4poCcRfe2vxAJFiAF9oEi4ZVAhUMNt
	 NpBBOKLbSCZwk0PBdvsc4umxf9+DVgxHiG8O6CYpUuSjP1iP4YfWM+drA3nWOiyi+lA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l4EOL6Yy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75559606A31A;
	Wed,  2 Dec 2026 07:45:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l4EOL6Yy
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796197523;
	b=Gw6vRfBm+pHqlFIKrkOHEAI9gle/Nf6RjU2GXpFH/6lQZrpDD0pyIAykd+cZ5vIWq/HV
	 mjNQJgVxbkkIYalds037a1XlK1Ao7nWwv3fbV8IASRbHI8lwpmnUCP0zzGMCIMp3E5+tx
	 /lgHZmh0Q1rpwKUEvrq8WS35Aq9nOYE1YtL782MAPIOnc5IKsqbWMFBYaR9erAvhfVIUB
	 qcU8IPVgAuThhgtnVk0C/SqoMTaCYaE3xJ0y5YKi74YC3hwKm4+HqnHoergJjlbQ7LQMv
	 Ckk3O4DflIV+H0F4r27mY0zWlgfrJ64VZtgZhLHmZ4cTsx4OiVUNHE9o+U8AnuEVHFg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796197523;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=R/BNIQl2pKQkaOYZBMVi43jouCVlnM38Q5wQPrZcNwg=;
	b=G4UC8tYrkiQg1pviJSIf7Cnv6g1PSI3HDVmcJ/0VSw9MXw1BvT1DPPG515EjhnzjWVmp
	 b7DvHQ1CJbvXPL9jyMhXnax9NqQYx3gs0dTRrO1KYZsdOPndeSgxC/XutPnWZZbsnHeyt
	 A+dCJLly9Gn2gGiexr95/CBmQ/UTmOCw4Zwh7NLGp8wXQhp7jEP8c0ax/m+ZAVi84s2MN
	 7hHHsVrtDLBzJt5879cQXtm75KXh+0FiGRRgK/mr4AXMQkzmn08MeLzlAukswpXx+O/qB
	 kehzuGCgeeL4Ooi4Cn8Dc+IYh9IYBL3rzXjn+cfwB/kLLpPjWYS+3w4i2GJ0bwQj5bg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 091A61F00896;
	Wed,  2 Dec 2026 07:45:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796197523;
	bh=R/BNIQl2pKQkaOYZBMVi43jouCVlnM38Q5wQPrZcNwg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=l4EOL6YyJ+Gp/SzCKWo1E+9hQxuGOFkdP5rp2cdAK1rImNR6fWgLWpVkPgYRinJkz
	 w3drVMLZiDovNJKm+3PKBorfgtzi2Z8Jz/Gs1mxTkMw1hxZhhuE6C4rLa9765DFMts
	 flRj309wxpizcK70UZbbfh8/V8BscHud7HASa+2s2MPzCRtBOtV119lUq8cgjA4jRm
	 hv9BlmggWP8VKmpklHRMeQxy0zDcqcoy5GiaijUpYRJUZtzCggKgMMw72Ikz8N6T2P
	 jQr3kiRCWWEMh4DLaBFFAqhl5PFNgP8jy54aBAy042mpEhEMyO2MrHU0HvW/yoL+3x
	 KsptvWWFvr/pg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5B8564F2E0;
	Wed,  2 Dec 2026 07:45:22 +0000 (UTC)
From: Andreas Claesson via B4 Relay <devnull+andreas.aclaesson.com@kernel.org>
Date: Wed, 02 Dec 2026 07:45:22 +0000
Subject: [PATCH v2] ksmbd: build a response when the connection state stops
 a request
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
Message-Id: <20261202-ksmbd-conn-state-rsp-v2-1-055ed29234dd@aclaesson.com>
X-B4-Tracking: v=1; b=H4sIAJHMD2sC/4WNTQ6CMBBGr0Jm7Zi2hB9deQ/DorSDVKUlnUo0h
 LsLeACXL3nf+2Zgio4YztkMkSbHLvgV1CED02t/I3R2ZVBClVIJiQ8eWosmeI+cdCKMPGJeqc7
 WRVlpErBOx0ide+/Za/NjfrV3MmlrbUbvOIX42X8nuXl/LiaJEk86r21R6VbY4qLNUxNz8EcTB
 miWZfkCCsMXi84AAAA=
X-Change-ID: 20261201-ksmbd-conn-state-rsp-372fd8567ae0
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: ChenXiaoSong <chenxiaosong@chenxiaosong.com>, 
 linux-kernel@vger.kernel.org, linux-cifs@vger.kernel.org, 
 Ian Bridges <icb@fastmail.org>, Tom Talpey <tom@talpey.com>, 
 Sergey Senozhatsky <senozhatsky@chromium.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796197521; l=5407;
 i=andreas@aclaesson.com; s=20261109; h=from:subject:message-id;
 bh=EN6nd27QcJ6UQLtbK2jxD3iKCH74BoS4+wRvc6f+E7A=;
 b=541+YLNRthiw0IKaKdwy7NnlYVMD4gK5gC7kPwsgIPe4UWCcAHR0lAG9oexb4Hfa4LjHJy9HE
 vfMpsHE3WxrCtGFOPoeWmLNsx43xsoiQyA3FM7WkMMjUSBEIetwtXM9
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

Use the set_rsp_status() operation and stop processing the work, as the
other early error paths of __process_request() do. set_rsp_status()
writes the status into the response of the current command and pins an
error response. Returning SERVER_HANDLER_ABORT skips the credit and
signing steps. They must not run here, because the MessageId, the
CreditCharge and the signature of the stopped request have not been
checked.

A request that is stopped this way now gets an unsigned
STATUS_CONNECTION_DISCONNECTED response, where a single request got
none. The responses to the earlier commands of a compound are sent as
before.

Fixes: e2b76ab8b5c9 ("ksmbd: add support for read compound")
Assisted-by: Claude:claude-mythos-5-2
Signed-off-by: Andreas Claesson <andreas@aclaesson.com>
---
Found with syzkaller, using local descriptions for ksmbd.

Tested on ksmbd-for-next (87ff512becd4) in QEMU with KASAN, with the
PreviousSessionId reproducer from the commit message, on a session that
does not require signing, and with the two cases from the review of v1.

Without the patch: the warning above. The compound response carries
only the LOCK response, with status 0xc00000c0 instead of 0xc000007e:
with the SMB1 layout the last byte of STATUS_CONNECTION_DISCONNECTED
lands in the first byte of Status.

With the patch: no warning. The LOCK response has status 0xc000007e and
is followed by one unsigned NEGOTIATE response with
STATUS_CONNECTION_DISCONNECTED. This is the same when the stopped
NEGOTIATE has a wrong signature and when it has a CreditCharge of
65535.
---
Changes in v2:
- Stop processing the work after the error response is built, so that
  the credit and signing steps do not run for a request that was not
  verified. v1 signed the response to a stopped command without checking
  its signature, and pinned the error response twice when the credit
  step failed. Both were found by the Sashiko review and confirmed by
  Ian Bridges.
- Link to v1: https://patch.msgid.link/20261201-ksmbd-conn-state-rsp-v1-1-9a38d57ab0d5@aclaesson.com
---
 fs/smb/server/server.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
index 962f12e969ba6..9fd45b114a403 100644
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
@@ -179,7 +177,7 @@ static int __process_request(struct ksmbd_work *work, struct ksmbd_conn *conn,
 	int ret;
 
 	if (check_conn_state(work))
-		return SERVER_HANDLER_CONTINUE;
+		return SERVER_HANDLER_ABORT;
 
 	if (ksmbd_verify_smb_message(work)) {
 		conn->ops->set_rsp_status(work, STATUS_INVALID_PARAMETER);

---
base-commit: 87ff512becd45a08c44fd47a9f03e607af9ef6bd
change-id: 20261201-ksmbd-conn-state-rsp-372fd8567ae0

Best regards,
--  
Andreas Claesson <andreas@aclaesson.com>


