Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798843672;
	b=WbLL9xienjih8rhovoDOlBDxKZtjVpWaFYdW1cEuJh/0HmnS8zsAxIbONt++7OTsX7Pg
	 Ye/4hclVOdR9+aKtI4+eFYOOhe9sipLDQ+WFvcl8jCho1+fnppvvKYLhP1mFkq8g3rGlK
	 PUNR9YsJVJAYKwenXAREIJfe6HxKCUUkpoPju7zoq/wsUBDZa/hq27Eh8Dt8SMyE+9oUn
	 HTN+OkpXb9OcHtAWFIaOZifLpeVBRUi2qLy9/sel3x2081/qtpUjRmfHY5MTo+jSMK0lx
	 51XiykPtqM3ytLR6NmUSKkIT59+Aof8BUCY9V7Y+bjf+uIst6DFOwibmiE/epycPBJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798843672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZzD5Ow48JgOqgLByUEsHva8dXOM4yjUdLY6Fq8l5+m8=;
	b=p/Ienp/W2V+rkgnue/87Ykip779Q35Cne8n3keBMv3bcnVqsYsn9AMW9ZI1PS8hEggn+
	 /fjqL5TAKtwUjVzPvfR1NaHuxRgjSeEzwbj5mJHkCx6u9F3iYa7NwUjfkFUArpGI8VC5n
	 NG37Rdq43nnSs80pMHSmKtzu6qtITZliqHzzNg/zfjwgX+/3jtpV3CJ3NJ9aE/iRwcptg
	 fZSXGti4XyWm1pE+FKUjp7kxN+OlchSVyvCTKdcg4EGANwS4GOWs5FmoNtDu7oe9ae+1S
	 zNzoPiSbKQIYfjeX1OhpJlvDZSghZ2ZF7qVUFklWF/IyaTr4+57BMSQnVP/epHUObmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QVcfQb8y;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 818A7606A685
	for <linux-cifs@vger.kernel.org>; Fri,  1 Jan 2027 22:47:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 818A7606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QVcfQb8y
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38ab58f2d41so21141126eec.0
        for <linux-cifs@vger.kernel.org>; Fri, 01 Jan 2027 14:47:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798843672; x=1799448472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZzD5Ow48JgOqgLByUEsHva8dXOM4yjUdLY6Fq8l5+m8=;
        b=QVcfQb8yEwqUzhcDnNtLQQ9uhwqvvYC034za97Kbpph43a2nEMOrk95TG5qKrhBDH6
         q1nY2Zrv4vdEUyrxWru1/Tz+cF0bu8Corew5kOdQn6hUyUNRIs5oKqiNOWVVWuQr/S2W
         rAOXme5dBiHV52LCEwtig0omLDzn3BozgXLjJwrN6BCgscYogL9fm4b6VKFcpeixVMm5
         tro454om2vd13TYyIowaCpjWcCaXmDX08TTVeF2jJ3NqRGUXnKzKaCf1/6b76nEiw0F0
         TmOvOnkcM4y5YB5saQXx9qdhzsxKh8qFHO+gAiami597M53t98prlLR0v3VL+bTLrdIp
         2dfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798843672; x=1799448472;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZzD5Ow48JgOqgLByUEsHva8dXOM4yjUdLY6Fq8l5+m8=;
        b=xjsv2pDHK+zTIYDPjajlVBELt8PhzonqmcvHH8fNe8QPpn1MtMpO/9Br5/Ry/Vo/Rf
         QwNhI3+8qVpbHijeWFveqU7fmM1OFmFtuLiPWnvrhx17kOnXz6F4DB6f3SYBg9ZSOaT/
         N8QJdeMf7m33HKBTYBCzxezMyvd4zQ9l6XLFjKLbL+2dIIT099PlXnvEs0ZB2y28cQk8
         Je7WGTfkkYe1KJ9BxZjALIxA+CtSOq0JtqN5x8JdKkeSrQk/kahiBbjLvY2IC4LDDPna
         Ozyb9jh3WpZdS4CyoYXlIM9dUPmO+N18Ti9DnJgWTGJ0ci76H9OBCJM5HvDNXG/1qLGN
         0ICA==
