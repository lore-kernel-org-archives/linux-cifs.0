Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078403;
	b=rV1GKLunJ1QuQ0kyCXYarCH48sGXU+xGMyOkGm3cNZZ5Ij9bmjK71P0BuUWhSlKnLk2J
	 rQ8RLZQRUx7VsFqNSZuwJ4QMjadC4Oq5xxYpc9wAMefyhaLeXuRNQC6TQfohsmVBU0zS0
	 IsDNGWTuXet052InCzCtvD5kTCRq7Cs7/GYn8LS1vzF6AzMV72t0YREtNNOxMTHXVLOH3
	 jpbda68kaDb5YwaUcw1LJ39EgMpT5XpyTOjswVwWBnrTZCLfk9zUGjLFSsUooScHfjYK4
	 T32HGUzhyd4uXu2Ez6SbU4pXtCEJssjowYDJi4N2Z7jIPGzIVQlIxcqCt71YSZBFz1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9nc54uHNGrmEF3OoAaYDIudwDD3IKXMdsxPn9aXa6zo=;
	b=3uf+6EsgStkTGBiIrE9zKzfJAk3tNnNK/tbL34oirI82jGK4h0vFPgTFdl3szIHvgNWh
	 lo410/lyqYT6PoVN5csUkUYlBgjhckZWHKWhcgdIqLL9KKNVkS16wHKXpr4wG3zyVsXgr
	 4+rRsgb+vrxaNQq353KC3dwrmTVJLVqBaK59lLKf7H53DZqTYjQvN2GF48XTelLvYUZKC
	 N9ECmvQon9DJ3oODZMMxIuCamZhMWehEoZMeyDi+iP/prrSsFaucw9kdQYw+K80Qjf8WY
	 4bxpR/1cBg//KY8luPo+y0bCn6yBKnoIu0byZODZ/5+6tcaMqt3CrI7sNnik/hW8IXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H4UclepS;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56DB2606A333
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 02:13:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56DB2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H4UclepS
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-15ea896ddc8so2981704c88.0
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 18:13:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798078402; x=1798683202; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9nc54uHNGrmEF3OoAaYDIudwDD3IKXMdsxPn9aXa6zo=;
        b=H4UclepSWt2B1FKnOMkFAvhrN6N5JHXa/VEqdjFfJ+YEuVu6fwuyr6PWmZEKe6k7Pw
         iAaol4msEUnelLAZ1w3XIe2n9riP22t1FPwBWSpWbXJW7YFua4Vx1fmPUIfWd0NWbl0m
         oLyIIOma42QDGV95xy/2D9P3dK6EGd/o2w9pmS+UTXVGx3u/g+jsjBtSAVuY2pXujRse
         As2vNbmt16uX5aQGwABzBg+fH6ubv1SVGigw/7LLnSB/w2S1O4fnEISA/Q/dE41Tlp8f
         esoqiNeBgRpf32J3U7/J5WhANb2Cu8lYns8T1prhWX+lZEUWV+XmSbQfjyBAj2UJjbLW
         qmtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798078402; x=1798683202;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9nc54uHNGrmEF3OoAaYDIudwDD3IKXMdsxPn9aXa6zo=;
        b=a2E24aOsGUxYb3WShiA1cjl2sCL1CWA8ny3X1QPumkYpa2hGDfp+eLaYT+W5dX4puw
         dSjX9R6I/RgYEgISPr7bemYwgMl8++XNtBscjcC8InwxRKMLWV2PkBJ7QE7T7Xt01lRN
         n1AbjGT+k8nv6/x/IPEWbKitgEllcLJr4SQ8gBFOR2sD6kAcXAmJuGmkW1uqbAysuqpg
         nzzbu6I0S+YAAodkAgcBVcFdkBuDGgxGT4zBIwve4SQnPQGgPXDqJ83jjR2tGp02kdzx
         OiEm8H3LNmfz3nCtrq87Q4FjWcsmwk2m68jYulS8aZb2ukY/B5WNSX4lvUNx7r0ybhJO
         a/zQ==
X-Forwarded-Encrypted: i=1; AL+hErF4SkJPVLi4eJbtJltoHjEiu+QdD3aagARdB38ast36kaxkF0+QY0YlEtRSiqY3KkylHSRF6resQi4D@vger.kernel.org
X-Gm-Message-State: AB4q+uGBueo6pixhHTiBRAPtgLYgId5KAjp37Q5gpkedUSI701ncafGx
	saukT8eqarPvuW9ZTM7SVtmyIKC3fiKAJtcy0KdD3gdwihmr4AD2hbEF
