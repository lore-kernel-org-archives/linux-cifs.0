Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446302;
	b=TC3woclkB7ExiGNFYX6fn5zac2pKsxGnNH9s6qw52DFclgp51LXXVPNeZnY5vypjwNZn
	 6TgMUdF60UjGk3Sms0n3vlpF/WL7QQxYn4bcFXwSOEmAibvSxJsyLs6XiV6VXdRq1Pe7I
	 opFsaFWLcu7R9VJ+b5Xiy8g9JGoxDG79bg1urT3BCEzPt/Pqdi/et5Eq9VJIBVs92/ZQ5
	 9h+vw+saejra0CbfHpxXDNjMvxvHJYOMnRBxnu5i36gMvtnyA5gVyIjbySZtIM1Wk4hL/
	 0sKVk/PRKeJ+/vKnQqN4O9V1yiKk8LwRs6BQbP0QBrLVcY+IGwKZsyYccWgNQExP4Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=iRBi0E+NiT73cYbI0/Lj2vdVzctZI7A/bz5apNMWMyo=;
	b=4YylsoscXnfY6TcVlN+oMayN5sSkM5OFc/JXXpqtHty9y9ixBD4yd5JACPBp+IdYFL35
	 FWiV0ozm8XXh8oJWlesy4/6d+8oarmjseEVbWGfYzt4l9z+e+txqrQqXwznphF7CCdOOS
	 sgTJwPK3YLtcFMwfEgg2NnnXYIDzjjNP+JaxfQiGYgqNHssSR9yX6PuBGmwsicZCWZuUE
	 tCa2ezaFOkGBG41IcW+96tFHg76O2OJ66OEhYxke6spmU82AFyu3/4t5zLnvd9FdrsLDs
	 d3k9WOe4W7Ox2GAkl+30U+F7TwAJEHq8Nn0MzIyRq8pxL9c9wjpvUcBLpvPPe/d7oGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VT8sVuOB;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 106C1606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 18:38:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 106C1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VT8sVuOB
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-5366ae57896so17745461cf.3
        for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 10:38:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797446301; x=1798051101; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iRBi0E+NiT73cYbI0/Lj2vdVzctZI7A/bz5apNMWMyo=;
        b=VT8sVuOBd8jWp02fm7GNRUZxT3JM24wxNWlf9eF3iRSIHn/fijB3oZp8M/IkH3dKon
         JXtxqciSyOONv/eXaxPM1vgr25Eog3Z3G4xNOSE8QshRorQQ+MMVWVbBqOwrKcO+8uSJ
         LKHbf8SHGbE5G8UDMuMoCO5S+jFdFCRow+3Z+zB5OWQyplLZTTDJG3GxfwmDk6vVm/FX
         O6cbFLLmpKG/NgBM5ACf2DYlVsCAOnp7Y4xPAH5aWIafW42CzOF0fSTF4Mj7QMUq47jk
         ce1FzcB6kenMG6pZaYt/pe548AFSqEHf06vBLZ/jrHSHob5QWrgpd83NJCOTMP5keTgC
         QF2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797446301; x=1798051101;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iRBi0E+NiT73cYbI0/Lj2vdVzctZI7A/bz5apNMWMyo=;
        b=YtjSXtFRN17oywgXd4ZzMyU9qH1SJp8DU/HALrV1GFK2sfkJk6hkOpibG0fRSl+V4w
         wSY3KUtw5BznZEKh/7tqB1PugYLsibQCnKzK7lWhJdjV7kZqRqkdXPpM6q473aIiw51K
         p0urQwpWbcn0P9dA9/K0leTZLBgXL7jmdMFRCEjd7yypoQEGeauAnYn/mSCC//0IDZ2w
         DNV3yLDezD0h6he+noL+/PcJSvFsz/AlFeVyJrXHr6f/W6cW+zBrsdfYid/Jw3+JIdQv
         nAea47vlHGFXeqSP6/aVH6Cjo/n4YkA6aFTOt6myZrp2RzQ3wSXsFpUJrw1dNjUlJrfV
         taEw==
