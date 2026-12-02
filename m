Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796227318;
	b=kI1gmPh/Snn0j5LsGXneKNqHZEeJxGxu+7VJwCia04xEYEy2/+cRVdGgdSm8x8gZHedG
	 2D5NI7fX3zRiDLlfo6Ky4MdarO8D70qaBeCYPc0Cvj0/luCzN59dKy2vmF8A2xyCEE7WQ
	 uM+SgknZ6hlhzxoSPIwwXHcFQ7G/PwO2H3lbMK8lqxenjCGD57N4Bz/CWwQNXjUNoSJjs
	 zjQLpFv+XaVc2vEnxBiMU8nFB18ENhy5M2EqmeSqs4DGOd+NZDe36RQBVBwFIdCTmAjIR
	 KEoMmREkZX3pBd4rLnSIMHl/+KfLL8luIKkJ2H1X2ud9nMuoz107Lx/XHrrRpFLnHIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227318;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HpWKRhi8PV4/IBfDJBuiSsLWJ4k0hdMz27AwstSb74k=;
	b=HvXsoKf9LVA+i3kcQ9ada3HKriihwVQSYyRPZ8+LeiwoM8R2jtr0tT41f4CfRSf1/4bu
	 2gIe0YRmItnpPi/5N2RgqUJ2sweFisRkyXLO/Be3m1p/uOAqRgl8CQNqFw8YAV2gI6YqJ
	 VYBv59v655V1hHyAwn51uZ4LnIFvae1H79MEYHfN9+sZGc4tXzqxE/FiDLe7Qvt6XlXEt
	 kgS1GUST/IV0l88o1j7/D4ogq3+VDu4sVLraiGqH2PqhLP0iQ30/PgLYA3i9SgWNoJYuv
	 jwfQzKreFrI9jYZUDPHcUlG7hBgyHSjygTqmkiwyEmzszCICSyBFNczK8oMgt82i+SA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CSE3ZmsB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64CE6606A31A
	for <linux-cifs@vger.kernel.org>; Wed,  2 Dec 2026 16:01:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CSE3ZmsB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796227318;
	b=2PLC+1q5kTmqP9TILQY/IMHotuanqdV8peXrNlG2rmnPXebFfusqaR6GteLB1sbe2eIX
	 Z4/xJFkqFvkydQmUBlziNRdWqmBs+E2ynxtbeSgnclhAUU0rUQaR6FMcByVdvBv7Vn7I9
	 LoUwLlIYmEBsTo/hDOe3tDoZtDws8o7/+LhSLaRwgca67KmzWn2+fO/Hsd04qcxtazdXo
	 NyqYg+BCscn0tFH4INGSQybPgcN1Bqw4OO/MBAuh78ht5lor1IGkKhpHovB0LNNR1hUjc
	 0nYBWKVBSOEadsUqBSM2hT7+voxUxrXq+WOOGUF0LPHw0GwJni20ZOo+yABgK81jgLQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796227318;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HpWKRhi8PV4/IBfDJBuiSsLWJ4k0hdMz27AwstSb74k=;
	b=d9zuohfTeCqAiaxfVpt5mxpQ/2Mmv5H8m2BKwEsI0TXn2ySsUIWkw8AlXgmcDq1YUnAu
	 EUYYWXLHFps/r3JQISmgCsZl5NOMOWdd7y2b9E1n9NzMCD2l9Q61Z5XxpsKSBaQ1J4Yl5
	 Z3nTzGFvTYdvvEBK77v6WoHe8+YQHlkYEFThmcwxrkv9/d5WdEcf9C+DVWbjjdLY7nOiQ
	 LKQqIJjSVRfApEJd2wTtxmVY+G4chFuA02qyWYtJ0yC1xOxUXb6fEtjlnjCWq8RaZ2C7+
	 kCLKnCTz3LYQ49DOxaR4eE3e3BZCTLtooEVM/VK5wKhjXnVv85j/Rb/k7ioQxdwZWyQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 94A0F1F00896;
	Wed,  2 Dec 2026 16:01:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796227317;
	bh=HpWKRhi8PV4/IBfDJBuiSsLWJ4k0hdMz27AwstSb74k=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=CSE3ZmsBXs6hFuAsRjVbiUELH+hl7Tkw+lvSU0QtZ6TcWll8i+JJNwXNmewNLll7A
	 dSyjQue0HAHLuM/7WOMmZ+1v/kv0dlsfvYu3t/amK+NOs+tE7c/y6wtYAfPJufSpu8
	 yL+tlkNm7MU+PM/c0LDcq1PrVWcKzns46TP7AbUl7/AcBvQA+lCPNdVxU7unwWSXSh
	 iZLTldFWOedjBOwsKttf2JOypX6Wj+RxyBdasVPoRm/LFGY7x3zhlao6hQgdm48Mra
	 PRGHuhnVkAcmqnozuiN4Biueq7HwaxVW6XZglPze6surGWgi7MzRIkP/aH56KwL3IT
	 GpUm1sX6tRphg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 11CD34F4D5;
	Wed,  2 Dec 2026 16:01:56 +0000 (UTC)