X-Gm-Gg: AZFdTZftpU2BlEo3OHoSAPkg0GrsG8XyaHKLpkAGtssUpFXnMXqE42NLS/dgVnKzXPL
	kyzLlOE9yw0E+wuRlCWUsK3hDJBSHgIjWCL3FEI58HmxB8Slbgo+nYPI2prTMXk+uzha7JyDrgH
	78aO2lPCxDXdH0XGe8XxTYk9w7R2EhlYD4SDdJkFOZsE67ypohIU3wnuVs3jGReqRciAQsZJ/TK
	bmeKw4JO6UVT+3y2OA3/nJSR+6zPZLG0bR7YOIYN67JeLpRfJlYdeBAveIrFoReC9VZc1OTzmld
	clLFMOq1woh20v8N/LAeD5JfOEruRQaEGE4I2V20Wz+/FzaQoMKu1cRPLn5iRiKAE+5eZ1MFHc+
	MBb+J9vNf4VnaMjkUagUwqP0n+WzQ60PsNQZpfcYXeLMfoU6cSmnPXRdTZsv5A4GXxwgFYi1d9u
	lTLMLCu+2sfgpCfGFCfJCKavpbxmvN9DQX98sJzIAKXDjL4EmTu1VoQIoZ7DN+G+qG2f6XlSdI1
	ULsla7Q0aUhtKF8XKPPr9X72kvzShimHNyo1y5Qb3RTY8hq3RLLvCLf4tLaf4C+6Tvi8EZe5q5g
	li20GrgOJEwo7eHpA65pJKzXMwqthKWKC+X7uD+KsHV9lvbs4b/m26f4ShfWOyXD6s74aNTSDIj
	REBOMzO+DWNcMpag=
X-Received: by 2002:a05:7023:c9e2:20b0:1a7:7160:ffc8 with SMTP id a92af1059eb24-1c9b6883eedmr6581722c88.10.1798078402312;
        Wed, 23 Dec 2026 18:13:22 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.133])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm48727719c88.10.2026.12.23.18.13.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 18:13:22 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4] cifs: reject large encrypted READ response for sync mids
Date: Thu, 24 Dec 2026 10:13:17 +0800
Message-ID: <20261224021317.57129-1-zhuruofan.zrf@alibaba-inc.com>
X-Mailer: git-send-email 2.50.1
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

receive_encrypted_read() assumes a large (> CIFSMaxBufSize) encrypted
READ response belongs to an async netfs read and passes mid->callback_data
to handle_read_data() as a struct cifs_io_subrequest.  For synchronous
READs such as the related READ in smb2_query_mf_symlink(), callback_data
is the waiting task_struct, so a malicious server can make
handle_read_data() write I/O vector fields into task_struct and corrupt
scheduler state.

Only route the response to handle_read_data() when the mid has an async
receive callback.  For a synchronous READ mid, complete it as malformed
and return an error to the waiter.  Apply the same check in the
decryption offload worker smb2_decrypt_offload(), which dequeues the mid
before calling handle_read_data().  Keep other commands such as echo
and write on the existing handle_read_data() path, which rejects them
without invoking their callbacks with a NULL resp_buf.

Fixes: c42a6abe3012 ("CIFS: Add capability to decrypt big read responses")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/smb/client/smb2ops.c | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
index 54f6d54..c5390d7 100644
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -5389,6 +5389,18 @@ static void smb2_decrypt_offload(struct work_struct *work)
 	if (mid == NULL) {
 		cifs_dbg(FYI, "mid not found\n");
 		smb2_add_credits_from_hdr(dw->buf, dw->server);
+	} else if (!mid->receive &&
+		   ((struct smb2_hdr *)dw->buf)->Command == SMB2_READ) {
+		cifs_dbg(VFS,
+			"Unexpected large encrypted read for sync mid %llu\n",
+			mid->mid);
+		smb2_add_credits_from_hdr(dw->buf, dw->server);
+		spin_lock(&dw->server->mid_queue_lock);
+		mid->mid_state = MID_RESPONSE_MALFORMED;
+		spin_unlock(&dw->server->mid_queue_lock);
+		mid_execute_callback(dw->server, mid);
+		wake_up_all(&dw->server->response_q);
+		release_mid(dw->server, mid);
 	} else {
 		mid->decrypted = true;
 		rc = handle_read_data(dw->server, mid, dw->buf,
@@ -5522,6 +5534,16 @@ receive_encrypted_read(struct TCP_Server_Info *server, struct mid_q_entry **mid,
 		cifs_dbg(FYI, "mid not found\n");
 		smb2_add_credits_from_hdr(buf, server);
 		rc = -1;
+	} else if (!(*mid)->receive &&
+		   ((struct smb2_hdr *)buf)->Command == SMB2_READ) {
+		cifs_server_dbg(VFS,
+			"Unexpected large encrypted read for sync mid %llu\n",
+			(*mid)->mid);
+		smb2_add_credits_from_hdr(buf, server);
+		dequeue_mid(server, *mid, true);
+		wake_up_all(&server->response_q);
+		rc = 0;
+		goto free_pages;
 	} else {
 		cifs_dbg(FYI, "mid found\n");
 		(*mid)->decrypted = true;
-- 
2.50.1 (Apple Git-155)