X-Forwarded-Encrypted: i=1; AL+hErF6ceREKvSz9t0usSG6rV2ZtEgB0fXNDsVx4jfazAMDfCA1Rlp4kc3lG8/zI8BTzv2/w2C9uZirMJaV@vger.kernel.org
X-Gm-Message-State: AB4q+uG+0EiChNiRSTSkhYfgNrdnZeCgO9rhDcdzTW03KtihMssL8zHO
	RM+/29GI3MmS1SL5n6OhLLDHqW0ojejDlKrAEKpMKm1RxSXb/iSx7rQl
X-Gm-Gg: AZFdTZekpA00wvYHzya8ME3GkHg4MppZEn7dh7pTnXD986fUGfLxCzWpDwtnynK84o8
	Ne+kx/KDGn4dqIv8zZqMNTe+NpY+lwL9BhKj/OjVgOvJpYEJ8RtevYmD66j62o7uXGciC5Q1h1a
	ClaO7tLJulOkPypDInccP3tG8+VE6JriJrji0RWzjGrwwG2kGfizUkkH7sCVWjpFSZZbTpcBeD9
	oOOG0K5lAs8rx5m6CHKuZryHqU5VPuaDz1Js+Yz0KLrvXThoj/x0fJGL7n/UGbs8TIcQsMFbh6k
	H/N5AG1OZjET4g7eqBTAQv0mRah9l3sLpDoJZeduS15j+a0FkNrL9AHlle+4TaqSjH2TkN3aeR3
	f0Jzw8y5McgcNQazQQBD4DjeS+5mAP//uMC31ObL3WKrtzdvAU4VCVgfTIq10/iA0JmY1+QNvW2
	oIfJDFpEKVsej3mBu6skwqiXswslNz6JiFy14RI+KUZekb2iu4vzeDioL2PsXP3ofti+Ig5qQgO
	vL+6AKHMD4fKZvCT0sboIw4UVsku7T+iQXkjRsswA/uq8wRazCqiMXuviv7zlxGZyisN1SU1hyO
	W5EXgKe+APlIncluJar0qncMVKz/ByiungM4N89iZTAJcCdZkPB70+KE
X-Received: by 2002:a05:622a:34c:b0:560:4613:e730 with SMTP id d75a77b69052e-56046141d76mr27411301cf.17.1797446300942;
        Wed, 16 Dec 2026 10:38:20 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id d75a77b69052e-5603e0d0647sm24823241cf.25.2026.12.16.10.38.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 10:38:20 -0800 (PST)
From: <petegeeg@gmail.com>
To: "Paulo Alcantara" <pc@manguebit.org>,
 "Namjae Jeon" <linkinjeon@kernel.org>
Cc: "Ronnie Sahlberg" <ronniesahlberg@gmail.com>,
 "Shyam Prasad N" <sprasad@microsoft.com>, "Tom Talpey" <tom@talpey.com>,
 "Bharath SM" <bharathsm@microsoft.com>, <linux-cifs@vger.kernel.org>,
 <stable@vger.kernel.org>
Subject: [PATCH v5 1/2] smb: client: do not treat batch oplock or NOCHANGE as read-only
Date: Wed, 16 Dec 2026 12:46:01 -0500
Message-ID: <20261216174601.cf4d115eed657e6c@gmail.com>
In-Reply-To: <20261216174601.c6c1e20446e2757b@gmail.com>
References: <20261216174601.c6c1e20446e2757b@gmail.com>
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

Fixes: 53ef1016fd0e ("CIFS: Store lease state itself rather than a mapped oplock value")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Assisted-by: Gemini:gemini-4-neon
Signed-off-by: Peter Graham <petegeeg@gmail.com>
---
 fs/smb/client/smb2ops.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
index 4a5a2f2dd..b0c8dc1f2 100644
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