From: Anh Nguyen Hoang via B4 Relay <devnull+anhnh.4work.gmail.com@kernel.org>
Date: Wed, 02 Dec 2026 10:01:56 -0600
Subject: [PATCH] smb: client: fix shift of SID authority[0] in
 sid_to_key_str()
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
Message-Id: <20261202-kbug-l990-v1-1-0f894e0f1d77@gmail.com>
X-B4-Tracking: v=1; b=H4sIAPNAEGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIKGbnVSarptjaWmga26cbJBsYmlqmpSapgRUX1CUmpZZATYrOhbCLy5
 NykpNLgEZoFRbCwA0qnfvbQAAAA==
X-Change-ID: 20261202-kbug-l990-73c0c4955bef
To: Paulo Alcantara <pc@manguebit.org>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>, 
 Shyam Prasad N <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>, 
 Bharath SM <bharathsm@microsoft.com>, Jeff Layton <jlayton@kernel.org>, 
 Steve French <smfrench@gmail.com>, Pavel Shilovsky <piastry@etersoft.ru>, 
 linux-cifs@vger.kernel.org, samba-technical@lists.samba.org, 
 Anh Nguyen Hoang <anhnh.4work@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796227315; l=2649;
 i=anhnh.4work@gmail.com; s=20261127; h=from:subject:message-id;
 bh=mcqJLsapCY85sL0/TisKy/s4jFZwZTZB4cDyeeW0e4A=;
 b=9iV/D1UNIvsYZAGSdOkO1ay7FGc3RLYORka0Xc8CS51PEE1k/J8Ye12OHtsmO2itjaGHmxsjn
 HCuMO3/49V8B75cju2sCAdYHtZmsdVvr6JdetYznm/fa0Dvx858nPnu
X-Developer-Key: i=anhnh.4work@gmail.com; a=ed25519;
 pk=9NJ/0SKqaFZmt1/I5XY11TZSNY2ys6RWB3gvqzrLHmI=
X-Endpoint-Received: by B4 Relay for anhnh.4work@gmail.com/20261127 with
 auth_id=1662
X-Original-From: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Reply-To: anhnh.4work@gmail.com
Content-Transfer-Encoding: 7bit

From: Anh Nguyen Hoang <anhnh.4work@gmail.com>

sid_to_key_str() builds the description of the cifs.idmap key from a
SID. The identifier authority is a 48-bit big-endian number held in six
bytes, and the function assembles it by shifting authority[5]..[1] by 0,
8, 16, 24 and 32 bits. authority[0] is then shifted by 48 instead of 40,
which leaves bits 40-47 empty and puts the top byte in bits 48-55.

A SID whose first authority byte is not zero is therefore converted to
the wrong string, and the idmap upcall is asked to map a SID other than
the one the server sent.

The value can also need 14 hex digits, while SID_STRING_BASE_SIZE
reserves room for "-0x" plus 12. With a revision of two or three digits
the string no longer fits and sprintf() writes one or two bytes past
the size requested from kmalloc().

Shift authority[0] by 40 so that the authority is the 48-bit value the
comment and the buffer size expect.

Found by a static analysis tool.

Fixes: 193cdd8a2930 ("cifs: fix SID binary to string conversion")
Signed-off-by: Anh Nguyen Hoang <anhnh.4work@gmail.com>
---
Runtime test: QEMU, x86_64 defconfig + CIFS + KASAN, on cifs-next
5449fa133d3a, mounting a loopback SMB2.1 server with cifsacl returning a
SID with revision 255, authority 12:34:56:78:9a:bc, and 0 subauthorities.
Before the patch: KASAN reports a slab-out-of-bounds write past the
24-byte allocation and request-key receives "os:S-255-0x12003456789abc".
After the patch: no KASAN error and request-key receives
"os:S-255-0x123456789abc".

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1): fs/smb/client/cifsacl.o;
  no new warnings.
- checkpatch.pl --strict: no errors or warnings.

This patch was drafted with AI assistance (Claude, claude-fable-5-2).
---
 fs/smb/client/cifsacl.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/smb/client/cifsacl.c b/fs/smb/client/cifsacl.c
index b23cb226c4d3..fd5a0b72f574 100644
--- a/fs/smb/client/cifsacl.c
+++ b/fs/smb/client/cifsacl.c
@@ -148,7 +148,7 @@ sid_to_key_str(struct smb_sid *sidptr, unsigned int type)
 	id_auth_val |= (unsigned long long)sidptr->authority[3] << 16;
 	id_auth_val |= (unsigned long long)sidptr->authority[2] << 24;
 	id_auth_val |= (unsigned long long)sidptr->authority[1] << 32;
-	id_auth_val |= (unsigned long long)sidptr->authority[0] << 48;
+	id_auth_val |= (unsigned long long)sidptr->authority[0] << 40;
 
 	/*
 	 * MS-DTYP states that if the authority is >= 2^32, then it should be

---
base-commit: 5449fa133d3aa0e0fe497b1fe793496b5c8f499f
change-id: 20261202-kbug-l990-73c0c4955bef

Best regards,
--  
Anh Nguyen Hoang <anhnh.4work@gmail.com>