X-Forwarded-Encrypted: i=1; AL+hErEnVHhhsJyhjV2kkuswNx3qEcB8arEyxx7UxTP9xh1oMvb1EPYrxDYGG4N+UEazCxw1M7wXooBSiDVT@vger.kernel.org
X-Gm-Message-State: AB4q+uF/SbM5lHB3DzioLSWb4IFENn0HsoUwbpUImMUyXG9X/7BTHDGk
	+gcZrCiA0T81wVCuRFd1fl5El2b5fm9yrOtK4pLSoNKaTMABhKPo4Gna
X-Gm-Gg: AZFdTZc0Cr/eLjwZLkjYrpvhYpLOw7oz5DeU5bPago4ZU/eDdznNDFwynUjDwu1ZwYq
	Wv1xF1S0+C4gQAB1SU53T4Sxb2+Xk32UBnkGIGBdjIqezW9J3tnokwUxrfwrjImIJh174Ze0oKT
	grqK+Ioct8cuWmKEMo55Hh12lZgFKtX8YjKslNKpLENJKe1KdnQjVmVFJM+BWdQ/9mDfeO/8tDs
	Vi6uGSfJXX31bCDlSHUz3xK1omn6xTpVKWZWIS6KEZa9ueLAr8IYcWo8fnq1cCIlYevEU+C750J
	tVRXstd0eCUVLAuF7fNik1JuUu43qstUk5ks0l8lDVZD8IekthLjSrjr1C6+YDmfQRYYRFs52yb
	uO9amK24ecG2FIw07Ievm3/iJgjNXvBoRT89sLeoYNEqBnSwKkbQDrlxIJ3SRkeE2d3ub+dtBCH
	wMQcPPrLAio2NE6Nj06SBHoplNPUsa8v2nk3Ds4r/DLuNKO8etB/m5wHkgKK1b0DuGPuL6dGKDD
	yvJ2yVxTDro9dYjIr2uM1Mp/PjrcgIwB/no3I65AqpdkY7i4uS8XIuqBA2bkvz86vsBfLfdXIh1
	mNcMgRZ+8CnWt1VoFagtJY8whXpZ3y8RzK3IbA56wK+MhBaMJbVr8afO5C2dEESf+pylStof4c8
	dGrdhtrfMvTgKmzCvJMjoD3hZYGIZpJ9by5PAyMWWyaZSBzVnFZB8pphkhhO18EsM5Q==
X-Received: by 2002:a05:7300:7244:b0:389:9758:295f with SMTP id 5a478bee46e88-38b27967f12mr47515098eec.29.1798843671685;
        Fri, 01 Jan 2027 14:47:51 -0800 (PST)
Received: from DESKTOP-RER1FES (47-159-20-86.fdr01.glnd.ca.frontiernet.net. [47.159.20.86])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm82632893eec.20.2027.01.01.14.47.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 14:47:51 -0800 (PST)
From: Taylor Phuong <macncheesetay@gmail.com>
To: stable@vger.kernel.org
Cc: linkinjeon@kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	gregkh@linuxfoundation.org,
	sashal@kernel.org,
	linux-cifs@vger.kernel.org
Subject: [PATCH 6.6.y v2] ksmbd: handle encrypted compressed requests
Date: Fri,  1 Jan 2027 14:46:25 -0800
Message-ID: <20270101224627.352445-3-macncheesetay@gmail.com>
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
[ Backport to 6.6.y: only take the check in __handle_ksmbd_work() that the
  decrypted payload is a complete SMB2 request. Drop the decompression and
  the length changes in smb3_decrypt_req() that go with it, because 6.6.y
  does not support SMB2 compression. Its smb3_decrypt_req() already refuses
  a payload that is smaller than an SMB2 header.

  6.6.y needs the check without compression too: ksmbd_verify_smb_message()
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
- No functional change.

Tested on 6.6.167 with KASAN: requests that caused reports before are now
refused, and file sharing with smbclient and the kernel client works as
before.

 fs/smb/server/server.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
index 2f5c0e4..c361373 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -186,6 +186,14 @@ static void __handle_ksmbd_work(struct ksmbd_work *work,
 		}
 		work->encrypted = true;
 
+		/* The decrypted payload must now be a complete SMB2 request. */
+		if (((struct smb2_hdr *)smb_get_msg(work->request_buf))->ProtocolId !=
+			SMB2_PROTO_NUMBER ||
+		    get_rfc1002_len(work->request_buf) < sizeof(struct smb2_pdu)) {
+			ksmbd_conn_abort(conn);
+			return;
+		}
+
 		rc = ksmbd_check_transform_session(work, tr_sess_id);
 		if (rc < 0) {
 			ksmbd_conn_abort(conn);
