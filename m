Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798843673;
	b=wZLhD+ahE/eGS0mV6DIrPpiG8tBjxxMy4bFxpdZ9I1cXKoU4nioaKEGSxIwQT7ANUZUP
	 uWohpUslTGVjfMroDGhP+K04mNTwYoJ25di/ilHy6TRKQKwB5G9Dd6P97+Xo+9hgK3xg2
	 aZM8e0baniJhIz1IjJZw4CyqcKQ1TIDN309UAWkWFRjkVUu2FFEDD5vIf1C/Qo+AJQpeI
	 h7INbW1Cjd94VHC1tQj68uAgtLPSnelhM6k/h9uQTrCjlS2D4jkcmricVbpTgjBdc2ZMB
	 Ov/c0C8KnJfI/L3/vF/GDTL4bZV2StxS4YMMzMaEvwjcxrWTa1f52Bf/CqgBJVeF+tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798843673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5KivLE6miEibq80Qz0Pfrw9D9lKKrEM2DYoZFWyo1Qw=;
	b=u3Ho0QdlZcwOEEipqh0FIs1RTqTX/XW1lAVs+l/s8shwYpWNw0Hn0fdh8anoC0DQcstc
	 DQcVegL2RYA1IhvZL6BEzmJ33mlHA6XdKbpljMmQf29/LwEuAEHxUGp7VTcRchImwWUL5
	 aWw8QK1BbCq06exxnhi+jOb4KWoZHLrswITUlHPvSoVVfF2bHegpRK3fGI1pstXO7wsSx
	 Hew2nwd2slcBjrY82Z+owAoqs4PorMPqaNykcO4muF5wdq+VwEIPlmHlliEkWElhV+zwx
	 PcX1sB9EaDcmcAv3/MyQ8uYmGwozdCVPPTRXkl+W4DDPgxdtgjff7YDQDghBz44JdCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KktSmKxa;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A27D606A685
	for <linux-cifs@vger.kernel.org>; Fri,  1 Jan 2027 22:47:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A27D606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KktSmKxa
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38a3a7cb097so16836725eec.0
        for <linux-cifs@vger.kernel.org>; Fri, 01 Jan 2027 14:47:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798843672; x=1799448472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5KivLE6miEibq80Qz0Pfrw9D9lKKrEM2DYoZFWyo1Qw=;
        b=KktSmKxaLtCo6DwjhadeWzQGP+yF/NSruDwl31t6WCFzblejJyYobidks2cfepvguU
         80GEUxXzXvyIOObWgcC5Qk/JEVcVneXJZf06T/lTux7myRJahggImAy/DmVpwTAp7q8U
         vF9X2saHEYOb8Oes26X5Y6WZAiU1cDgWmaCQKcxP+nBuV4Y3/f01qGgX7ODCGkvJAcr7
         84uIpqlXkr7nad439CD3ZzbIOIHwvoi9jPA99ajhEzUecenJgqnZFqlgYdfUCaSgZEzR
         XPexEwsyDYvScoIamZZMZcqFxc0PpaPG7Onyglk37a27PAjzh89OYzReJS1yC5KiJN/U
         G3Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798843672; x=1799448472;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5KivLE6miEibq80Qz0Pfrw9D9lKKrEM2DYoZFWyo1Qw=;
        b=l38nQDcPOM2voEpxFCr4jWE1Uc+iVcB6SvoCMFlYSBLd+7xAklT7Q4HEESGMRMl9NF
         drS6NgnhpOIagSUMWUHmQdKzw8G5+kfyECbL81vwURCew800GCR4qlX+e5jmO7QKhE/1
         BvhrKSu2BrM/rO6eu/B1RvrRJIM3R63rfIirYwpDUvmZoO4/CD2fU+VUzNQPngdBcBy1
         OVSO4tt7hlZ+FcDGrKR1xRCQ9oF0pIwtIFksYQmHtjbu8xGhIlQ/TnRGHH4EgLn6wl09
         4DLX+UMNTJcKDnwXoxmpWtyPRtGOVY2zRYEf05fbGlobymOfQDsBCM3RF+sd/QPWZb2Z
         R3sw==
X-Forwarded-Encrypted: i=1; AL+hErFeNxHHiuKi20bCafIuscwHUUH8UPNQ7wrQyGEswNo7cM2vudTavBJLGc5eDeuLpEkwX+47ASs3Gatz@vger.kernel.org
X-Gm-Message-State: AB4q+uG+afs1pjWHNXnlAFrYHy/NTRrwx/5fiTDJRM6CZMoEo4ibHM4e
	WfL/E6mysKqHeiSGzK2bZ35/jCRpNgfsq8EuGQAH4Moueo6k/LUZ0EK7
