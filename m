Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796500371;
	b=dQaptN93Qc+icghjqCcSrL99JLHl6Y8/W3vNjbl8CGkcV1EUP+4PyKJSnBHLijBxP4SW
	 ktrc/EajGkD9GcnGvfKpivka5k5T0d/pHo46hmxguDjxYLpUQUH7O+BQfIv91IpaYvQbL
	 /ac7bSINT5wTUEbasS6NB0vamGJL1pFrJXA0LHDDmKWjbQseF6B15LhmiO46dWNjrBCCN
	 6vb/C22VONpmVdYDVHFHoKAFdqLRqhXLosE+gLcfwH2RXxVP9o6jR93igPomUMnPge6SE
	 X/PLVYsjhDsLUsW92FSq4vM9OD2eVdsaysIEohf1cuAIXymL2ycaaDTrpBM3V/h+z6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796500371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=APj+JB0IrI0w1LhGCe2GJil/9dLAUHkBigaS6SNPsaA=;
	b=cbwtC6J7fjr+q9h3K0ZGgRdxM0FbhbPLRu7uRKx+CQoEUyWEw2RmX0KqLVn2xeWt9JM6
	 soSMhfjTwN09SQyCoHhg7LWmTYxSecV0rvPrrVJVXAi8uvqzslkgWgMKVx6+04d/GrDYt
	 ja3U/Mgjq7sHRhNHTT1CIPUWzVTBKghcCEpIZFHxe19x8Z17D6ekE/5t3wclZhFBZcnU0
	 9Lgi8gQYZ4X4aHodCTPUiLIJETN57CQPQeYW5TLVa/lx5LQ1HT8oMDw5b8hB81iMZtvnk
	 uYHN5RTfW1InFhCkOOgfXYIyx9eQkZTfMON5eK1Qu5M7+Yhb6UbI/4d2YKEME4wRq2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=eMBRkc2+;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E859606A322
	for <linux-cifs@vger.kernel.org>; Sat,  5 Dec 2026 19:52:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E859606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=eMBRkc2+
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-170135e43c7so5079790c88.0
        for <linux-cifs@vger.kernel.org>; Sat, 05 Dec 2026 11:52:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796500370; x=1797105170; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=APj+JB0IrI0w1LhGCe2GJil/9dLAUHkBigaS6SNPsaA=;
        b=eMBRkc2+NCPnbt+JhSvBxJ0y/wBUJzZq7N2weZIr4FRZ2bXa/X3yK/eRE72pEYKkCd
         XHaguSERiQMXCwqQtbg4fzho/TLryq+47vN8Z/Impf/YsUKSkwc4MJWncH1joICSwUQL
         3Rx8aSTz1n3nQoY4+TdRNVqd0RQf9LVZrsSW0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796500370; x=1797105170;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=APj+JB0IrI0w1LhGCe2GJil/9dLAUHkBigaS6SNPsaA=;
        b=dK13ONWsl5TckiMblaOcg9qiH3n4FlNzYrrxc1PmRejrxcG+bbQlO4euM/MqV41AGt
         tOPwOhvhTyP02QxSfmJq9gLN5aT4jWh7qCh6paACT3106rLTdZ/6TbAZq3FgYXIRWdTS
         VVIQiOb+aGG7RAAvIls+ne8/9UcknAqN1eYyw7kjuhFFcMDqcVrofYKfJ7IjmoCYUT+W
         mDSQMclRMbC2SZl6F7KHfs+ZYyg+Y/XaF/gBkL6cYa2CeYlCrHIKsUGWllQDHs2+gmRu
         tNs9cyaWIzXbWz+/jB54KcKGVM2gZjqQ10UxOMhRORkFqwg12wxbPY33D7fEaMvua18H
         lidA==
X-Forwarded-Encrypted: i=1; AL+hErE6d6SVPFOz0IjIlvOpgRELFH06LsX1fnP1pATOZDVEkNO3s6+1+/KAkupW1rYx4mdoXBSTy9gHxFap@vger.kernel.org
X-Gm-Message-State: APuU4Z9YEEw+XB9gfOTootaNy6hYsxOVWaILhofeGnu48z0oEaqGBCJZ
	4v+RRq6kgw21YRbtFGiQO+K86MkGayG5dW8CqL2WX+w0+S8UBE0qTmJlUxKv6zOYygo=
