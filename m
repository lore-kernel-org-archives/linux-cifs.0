Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396074;
	b=guhCMm3yl5BFDuqeDVZmL31laXzxDFzLEox8Fdcl8bULA0dI/S42xS28SZgiwAMuGR9+
	 N8BmG4rhGPUoX0cdvuxbYyYQ0G8npffX5jll/YNPfW8m0515UWaq+bFUi3LBPemBiU4vE
	 uFHHDZVIjc2/xuK3/3G7LOTtByAgbVrkGvthFWUHxsLlrqP/DmKXgYuXu1PwgWWIeUVQX
	 Gy1zTS0BZIArLqs6bkyGCkA4NIOOFBXn0y892uowC0OwYr8O/5P4lD0rfKok4qdzb5hqv
	 Hh5AxiYHJamSka4xzadkjLVs0/KBFBJ+bf7i78ymAzGYR3p+TKJ1kOHPbJoGI/CSGYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396074;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rY4m035CjhapwEjVYTZVefFMlCD2vga8g+nVF7n+kBU=;
	b=OThPEzYpPh5K6qYqoJVrtV7S1X5sKbk9Fn4n5uL+YlG8sVkoovfsv/fXqFJjaS2Kzxyk
	 miyUIyDtXXDOvNQskP6IgGgL4YabNYhA3kBBDctm33gmjq8l0ZFsK6GSQhPdqkCnEfzgY
	 Dtr/Dgu8dCy2QXc2HMTgts+JdlvrQdSQqsWouMlfnWdEl18nkLKFwt7DHVAZH+0OG41f6
	 oYynRq6YqPNLyFj8VOhnjTG20uiBz1PxYwouNgWMYPh3ayzxwBqElveBaqFkQI9sUacFB
	 KB0jNkzIayk0yzMqI7cya5FvZRNk4mUyg7XvpBpNWgWR8wz+LjYmBEPBEdknMUjOxlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=g0+Z0EJz;
	arc=none smtp.remote-ip=91.218.175.173
Received: from mta0.migadu.com (out-173.mta0.migadu.com [91.218.175.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96ED2606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:41:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96ED2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=g0+Z0EJz
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=bP70mdeNZQAjSuSND5Qm6PAjJmkShOjtYp8DnR88ofQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797396071; v=1; x=1798000871;
 b=g0+Z0EJzV5W2fHbaiUiKWW067nZcL+MsuE1rr3ZQ/UrSM5Qx4dxD7MBHjvI2NrSoaKqpEEMg
 DzbzB3lsxxSefV0WNq169upHhetcNsNSckuHopoQTbDmDNlIVFiHPfAqjb1hZo0ZhuO4kNlbyn9
 Bdui5Qv8IaS5cWCTqpgN3z5k=
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7f93d901b7d9be29;
	Wed, 16 Dec 2026 04:41:11 +0000
X-Mizu-Trace-ID: 7f93d901b7d9be29
X-Migadu-Flow: FLOW_OUT
From: ChenXiaoSong <chen.xiaosong@linux.dev>
To: linkinjeon@kernel.org,
	pc@manguebit.org,
	ronniesahlberg@gmail.com,
	sprasad@microsoft.com,
	tom@talpey.com,
	bharathsm@microsoft.com,
	senozhatsky@chromium.org,
	metze@samba.org,
	slow@samba.org
Cc: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	tanze@kylinos.cn,
	chenxiaosong@chenxiaosong.com
Subject: [RFC PATCH RESEND 08/29] ksmbd: validate SMB2 EA list entry boundaries
Date: Wed, 16 Dec 2026 04:40:13 +0000
Message-ID: <9b6ab0ac081eff07cca07e2a2115d2d6c43ecca9.1797337087.git.tanze@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797337087.git.tanze@kylinos.cn>
References: <cover.1797337087.git.tanze@kylinos.cn>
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
Message-ID: <20261216044013.Aij9ZxNYJ37QDTRTAd3shRQCpG5wryfQxNMsBRXwCHc@z>

From: Ze Tan <tanze@kylinos.cn>

Check the fixed header before reading entry fields. Reject invalid next
offsets before using them to advance the existing EA loop.

Send SET_INFO FileFullEaInformation on a handle with FILE_WRITE_EA.
Use a 16-byte first record (name foo, value test) followed by a
second valid record.
NextEntryOffset 16 should succeed. Repeat with offsets 12 and 17
and expect STATUS_INVALID_PARAMETER in both cases.

Signed-off-by: Ze Tan <tanze@kylinos.cn>
---
 fs/smb/server/smb2pdu.c | 36 +++++++++++++++++++-----------------
 1 file changed, 19 insertions(+), 17 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 0931a6cc9cb8..7bcf1640d9c3 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -3785,17 +3785,30 @@ static int smb2_set_ea(struct smb2_ea_info *eabuf, unsigned int buf_len,
 	const struct mnt_idmap *idmap = mnt_idmap(path->mnt);
 	char *attr_name = NULL, *value;
 	int rc = 0, attr_name_len;
-	unsigned int next = 0;
-
-	if (buf_len < sizeof(struct smb2_ea_info) + eabuf->EaNameLength + 1 +
-			le16_to_cpu(eabuf->EaValueLength))
-		return -EINVAL;
+	unsigned int next;
 
 	attr_name = kmalloc(XATTR_NAME_MAX + 1, KSMBD_DEFAULT_GFP);
 	if (!attr_name)
 		return -ENOMEM;
 
 	do {
+		unsigned int entry_len;
+
+		if (buf_len < sizeof(*eabuf)) {
+			rc = -EINVAL;
+			break;
+		}
+
+		entry_len = sizeof(*eabuf) + eabuf->EaNameLength + 1 +
+			    le16_to_cpu(eabuf->EaValueLength);
+		next = le32_to_cpu(eabuf->NextEntryOffset);
+		if (entry_len > buf_len ||
+		    (next && (!IS_ALIGNED(next, 4) ||
+			      next < entry_len || next > buf_len - sizeof(*eabuf)))) {
+			rc = -EINVAL;
+			break;
+		}
+
 		if (!eabuf->EaNameLength)
 			goto next;
 
@@ -3856,21 +3869,10 @@ static int smb2_set_ea(struct smb2_ea_info *eabuf, unsigned int buf_len,
 		}
 
 next:
-		next = le32_to_cpu(eabuf->NextEntryOffset);
-		if (next == 0 || buf_len < next)
+		if (!next)
 			break;
 		buf_len -= next;
 		eabuf = (struct smb2_ea_info *)((char *)eabuf + next);
-		if (buf_len < sizeof(struct smb2_ea_info)) {
-			rc = -EINVAL;
-			break;
-		}
-
-		if (buf_len < sizeof(struct smb2_ea_info) + eabuf->EaNameLength + 1 +
-				le16_to_cpu(eabuf->EaValueLength)) {
-			rc = -EINVAL;
-			break;
-		}
 	} while (next != 0);
 
 	kfree(attr_name);
-- 
2.43.0

