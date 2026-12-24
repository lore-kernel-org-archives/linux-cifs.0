Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075230;
	b=Tacev1NNnSXKJDXi/9l7oda/TZTvpEUdmKios19CM3cH6BzVhyJ47FMF1pP3vKfbkUx3
	 9Nv8M8a6mDY/qvl11wSFQGeRkoF2eQA8K4+94J7NXLQRzg3UedBYag/EV1P38ZlbXSMxS
	 ttQqKl65FZKvpRPigzjVHeaVCc6/f1Mkwyoou1niIHWtl5XOEg0csI4tBJm0b7PQlmTGl
	 Q80m1t9Es/qEbZQUoQKMKGItE0V9W8y4zyLY9lBKx6UCs+tkbakTNUDV1yGD37SGUg3pq
	 8udsXmTnvytNHN0yK9ZLJ1Izm0CATt+Y9krB2tw1phNXnCBfkY6hUWvcwWrIZ0fG8ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7oi3KsdrdZhpyxlDY47i2nRKaVqq9D4f5eE8DiQf+uM=;
	b=0wlpNzefjOnZ+CfI0dHNCjsviPC2i33yqL2L3bGrsrkKCg+oNs+IhC/XII61Qbt5AeLf
	 d72DvXCWBSO0sxp9D7hAR3KS+XCI3uh7PO8uoNV8Pelbnk1r9as7KfaZsRBSIYsunLplu
	 GjLV4U5Es/wcFKt38OcI/kz1UM8dU9D3+CI+I8NpGMmvDuZS/YPzOTk7HNVHIUX84NbgI
	 NuVgx/cyasMuan5Ps7VoPYRX1AffOLYpCjrLX/snG+/Eianfe541uAqUxNoEkFvj3CMJI
	 QtJiD4jRqV7sLwyEBGoeC8C8bTbemzgxR/ZO9/DyqCsjL94IITadUVmungd0D9SDfKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=78researchlab.com;
	spf=none smtp.mailfrom=78researchlab.com;
	dkim=pass header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="F7C0IB/+";
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AFD1606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 01:20:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AFD1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=F7C0IB/+
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38d03109f4cso3964453eec.0
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 17:20:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=78researchlab-com.20260707.gappssmtp.com; s=20260707; t=1798075230; x=1798680030; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7oi3KsdrdZhpyxlDY47i2nRKaVqq9D4f5eE8DiQf+uM=;
        b=F7C0IB/+smQbp8RXmDZ/GZv52bj4lP16bLIkYWxgaHfpSNjEXMvKZrx8E+bkIQ56Ko
         hQeK81sbzY8kC+OhJ0QMF+kVKH2GL/bL1Qe20X4gzkaKLrojo3rc2xeY6t+iPdcGxj/w
         Eby2iNK7b8cXIn2xuTIeKTCkIg05EdGkosUueBk2xYF81C1/qpyMWPJlyOQ/DqchTxiz
         9wN1QbgpMvpP7MjF9MOBgzgRL8r+2KXY3UymCBhjbMQkBqEZYrnnzBbNCriCvXswg641
         1EPONDy4wvL2U9haUkA5OnCJHNRBPfCn/UddpG8+u3whys9ZAZR9ER2ei407BJUGz/B1
         b2KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075230; x=1798680030;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7oi3KsdrdZhpyxlDY47i2nRKaVqq9D4f5eE8DiQf+uM=;
        b=mPO4GgJbE+X96eLfZ7ImwUws2F14WDxh/P5DOh9LL6viBozSD8WlRtb1DnGgzbbXWr
         OOFQ3n09l0GP3ItiHwTUpW+6LL1eSSLcj8mXUKalyzU6Hbq1YRlbFYyrCrPyOzKluUFO
         Se19k2t5vetMMRIH9S1681yEgXnarM8D+mzjEw95Z+D75sqjG52uuirCPzNzUNQynKAF
         jLaLYxQjm6NnSaj/5TX00U5Zs03Oe1jdtfTyqtrDe07mUqyCSU4tjRnRwZLlhpF/9NeZ
         95I5SFG2Yuhq95HpgCYKep+yY5VaFcmjc/Sb5rx3zti27g9n9uvPl6emPSDxru3wcD7m
         kiig==
X-Forwarded-Encrypted: i=1; AL+hErHRgNv9lO6l0TCpvPm5wjbCjx+GMKKMzf+RBWMwBoj6ore7pPifeODSwmNGdCEUXETC2AE0udiGVNqt@vger.kernel.org
X-Gm-Message-State: AB4q+uG8/sZygqhqcnbE1FPoMRu+h7BlxRHv4GqtYmgXlcecZ1bN2tOl
	5cfgzvZ9e2k/N0pSRr1HgZf1axa+PUsD2N2uEc8cuCzMxaeDuWR/nO9YhN2KPHvZ2lWWmass9m4
	EVrr/