X-Gm-Gg: AZFdTZe/2T94phSBjSt6r2JW6BiOsfNLSC+tN1DqOP7DtOrUfGBLDPPa4RZ/SGsIeLM
	iYBrwNscT+7z8CdTWQhjxbBmGr2S52JQHN63wMNHoNZQxM0CnRk3mkPHdhrJuxZxR/Kpjxp8/0d
	Qg4g7GKx7QOYslI/QQw/n6pE6Y0Rq7br3KJWb06CFlInXhWLskpT6L/BwnGE6XTcUtCFa6/mFD9
	ntc1Zb3SKq7l+OUo9Q5d9kf9GcPEruS1Au57FdpSad5rGhcZvaHZiiBt+V+LgP9RkkksZFAfaOx
	YLrkvpds94R6735ENFd944rK8Ri/tNNuVHWS5RAU8LKsMDefw34D5Mk3M04wRtHy1JOXP2A5Aan
	SQKVkShWwmtAlSr4E1PJ7NB7Os8o1KzGU3PLIs3QjUnMK6jhzzgCcEXgJcPSV/0OH6CTOI5zg9y
	XiV4G5SbREa8ozTWVkPvyY/km8j0bPsPhm9WGf1Non5f/2iYhRUIREh6W1IIqDyxOaaNrDJxB/O
	K+BiMPC57TolRQQIhAZnXzGMbLqSQdg66U8BGtYE/JCM+Hyxws3RerGjbpt6rtsnz2m7MEy8hqO
	Aij91zJQyIBp5ZEHIIaiBnpsXHP1t/OzI7Q9YrH32LqReZkxMehLBfXCVHohZS9KiRUJKoWFfQe
	GZM+VRkRVMwlNh6vQl5j6R0iVnOaE8XXnDvDfV+3AKDBVkEPCh2bGmzXiLtUcVcMOFA==
X-Received: by 2002:a05:7022:120:b0:1b5:e9d:c641 with SMTP id a92af1059eb24-1b5d70f2ce2mr8156751c88.18.1796500370289;
        Sat, 05 Dec 2026 11:52:50 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6451976sm17815837c88.10.2026.12.05.11.52.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 11:52:49 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	linux-cifs@vger.kernel.org
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	samba-technical@lists.samba.org,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] smb: client: dump the session keys under session_mutex
Date: Sun,  6 Dec 2026 01:22:44 +0530
Message-Id: <20261205195244.503188-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cifs-dump-key-auth-key.20261206@iiitd.ac.in>
References: <cifs-dump-key-auth-key.20261206@iiitd.ac.in>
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

CIFS_DUMP_FULL_KEY and CIFS_DUMP_KEY copy the session key out of
ses->auth_key.response, and the keys derived from it out of the session,
with no lock against session setup.  Session setup, which every
reconnect runs under ses->session_mutex, replaces auth_key in steps: it
frees it and leaves it NULL (cifs_setup_session()), points it at a copy
of the target info in the server's NTLMSSP CHALLENGE, whose length the
server chooses (decode_ntlmssp_challenge()), and then at the NTLMv2
response (setup_ntlmv2_rsp()); a setup that fails stays at the step it
reached.  For the AES-128 ciphers both ioctls copy 16 bytes whatever
auth_key holds, and for AES-256 cifs_dump_full_key() reads auth_key.len
and, after a copy_to_user() that can sleep, auth_key.response.  So a
dump during a reconnect, or after one whose session setup failed, reads
from NULL, past the end of a target info shorter than 16 bytes, or an
old length from a new, shorter buffer:

  BUG: KASAN: slab-out-of-bounds in _copy_to_user+0xad/0xd0
  Read of size 200 at addr ffff88802476bd80 by task poc/9454
   _copy_to_user+0xad/0xd0 lib/usercopy.c:24
   cifs_dump_full_key fs/smb/client/ioctl.c:497 [inline]
   cifs_ioctl+0x1ec1/0x2660 fs/smb/client/ioctl.c:643
  Allocated by task 3131:
   __kmalloc_noprof+0x357/0x810 mm/slub.c:5556
   set_auth_key_response fs/smb/client/cifsencrypt.c:354 [inline]
   setup_ntlmv2_rsp+0x546/0xb60 fs/smb/client/cifsencrypt.c:429
   build_ntlmssp_auth_blob+0x2a/0x780 fs/smb/client/sess.c:929
   SMB2_sess_auth_rawntlmssp_authenticate+0x293/0x460 fs/smb/client/smb2pdu.c:1969
   SMB2_sess_setup+0x1b4/0x470 fs/smb/client/smb2pdu.c:2087
   cifs_setup_session+0x49d/0xaf0 fs/smb/client/connect.c:4240
   smb2_reconnect.part.0+0x70e/0x18b0 fs/smb/client/smb2pdu.c:411
   smb2_reconnect_server+0x71a/0x1100 fs/smb/client/smb2pdu.c:4450
  The buggy address is located 0 bytes inside of
   allocated 96-byte region [ffff88802476bd80, ffff88802476bde0)

