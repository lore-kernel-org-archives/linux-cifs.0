Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796241376;
	b=4PmseSjRXZRxa90UhaVMNQLlzEB+X5Ik+IwqCZkNgEvvCIvrRhh5FvUIUQYtr7z4diS4
	 BZPNBjoENA+TQaZIGES1mjLVhulwv0Ok4gUlEE55SvrvjiiNm3qvdNDz7ncURftT+aIN3
	 FIyObuAhCOrXmwnr41UrgO1ywm5b+EnGwIKzE+jjOwy+uwWqnzeKM7q61pI2cIna/Hd0i
	 NZurvTBqUDKtp6f2/6sg3+GEe9zArDeSpmiamFlyR14c+MO4/8Hic5ICW2CYF/CiRErKm
	 Nw3QC3FMLbS1k7dFzH32GMCevbGXCnRjLAkpFq7wBe9pypHKtMeqn1gTVjU4zdNdhZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796241376;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mVGTT5EuXklfo8rYAiqrtnkB+ZOAwgP365poxRAYxhI=;
	b=d164uxhpQ1B4aGgzmW+yQrA2w4mntmg681k0YFSRXI2cpGfaOR7WMWVOJHm7Xlyfh8oF
	 HfsQz7Q7WtSJVmWiZhmPcCudMEiE/2NwqOcvGQH5E2O11bpqMLvI5MuGyZVv6fQheWPnl
	 IMNM6dH0/QXNuUN9OLD5iKd7CpTMJE3wULKrlTZ7nZjp+ZBrM537W1GaPl0Y2vScJPNij
	 ScRKVgyso1T8kXcrIYkGYkMDuSdHarWoYMAJWopoJlVOh604kRsD4q2gQwLRJQNNgEhI1
	 PdMLU5+8D+mgPuybpmKP9ASovrKyw+hD+cjTr/52f3e4bzdRnTrHYJjasUWAW4ZIkMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ATnDrLGY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 812DB606A335;
	Wed,  2 Dec 2026 19:56:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ATnDrLGY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796241375;
	b=KgKL4TY/7q3NDIfGcSwxXunDEv101t7UTHwGKlOygShFVAsh67w/ZbrvlZcRL3dFjOxc
	 /PR5DwHULmJD7hJbYt8rvLj+PwtExkBxSFfi7CKmAvQnm3MD4X9x/u7/f52KDAbsU33tn
	 zpEWNJJB+8rBsSbkRZDHcrw5KB5497N4pvpX+qtj1m8aossM1hPCtNAAfyER84lcLXBU3
	 ofdtgroSoQNJgfUf9uaJGW+elU7LH5JAgs9F4Mmsrr/ebvajILH5v+jewVtM0g9qWavLX
	 w3NRdhrQza/cLKe1VvB7Z/3BKENVLTHJf30fM5BcFURM9luI4sii0GhjDI5w/64uhVQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796241375;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mVGTT5EuXklfo8rYAiqrtnkB+ZOAwgP365poxRAYxhI=;
	b=2NTohEG8zQRHPBLKaxp1C8l/D9wj8EmRVzx3C2sQ47PfpEkQgC2niLBVM1Gzksf5h/9j
	 6JKckXDbmIPds42coXKy2lbCH7YnFUOSdDiBK2G4pkY3EhRoN/pbLxqcF0SjSKQ9Yk3VP
	 cnx3GzGL3KAfikAW8a0H3MkZN4FEL1YTPyGVR5nuWjKSdJ8eYXxk7SmqS+5qmUu2eqctM
	 UBZ7sKZrJ4X6a47pgZSJBkvmZJMXAUDzS0fP7782xx6x7LVSypbbJ309TWPJNalI6C8gA
	 /P2GnWW2c2Rnts6eE7+o2Y0ICsfphUCo8h+1S78cLe9xzIqm9jrcZg/8u5PLKyQFEEQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 26A231F00896;
	Wed,  2 Dec 2026 19:56:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796241375;
	bh=mVGTT5EuXklfo8rYAiqrtnkB+ZOAwgP365poxRAYxhI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ATnDrLGYeBNSrKrEEIL99lJ9J1Nb+OhgK98lx6rGl8ncb7gkS4p/8M3sY76yRF7AN
	 5ziBQId/VlyAneex1/AkXuec1XanSI8XIgNFQeioeumjyLa8GffWm1/sglY+lwAw/J
	 AQQTANfnwe074RDd90/0nHF/lxwBQSw96p/LeSXeny4k3bXCu6/RkFvICPo5qR+lpY
	 CEDF8lNL+e+5oed43G5R6Axg1JWb4u9hINia4VuyeJoZ98v1Y2wGBjVADXP6aH0mDD
	 CYN8L9WltOHu+0bMhJO5G+l12SA/NYmWEf58H3uQeidKvGZAi3uf5uRErrhJmbKADw
	 fhPW9y1IBtQqg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A84124F60A;
	Wed,  2 Dec 2026 19:56:09 +0000 (UTC)
