Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216390;
	b=tTOzyPznrDh3t7va31s4q47WqatFGohxQ1SAmsGcgi8pumEwXcFMTVJ4maj9GPIDWKp8
	 tXXgYF/OIz/c6Qsxt8ZFndgtQVSNB6L3OuB73j35ZlXaRfzfr8urlzExe7/UUDZTC7Ip+
	 J0QUeEHYRPizrayZGhqVBYx8IBHvDbpRAxyJGxHiU+tglBthblJ0PP4tmkRbq/B0Dd4Jm
	 EgNXcPCm4BxxFQj3MKWrhOEoeoMAjNvENAxc6cNCFmgU1OaIo3ejLLjdOk7cRIDtnpvtA
	 pQMy3XmK7sV38HxTxXlxR8/1KRfkOELzP44y3Ih2/VA1QEpCtxzg8MtBrkeMZb+kE6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:Content-Type:Mime-Version:Subject:In-Reply-To:
	 Date:Cc:Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=uOS2EAOFRKJtKbt89dZJsrza5H1sTdYM/2s9rKYIEFI=;
	b=SkRnXCocoBPM4XDWWLuRcRu5jN6A4hdfexWkPcdM0hQLVg83A+OLMaMn6IOD0LL7NOZI
	 AgsD71Fzc3wcyP9367IapHtik+qUL7bjFE2+QaBCOjgkBDdpjh6j4fwGgZO4bSq90Bsz1
	 vq5BRU9wuO8r0zgR4W85bpDWxT3Gp/Z+Zc5uaMaW2pOrV5mRz9BrYYn1AZ3/28hXA6o33
	 AVvLMe4QWmbRw3Y1z79XcLwrsNZOgsJ7h11JWAEGs7ZpMWw1xZyUDiwggU2Qk+f+AUt8v
	 gNvpzpcfzDlhMWby5nNEmHKuz+cdbYtceJI2n7EPofZ2itXH1QO0zhBpadY2Sv/xzqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hJ+x75fQ;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C56B8606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 16:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C56B8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hJ+x75fQ
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f13c94e364so1604030f8f.0
        for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 08:33:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798216388; x=1798821188; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:subject:mime-version:content-type:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uOS2EAOFRKJtKbt89dZJsrza5H1sTdYM/2s9rKYIEFI=;
        b=hJ+x75fQQN6PjK8T9TQSLvxTcARlp0hWWtOhukIcj12HRm9XtibPokzgRFh+l+sVls
         i2o9IOoTBbryM703n/0+CUHTUSAmiFA1gGiwt7qSLlmcAakYBuW/SQCL0fvORO8fm6ss
         2QVkYcQEs/fZfjf5TnCtTAxPhwGgVSOOuuik8wndtEgjf6aj4AgCPV8k5BCmumL6Libo
         /T8xsK9a6yMYCLY/nDrpsaSzNid4zgUlAw4/CsNqYyFK/EOfHK5ArxK6OIwjBf7Bq2NM
         PG9+cUBLs84S7PdgTFf0BCDBawvIRIQ2SB+R02QCunIvEWaMLFiUBJivSgZOkMWtmNQa
         NFvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798216388; x=1798821188;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:subject:mime-version:content-type:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uOS2EAOFRKJtKbt89dZJsrza5H1sTdYM/2s9rKYIEFI=;
        b=ksuwahWeaDdqtx5fPJ8zBaPF+WPg4mihg6ti09MDA3o0whfEjAK4SqpqinakK1QzBq
         ZIo/cHzUd6KajvdgUlGV5QaEoFyAEEY8u9OsSBDVgUsaNgylX3nLEcXWGso00frfFhrd
         HNPJKCiaQQyBerIYmANQhzMygntKBtZkFF+zv+0Kl2SHtVqMJarDrPj4/LWbYDm4aSLX
         GnED/U3AANIxdPfr7XfF6GP/UJYxekcvWHAfRWzC9CPD+edJAJR2kFRwJeVQ5wPuAylV
         MPjLkvoUDVF0pSWwq+DgMFdVgyiDHROrk/T9phM6Gr/HckVLhhEjmc1Hd9c5NET/onh3
         mTFQ==
X-Gm-Message-State: AB4q+uFlaovvtyUVZSZuaw++4Ns3zuKS/hegb5eALnc5JoyXyFe3RGjT
	9CUGbrO11bb94ptG3kNrtQ/j1BRhFQemPRrdSJoV9E+PwYE/IBkuzHpr