X-Gm-Gg: AZFdTZeSzLIK61qcRdy1MHEItV2fgJCfo5gehs+0I0pJftBvfrl+BjbVobiSN+t+Y+Y
	i1KOTWwLCTZk5fU2e3jqCc2wYYaIBOo0M9MG25y4zYVnI6/r2/+/kg9XP4JwSKNz9ILxa0bNWnu
	o4D9xFSzsswCjCLdKNpzpejt/94z3fQscRaNVg3Dq7SUcdNnY5crucsheRWGvrIYTYYEo5pjBQZ
	YEGES0CM0BnVYvCiABi2ELvCzQFzqDSVB2pb6RYiZjndmXzx+Hh/2nH9oTK8Veu31G8kk3AN7oL
	Q5BfIVnzPlr4NiX33wbvKj58i6DQv5Ing9AE3wVj6WlvKkRPhalnJiZ6WbXYmeLUwFvygtlWBQI
	gRgrQX1a3JQ3OXUBB98DY1oSjMwxpytxW9Wp+qKhY0og41P9BEhV4U3VFnnpD3saFaAStITD9Fc
	Ov9IU6mMLjHo5Ufxfv/ohaRnLvRm8wL3+s+MPf2xs7z4h+bkpklDUrzOKrm0sY7yuEaEbEI1Xvc
	OmEPoGcxSKxcz9gRO3PLqhENPSelPcoLDm8/MTaZZ7FR3fCPcAz0BXKPKEIB6GqvF3NONRS1kXc
	JID7hRjTIkXV6beT19KljitwSwsoDTsbQ7VrbymdgzBqie0nsWhkVphhYyAOa+HwOfKKmPiQh3d
	sbvtzC0XLF8L5YTurtc5F/3nVteUAo1ySoFIMim7kjb89vwlei1BkBvAamI9oi0f+
X-Received: by 2002:a05:7301:1691:b0:38a:a854:b6fb with SMTP id 5a478bee46e88-38b2787ec1bmr49902792eec.10.1798843672370;
        Fri, 01 Jan 2027 14:47:52 -0800 (PST)
Received: from DESKTOP-RER1FES (47-159-20-86.fdr01.glnd.ca.frontiernet.net. [47.159.20.86])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm82632893eec.20.2027.01.01.14.47.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 14:47:52 -0800 (PST)
From: Taylor Phuong <macncheesetay@gmail.com>
To: stable@vger.kernel.org
Cc: linkinjeon@kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	gregkh@linuxfoundation.org,
	sashal@kernel.org,
	linux-cifs@vger.kernel.org
Subject: [PATCH 6.1.y v2] ksmbd: handle encrypted compressed requests
Date: Fri,  1 Jan 2027 14:46:26 -0800
Message-ID: <20270101224627.352445-4-macncheesetay@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.2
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

From: Namjae Jeon <linkinjeon@kernel.org>

[ Upstream commit 6639b6928ba22dd6750ff3c6f6de77715cf46d50 ]

SMB3 permits a message to be compressed before it is encrypted. After
decrypting such a request, ksmbd must trim the AEAD tag using
OriginalMessageSize, decompress the nested compression transform, and
validate the resulting SMB2 PDU.

Share the decompression helper between the connection receive path and
the post-decryption work path so unencrypted and encrypted compressed
requests follow the same validation.

Fixes: a08de24c2b85 ("ksmbd: negotiate and decode SMB2 compression")
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
[ Backport to 6.1.y: only take the check in __handle_ksmbd_work() that the
  decrypted payload is a complete SMB2 request. Drop the decompression and
  the length changes in smb3_decrypt_req() that go with it, because 6.1.y
  does not support SMB2 compression. Its smb3_decrypt_req() already refuses
  a payload that is smaller than an SMB2 header.

  6.1.y has no ksmbd_conn_abort(). Only drop the message, as this function
  does when decryption fails. ksmbd_conn_set_exiting() is not a safe
  replacement, because it can overwrite KSMBD_SESS_RELEASING.

  6.1.y needs the check without compression too: ksmbd_verify_smb_message()
  accepts an SMB1 NEGOTIATE header without validating the message. Inside
  an encrypted message nothing refuses it, so it is handled as an SMB2
  request with unchecked offsets and lengths, and ksmbd reads past the
  request buffer.

  An AI tool was used to help make and test this backport. ]
Signed-off-by: Taylor Phuong <macncheesetay@gmail.com>
---
Changes in v2:
- Restore the original subject, commit message, author and Signed-off-by.
- Document what was left out or changed, and why.
- Only drop the message instead of calling ksmbd_conn_set_exiting(), which
  can overwrite KSMBD_SESS_RELEASING (Sashiko).

Tested on 6.1.197 with KASAN: requests that caused reports before are now
dropped, and the connection still answers the next valid request. File
sharing with smbclient and the kernel client works as before. That test
also had the pending "ksmbd: fix NULL pointer dereference in
opinfo_put()", which this tree needs for normal use.

 fs/smb/server/server.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
index 3ca7fa8..02c8ae9 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -184,6 +184,12 @@ static void __handle_ksmbd_work(struct ksmbd_work *work,
 			return;
 		work->encrypted = true;
 
+		/* The decrypted payload must now be a complete SMB2 request. */
+		if (((struct smb2_hdr *)smb_get_msg(work->request_buf))->ProtocolId !=
+			SMB2_PROTO_NUMBER ||
+		    get_rfc1002_len(work->request_buf) < sizeof(struct smb2_pdu))
+			return;
+
 		rc = ksmbd_check_transform_session(work, tr_sess_id);
 		if (rc < 0) {
 			ksmbd_conn_set_exiting(conn);