From: bob via B4 Relay <devnull+bobmcd.tuta.io@kernel.org>
Date: Thu, 03 Dec 2026 01:26:08 +0530
Subject: [PATCH] ksmbd: bound the FileId reads of an unvalidated compound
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
Message-Id: <20261203-fix-k2-ksmbd-get-file-ids-bound-v1-1-b8290edd7bcc@tuta.io>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yWNwQ6CMBBEf4Xs2U1oCY3yK8aDbRdYkWK6YEgI/
 +4ixzeZebOBUGYSaIoNMn1ZeEoK5lJA6J+pI+SoDLa0ztiywpZXHCwOMvqIHc0avI+SoJ+WFPH
 W1sFVhvzVOVDLJ5NO/g/3x8my+BeF+dDCvv8ALqtzUoMAAAA=
X-Change-ID: 20261203-fix-k2-ksmbd-get-file-ids-bound-9f5c631eb866
To: Namjae Jeon <linkinjeon@kernel.org>, 
 Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
 ChenXiaoSong <chenxiaosong@chenxiaosong.com>, 
 Steve French <stfrench@microsoft.com>
Cc: linux-cifs@vger.kernel.org, stable@vger.kernel.org, 
 bob <bobmcd@tuta.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796241368; l=6016;
 i=bobmcd@tuta.io; s=bobkernel; h=from:subject:message-id;
 bh=vZdDgA7RgVjoLRj/Dv6nnVlKuhcov7bWY8Td7MZ/MHQ=;
 b=/MmZA5/T1b3u7cGCmd9JFdokDwKcgxSdCXzupzCYs7vINc7gTrwOGjnjmlhq08MJ8O5XnsWIS
 YI0Ylyf5TlbABC3j4l7mEBSFzn6hoQfyxnnEhSkTLOKW6qCL3HWCxLd
X-Developer-Key: i=bobmcd@tuta.io; a=ed25519;
 pk=1I3MOmmgXLU7ne0uZsAkBoECke8R/Utq8jOgu673kT8=
X-Endpoint-Received: by B4 Relay for bobmcd@tuta.io/bobkernel with
 auth_id=1726
X-Original-From: bob <bobmcd@tuta.io>
Reply-To: bobmcd@tuta.io
Content-Transfer-Encoding: 7bit

From: bob <bobmcd@tuta.io>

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

Pass the number of bytes left in the request message to
smb2_get_file_ids() and return false when the fields it needs are not
inside it. The two callers pass the length from the start of the
current compound element to the end of the message. Requests that
passed validation are unaffected, since their fixed size covers the
FileId.

This issue was found by manual code review with the help of an AI coding
assistant (Claude Opus 5.5), which also drafted this patch. It has been
compile-tested with W=1 and smatch on x86_64 allmodconfig (no new
warnings; smatch reports the same two pre-existing warnings in this file
before and after). It has not been runtime-tested (no KASAN run) and no
reproducer was built: the connection state has to flip inside a window of
a few microseconds, which was not attempted.

