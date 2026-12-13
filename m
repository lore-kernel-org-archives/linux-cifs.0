Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196304;
	b=yWn3pR1HSWpzNXZc8D28s3/BTqdv9fl3HinHBTeM0VkMhbLtnbyyn9bAWaSDyFQ/dwaw
	 VZT7g+iHlpjjsJXnV3qGQdy5xsDG/xgK+bB+undNafksbrTc6pQmoZg2XbqITQigswnU4
	 KPcLcikToqomU6KN6S/C/rntURFPJ5viycuG4U4No9Ve6GUypuQ2lVfpKuFFiWD+hIslt
	 AFTFeblgy2CGOH39pnC6btPuZIKC1ATxM2xOsj1XrO9/ergVsTuvmhnDW0SyAc/pe8KCJ
	 jSXo+fPil8vX5X2Fv32xnDHdvSnWVtWwSrswQVn1SJlWCyHGoG09fWgcKD/vhZkVwWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=jDjqwheh3sV/PJEQ38LDwHmWkV40qpLWrVQvHZCpQuI=;
	b=vHrpc5S8tzX3d4P6BMJtwNcFw15L3gpw4xJIZdYB2CvfRgYWpdUTqAIjSBARFAz86db2
	 hUiFSJufIIH+JwNHqEVCqiMeKNCiePeFMo3M6ZTG6y/KlK1Kb8/zAcKMqSN9RyWKHPcL2
	 GE3P5WYmYtr5IRph3t+FJgcL5THX5zfLEqwgsW56PwwGGm7LeazvTpuc8ERuj0S3JnW4a
	 HB0EX5sNFdJZB1P7wApCtMm2ooi2oewhfZ91F1x9Y1Mjrtyp7kdRBCYYNWTgupeouq8b2
	 JrXuzDuUSddJC0n3x17wvWIgtVbx/JsdY/+iF0xBO3qzxryR1LjF3lAWGgtbZNbcQhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P1pQ5o5O;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 555FB60A2628
	for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 21:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 555FB60A2628
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P1pQ5o5O
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-9213922de73so54208246d6.1
        for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 13:11:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797196303; x=1797801103; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jDjqwheh3sV/PJEQ38LDwHmWkV40qpLWrVQvHZCpQuI=;
        b=P1pQ5o5Of72SJnMscQJPIgiRh4/nXsAAx/Pn0rYAlOM6xeQI27g4IN07ma3xEGDOnL
         u9o6+N3wIs2znuqO+bdumqraS25NCqA/wBl5P1l2O+IXQCAlDVXvc85Ib82fuK6iP8H4
         4GPEaLmHZi23rmKn2JB447NqsEs1w6J+C9yeqoSFNUHdBNP9vKCazcolzee4vm5k1Qjb
         qhxs4Cu1627o92b9wuhv8ll1H+SjsxIsU2fyYYoWyke69vbUKPvSc238qV5J7xKiaNVI
         Ab1gnVhcedIMl9e+ieN8kwS6r3k8Za8HbDKZiEza7DVsUAZ2ZQAGDqFZvW4KGnFh1y4z
         Auyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797196303; x=1797801103;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jDjqwheh3sV/PJEQ38LDwHmWkV40qpLWrVQvHZCpQuI=;
        b=JasxCYXcah1jhsPIftvYyDiAovY/TjYPiVzpjqsrMLdGKMOyRl6brT8G9T8hbObgOH
         vmCJzHH9jwp34CCYurr44x7q4YE/drMyGhC1YHgYXUollhwUT6c3E16YTDoNYEASel5v
         O4wMQcui2u3BzmnECz6qQeuifzyp2VLuQ7C1TtlqyhyOehOCCXwTDcJue3lmHXsL2H42
         QCD8aw61IjfLoEmFqpn7DdllkENqCIdI+o6m172dtfgI7hV/GAqioJ2DLVTqIPwQ3aur
         YFVNO3bx7ZzxxGbqmWbuWNI5VuGSM1vUpNgZ0Ig2NFyG/ZdKaLqpqhWJZ116QxSVpFVC
         WN5w==
X-Forwarded-Encrypted: i=1; AL+hErEcHlg8sS/e1zrRHq+Wd0cwpd9crIlwkuvzI7vVvkWxmmDFQP+u+eTIK9EQ+vgeEyWyWxawjXXVuYIW@vger.kernel.org
X-Gm-Message-State: APuU4Z/EKUqdfG5Q/WIkJ6SMDG1jNnEEUUtk7kscYlbqOBUox8qptOlT
	P0RCyMmeivqQfiZlJmYm1YCburLfjr9+QaahjiIlGQvjOZZy2bjoBXf6
