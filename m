Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376206;
	b=4BJ3nDWZbSK4d4TZpNG92lS2REysZm149EfnCF5B5I3QqUP8Bpo+SawrggbEaIADyFg5
	 B7vd8l7fTAkLhzoRtk6RnJiMNYEWFyTWksjPb7flBd7/0dLKkrMmKUX1Zqd07Eo8oXRcS
	 Z413DPL0nRCmI3Hjvne1iuAVXdAdmtDz43h/7cKQ8T14gpPRWZrFfsrtPR/9f0W00vjN0
	 ALwMLji3AKU7ckrLKvB93fyEslOHo/WAI2wlkPyp94cwC9I4J6IrQOJ07SSALsVi46eFn
	 WGUkO6uYToH05+YMNrum9BgoA7145sJGLTDgk6K7gx6jRL0Td5tqJwZ6kjblyv62DYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:Content-Type:Mime-Version:Subject:In-Reply-To:
	 Date:Cc:Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=2WPHXjqYyd1DZ6bFXeDrf2ufjsFAuWTSyi/QZIjOCGc=;
	b=ISkSA5lMiwQMszIQj2b5paqhks6L6QEmkfQK8AABXwa47zpPpv4pLxrJgKkRjmI+bRTq
	 0TR2Y0eZ7OgJMe/IR0xWGWoDjgHfwim+I+gFDtTYRE1w1YKx+UImUNIH2ZuHg/4U3tnZ8
	 +WBMqslXI9P+2Wb9gyxShf8b/mU+8Z+0e85dq6QBkjZPi4y2UYDKIMxfylt9eV4NtnVoz
	 aSWIGNFKnm9nVUW8g7Lz4iUJ4PCCztifV3OubMYbGMckYkYwi0hDv1T6JgFkcu30BbScm
	 uoVLKsUIJPfOr4K7rJEWM0dFAlv7O76qY4SFjjHmw3ZvjCB6Hs8ex115McWbzF9S50g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a5HzW2oh;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 756F5606A31F
	for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 23:10:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 756F5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a5HzW2oh
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso1519823a12.1
        for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 15:10:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797376205; x=1797981005; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:subject:mime-version:content-type:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2WPHXjqYyd1DZ6bFXeDrf2ufjsFAuWTSyi/QZIjOCGc=;
        b=a5HzW2oh5mb48hae/8416n1VrDvzKlZsEIL1HZJPoWyCbBl9RIQWMYLQa+oGA+4MnK
         x7hjJHbg1RNXdiAuqHvJJvwpgFH+s1slind7xBqBVRUT0XvrlkFSHUeprwhzyOB06lwN
         A8L8TbUdysjUNUEb2r1RZfDtyT8I2scLahwdHXnQxOnYU+zo5xEpd70SwLMcrUAugakj
         X3eP82hDJG/jdW5/xgwpeSs/ofXd8nVfiaMeFEOkBb4u4f96jfqZ1v7vTC9UOrmeOerm
         SX2xHtEQncQNyYjiKEgD9Uk9ubxsqxOjzQBaSu5i+jlR4EIz3uT3qihhXl9kcpgbxawT
         mJ4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797376205; x=1797981005;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:subject:mime-version:content-type:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2WPHXjqYyd1DZ6bFXeDrf2ufjsFAuWTSyi/QZIjOCGc=;
        b=NtlCQbpgIVYjEglhmKXanoW/ZljOI5dt7TdF/w97kAAwPk2e56/xeJtHuIcCjjdStG
         wsA5R9pgdiCiEY/kq+N6j7Kt5TB9dd/rL/TzA2+3fOTQYL/ihNw0dxKnHKCJKBmoAVnH
         OgHMSNZ+iYOnMwf6iLay/70EMWiUBOyZT5zkT1hTo5tcavwXcAlh8ltTuk4vLPCQAjEC
         Ux3XChyfGRdnZ45+t5rQPubHeIKSqlreOCJvuVy8e9eNR7A3BJwkLXao8wt6XH99kqoH
         yhfYtk5Sd7eRFyUGzQguEsuZU7D0VkGnPCgAw0MLv3fEGz++4m2+IVkxBTUI2s0XkeoQ
         Uf2Q==
X-Gm-Message-State: AB4q+uEh72I1dnUV7Jchey7oYD53EP0NU4sti61rhvIlY1C71LKVZ6ri
	pgxdVkwOoVhiKDcl6kAPMvyp6uw7PT99yqWtnIPDVn44AnnZn1MdOxZt
