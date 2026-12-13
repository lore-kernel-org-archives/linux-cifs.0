Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797122197;
	b=TRvs+Iyg3KF+I0X62eUspa5tcM5qpBHwBSVUC3LlpxYZdw1g3Kv+4J/Gz9IFLXG5Gf2z
	 oJ5ZQZ2/OdM27Xf6CHhvZ5nGFbK5nPSqpqkctsjEPT9hLOF6P3voH3MQksNiTKAAgacT3
	 cE0r7W+00WsxnqAXNcw6m2kskAEfO6akTMKjTBO69D98XEkb2K6bs8QyCRkZXIHWcgvF6
	 KxzDLikMooEp+CjIgxdcuyRewBiShSrDshM4bfckbzjVEt/OHEiwDHZI/o7QYnR0lS/LI
	 ZxEwLBwvOd7YIoHdp9XBX5KsgPq9T7lE70luiISYtlgyt3gurfGU/sJLiN2NyxyJ7zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797122197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J8+p12TFv8chuublNVfJDgBlLhnAOAIcnmPr9T3WguU=;
	b=00UnhiwDr5QbzwYmhCbjVbHflh4/BTsXrScJ+jC6P58qUBTP+OcNzbs5SK1PJd5tmTIu
	 RxgHsLW5AEwC6rO/QSulPPkuxd4PtdODoB/cYA6355kR75IyyIn2P9ZcgojaKx4hsM0hA
	 X+VgpG02Q3va+h9V5hU6WL+opFT05RuzWzRcGJCZ9tuq4k1DcAZh7gEdPB5wtyeRcDCjg
	 b/vceG6IKPZ3NnA8Wz0AqvfNu/umMtulZ+YK/f8kAZn60Pl/s7PKcF938kKEHvQfGvO69
	 IfQA2YF9BGDZFg9blFVXKrfuigii5JHBAyG/DaDPAbRJLCx+cIu4gPZjBB+duIDv8EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LomtB2AK;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3267B606A325
	for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 00:36:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3267B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LomtB2AK
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f49818eabfso11643935ad.0
        for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 16:36:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797122196; x=1797726996; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J8+p12TFv8chuublNVfJDgBlLhnAOAIcnmPr9T3WguU=;
        b=LomtB2AKmNQJfqdKuXF+dxmMrjw5QlzA06D3tzQaOPawNCQrgitR2nn9xst/VoEaBr
         hG6kYOxLSTQaGoe2dj90L3gE3UxJWUQ2qNWCjEP0/sRVCadUoV+GUu4f9fmk1MqtsBGH
         J79QcA9OAOA7Uuqj4ohboKXLPwIcNu+NtZY64VPsi8lQHpbGsEm9JdkJSQK/ogo6Lk3H
         bkTW4j0ky/8GBENRrIloDkmnQkiAjcwzyoYzt8j7oAGKgCuNtWWk5kKl5MEHeMO6BOI2
         FjHQ6X2O2UwITJ+bo2NchzEXZhAYbOuzy0IHwe2aznL8OYtl6WBB9dy/LoSgZwIx8K64
         9tqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797122196; x=1797726996;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J8+p12TFv8chuublNVfJDgBlLhnAOAIcnmPr9T3WguU=;
        b=oggsvHRfnDf8L11FQRMGE9zSCgttVQEwjDnuNzRgljXUobN5qM/E1lfNqzv+Wmxu3T
         yy7Xonxzy6GqvvekFv6Ww023Y7LbE985NC7HbwVYJcOeTxciWzz8K5AcVscb133VJ/Uo
         GQA4+4Upmdmj0lM7mq93C8VwrcjrBUlgYqGzNgVwAl67Tkz4tCEaW/GjxF4SC4nEMSf2
         3Ov+DSbQRkFUp1eaiy4HJwrIhxawSr/5ieundDEqQyocucBbd5maUeAyFP3Lln0sApDo
         xgja+Ac4oJPoJc1Wn60fBwuQU275IE8uptlW8CoW82sGM6JmRzZ21exJXicAcqAPimT0
         UzIQ==
X-Forwarded-Encrypted: i=1; AL+hErFP5bieOL1jgJa5s7a9vpCea0uj3hb3MRzVGtJ5l6Q+ug4mazb0XaHYhYNVgfe38l8QnHihrY/HmIaA@vger.kernel.org
X-Gm-Message-State: AB4q+uFx422wjQ084kguCOsUODCLDpDvW0IfFN2vYNTrdNd/n5gsROTR
	3UvbdPvqq67bfYLevTxKKbCl+ciI8UebNQ4bMMYg/DvbEEd95sU+BE4q