Fixes: 318cd7461a7f ("ksmbd: inherit FileIds in related compound requests")
Fixes: 3f67e624e591 ("ksmbd: propagate failed command status in related compounds")
Cc: stable@vger.kernel.org
Signed-off-by: bob <bobmcd@tuta.io>
---
ksmbd: bound the FileId reads of an unvalidated compound request
---
 fs/smb/server/smb2pdu.c | 38 ++++++++++++++++++++++++++++++++++----
 1 file changed, 34 insertions(+), 4 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index a5601d170d23..c04435f53485 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -455,8 +455,27 @@ int smb2_set_rsp_credits(struct ksmbd_work *work)
 	return 0;
 }
 
-static bool smb2_get_file_ids(struct smb2_hdr *hdr, u64 *volatile_id,
-			      u64 *persistent_id)
+/*
+ * Return the number of bytes of the request message that follow, and include,
+ * the SMB2 header of the current (possibly compounded) request.
+ */
+static unsigned int smb2_req_buf_next_len(struct ksmbd_work *work)
+{
+	unsigned int len = get_rfc1002_len(work->request_buf);
+
+	if (work->next_smb2_rcv_hdr_off >= len)
+		return 0;
+	return len - work->next_smb2_rcv_hdr_off;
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
 
@@ -479,6 +498,10 @@ static bool smb2_get_file_ids(struct smb2_hdr *hdr, u64 *volatile_id,
 	case SMB2_IOCTL: {
 		struct smb2_ioctl_req *req = (struct smb2_ioctl_req *)hdr;
 
+		if (len < offsetof(struct smb2_ioctl_req, CtlCode) +
+			  sizeof(req->CtlCode))
+			return false;
+
 		switch (le32_to_cpu(req->CtlCode)) {
 		case FSCTL_DFS_GET_REFERRALS:
 		case FSCTL_DFS_GET_REFERRALS_EX:
@@ -503,6 +526,8 @@ static bool smb2_get_file_ids(struct smb2_hdr *hdr, u64 *volatile_id,
 		offset = offsetof(struct smb2_set_info_req, PersistentFileId);
 		break;
 	case SMB2_OPLOCK_BREAK:
+		if (len < offsetof(struct smb2_oplock_break, OplockLevel))
+			return false;
 		if (((struct smb2_oplock_break *)hdr)->StructureSize !=
 		    cpu_to_le16(OP_BREAK_STRUCT_SIZE_20))
 			return false;
@@ -512,6 +537,9 @@ static bool smb2_get_file_ids(struct smb2_hdr *hdr, u64 *volatile_id,
 		return false;
 	}
 
+	if (len < offset + sizeof(*persistent_id) + sizeof(*volatile_id))
+		return false;
+
 	/* FileId contains consecutive persistent and volatile opaque values. */
 	memcpy(persistent_id, (char *)hdr + offset, sizeof(*persistent_id));
 	memcpy(volatile_id, (char *)hdr + offset + sizeof(*persistent_id),
@@ -532,7 +560,8 @@ bool smb2_check_compound_fid(struct ksmbd_work *work)
 
 	if (!work->compound_fid_missing &&
 	    !work->compound_fid_present &&
-	    smb2_get_file_ids(req, &volatile_id, &persistent_id))
+	    smb2_get_file_ids(req, smb2_req_buf_next_len(work),
+			      &volatile_id, &persistent_id))
 		work->compound_fid_missing = true;
 
 	if (!work->compound_fid_missing)
@@ -559,7 +588,8 @@ static void init_chained_smb2_rsp(struct ksmbd_work *work)
 	u64 volatile_id = KSMBD_NO_FID, persistent_id = KSMBD_NO_FID;
 	bool req_has_fid;
 
-	req_has_fid = smb2_get_file_ids(req, &volatile_id, &persistent_id);
+	req_has_fid = smb2_get_file_ids(req, smb2_req_buf_next_len(work),
+					&volatile_id, &persistent_id);
 	/* A failed CREATE is handled through compound_status instead. */
 	work->compound_fid_present = req_has_fid || req->Command == SMB2_CREATE;
 	if (!work->compound_fid_present) {

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261203-fix-k2-ksmbd-get-file-ids-bound-9f5c631eb866

Best regards,
--  
bob <bobmcd@tuta.io>


