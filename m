Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796307179;
	b=TpbcBFhwFzL4eLustcIlMe8ik27/jAwpZp31u6I+16p7Ddalcs0a6LKdZsbf7B2vxiA+
	 XP0izeWT94LTfmSid/dFGYH+1VM2mIrUzm81FIJ/iUm0+KFENHa6B5VeuWYBt46QLgbP/
	 jKhkDiiRvROR1QD5od9b77V2/Rv1kdZK862Fi6zu5VgpjjLqsu2ySQGDlm3ejsjeoU0iP
	 BWd6/2EAVZboJa9ccbDxblFJGB5xVo+rBbk1/7/6QaXAdeM470a/z7oL3QydQ0Th4CLfv
	 YZwyzFxWDY9Ias3Taofui25B4gfy1HFz7dFxhbH6BPOe+wzI/C54qtdcdQQoEQQlzOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307179;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/Nrmbu1P8NJ4m0dCvuXFNvnN1T/YJxGJJQpDzhSt9vY=;
	b=Bhlc6s/wf1pT1as5Ba3gcCUF+rxJUNZ65mci+jPdk7ZvcnNG58MCOfiwEO2hXnGJQwk+
	 Vv4AOaO9aikt20eyo4C/FLYQqiUte3TthHAW47B9jetIQcBHhf++Xoc9O/7/1aejs3nwv
	 FlLt4L19oKsp0nEC+L23yumKfRdTmCXnIwaZ6GX8tf4Yvh2k2mQfMEToGTDioZoTXfEE8
	 qI8qwZ0diQG6TcwMU0o2+ypkLylqPWi0UxifFpUwat76Cti7ank2mUBIADwvYwAihwFDL
	 WnNB3p5P8e+ZS6X3Hsai2S4hWgo++SkOQCv8pbn/5pWS3rb4n7Eji1K9lmOWDqYRG+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hx607akL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2EF4606A322;
	Thu,  3 Dec 2026 14:12:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hx607akL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796307178;
	b=wIJLx4FF1nDn3SkuhEtGsQ3zLDwfjcjT2J5jQfBR+GsDjsvMlAOD7L8KEZR0irX+4jdf
	 5gF9pDm6XAoblj/oI4qCxZdsB1vCEoPVYJJvwcKinUdNDbMmkFzbs36PjMEbdAgHEk4B/
	 nv8Sb8AtSgOqA3RRsIjhjaS/1+OLQ9PcG2h4WAqCQY9MIFN1yD/j78LkavvqTzTxVluhh
	 C09cUyXUn8oHb31juEv4wK2tNVP1x147X7yNeHkkl51cpnNoInpkVbinN0zpKPHUu0OH1
	 C+e89TJ/i+IoxWWGu/1jqO7mCK9Ag8Vuiwkc/HARijv0Y8Lpfk1+sqY63zSKohgfGPA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796307178;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/Nrmbu1P8NJ4m0dCvuXFNvnN1T/YJxGJJQpDzhSt9vY=;
	b=qpxtgtauCk+Ln6HUc6FQZODa5kX223pQgqbquVctaRSIaOu6KSRBKXto6VtegJfwZXLh
	 c263SVVKVLX041DiGdQ/L5R7NyQbXm+RVhnRreqQEDS8nje32XBUQrRz0SWkvKU1i06Rm
	 WB2EfRwKG3FO+ih+gyu49zVCJ0O0fScPyYABho/XViY0d6TUUI6ZAQN3hibf+cXsbI70C
	 1oIG6Gfj2ns2xOBkeC+9/xurbLvs8Al2RWbtiykG5T3rWGHCbxlmXoBLL8AzjXPxlTelK
	 1VFi5U7+tikLQgJPexkbmWChJ5NE6R9GWYa9TlRV6arB5EyG4JynKbb/0ykBXfOwI9g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4CE431F00936;
	Thu,  3 Dec 2026 14:12:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796307178;
	bh=/Nrmbu1P8NJ4m0dCvuXFNvnN1T/YJxGJJQpDzhSt9vY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Hx607akLtWYuACthsmOvOC+gmBEIkzgN2lgg1D6vRbjY2xbPEvUTn4YU366gITsrS
	 QAtwkaZslSl6XOpqPQudpC/oZXBvyIFoWgb8D71p+msHSaakXa/GEZhK67tcSdq1Q9
	 em1hw9yx6GJA3ck8zhflesp1GgE6shkKjo6AhbNXYucLYLEuICKfiCFtNxxkjcVsYm
	 Kv3u5VxIbplRtV3im/vemC/FlAGdFGg8mMFQK4j5iOootuKh6q4EO1BcWnunGsDq0R
	 40Jm7oi6DV/AtcKYO3XOPBsLd3y9auNWX4jAFx0Y6XI8QCQFNOR2dWnGnHAuKOT+ND
	 0zrXiz9zv+VbA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D1BB84F9CF;
	Thu,  3 Dec 2026 14:12:48 +0000 (UTC)