X-Gm-Gg: AZFdTZf/ANOs57JI6sZcaO2t5lwHozZP4+4WfKGw+6AD5+coPilN704se2g+aZBStHU
	gobCzHXT8WGlIj6Hr+tD6x0E+0BQyIGR9KlZ4msbagSBzEkX5yjUT7gJEAto55lGqHMWRnGyRTH
	8GyYLIx1ChPZ1sKiqcJAD3e1AZJoyfcrv0Zphy+1VH9ojLkMO2Ipv0EDg8IkAFZFlYHvESVs+ro
	fnYOYbInszYgoEsDZjJex7lwEDDkK0bYb84AA4ciowT+9Twe5oqHFEX1v07tQtrSMaAtS81ukam
	yRyC1fZIdf7mGYrtxRNB4EMTkjD3IfD084bDTD7icWG/fHBEvw1hMxCs/1KWNoiUXWdUexStFGh
	FtDqowEIq1QVDABTJ7HKLafrexR+w4scFLvVrvCTNVEgjXhBFwMWynfiTNgfsQSXtDog7T63bLi
	qgEXD/HK5IWWS53a7SHsRH60OeKDw6njy517s1WT6HJrRtv9M04wC7x4UKhtzu75lGp1WN8oBjT
	L1UsK2PEsn48C3DSKoDgw1u6xi5CrGU2tcj/Ws3Lko1jMQlCIrYZWFsP4ytzHKjHTyAsSI8qF9D
	7ZC7Gnlz3XKanQf03+ZcU/ftcxMMiL8O6KBwTTux7r2o7oEDLcqfhNMAEhXFjbNqc0GmtzF106d
	tL/VjiG5RzEmYgAyqWo/JNSQTANdZiNfzIo2kApRaYXDH7lne/HT5g3c=
X-Received: by 2002:a05:6000:613:b0:4f1:5df0:3f2e with SMTP id ffacd0b85a97d-4f15df040b0mr1889836f8f.57.1798216388132;
        Fri, 25 Dec 2026 08:33:08 -0800 (PST)
Received: from smtpclient.apple (athedsl-4450069.home.otenet.gr. [79.129.215.5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a372csm19011129f8f.16.2026.12.25.08.33.05
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 25 Dec 2026 08:33:07 -0800 (PST)
From: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
X-Google-Original-From: Michail Andreas Michalopoulos <Mike.michalo@gmail.com>
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.700.51.1.1\))
Subject: Re: [PATCH v9 3/3] ksmbd: support SMB2 quotas through mountd
In-Reply-To: <20261225141750.55994-3-linkinjeon@kernel.org>
Date: Fri, 25 Dec 2026 18:32:55 +0200
Cc: linux-cifs@vger.kernel.org,
 senozhatsky@chromium.org,
 tom@talpey.com,
 atteh.mailbox@gmail.com,
 chenxiaosong@chenxiaosong.com,
 chenxiaosong@kylinos.cn,
 icb@fastmail.org,
 wangzhaolong633@gmail.com
Content-Transfer-Encoding: 7bit
Message-Id: <58F2AC7A-CECF-4070-8760-1D38433B2657@gmail.com>
References: <20261225141750.55994-1-linkinjeon@kernel.org>
 <20261225141750.55994-3-linkinjeon@kernel.org>
To: Namjae Jeon <linkinjeon@kernel.org>
X-Mailer: Apple Mail (2.3864.700.51.1.1)

Hi Namjae!

I tested v9 3/3 with ksmbd-tools master (a216101) on ext4, with a KASAN and
lockdep kernel. That daemon does not advertise QUOTA_BATCH, so the batch
path is not covered.

- A user can query their own quota. Another user's quota, listing and
  setting limits return ACCESS_DENIED. UID 0 can list and set limits.
- A query on a directory handle works.
- With ksmbd.mountd stopped, I sent four queries on four connections. CANCEL
  ended the first one at once. After I closed the second connection and let
  mountd continue, the other two were answered normally.
- If mountd never answers, the query ends with STATUS_IO_TIMEOUT after 30
  seconds, and later queries work.

One small thing: smb2.create.quota-fake-file still fails, because the open
returns the attributes 0x80 and the test expects HIDDEN, SYSTEM, DIRECTORY
and ARCHIVE (0x36). With this change it passes:

--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -5635,7 +5635,8 @@ int smb2_open(struct ksmbd_work *work)
 		/* The virtual quota file has no oplock, timestamps or size. */
 		memset_after(rsp, 0, hdr);
 		file_info = FILE_OPENED;
-		fp->f_ci->m_fattr = FILE_ATTRIBUTE_NORMAL_LE;
+		fp->f_ci->m_fattr = FILE_ATTRIBUTE_HIDDEN_LE | FILE_ATTRIBUTE_SYSTEM_LE |
+				    FILE_ATTRIBUTE_DIRECTORY_LE | FILE_ATTRIBUTE_ARCHIVE_LE;
 		/* MS-FSCC 2.1.9: the virtual quota file has no unique disk ID. */
 		stat.ino = SMB2_NO_FID;
 		read_lock(&sess->file_table.lock);

Tested-by: Michail Andreas Michalopoulos <mike.michalo@gmail.com>

Best,
Michalis

