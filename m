Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796334618;
	b=uHRW7JvqNAOPqxTGNE1JYkLcRLz4M67uuX/CYmmfTeuiY3iogw4cLMPigkhEK2Rgl447
	 Tgv9Ld8TbLJZdcpQX40eJBl7XwDZmLXvKnNbM8CM3PKbr1O7mnb1+BxiQK+4vhjOuTuXR
	 aZJOoY+idCsc9+s/1blKaQZ2YHqqcnEkJ61KF80hrYd8jWp3hUXmp351lBOC18458TsCQ
	 YETuO4jvyR8sVV0vbNkI2+i5uKkjSEf8383jy1TbbG/PQSJtH15h1JeUKJKNDXuz0W3BF
	 u74c08HxBonDQB+b5aM3odUu09Cf80oPSA5UPuVM4zvG1iMJNXOWideMt5ulmvcsrDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796334618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=AsA83IqLWUbp/P2nJGRyqFj+EKX9M8ZI0mNXSC+jY4I=;
	b=rUnAEk3aoa+MGo2f1au8cOGshXwRvJIEa/vXoHWXE7Hh41yMUCicMgW4Alki23lCr20H
	 +caTdrHNBisKFZKjFT7by13oL/wVJnDIcDjdS/iOisZhG51nMK3evahSmExIN1rqtyBkJ
	 RqOQ48gQqB7O4W4zqiVj4eyjKqd1/24QVJr2NYQtXSF4CGTl7IGdOMVomjg4RU6vk5LKq
	 cQH3jaUUjwvWBWHv/SkSnv8dSGq32LDGDwRp4v64C+2vBl+Ac3HzD/ru3HtlsYZUNqjzR
	 +hfpTDp4sFql+GG9YCFL6dpr9x/ZQYOH3TYI/n+dWN1kkKQc3H8UQvlIoZeswlU2S5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oZxqgsSu;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22B89606A322
	for <linux-cifs@vger.kernel.org>; Thu,  3 Dec 2026 21:50:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22B89606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oZxqgsSu
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5198302d38so58359666b.0
        for <linux-cifs@vger.kernel.org>; Thu, 03 Dec 2026 13:50:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796334616; x=1796939416; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AsA83IqLWUbp/P2nJGRyqFj+EKX9M8ZI0mNXSC+jY4I=;
        b=oZxqgsSuI6aHcodxFz+Y6BdaX/2q6jz2aeGwiqRriOTYzj4bsY1CYz/J4wwY+yh+k3
         g9OJQrofd+DKQDnvKNDgHAHXxarKjhLHg57Scgidp3RVcZssJqUTl0y13ojquL2IAOJy
         2MS22f3IyczXvH2O7iE7lVXvLq0MaS1lbcyecCECOPsaz4u8o6yeUYpSWIShCxoStsDe
         AReBmcVMAr4z+NDMnnSuDjeKbDUvy0N+xnE+0KrbBdQcsuT636kzYQoLkTEmKhWYdPtR
         1areodXoGMtOrsYmajN9/5xAzv7+QTEzLjGfJ+7c6RlPL1doNxqU6RHBgwHM1bKR/QQa
         aSHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796334616; x=1796939416;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AsA83IqLWUbp/P2nJGRyqFj+EKX9M8ZI0mNXSC+jY4I=;
        b=lP/ae7RBQ4ROo9ikrYGbffKOHJ5DY9J2ymYfljVk72rSAbJVXGFBlIVTck7Dm7S4gh
         G8SLXcHYuz2Jr2PKy5QQqnhZlt8b0vj1ShfByrYg6casddp82x1Inb49427Ryqs4j+8q
         c3G3qoAGAkke4vGrp7wiJ4tSUfNYXSLYnXELQakB94Rd5wVNYcTK8+tj+3gQ5HmvDNCv
         +ganiwkbHtcCVEvTObDwoMMUEiMgPR9wtMpdH6GyHxHwSptaK/XI8VVSeWVB2CsHoulC
         FNrj6J8xFprWJNtmLTuF17qKSd5+oUijouSuVh1UmfB7HtMYJnS56IW4H6Usib5pq8tP
         Og8g==
X-Gm-Message-State: APuU4Z9zsdAQEVd/NbFjFYo1JS8dfUywMtPZ//2sEwREPWhF+2CSkhYc
	Gj1fnG1yzsug4P+hCUUk+pgzPM1g7e9i80HR3+m7ejv5qj+UD1wuqQxG5rQcR+FQ