From: Yashvardhan Saraf via B4 Relay <devnull+bobmcd.tuta.io@kernel.org>
Date: Thu, 03 Dec 2026 19:42:46 +0530
Subject: [PATCH v2] ksmbd: bound the FileId reads of an unvalidated
 compound request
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
Message-Id: <20261203-fix-k2-ksmbd-get-file-ids-bound-v2-1-72f188fdf1cd@tuta.io>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/42OQQ6CMBBFr0Jm7RhaYgVX3sOwoO0AFW1NW4iGc
 HdbvIDLN3n//1khkDcU4FKs4GkxwTibgB8KUGNnB0KjEwMvuWC8rLA3b5w4TuEpNQ4U0+GRpYD
 SzVZj05+UqBjJWghILS9PKbIv3Nofh1neScVcm43RhOj8Z39hYdn7f21hyFDWvClJ67NU6hrn2
 B2Ng3bbti//9jem3gAAAA==
X-Change-ID: 20261203-fix-k2-ksmbd-get-file-ids-bound-9f5c631eb866
To: Namjae Jeon <linkinjeon@kernel.org>, 
 Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
 ChenXiaoSong <chenxiaosong@chenxiaosong.com>, 
 Steve French <stfrench@microsoft.com>
Cc: Ian Bridges <icb@fastmail.org>, linux-cifs@vger.kernel.org, 
 stable@vger.kernel.org, Yashvardhan Saraf <bobmcd@tuta.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796307168; l=7243;
 i=bobmcd@tuta.io; s=bobkernel; h=from:subject:message-id;
 bh=GDQo7zJWKg+yfqpHaIvM7Nqs5zuQ2Bv4SjSkElhj/2E=;
 b=fdFttq9bxiyrSfKqriowI0u3r1zzpf9mh3t87l4hfLRHALxMu2QtAyMqQMkHPI66QfaeAUPdf
 XkwvC/FWeA9AFSt2PD41wbjFb9m+6oC+MpR3/Wz2QR1O6he+51GpiWB
X-Developer-Key: i=bobmcd@tuta.io; a=ed25519;
 pk=1I3MOmmgXLU7ne0uZsAkBoECke8R/Utq8jOgu673kT8=
X-Endpoint-Received: by B4 Relay for bobmcd@tuta.io/bobkernel with
 auth_id=1726
X-Original-From: Yashvardhan Saraf <bobmcd@tuta.io>
Reply-To: bobmcd@tuta.io
Content-Transfer-Encoding: 7bit

From: Yashvardhan Saraf <bobmcd@tuta.io>

init_chained_smb2_rsp() calls smb2_get_file_ids() on the request that was
just processed to find the FileId to inherit into the next request of a
related compound. The function reads the CtlCode of an IOCTL, the
StructureSize of an oplock break and the 16-byte FileId at a per-command
offset up to 104 bytes from the start of the SMB2 header, without checking
that this many bytes are part of the message.

