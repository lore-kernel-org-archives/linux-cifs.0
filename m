Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796501671;
	b=rtz423P0+L9kFw4UNyCbXN42lMx1lVUkIldHdlMlhkcYdbeiTuiJl1BU5FbbVgJTqZkR
	 QB1tzpbeThqkG2Jff3ab8NG89L3911Nb1G+fn1DMpOKCLIEafMxRQtTemJ3KiJtDdoinh
	 +CLywP2hWnvnw1z3svxn/RXxrYHF5RCuTmcWFyhwivJJs0kOd3FCwoFf8V5H2WJ6ofPy/
	 m7novRz22SPcwtzzsXqCteRQ+X2kDEG8Mm4AzJrXH5Ej5e3pm9Q11wl/4BuclJfgifAaT
	 WSd+WgpZ7I46ZDDgB1xrEPyqa0uQpsO4xfqHM5OpbNHNKJlN8eKU6do045n1DZErzwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796501671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hnEcfjMKlolnm7KroLKzUNx1hEiI4caD3NsfLbHZrMI=;
	b=5jJyhcihjYEFFkuSWs0H2a/GAsWSPtyaJstyPygY7+D0SG6YTzCKYr5yteoz1giH4Jkc
	 OFt9lEjpIe+/T3OZ7KfttHLvc0Co1IkWrcrr0g0M3rF+yYDf2jUfikSZFiLVGKguABbd5
	 p+cvjf3QIZpps43tvP04v0j/5q09OIJcZXDRgQuR8x8ul78ZaeR0R2FdQMVFvuoffbyTh
	 HONEw7hozzHS1k6J8CxGkI+n6QjUpWoIJQt4wN1XGQ3w+2LDwVCdN5yFfwamJAjrNm8R6
	 uGrG1+0X5SvxNHZNB9/Pfq/ZeP5UyJR54SLLWBtVOuDLZxNmV9nxcqlSbiKfrZ2eWqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=B3XXgumy;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22AAD606A31F
	for <linux-cifs@vger.kernel.org>; Sat,  5 Dec 2026 20:14:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22AAD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=B3XXgumy
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-387486ad5abso3358066eec.0
        for <linux-cifs@vger.kernel.org>; Sat, 05 Dec 2026 12:14:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796501670; x=1797106470; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hnEcfjMKlolnm7KroLKzUNx1hEiI4caD3NsfLbHZrMI=;
        b=B3XXgumy4379zwtsv1qeejB0+KPOSe1lwEyYC1LH4lXLlqInxJay9KObeZ/Lte4FFj
         hm8IPd8B5PjffT/sxqEWqkth9tv4jkFf8VYy1URQAcQcixFCLEYwwim8PmmBn/+VaZLS
         mvF6LrfWuFv8N/3S3Snklt8Abl/80QKwzEnyM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796501670; x=1797106470;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hnEcfjMKlolnm7KroLKzUNx1hEiI4caD3NsfLbHZrMI=;
        b=xMDTgPFOheSR2Z+YpQnFhdSPpYQSQtSe7j3tCqPbZFnvRcer41Hy0v5leAMjoLcrDY
         wCq7spwJJDH22ooSTwLlEEgTUHoihfftxmJVRRf3Xg1osGWNpAgoPTib6rzrlve1sKDF
         VA3jKEzZi+AUdaRFv1jkwveOpO38L5nU1LNrcNhI0HRwwxKJlKg1t0nkDMwxxCa+9na0
         uPOysW5Yv6FbzHE/0i2YQeLOc8Ib+/DPBSBYq1dYFiAvZdrSHSOZ1CkEqcR9FTOWswFa
         16jXIIb3ctlFUFNhvCpcRfwnYD1Iorn9EoTaAEv7qWkV0TaLOjs7uIguuHefge3B/ROt
         kH9A==