and, after a reconnect whose session setup the server refused:

  BUG: KASAN: null-ptr-deref in _copy_to_user+0xad/0xd0
  Read of size 16 at addr 0000000000000000 by task poc/9449

Take the keys under session_mutex into a buffer on the stack, refuse the
dump with -EAGAIN when auth_key holds no session key of the length to be
reported, and copy that buffer to user space after dropping the mutex:
copy_to_user() can sleep in a fault on the user buffer, which must not
hold up session setup, nor leave the copy reading an auth_key that
session setup has freed meanwhile.  A dump that comes during a session
setup now waits for it.

We found this with a syzkaller-based fuzzing harness driven by an AI tool.

Fixes: 7e7db86c7e10 ("smb3: allow decryption keys to be dumped by admin for debugging")
Fixes: aa22ebc3826b ("smb3.1.1: allow dumping GCM256 keys to improve debugging of encrypted shares")
Closes: https://lore.kernel.org/r/cifs-dump-key-auth-key.20261206@iiitd.ac.in/
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested on ksmbd-for-next (d70570cf8003), whose fs/smb/client is the
same as mainline's, with KASAN and lockdep; this patch was the only
change between the two builds.  The reproducer is a minimal SMB 3.1.1
server on loopback whose share requires encryption, a mount of it, and
reconnects forced by closing the connection:

  before   AES-256, a dump held (userfaultfd) after reading auth_key.len
           while the reconnect shrinks auth_key: the report above, 4 of
           4 boots; a dump whose key copy is held half way while the
           reconnect frees auth_key: the rest of the key comes back as
           zeros from the freed buffer, 3 of 3 (no KASAN report); a
           refused re-setup, then either ioctl: null-ptr-deref, 3 of 3
           each; dumps looped across reconnects with 4 bytes of target
           info: slab-out-of-bounds reads of the target info in 2 of 3
           boots, null-ptr-deref reads in 3 of 3
  after    the held dumps return the keys as the ioctl first found
           them, both ioctls fail with -EAGAIN after the refused
           re-setup, the looped dumps all return a key; no KASAN and no
           lockdep report in 3 boots, each of which ran every case
  both     with the connection left alone, or the re-setup accepted,
           the dumps return the session's current keys

The patch applies to cifs-next (9b62aa64ed00) and mainline (c3500c5ef648).

 fs/smb/client/ioctl.c | 74 +++++++++++++++++++++++++++----------------
 1 file changed, 46 insertions(+), 28 deletions(-)