For a request that went through ksmbd_verify_smb_message() that is
implied by the size validation. But __process_request() returns
SERVER_HANDLER_CONTINUE when check_conn_state() fires, before the
validation, and the compound is then still chained by
is_chained_smb2_message(), which only checks that the next 64-byte
header fits. An element that is, say, a QUERY_INFO with a small
NextCommand is then only guaranteed to contain its 64-byte header, and
the FileId is read up to 38 bytes past the end of the request buffer
(a heap or vmalloc object of the PDU size plus one byte). The value is
only stored in work->compound_fid and never returned to the client, so
this is an out-of-bounds read, not an information leak, and it needs the
connection state to change while the compound is being processed.

Pass the length of the current compound element to smb2_get_file_ids()
and return false when the fields it needs are not inside it. Both
callers use smb2_current_req_len(), moved above smb2_get_file_ids() for
this, which takes the length from NextCommand, or from the end of the
message for the last element. Both callers have already checked that
NextCommand against the PDU length. Requests that passed validation are
unaffected, since their fixed size covers the FileId.

This issue was found by manual code review with the help of an AI coding
assistant (Claude Opus 5.5), which also drafted this patch. It has been
compile-tested with W=1 on x86_64 allmodconfig on top of
ksmbd-for-next. I have not runtime-tested it myself and no reproducer was
built: the connection state has to flip inside a window of a few
microseconds.

Fixes: 318cd7461a7f ("ksmbd: inherit FileIds in related compound requests")
Fixes: 3f67e624e591 ("ksmbd: propagate failed command status in related compounds")
Cc: stable@vger.kernel.org
Signed-off-by: Yashvardhan Saraf <bobmcd@tuta.io>
---
Changes in v2:
- Reuse smb2_current_req_len(), moved above smb2_get_file_ids(), at both
  call sites instead of adding a new helper (Namjae).
- Rebased on ksmbd-for-next.
- Use my full name in the Signed-off-by line.
- Ian, I did not carry your Reviewed-by/Tested-by since the length now
  comes from NextCommand; please re-add them if v2 still looks right.
- Link to v1: https://patch.msgid.link/20261203-fix-k2-ksmbd-get-file-ids-bound-v1-1-b8290edd7bcc@tuta.io
---
 fs/smb/server/smb2pdu.c | 57 ++++++++++++++++++++++++++++++++-----------------
 1 file changed, 37 insertions(+), 20 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 0e0946bd5684..a7bf61a6fd6a 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -457,8 +457,30 @@ int smb2_set_rsp_credits(struct ksmbd_work *work)
 	return 0;
 }
 