X-Gm-Gg: AZFdTZc3uqHUuWO+J7lIm/WTVj7tH6nKEJmYX09S1PAd9dveHbO+hK8dQfg0A810aI+
	GrxPcLoyDtx3DS0hGKQRpKyLbD9OelBxGpIUz0KsgtUjoMZxKHf4CaE131rh5SrJr5eFnmm5/+q
	5jLPrkfl/FfnOMZ1LhQV9A0cbT8m1Nmu1CFiZt+nn2V8xmgTZZI2hE8lDxJoHKApXctT6Guh4Rr
	pr73lN6SNMyXOx5T58SePJvJGjmV2gQduBhktYuABYM7MP/sBdTYw26klAcIk72GomxfLAIJ6r7
	tMsYBkwNuVoe1GUAC1SGI3yR7prkZs3bCnBkma48Yv+aij8clZsBZShBshhkbab2c+puQVxCw5O
	kuZzftFZu7rs8MIjh9YNNwQo9kfDeNw6gE/dxUIJSIQSZgmLDdBUbR2XxDPgsBIBcpR35UN0uaa
	xRHWza0q3BrZTXV3rVVadeC8fqhejphc4gHS7kh9uFzAq0BRb1cQN79T7fr3Nkrn+Fb+S34Ba91
	mmlESRg5Z9/V8S18MfK6p697i2tICmnBo9M114hZ28zcRGFK7lT5RXxtk/Gi1ijq5ZSVdOYUL9K
	ZKQvhefoGHeXNZXJtxGbGAeNdS+XqTfyAVLDA3l5wjTY9yYGdru0uFE5Hky4jk6toycoZIr5B1U
	ZiIyz1zA=
X-Received: by 2002:a05:6402:c4c2:10b0:6c9:e94:a9e8 with SMTP id 4fb4d7f45d1cf-6c96038f389mr181439a12.10.1797376204661;
        Tue, 15 Dec 2026 15:10:04 -0800 (PST)
Received: from smtpclient.apple ([45.93.75.180])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b286d2sm1157940a12.17.2026.12.15.15.10.02
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 15 Dec 2026 15:10:03 -0800 (PST)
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
Subject: Re: [PATCH v5 1/2] ksmbd: use file credentials for writes and copy
 operations
In-Reply-To: <20261215222902.45522-1-linkinjeon@kernel.org>
Date: Wed, 16 Dec 2026 00:09:52 +0100
Cc: linux-cifs@vger.kernel.org,
 senozhatsky@chromium.org,
 tom@talpey.com,
 atteh.mailbox@gmail.com,
 chenxiaosong@chenxiaosong.com,
 chenxiaosong@kylinos.cn,
 icb@fastmail.org,
 wangzhaolong633@gmail.com
Content-Transfer-Encoding: 7bit
Message-Id: <399E9EC1-B7BC-42F8-990C-113A7170D0AF@gmail.com>
References: <20261215222902.45522-1-linkinjeon@kernel.org>
To: Namjae Jeon <linkinjeon@kernel.org>
X-Mailer: Apple Mail (2.3864.700.51.1.1)

Hi Namjae!

Thanks for splitting it out.

I tested 1/2 on ksmbd-for-next 1779a66b47d8, where it applies cleanly
and builds with W=1 without warnings. Setup: ext4 with user quotas,
10 MiB block and 40 inode limits, as a non-root user through smbclient
and cifs.ko. SMB2 WRITE, allocation, file creation, COPYCHUNK and
duplicate extents all stay within the limits, and writes, copies and
allocation now fail with STATUS_QUOTA_EXCEEDED. An smbtorture subset
gives the same results as without the patch, and there are no warnings
in dmesg (KASAN and lockdep build).

Only one comment, not too important: when duplicate extents falls back
to vfs_copy_file_range() and the copy stops short at the quota, the
short count is turned into -EINVAL, so the client gets
STATUS_INVALID_PARAMETER rather than STATUS_QUOTA_EXCEEDED. On ext4 a
50 MiB request copied 10 MiB and then failed that way. That predates
this patch. I can send another fix separately, I don't believe this
needs another revision.

Tested-by: Michail Andreas Michalopoulos <mike.michalo@gmail.com>

Best,
Michalis
