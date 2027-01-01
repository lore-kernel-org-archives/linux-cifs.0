Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762992;
	b=Fqf3YvVYJSFgWpykn39QLHQWvL6b0OcrqMqRfEkBOKIJ/PMkLTRnHUPPeNWhh5jVqJbX
	 Q8QxSpnkbb87cuE2dt4C3kxAYEavKPWa5CRpol5fM+a810HOlRTacz7m7n/xKywdT0msa
	 v8GQAUUVHu+KsMbLH91SNtLAALwby8GL79LKqgFl+sO6PLhwyY1C1HPRJHeeIfnpAwV45
	 W30r9o9Kd5/WpUFVQYoX2n1oT2N2MvLWLSSg4msXFaPJo3uH5/W3GpR6tt6FB88vDNUCe
	 rPC7xvXrXkQpHN08ZbvI24xfofEf9wKIqY2mkpzX/32ZmN9yvzUErGkKdPwMX3Oy8Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=tBlhoVyvsOjenrpbNV0L1Ckr4POeah/jL0UvegdhCmc=;
	b=LymOHRn+ll/gI12vbzcd49w4MWNxfAg5prNoAyT7cwwPTmQdm7qAB5GEh3Eu2zwDQlO6
	 TBsYQc+7G0ZjzAfaJrtZ9AYsdkN+Pb0OXtejlhLLzDYaKTLtZTW2i/XV0veAv6uLxRQJr
	 wZcXwauB9Bm+krlH2Mv6DOPzzJDnO65OxKKIxpJvPfegTEgGMDJcn8YTVFR7CYaLHNjjN
	 9CrrLLa6IGzlhAPMW8tc+bxxOzZgn/jVcScr0JbWuOF+zcNHUnNBXPKam2c18xoCzuNdB
	 8guwRoZeUky/+v2G6H4kYn7uXILsQPxwD1N6hs/PeWg18xYL4BUFRG6PiUVAbVed+pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AFfij3zC;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 153EE606A31F
	for <linux-cifs@vger.kernel.org>; Fri,  1 Jan 2027 00:23:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 153EE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AFfij3zC
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f16819c856so3229587f8f.1
        for <linux-cifs@vger.kernel.org>; Thu, 31 Dec 2026 16:23:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762990; x=1799367790; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tBlhoVyvsOjenrpbNV0L1Ckr4POeah/jL0UvegdhCmc=;
        b=AFfij3zCzYDKcjxbFySmUnSIYCcUScuKiObhcx96nMyjLY8XUNz0BLAVGgsCK/R5qV
         Q7fWHQLzlsRqYhG2Y9LWbJuOedBc9FVuwgWyQsTC351ddxObyEvafA83RVOoUE63Swb8
         0Qtea50TN/lpX97wseq/Dib2QKD1yjzn+wZwlKrV0U+IwElsIO7Q+ohFvd+hbrGiscig
         aNulqjUz8vRbA95K+vOB0IlTEEvb1c2/ooDl84R6gYBKARBrkwoIRtGdLzjVevM5kuRK
         wleSwyQw4cKTY5ufVmU98aGH6MRkOKDI8QtNOUNtnIgbc821/mZNzhSshhmAPXdbJ4en
         Lqpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762990; x=1799367790;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=tBlhoVyvsOjenrpbNV0L1Ckr4POeah/jL0UvegdhCmc=;
        b=p2306WWS27+5DH03q9A2CNs0tutTyel3MkoqhZunv2+pV+ew94ZWWJXz0Q1tLjhZBJ
         8UCatk3JWPrelH6R+xMJQmdktOEqYdkjMVcqwH6Ln70Vew0IS7lb2mFAJ4aH7luSsT4W
         NfduslFK/ToUuxB5Flza6WtAtjMV1f+lktj/djeR1/OSCzU4pX2r94I9XDAiczhgPgMU
         fpD5y+aFBIiLuNN1HQWkg9758bCgyf88KoFRvJOGitgeTvZ/qkqZPt8+p63IGUv/j/n4
         NUYEisoFsqg84dIDtgO1DCpGpr42HW3Gu9DBeprLwq5ZmkWf2OjDopljsmyxfZSXuEUC
         ogJQ==
X-Forwarded-Encrypted: i=1; AL+hErHVtIgzva/hn55d4MhyCh4Q8avnWYweH2MyHesdD1wdafdw2SntN0HDQHnyVgOtXYPbpPWD5BCouxJN@vger.kernel.org
X-Gm-Message-State: AB4q+uHJfiiY6ZA6NNHofeyk69gFHg9zBj7t2rKxx+cnwp9ufn9UEfpq
	5uP3uOZEJTiGEGju9EHPQ1HilnokFTmJlzZtjv/7eMKx4RCX+e7Zf4NN