X-Gm-Gg: AZFdTZczrOesDxjn2isWgAN60r/cDStMFh0YAEX70SycdjbEmEF0UdGRhYF4PialiA3
	eCONjcaJcHpHRL1XlWodKHT3ZWTbF7MbH46O1SsMLSCX9bwZG2AQfbaxqViDPUlOG2fMCb7fzmN
	KhvT0fXH4aV7ahowW2oXguRIKHuLhRCk6rVIggRSfky36XciNycVhwdub85vbdIwIbvvfh0tr0Z
	iaK+rluBk8s1U1e/jpxO+1a34/yitO3LemPruH/XafxWksfb+/emzkRvN67bc3ePlBUzB3dVugQ
	NmC0lFRwv9O4zLgMvUejJIvOmTX5FZSEW/2z9M0sYM7ckJU4TfVeop/V1RbjDbl03/t+QTQcwaY
	jOQZp5IenrO5H9zGjAUlX16QsDBWy9JtBdnEmhtmxyRywXe0dWXhkOkzFthJ2Wci2mNL0kpXd89
	f8rvFt8ksQUSaHV1QIsTfT3U7SK1QaKDo+iQ2rK2/FnVzVOHNBuowrwo8gTh9iNMpJQNIL1C3xh
	5Jvp9eV2xbrVeeG5kYyEv5oAmBJzJyfcJp2BNQMJ+Uuri+mZs6P6ZAttIF6BRojTfHwH1I6rrtk
	AWzGB+0qfNILBXFllQ2x6gFLY5Imkjk9vqk=
X-Received: by 2002:a05:620a:2a09:b0:949:7069:3fa6 with SMTP id af79cd13be357-94afdf4e560mr910229285a.75.1797196303345;
        Sun, 13 Dec 2026 13:11:43 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id af79cd13be357-94c2e4c8d42sm229510685a.33.2026.12.13.13.11.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 13:11:43 -0800 (PST)
From: "Peter Graham" <petegeeg@gmail.com>
To: "Paulo Alcantara" <pc@manguebit.org>,
 "Namjae Jeon" <linkinjeon@kernel.org>
Cc: "Ronnie Sahlberg" <ronniesahlberg@gmail.com>,
 "Shyam Prasad N" <sprasad@microsoft.com>, "Tom Talpey" <tom@talpey.com>,
 "Bharath SM" <bharathsm@microsoft.com>, <linux-cifs@vger.kernel.org>,
 <stable@vger.kernel.org>
Subject: [PATCH v2 2/3] smb: client: do not treat batch oplock or NOCHANGE as read-only
Date: Sun, 13 Dec 2026 16:08:26 -0500
Message-ID: <20261213210826.4b5f4a0aebe34148@gmail.com>
In-Reply-To: <20261213210826.8512c0d642c0a504@gmail.com>
References: <20261213210826.8512c0d642c0a504@gmail.com>
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On SMB2.1+ mounts with forcemandatorylock, smb21_is_read_op() treats
SMB2_OPLOCK_LEVEL_BATCH (0x09) and SMB2_OPLOCK_LEVEL_NOCHANGE (0x99) as
read-only leases, because both have bit 0 set and bit 2 clear.
cifs_new_fileinfo() and cifs_reopen_file() then drop a granted Batch
oplock, or a lease kept across a NOCHANGE reopen, to no oplock, and all
later I/O on the file goes uncached. Return false for NOCHANGE and for
exclusive or batch oplocks, matching smb21_set_oplock_level().

Found, written, and tested with AI assistance.

Fixes: 53ef1016fd0e ("CIFS: Store lease state itself rather than a mapped oplock value")
Cc: stable@vger.kernel.org
Signed-off-by: Peter Graham <petegeeg@gmail.com>
---
 fs/smb/client/smb2ops.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
index 3bd2476407..0bb6676785 100644
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -4609,6 +4609,11 @@ smb2_is_read_op(__u32 oplock)
 static bool
 smb21_is_read_op(__u32 oplock)
 {
+	oplock &= 0xFF;
+	if (oplock == SMB2_OPLOCK_LEVEL_NOCHANGE ||
+	    (oplock & SMB2_OPLOCK_LEVEL_EXCLUSIVE))
+		return false;
+
 	return (oplock & SMB2_LEASE_READ_CACHING_HE) &&
 	       !(oplock & SMB2_LEASE_WRITE_CACHING_HE);
 }
-- 
2.53.0