X-Gm-Gg: AZFdTZdJ6We7LAUghUD70A/OMrO1GQpXq8pxa7tQwuGGNKZmu2o3WqG2Bl4on7FC5Uq
	j2HT7cQmeVBNkI6oc6DlQcEohuPSjQU/DVm+qzeDhxbK6cUwoCgojYx/if2ta/cMnhLApnbZrVQ
	CiqgbvVOXj6lunCaRvADsvyp8hwdu0ZTk+TFbpgeHtDRlLO2eRn06AfKfBSUCT3f0QauklwVEbc
	AIx1htY0Jn8aBWAknQANd5/K/5+Lw4eqHfU04WS9ok+J+kYfPMmqmsdXGxiJmmh/l8Qk8xczSWb
	JOh3bgZ5MfNPKycpkaGFK8s3RruKLQmxe7G6nIR+/jz/r8YV+i+EtoUiALHwHIo4m2dIxvkSFos
	gY41aFcHwakHlufEAkE+cwNHnaGOp1GBE/xRaJSni9pCjuGMrfwmfdsVVomRJ17dTiAJdvtoKhq
	1Ha9ESWAUoTSpbv+pw6DSrsZtaRISzIhifQ5DVQkQUN1y9KkVv/3067aZRqzCM3JOHhXpMMe2NW
	sFvZCnaUhbDVfLWepoIst4jG3AFHpvUmO2y1Kyvy2fv6TRTihfpbySXJyep3TSjUQe4LtIXnSj0
	KkqZzRzKi3ydZA5IiIj/cAg3m8htgoE52wPieQEiOERapoUs4tg=
X-Received: by 2002:a17:902:d548:b0:2f4:9703:a118 with SMTP id d9443c01a7336-2f4a93e8df3mr16571885ad.18.1797122196483;
        Sat, 12 Dec 2026 16:36:36 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac5:55f0:18be::277:27])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9c04dsm9360165ad.62.2026.12.12.16.36.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 16:36:36 -0800 (PST)
From: Ding Feng <dingf3ng@gmail.com>
To: Jeff Layton <jlayton@kernel.org>
Cc: linux-fsdevel@vger.kernel.org,
	NeilBrown <neil@brown.name>,
	Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	Matthew Wilcox <willy@infradead.org>,
	Jens Axboe <axboe@kernel.dk>,
	Benjamin LaHaise <bcrl@kvack.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Chuck Lever <cel@kernel.org>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Amir Goldstein <amir73il@gmail.com>,
	Tyler Hicks <code@tyhicks.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Jan Harkes <jaharkes@cs.cmu.edu>,
	Dan Williams <djbw@kernel.org>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Suren Baghdasaryan <surenb@google.com>,
	linux-nfs@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	ecryptfs@vger.kernel.org,
	linux-cifs@vger.kernel.org,
	codalist@coda.cs.cmu.edu,
	linux-block@vger.kernel.org,
	io-uring@vger.kernel.org,
	linux-aio@kvack.org,
	linux-mm@kvack.org,
	nvdimm@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-ext4@vger.kernel.org
Subject: Re: [RFC PATCH] fs: report writeback errors to fsync after a synchronous write
Date: Sun, 13 Dec 2026 08:36:11 +0800
Message-ID: <20261213003611.85837-1-dingf3ng@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <9be145a514f2d784195d978bd2e28ed2613c1fd5.camel@kernel.org>
References: <20261212150819.32498-1-dingf3ng@gmail.com> <9be145a514f2d784195d978bd2e28ed2613c1fd5.camel@kernel.org>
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

On Sat, 2026-12-12, Jeff Layton wrote:
> I don't think you want a separate errseq_t for this.
>
> What we should do instead is just take a sample of the inode's errseq_t
> before doing the synchronous write and then check for errors vs. that
> sample after doing the writeback.

That's better, struct file stays as it is. I'll do that in v2.

I think the sample has to be advanced, though. If nobody has seen an older
error yet, errseq_sample() returns 0, and errseq_check() against 0 would fail
every synchronous write until somebody calls fsync(). With
errseq_check_and_advance() on the local sample, only the first one fails.
fsync() still returns the error, because f_wb_err has not moved.

> The main difficulty is that the vfs_fsync_range() call in
> generic_write_sync needs a mechanism to tell the ->fsync() op not to
> check_and_advance because you plan to do it yourself for that case.

Would a flag in the datasync argument be OK? It already reaches every
->fsync(), and the filesystems could pass it on to
file_write_and_wait_range() and file_check_and_advance_wb_err(), which have
about 35 callers. But many filesystems test datasync as a bool, so they
would have to mask the flag, or an O_SYNC write would turn into O_DSYNC
there. Or do you have something else in mind?

By the way, QEMU can hit this bug. Since 10.0, with aio=io_uring and
cache=writeback, it sends plain writes, RWF_DSYNC writes and fsync on the
same open file. When I made a plain write fail in writeback, the next
RWF_DSYNC write returned EIO, its retry worked, and the fsync returned 0.

Ding Feng