X-Gm-Gg: AZFdTZf4fYD6vTjO/1Mfa2TTrx33nofFme50QnqArrGhVRzbCmDsEA+WN+IJgzJDS2E
	bkmFJV84M+klpnMICB2Av5WUg9ecWRc1sdpkFDP22Rz7m+2NwPIQv5xyDuP0dkFDPXD8XddM7Hw
	Oar7SG/TpwZ2EBcR1iqS3sWTJqh91VovTm08dqCXFrFzbISx4MHsD6b4x5NX9XjTmngst5gXXym
	UdpuB9xhow+0WeqP46awvcicQ7fRTPUZDw85UQ4Jn9A0Zp9Z5gew34jIaF/cT6MthELVkpmaQ7l
	4mLG+GW/egmuQxzTSdcLGZkfRY5SX46MvwblY4m9zjg7hty7OJjCOjWYJhfX3F6SMCZNXU6bfIr
	+R12CB++jHB4ql6QfNOU4hWM9Ce+pFvjQbvHTE3rutSm13ae96IYEqzTMqUpD3SR/m8jnli63Ml
	Xd2+qTgs0380Y6fsCIqKaH25cs7a0H+WoNrcnsPSkgG0dPYnlLIcAXMgOvK+l/JwOrAYG1IlW69
	dL308AhU2ka58aqDE6L5d1W8ZAa8I1XAgbVbAzhRf/laM/c4Xma4ymopZXRkG37D7pReOBrny4P
	OJIr2/wS0FgT/GT289VX9XMxjpZy2qocJvN6wzzVQuXWlCja8ayAXt4Hqg==
X-Received: by 2002:a05:6000:471b:b0:48c:585b:8825 with SMTP id ffacd0b85a97d-4f00dc0af06mr54282326f8f.18.1798762990483;
        Thu, 31 Dec 2026 16:23:10 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f135d086desm58007021f8f.32.2026.12.31.16.23.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:23:10 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:23:03 +0300
Subject: [PATCH] smb: client: use the PDU length for READs in encrypted
 compounds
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
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-smb-encrypted-compound-read-v1-1-f72997454d5c@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQrCMAwA0F8ZORtoi3Xgr4iHrck0wtqSbKKM/
 btVj+/yNjBWYYNzt4HyU0xKbvCHDtJ9yDdGoWYILvTOO482j8g56bsuTJjKXMuaCZUHwlMMFI/
 cuxgmaENVnuT12y/Xv20dH5yWbwn7/gFjuj04fwAAAA==
X-Change-ID: 20270101-smb-encrypted-compound-read-652d54e7052f
To: Paulo Alcantara <pc@manguebit.org>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>, 
 Shyam Prasad N <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>, 
 Bharath SM <bharathsm@microsoft.com>, Frank Sorenson <sorenson@redhat.com>, 
 David Howells <dhowells@redhat.com>, linux-cifs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762988; l=3453;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=XHMgYLx154zbIkGWP3Xjc6z3YN5LBgnM/i3pmpJL/84=;
 b=2woJ1Syip0dd/w3Gn5e26tU+ECg7Pj0KJ0WGzZy3DIue6DVFAIW/kwGmYT+67ehh2HTahls4Q
 BDOMTRnQh5YBGg9RnHk/kfJ0zGr4lT4/glWBcV1M5IoHDbbD3xxBb8K
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

receive_encrypted_standard() walks the PDUs of a decrypted compound
frame.  For every PDU after the first, it copies the rest of the frame
into a new buffer from cifs_buf_get() or cifs_small_buf_get(), which
only clear the header or nothing at all, and sets server->total_read to
the length of the current PDU.  server->pdu_size is left at the length
of the whole transform frame.

smb3_handle_read_data() still passes server->pdu_size to
handle_read_data() as the buffer length.  handle_read_data() only checks
that DataOffset + DataLength fits in that length and then copies the
data to the read iterator, so a READ response later in a compound can
point past its own PDU, into the part of the buffer that was never
written.  That memory holds whatever an earlier response on any cifs
connection left there, and it ends up in the page cache or in the user
buffer of the read.  A malicious server with an encrypted session can
do this by answering two outstanding async reads in one compound.  The
signature check does not apply, as the message was decrypted.

Commit f73726b83e47 ("smb: client: fix server->total_read for compound
encrypted PDUs") made total_read the length of the current PDU for
smb2_check_message().  Use it for the READ handler as well.

Fixes: b24df3e30cbf ("cifs: update receive_encrypted_standard to handle compounded responses")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
Found by reading the code; I have not reproduced it. The leak is of
stale cifs_req mempool contents into file data on the client. I did not
check whether the data can get back to the server through writeback.

With the shorter length, a READ PDU whose data does not fit now takes
the existing "payload in pages" or WARN_ONCE branches of
handle_read_data(). Both were already reachable with a malformed
response. They fail the read with -EIO, or copy nothing if DataLength
is 0.

mid->resp_buf_size is still the frame length for compound PDUs (it is
set from pdu_size in cifs_demultiplex_thread()). This patch doesn't
change that, and I haven't traced whether any caller relies on iov_len
past the PDU.

Stable trees need f73726b83e47 for this to have any effect, as before
it total_read was the length of the whole frame.

Based on current mainline (f69035c81d). Build-tested with LLVM=1 W=1 on
x86_64 only.
---
 fs/smb/client/smb2ops.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
index 54f6d54336..7ac8516b41 100644
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -5693,7 +5693,12 @@ smb3_handle_read_data(struct TCP_Server_Info *server, struct mid_q_entry *mid)
 {
 	char *buf = server->large_buf ? server->bigbuf : server->smallbuf;
 
-	return handle_read_data(server, mid, buf, server->pdu_size,
+	/*
+	 * Only called from receive_encrypted_standard(), where total_read is
+	 * the length of the current PDU.  pdu_size covers the whole transform
+	 * frame, and in a compound the buffer only holds this PDU onwards.
+	 */
+	return handle_read_data(server, mid, buf, server->total_read,
 				NULL, 0, false);
 }
 

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20270101-smb-encrypted-compound-read-652d54e7052f

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