diff --git a/fs/smb/client/ioctl.c b/fs/smb/client/ioctl.c
index bb8808289a46..985696c72df9 100644
--- a/fs/smb/client/ioctl.c
+++ b/fs/smb/client/ioctl.c
@@ -408,10 +408,12 @@ static int cifs_shutdown(struct super_block *sb, unsigned long arg)
 static int cifs_dump_full_key(struct cifs_tcon *tcon, struct smb3_full_key_debug_info __user *in)
 {
 	struct smb3_full_key_debug_info out;
+	/* session_key_length is a u8; the server keys are 32 bytes at most */
+	u8 keys[U8_MAX + 2 * SMB3_GCM256_CRYPTKEY_SIZE];
+	unsigned int keys_len;
 	struct cifs_ses *ses;
 	int rc = 0;
 	bool found = false;
-	u8 __user *end;
 
 	if (!smb3_encryption_required(tcon)) {
 		rc = -EOPNOTSUPP;
@@ -460,6 +462,15 @@ static int cifs_dump_full_key(struct cifs_tcon *tcon, struct smb3_full_key_debug
 		}
 	}
 
+	/*
+	 * Session setup frees and replaces ses->auth_key, and rewrites the keys
+	 * derived from it, under session_mutex.  One that is under way or has
+	 * failed can leave auth_key NULL or holding the target info of the
+	 * server's NTLMSSP challenge, which can be shorter than a session key.
+	 * Take the keys under the mutex, only if the session key is as long as
+	 * we report it, and copy them out after dropping it.
+	 */
+	mutex_lock(&ses->session_mutex);
 	switch (ses->server->cipher_type) {
 	case SMB2_ENCRYPTION_AES128_CCM:
 	case SMB2_ENCRYPTION_AES128_GCM:
@@ -473,45 +484,42 @@ static int cifs_dump_full_key(struct cifs_tcon *tcon, struct smb3_full_key_debug
 		break;
 	default:
 		rc = -EOPNOTSUPP;
-		goto out;
+		goto out_unlock;
+	}
+
+	if (!ses->auth_key.response ||
+	    ses->auth_key.len < out.session_key_length) {
+		rc = -EAGAIN;
+		goto out_unlock;
 	}
 
 	/* check if user buffer is big enough to store all the keys */
-	if (out.in_size < sizeof(out) + out.session_key_length + out.server_in_key_length
-	    + out.server_out_key_length) {
+	keys_len = out.session_key_length + out.server_in_key_length +
+		   out.server_out_key_length;
+	if (out.in_size < sizeof(out) + keys_len) {
 		rc = -ENOBUFS;
-		goto out;
+		goto out_unlock;
 	}
 
+	memcpy(keys, ses->auth_key.response, out.session_key_length);
+	memcpy(keys + out.session_key_length, ses->smb3encryptionkey,
+	       out.server_in_key_length);
+	memcpy(keys + out.session_key_length + out.server_in_key_length,
+	       ses->smb3decryptionkey, out.server_out_key_length);
 	out.session_id = ses->Suid;
 	out.cipher_type = le16_to_cpu(ses->server->cipher_type);
+	mutex_unlock(&ses->session_mutex);
 
-	/* overwrite user input with our output */
-	if (copy_to_user(in, &out, sizeof(out))) {
+	/* overwrite user input with our output, and append the keys to it */
+	if (copy_to_user(in, &out, sizeof(out)) ||
+	    copy_to_user(in->data, keys, keys_len))
 		rc = -EINVAL;
-		goto out;
-	}
-
-	/* append all the keys at the end of the user buffer */
-	end = in->data;
-	if (copy_to_user(end, ses->auth_key.response, out.session_key_length)) {
-		rc = -EINVAL;
-		goto out;
-	}
-	end += out.session_key_length;
-
-	if (copy_to_user(end, ses->smb3encryptionkey, out.server_in_key_length)) {
-		rc = -EINVAL;
-		goto out;
-	}
-	end += out.server_in_key_length;
-
-	if (copy_to_user(end, ses->smb3decryptionkey, out.server_out_key_length)) {
-		rc = -EINVAL;
-		goto out;
-	}
+	goto out;
 
+out_unlock:
+	mutex_unlock(&ses->session_mutex);
 out:
+	memzero_explicit(keys, sizeof(keys));
 	if (found)
 		cifs_put_smb_ses(ses);
 	return rc;
@@ -606,6 +614,15 @@ long cifs_ioctl(struct file *filep, unsigned int command, unsigned long arg)
 				cifs_put_tlink(tlink);
 				break;
 			}
+			/* see cifs_dump_full_key() */
+			mutex_lock(&tcon->ses->session_mutex);
+			if (!tcon->ses->auth_key.response ||
+			    tcon->ses->auth_key.len < SMB2_NTLMV2_SESSKEY_SIZE) {
+				mutex_unlock(&tcon->ses->session_mutex);
+				rc = -EAGAIN;
+				cifs_put_tlink(tlink);
+				break;
+			}
 			pkey_inf.cipher_type =
 				le16_to_cpu(tcon->ses->server->cipher_type);
 			pkey_inf.Suid = tcon->ses->Suid;
@@ -615,6 +632,7 @@ long cifs_ioctl(struct file *filep, unsigned int command, unsigned long arg)
 			      tcon->ses->smb3decryptionkey, SMB3_SIGN_KEY_SIZE);
 			memcpy(pkey_inf.smb3encryptionkey,
 			      tcon->ses->smb3encryptionkey, SMB3_SIGN_KEY_SIZE);
+			mutex_unlock(&tcon->ses->session_mutex);
 			if (copy_to_user((void __user *)arg, &pkey_inf,
 					sizeof(struct smb3_key_debug_info)))
 				rc = -EFAULT;
-- 
2.34.1