-static bool smb2_get_file_ids(struct smb2_hdr *hdr, u64 *volatile_id,
-			      u64 *persistent_id)
+/**
+ * smb2_current_req_len() - return the current compound request element size
+ * @work: request work item
+ * @hdr: current SMB2 header
+ *
+ * Return: current request element length measured from the SMB2 header
+ */
+static unsigned int smb2_current_req_len(struct ksmbd_work *work,
+					 struct smb2_hdr *hdr)
+{
+	if (hdr->NextCommand)
+		return le32_to_cpu(hdr->NextCommand);
+	return get_rfc1002_len(work->request_buf) -
+		work->next_smb2_rcv_hdr_off;
+}
+
+/*
+ * @len is the number of valid bytes starting at @hdr. A compounded request
+ * that was not validated (check_conn_state() skips the validation) is only
+ * known to contain a full SMB2 header, so do not read the FileId, or the
+ * fields that decide where it is, beyond @len.
+ */
+static bool smb2_get_file_ids(struct smb2_hdr *hdr, unsigned int len,
+			      u64 *volatile_id, u64 *persistent_id)
 {
 	unsigned int offset;
 
@@ -481,6 +503,10 @@ static bool smb2_get_file_ids(struct smb2_hdr *hdr, u64 *volatile_id,
 	case SMB2_IOCTL: {
 		struct smb2_ioctl_req *req = (struct smb2_ioctl_req *)hdr;
 
+		if (len < offsetof(struct smb2_ioctl_req, CtlCode) +
+			  sizeof(req->CtlCode))
+			return false;
+
 		switch (le32_to_cpu(req->CtlCode)) {
 		case FSCTL_DFS_GET_REFERRALS:
 		case FSCTL_DFS_GET_REFERRALS_EX:
@@ -505,6 +531,8 @@ static bool smb2_get_file_ids(struct smb2_hdr *hdr, u64 *volatile_id,
 		offset = offsetof(struct smb2_set_info_req, PersistentFileId);
 		break;
 	case SMB2_OPLOCK_BREAK:
+		if (len < offsetof(struct smb2_oplock_break, OplockLevel))
+			return false;
 		if (((struct smb2_oplock_break *)hdr)->StructureSize !=
 		    cpu_to_le16(OP_BREAK_STRUCT_SIZE_20))
 			return false;
@@ -514,6 +542,9 @@ static bool smb2_get_file_ids(struct smb2_hdr *hdr, u64 *volatile_id,
 		return false;
 	}
 
+	if (len < offset + sizeof(*persistent_id) + sizeof(*volatile_id))
+		return false;
+
 	/* FileId contains consecutive persistent and volatile opaque values. */
 	memcpy(persistent_id, (char *)hdr + offset, sizeof(*persistent_id));
 	memcpy(volatile_id, (char *)hdr + offset + sizeof(*persistent_id),
@@ -534,7 +565,8 @@ bool smb2_check_compound_fid(struct ksmbd_work *work)
 
 	if (!work->compound_fid_missing &&
 	    !work->compound_fid_present &&
-	    smb2_get_file_ids(req, &volatile_id, &persistent_id))
+	    smb2_get_file_ids(req, smb2_current_req_len(work, req),
+			      &volatile_id, &persistent_id))
 		work->compound_fid_missing = true;
 
 	if (!work->compound_fid_missing)
@@ -561,7 +593,8 @@ static void init_chained_smb2_rsp(struct ksmbd_work *work)
 	u64 volatile_id = KSMBD_NO_FID, persistent_id = KSMBD_NO_FID;
 	bool req_has_fid;
 
-	req_has_fid = smb2_get_file_ids(req, &volatile_id, &persistent_id);
+	req_has_fid = smb2_get_file_ids(req, smb2_current_req_len(work, req),
+					&volatile_id, &persistent_id);
 	/* A failed CREATE is handled through compound_status instead. */
 	work->compound_fid_present = req_has_fid || req->Command == SMB2_CREATE;
 	if (!work->compound_fid_present) {
@@ -9914,22 +9947,6 @@ struct smb2_rdma_write_transform {
 	__le32 channel;
 };
 
-/**
- * smb2_current_req_len() - return the current compound request element size
- * @work: request work item
- * @hdr: current SMB2 header
- *
- * Return: current request element length measured from the SMB2 header
- */
-static unsigned int smb2_current_req_len(struct ksmbd_work *work,
-					 struct smb2_hdr *hdr)
-{
-	if (hdr->NextCommand)
-		return le32_to_cpu(hdr->NextCommand);
-	return get_rfc1002_len(work->request_buf) -
-		work->next_smb2_rcv_hdr_off;
-}
-
 /**
  * check_rdma_desc() - validate an RDMA descriptor array
  * @desc: descriptor array

---
base-commit: 33f78e2b45551d669ca525bed3a644339d5d5db0
change-id: 20261203-fix-k2-ksmbd-get-file-ids-bound-9f5c631eb866

Best regards,
--  
Yashvardhan Saraf <bobmcd@tuta.io>