X-Gm-Gg: AZFdTZf87M1+mIlGwIiNBxZ5KMkykn0JATvsrnEmowH6XdCkkJQAxuKqHySAAmgBvRh
	8S5FuKFRlE8hGRDBEHuvaEt2SIcY2ojRt8g/PHiv7b8PsLTH1zl1TZDrnlInWD7rUDmrX+PpZM6
	fxEwpYFWyo6Q/iL2hzZkIib8lOPDi3ADVbws5sS4rsgdHx+g5AM/6RfcMQL51/QF/WvSI9sRwAc
	sRiWvubQCqEcBcjsMaN8eFfRnws7p9iWtZTtJppCfWKpL+mkv0KxkeurhZBb4HlLgliNpJyKC0V
	F7g/piAekSXUDOMGWKTW7D6QB9LrpuVd3C7BNs/6T79EkdSN7EgqltfKleJXxTdK0x9+/1wg8oW
	ppD1j+eygl4PiMxgAymjvNQoYIk2uSJe1MQIMAzCrkKTazaznLxdG3HT/PiSYtM0T3J0e3eU1Tl
	zF8GNQyB1vdtrrKOqqImdpMtQhjKoD1ApJOPeoQ74y6EA2iJmGq9294ZoxpyxtYxEnNC7V27OCG
	T03HNrWbIGRuTVp3J1jhIomT3xKr5D0Yb5c//pFQXQxbSSo2Hij7PNGuMY4umOKbUKn9tyFnvXo
	9nMT52g5I+Ejdmegt2Sf3/27jK/LBFgutLg5RyGXUzl/aOhYQ1H4/m88x5NJF/C4p/AWwYhsWGN
	WgrpS5Aqh4f/fIMVDXNYEYg==
X-Received: by 2002:a05:7300:72c8:b0:386:688:7f25 with SMTP id 5a478bee46e88-38b182df476mr9835105eec.18.1798075229606;
        Wed, 23 Dec 2026 17:20:29 -0800 (PST)
Received: from Dellsktop.tail980dc7.ts.net (mail.purplehound.io. [59.15.227.117])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm8304547eec.8.2026.12.23.17.20.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:20:29 -0800 (PST)
From: Yonghun Shin <choam2426@78researchlab.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	Hungyu Lin <dennylin0707@gmail.com>,
	Yonghun Shin <choam2426@78researchlab.com>
Subject: [PATCH v3 0/2] ksmbd: require FILE_WRITE_DATA to fill holes when clearing sparse
Date: Thu, 24 Dec 2026 10:20:18 +0900
Message-ID: <20261224012020.792-1-choam2426@78researchlab.com>
X-Mailer: git-send-email 2.47.3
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

Clearing the sparse attribute fills the holes of the file by writing
zeroes, also through a handle without FILE_WRITE_DATA. 2/2 adds an
access check for that. 1/2 keeps the lookup of the holes from moving
the file position of the handle, which a refused request would
otherwise leave at the hole.

Changes in v3:
- 1/2 looks up the holes through a separate struct file instead of
  saving and restoring f_pos of the handle. Sashiko's review of v2
  found that the unlocked save and restore raced with other requests
  on the same handle. The title of 1/2 changed accordingly.
- 2/2 is unchanged apart from the context. The review also asked
  about the order of the check and the writeback; the answers are
  below the --- line of 2/2.

v2: https://lore.kernel.org/linux-cifs/20261223080136.18925-1-choam2426@78researchlab.com/
Reviews of v2:
https://lore.kernel.org/linux-cifs/sashiko-outbox-285777@kernel.org/
https://lore.kernel.org/linux-cifs/sashiko-outbox-285793@kernel.org/
v1: https://lore.kernel.org/linux-cifs/20261223010436.484-1-choam2426@78researchlab.com/

The tests are listed below the --- line of each patch.

Yonghun Shin (2):
  ksmbd: do not move the file position when clearing sparse
  ksmbd: require FILE_WRITE_DATA to fill holes when clearing sparse

 fs/smb/server/vfs.c | 42 +++++++++++++++++++++++++++++++++++-------
 1 file changed, 35 insertions(+), 7 deletions(-)


base-commit: 14be9d75aaada119c6bf73595816040417a742dc
-- 
2.47.3

