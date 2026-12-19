Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797691284;
	b=AJ611zp1FsJHXvTyn7N6/wPpxxxcT5hqQ2PwEd4zcUK92vttIlFwmHaz6nInOpOB/ImW
	 fb8py+rIeZ7UiJCg10jaCtuxRIgZs4eTAumXmDZaDrzDw2f0Zler8tFPL2dALwOYi8ho+
	 stD0UHDXI5+ea3FniXmMtCIvi1KBlbG9XT88JtPKtp6NgSPtqqHGKBR0VE8dqTY46df+C
	 9pJiswI0Mam7FPaqqoPkjWxGudxuWbOqkkHN7iy0J4NuF/clnIsbkjvax0A8x7MC8BCNQ
	 pJHb9tHxnPa8tobaYQ8gSOV4eiD+bARp8fl6Zhx/F+wds3WQtqyrpI9hM+uhPWzVigA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797691284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RM5DBNXt/2esGtgkWlV/v34qVH0D2BWw8HE+/K5W7CQ=;
	b=IWq+i6+pfxwE9oY0mWAjTANP1OXFfaWnzLtvU9uaF4Y/HoFEcWGXdjAQR2kmdIXOfjYc
	 fP9H1Z+FncgumY/+6OtjQZHv/C6WfKV+3l0X12Qo1Ee9GTBFPB8lvNX9xbakX5kKi4scx
	 eCFn7RxmMAKBpWKuzatsOE5vCXdoR8/cSJa2wz74omhNS6pvJGyWl8JHDlAyL3NA69TcS
	 l7bd2nd7i4woh0llj8emKIxXxan9qK4NAjUhrjk2oDCC+r45ZNR4tU9FVKoFitkCNh6A/
	 ekhZS0M9mGxvBhUOS8wii8KReTAEoPqGqzgyikQegNebulOMHoqznM8xE1p5gxTflLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="RWUw/Ky7";
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A0C3606A332
	for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 14:41:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A0C3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RWUw/Ky7
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so1642279a12.1
        for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 06:41:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797691283; x=1798296083; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RM5DBNXt/2esGtgkWlV/v34qVH0D2BWw8HE+/K5W7CQ=;
        b=RWUw/Ky7eeHN53YYsI8zz3r67+VhFi0w8d43ek+4s4a47KCftck4i3LPlkaI30HKMD
         DmPQ6KRKeD2qqNIqhBXkIJZdkICKHrtd4EzM6T2rdoKxNDZhShDBX+A4lnQzathIrxz1
         l1D/nNaGBqZfq37OMGOgKmDuf+5cA8A6XFxdzSzJqq0nf8XTEUw39al3o+lMywPYuSnF
         gaOgRoOR8xBARht6LTn1D00EMWdNYfwUvKW0+14Ks4zc9tYpUuWsM4L4ljJuR/LA75Au
         Yyi2qC50ftHT+qzTaCAZw0Y9Lk4P/0S73eRc3Ft3z917SKHGC2O4iGnWR2Ko7ljMMlrI
         /u0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797691283; x=1798296083;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RM5DBNXt/2esGtgkWlV/v34qVH0D2BWw8HE+/K5W7CQ=;
        b=S3aXAxpqZEiuJe1fTpIKugLoyr/HZBDmbYqKKIqGt2BOiMaoL3o4lZaofmcS8X/j/i
         mNLzu8ntWBL/lz2kM2KfWuG1sw6eJK5n+FislDzWb+icZO6xZJCRJ0guOBBIzSN6a1sK
         drXV8EPyeONf06GuRmX9ZLxP9iHD/n8CqhcdE/zbzpLyb6stRXvo6XebA9c6d5zgNh1f
         B4AQQxyPnYp8gHNN9LShAkgqXs+lC8wv4Py3Txc/VdpUN4sGGw5dWVAiUzBGY0RQIGFT
         D9g+esYQhxO3Ad4AMBmWlaVGzAkHbBPf/kYjkWVhacrJ+hAyCmmYK7NeeZWVqQSq3+kG
         Aa3Q==
X-Forwarded-Encrypted: i=1; AL+hErHHQ3gmknJUMOfI6SwOhBILxIIPohk0s0yYGug9ORNefnwCAcddEhz7UtxD6r0MT/xMZt64+j8b292G@vger.kernel.org
X-Gm-Message-State: AB4q+uE75LT94jl6rcFisRfZ3fSXS28JvzoKckCoj5BXfgO+7Omp/Bf3
	tuP7QBKL0Sez6Qw1yg/ndLgpfRtCjbj3d/RMFQM8xh4i90ZCG5dMuZ2lTPrBHBn3