X-Forwarded-Encrypted: i=1; AL+hErGdxwyM4PfVRYjcH5UCFVGglxRl5gJOIEtsriXToveWfJP4xgCrrqUlj77YZNraGEUZtjhFpBjQWv9j@vger.kernel.org
X-Gm-Message-State: AB4q+uF3uFeCErBEA/VgOu+bb0pILs62AvWp4daBJm9gZoCqSZCcfTVI
	Nz7KsoChQw92uJHh/Yo4ZUhaaEk2yldJ/5SX1LsrmDrzAVueF0tmuMKB0Wq2QRcIJro=
X-Gm-Gg: AZFdTZejHOkrK4T5tT89fkJRugvhNxHwSrBmcm9Z1kCjUWvJ59t8STghi+GS4LhUS7s
	WR3StcjdH88gONq0vK/tbTcCf4UCBqfbOOU87UrIld42Jm7J17KXYkz8Wh2/fqyhS3Xn4vWwkLr
	x5ydcWyD1F9G3QRplpv/QgOzmvkHJXm5qfptau/q6RiVZ0Y/eg55N2LtcWUQgN/zFPNt5Gex/jC
	Psz2A4R5u1CVdmSgAG1ZTBy86TckQ2JD2Q2Cz98ReswRtGzXAZ+B6C8HYCWYk1KOI9lGwOopdWZ
	7MsKLSjaL2nfOdy3qxdIS9LIflAQCNjfuZ+0DYY0F1LChtDaM1pkTZXKHuTjF89rqZXh/P8ugNB
	bW8sBG/7QWeqFEbKxw9cVoSJnOS09XN5kC034HfjVYj2lnCQ98n4jawG+0fxxgyoadNblXE+CDl
	3toftm3pI+nX3ReFrECqZmMkfnSVgjHj3WJ839xuiA2sq+rFtq15gFZmjMlrNOMJghY3UiikTt6
	abRotbRg25YX/yxsciMxm1jOjcIGghEZXUtVfEE8j/GL5N/syrQdqF9ZW/jvbOrv/sIP29YH4Fx
	2s8FJzS8DkKt9mfJ7EBwMmVWKLTPIFZ7jpWqRirs3cn8erUVLzAG8EL13Z5we/Bu9OO+gAeOF09
	9PWoWfNjLZGKmbUDwcrUqyJRXuzGrnOE9PqEI4u78qSn/lDSzbgAz/qgcoR8K6Ugw
X-Received: by 2002:a05:7300:dd04:b0:385:cf42:9b98 with SMTP id 5a478bee46e88-387521f7d9cmr6078710eec.34.1796501670254;
        Sat, 05 Dec 2026 12:14:30 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm20207440eec.16.2026.12.05.12.14.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 12:14:29 -0800 (PST)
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
Subject: [PATCH] smb: client: check the data length in SMB2_set_info_init()
Date: Sun,  6 Dec 2026 01:44:24 +0530
Message-Id: <20261205201424.526865-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cifs-set-info-overflow.20261205@iiitd.ac.in>
References: <cifs-set-info-overflow.20261205@iiitd.ac.in>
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