X-Gm-Gg: AZFdTZeLprGqmxdluEowOOGDK9tuE5hl4U9Eb+PqGb0Hj+qi7Ntfq07U4WTY+W70U0E
	y1GGPsNthElHJWRrCKwjLAyMMPOq5w+H/9ieoDYXsgmozzenxxdGUubVXAL413QXqyVLOctiOBW
	V8geE5jar1vKtYRvCCqbZQBpfRElKwntY0dPrvXxyw6Zk5vZYHSa70VLVf9cSCMPoDYOa4IAWEw
	mCf/YcqQr7kbebAUhBKeK1rJX1eXTPu+Ovxj96o3WbVmnSBUfTxbrZ3e4JDyFUrosKtDcl+SId1
	MDCGxeVgZBwJrod0S+cyYPjCRWVSmbafcDc7OH/oKK9PiZg6edE0FjMkmbVAAK/zdOzfCk7o9LI
	8Sx3ao+3GmZ+3NxKeCWHuI/OpuuMSMW/Zj/rALUuoiMfbtzamwpaz5SnqU/wxxuu+Rcwy5jBXOq
	eDMyiYXkds4FeD0HBaZaHifJ0ttnhr/8p3TBs6bs+elUSTtIy60sLoMEYnisALfPJZIBcFCKOqs
	UcIqQWWyy8G64py84MZYMsIHCH6NIoCRuc0nTr0J0Ol15oYBJ8rWsWP8TetvPmB4FSJEOjM1ImE
	giRw4ksHAxFyymrC/jcDYVHOKHPOrMFq9Ip+Ra51Ct2OVt/nDigg9XJDZf+4iDEOR3+aR4A8HQ6
	nB+x6HPTt+i8lZQ==
X-Received: by 2002:a05:6402:c9e3:b0:6ba:1347:5cf with SMTP id 4fb4d7f45d1cf-6bcc04e40d0mr112044a12.2.1796334616274;
        Thu, 03 Dec 2026 13:50:16 -0800 (PST)
Received: from localhost.localdomain ([45.93.75.180])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb41a9sm211250a12.5.2026.12.03.13.50.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 13:50:15 -0800 (PST)
From: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
To: linux-cifs@vger.kernel.org
Cc: pc@manguebit.org,
	linkinjeon@kernel.org,
	ematsumiya@suse.de
Subject: [PATCH] smb: compress: fix LZ77 match length on big-endian
Date: Thu,  3 Dec 2026 22:50:13 +0100
Message-ID: <20261203215013.32005-1-mike.michalo@gmail.com>
X-Mailer: git-send-email 2.56.0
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

lz77_match_len() XORs two 64-bit words read with get_unaligned() and
takes count_trailing_zeros(diff) >> 3 as the number of equal leading
bytes. That is only right when the words are read little-endian. On a
big-endian machine the lowest bits hold the last byte of the word, so
the result counts equal bytes from the wrong end and can be longer or
shorter than the real match.

A longer result makes the compressor emit a match that is not in the
data. A shorter one is worse. smb_lz77_compress() only checks that the
first four bytes match, so when one of bytes 4-7 differs,
lz77_match_len() can return 0, 1 or 2, and lz77_encode_match() computes
len - 3, which wraps. A length of 0 leaves @srcp where it is, the next
lookup finds that same position, and the rest of the input is encoded
as one match at distance 0. A length of 1 or 2 is encoded in 9 or 10
bytes while the input advances by 1 or 2 bytes. The main loop does not
check @dstp against the end of the buffer, because
smb_lz77_compressed_alloc_size() is meant to cover the worst case, so
input that hits this often writes far past the buffer.

ksmbd compresses READ responses, SMB2 header included, for any client
that negotiates LZ77 and sets SMB2_READFLAG_REQUEST_COMPRESSED. On a
big-endian server the header alone usually produces such a match, and
the response does not decompress to the file data. Most of the header
fields involved are copied from the request, so a user who can write a
file can choose them so that the compressor reaches the file data and
overflows a kernel heap buffer. The SMB client compresses WRITE data
with the same code.

Read the words little-endian. Little-endian builds are unchanged.

Fixes: 94ae8c3fee94 ("smb: client: compress: LZ77 code improvements cleanup")
Cc: stable@vger.kernel.org
Signed-off-by: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
---

Paulo asked me to post this here after I reported it to
security@kernel.org.

Tested on s390x in QEMU with KASAN, ksmbd-for-next 3c3134945: before
the fix, compressed READ responses from ksmbd do not decompress to the
file data, and crafted ones write past the output buffer; after it they
decompress correctly with no KASAN reports. The arm64 object code is
unchanged.

 fs/smb/common/compress/lz77.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/smb/common/compress/lz77.c b/fs/smb/common/compress/lz77.c
index c915b114a..6460a4489 100644
--- a/fs/smb/common/compress/lz77.c
+++ b/fs/smb/common/compress/lz77.c
@@ -54,9 +54,13 @@ static __always_inline u32 lz77_read32(const u32 *ptr)
 	return get_unaligned(ptr);
 }
 
+/*
+ * Little-endian, so that the first differing byte is the lowest one set in
+ * the XOR of two words, which lz77_match_len() relies on.
+ */
 static __always_inline u64 lz77_read64(const u64 *ptr)
 {
-	return get_unaligned(ptr);
+	return get_unaligned_le64(ptr);
 }
 
 static __always_inline void lz77_write8(u8 *ptr, u8 v)
-- 
2.53.0