X-Gm-Gg: AZFdTZcHDU3j7X/+SzhOLuiVszDrFKfyLc5qZROQAv/WmFp/XFpyfm97byaJdELogI3
	Uos7LmUbFsxTZ6E9cPeRRGv3Nof1jS7xTI9EYGnUFJU0RFNWaRd1rXuke+F+SNu20k3uh7Lz9K/
	+PvdTNqsbjT1pecGMMh/ctNQfXQj3KR5NFxBYOxEk5a2+zRK3SWs7ZRGY1ycBm6zRo3v8ISpJKk
	K7ydgWUrb1cXr4SHAfbEzMzTFOkJsfYWkyGorOME6ld0sDBajzAXLaCqKXNS+qxawJUMG/2Qy+P
	ec8WYZBYUPxnES5Zq8JIfYrkWd+7q8A0YLeiN3g9eTjeO8AGT6qMz+SnwC3QD2C7Y3AANsWrd31
	lJMspdpnZmskaju98b4vo2BDhDfNddxQa+Y2K9eVqplqX63bKamuOxcOjg3s5pAMusvkb/6UGJq
	NKOPwkWALS2r/RpHazrRIizIH8lLuLFlVjTe/7/oSgAkOQI8HNi39DqMj7cvJYm89X4O7KnBHw9
	xnHYYbZWnGMnUYNpmdZFvkmihRxPkQe/OiysU56RTvBTWSumsMXAgw0lZ6rO2j/JJoyaBdCyMSQ
	IoHpZXyrj8i4mjPP0JlGclT9NCg91V7Ovyg/eIXk2+Olo4JfvHjrpp1M8oHmCmOBfbo7ZTD5Ckk
	=
X-Received: by 2002:a05:6a20:1f1f:b0:414:1167:e1b6 with SMTP id adf61e73a8af0-42cb6ba86d5mr1163123637.35.1797691283195;
        Sat, 19 Dec 2026 06:41:23 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm1654957a12.17.2026.12.19.06.41.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 06:41:22 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-cifs@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH 1/2] smb: client: advance list cursor in cifs_push_posix_locks()
Date: Sat, 19 Dec 2026 22:41:15 +0800
Message-ID: <20261219144116.3996871-2-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261219144116.3996871-1-zong.carry@gmail.com>
References: <20261219144116.3996871-1-zong.carry@gmail.com>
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

Commit bd61e0a9c852 ("locks: convert posix locks to file_lock_context")
accidentally dropped el = el->next; from the fill loop in
cifs_push_posix_locks().

When pushing more than one cached POSIX lock on an SMB1 mount with Unix
extensions (either on oplock break or on reopen relock), every lock
overwrites the first struct lock_to_push entry on locks_to_send.  The
remaining count - 1 kmalloc_obj() entries are never written, yet the
send loop still transmits every entry on locks_to_send via
CIFSSMBPosixLock(), leaking uninitialized kernel heap bytes (netfid,
pid, offset, length, type) to the server and dropping all but the last
lock.

Found with AI-assisted code review and reproduced against an unpatched
v7.4-rc5+ (d14d00a5fea1) on an SMB1 mount with Unix extensions: taking
three cached POSIX write locks and breaking the oplock from a second
session sent only the last locked range in request 1, followed by two
requests carrying uninitialized kernel heap bytes on the wire.

Restore el = el->next; at the end of the fill loop.

Tested against the reproducer on v7.4-rc5+ (d14d00a5fea1): all three
locked ranges were pushed with no unwritten requests on the wire;
compile-tested on cifs-next (c1a388a3cbab) with KASAN and -Werror.

An AI assistant was used to help draft this patch and changelog.

Fixes: bd61e0a9c852 ("locks: convert posix locks to file_lock_context")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 fs/smb/client/file.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index d32f14b6c579..6c5c4939b7a0 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -2550,6 +2550,7 @@ cifs_push_posix_locks(struct cifsFileInfo *cfile)
 		lck->length = length;
 		lck->type = type;
 		lck->offset = flock->fl_start;
+		el = el->next;
 	}
 	spin_unlock(&flctx->flc_lock);
 
-- 
2.49.0