SMB2_set_info_init() copies data[0] into the request buffer after the
fixed part of the request (offset 96) without comparing its length with
the buffer, a cifs_buf_get() one of CIFSMaxBufSize + MAX_SMB2_HDR_SIZE
bytes (16588 by default).  It has been so since the first caller with
data of a variable size, commit 366ed846df60 ("cifs: Use smb 2 - 3 and
cifsacl mount options setacl function"); commit f46ecbd97f50 ("cifs:
Fix slab-out-of-bounds in send_set_info() on SMB2 ACE setting") moved
SET_INFO from the small buffer to this one, without a bound.  Two
callers can pass more than it holds:

 - smb2_set_ea() builds a FILE_FULL_EA_INFORMATION of up to 16644 bytes
   for a setxattr() of a user.* attribute.  Its only limit is a check
   that adds the OutputBufferLength of the server's
   FILE_FULL_EA_INFORMATION response, as an int, to the size of the new
   EA; a server that answers 0xFFFFC180 makes the sum wrap, and a
   16384-byte value with a 250-character name is copied:

     BUG: KASAN: slab-out-of-bounds in SMB2_set_info_init (fs/smb/client/smb2pdu.c:6000)
     Write of size 16643 at addr ffff8880436b0060 by task poc/9452
      __asan_memcpy (mm/kasan/shadow.c:106)
      SMB2_set_info_init (fs/smb/client/smb2pdu.c:6000)
      smb2_set_ea (fs/smb/client/smb2ops.c:1329)
      cifs_xattr_set (fs/smb/client/xattr.c:156)
     The buggy address belongs to the object at ffff8880436b0000
      which belongs to the cache cifs_request of size 16588
     The buggy address is located 96 bytes inside of
      allocated 16588-byte region [ffff8880436b0000, ffff8880436b40cc)

 - set_smb2_acl() sends the security descriptor id_mode_to_cifs_acl()
   built for chmod() on a cifsacl or modefromsid mount: most of the
   server's ACEs plus up to five new ones, which can be longer than the
   buffer holds (a 16504-byte descriptor from the server made chmod()
   copy 16676 bytes).

Check the length where the copy is, as commit 33eae65c6f49 ("smb:
client: fix OOB in SMB2_query_info_init()") did for
SMB2_query_info_init(), and refuse data longer than CIFSMaxBufSize with
-E2BIG, which setxattr() and chmod() then return.  CIFSMaxBufSize
rather than the 16492 bytes that fit leaves room for the padding
smb2_set_next_command() writes into the buffer of an encrypted
compound, and is the limit setxattr() already puts on a security
descriptor (MAX_EA_VALUE_SIZE) and SendReceive() on SMB1; a descriptor
of up to 108 bytes more, which chmod() on SMB2 could send before, is
refused as well.  The other callers pass fixed-size information of a
few dozen bytes.  smb2_set_ea()'s check is left as it is: with this, a
negative OutputBufferLength can only let through an EA that fits.

We found this with a syzkaller-based fuzzing harness driven by an AI tool.

Fixes: 366ed846df60 ("cifs: Use smb 2 - 3 and cifsacl mount options setacl function")
Closes: https://lore.kernel.org/r/cifs-set-info-overflow.20261205@iiitd.ac.in/
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested on ksmbd-for-next (d70570cf8003), whose fs/smb/client is the
same as mainline's, with KASAN; this patch was the only change between
the two builds.  The reproducer runs a minimal SMB 3.0 server on
loopback and mounts it:

  before   ea: the server answers the EA query with OutputBufferLength
           0xFFFFC180, setxattr(f, user.<250 x 'a'>, 16384 bytes): the
           report above in 3 of 3 boots; acl: cifsacl, a 16504-byte
           descriptor, chmod(f, 0640): a 16676-byte write in 3 of 3;
           the server receives both SET_INFOs, setxattr() and chmod()
           return 0
  after    no report in 6 boots (ea 3 times, acl 3 times); no
           SET_INFO is sent and setxattr() and chmod() fail with E2BIG
  both     the server reporting its real 16 bytes of EAs: setxattr()
           fails with ENOSPC; a 924-byte descriptor: chmod() returns 0
           and the server receives the 1096-byte descriptor

The patch applies to cifs-next (9b62aa64ed00) and mainline
(c3500c5ef648).

 fs/smb/client/smb2pdu.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/smb/client/smb2pdu.c b/fs/smb/client/smb2pdu.c
index fd7499c79664..9ed88b034ad7 100644
--- a/fs/smb/client/smb2pdu.c
+++ b/fs/smb/client/smb2pdu.c
@@ -5982,6 +5982,14 @@ SMB2_set_info_init(struct cifs_tcon *tcon, struct TCP_Server_Info *server,
 	unsigned int i, total_len;
 	int rc;
 
+	/*
+	 * data[0] is copied into the request buffer, which holds
+	 * CIFSMaxBufSize bytes beyond the largest SMB2 header; the other
+	 * elements are sent from where they are.
+	 */
+	if (*size > CIFSMaxBufSize)
+		return -E2BIG;
+
 	rc = smb2_plain_req_init(SMB2_SET_INFO, tcon, server,
 				 (void **) &req, &total_len);
 	if (rc)
-- 
2.34.1

