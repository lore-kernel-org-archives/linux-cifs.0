Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797991403;
	b=usHBXaO1N2j7oYWrJiMtNgpPG0ITNmOf3XtJbmBl77gLW5PrDdUfucVZOZ2XjL565EIi
	 lBJTTcmKuo5fGuJTWpuGtbzoru1fgX0Sm4m6feHnHICFa6MOAPNfSaKRCj9AqIM7ABcgz
	 rzbH5gNBsGtn8SzA/4ULVlNPyac1UEvJd1HiGQsaBCfWLT3PNDCrobTcadBU4oDMMhOod
	 BqO9NwWaC4NokiyCFrL3bDtOq6NirsfUwIK8V7LkShY50hnJOQcVtDfBNpv3y0pC6k4o0
	 u/OT1fgjcJpLAimRWmY80zr4GJUClAQzxP55IjDeVJdnjAWnpPwQXnlGEIwbYYV9rJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797991403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Wz3idUAJMg7tk9VkanzvSinSsB/8Tes/tquT0lbQSuc=;
	b=QSxKXGlBmjBf9YNdBok7ToE2RNpNs/7J+ZI49corbWWk1tHhbQlSYfLiIriXxW2ikzSP
	 1mqeL4Tqez+u2C2SFRv3zG8qEJcMQbeSF8nMSTCajv+CHvnMKwztSd/3/aji2u2bN6ft2
	 mLRC3Kre8Jl1LjUwhvqY7pR39iX2KwjA3L8N6Lx+OP/pIeMzLupCtOjyBfa0xyTl7gfMp
	 p9KI3ggF7doPnUYmhl1VKVyBmBMYRn/Co8gALK2zux7GvkP02KCqdbPwfWCirT+5cbSTF
	 /5pilR8jDXDxweBUPaEB7ILi9W0hpx0Nxsu0mI1Cb42WoXJqU6+75SzO2EffL1jnNMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=78researchlab.com;
	spf=none smtp.mailfrom=78researchlab.com;
	dkim=pass header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="p/tAESue";
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6172A606A31A
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 02:03:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6172A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=p/tAESue
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38431138772so1684771eec.1
        for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 18:03:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=78researchlab-com.20260707.gappssmtp.com; s=20260707; t=1797991402; x=1798596202; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wz3idUAJMg7tk9VkanzvSinSsB/8Tes/tquT0lbQSuc=;
        b=p/tAESueOg+YRjxm95z08XSf9RuYp2KlfGPvb4XtI1T2bcUthu8NKcQ6LTh0Y4aktr
         Bq5D//T4Sw6Hb5bjgi81jvwcrNmxdiO7tQDOnTiHOHgAU1GdK2p0Qvx5QEbVeMAUAHX+
         S0CMbbevuA6x8U3oMkRGOZuRBHLm61jfYQ/5bBxR2KK5hqiud21ey/ghmj4sGMIcOTfy
         KjxD+s2SIEOJotcMNxwIyQmUGRwAR51Pz6AjLVtPAvWkYIj89tZVWvVXxUwPP32q5KPJ
         60v1Em8TXu9IVRuxXIxzW0wj5rEacyuEZ/oIB2kZUQfjbCp0r+We9MQBHw41itkxsPx/
         kSwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797991402; x=1798596202;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wz3idUAJMg7tk9VkanzvSinSsB/8Tes/tquT0lbQSuc=;
        b=C1eLYTrUej1XL9GJ7qgiEbhHBW27N9rKtV0nk3cRUs58PBc+7WB4oI10jAzYXDEXtq
         NCjm8DuWKe0tUkPL4JkUvy40qCFc1UkgGv+T8ExDOKISvkCzDtcz6ras/kK/Ei4m0iNb
         LLZ62Ew4mHHiguYioeJp4TdwSP4sSi64dxjE69aBVYsLALq1El5jsdhbowGnpp4szfYo
         N8e2yf/xNIt4YG85uR8K+QgP1SVlclBagGNK4hcJvpsIHGkAkBj+h56QO/8672sBQJzw
         8Chq05+IFtoGp+rZWRq5hEc7W68vyQpmftXvjYq+M5VfoGCqYnaRRD6H4xXL/cLQUpPD
         nvog==
X-Gm-Message-State: AB4q+uFtQ63lcOgo1vgUFbaTRF88fA8vob9b0S7sNyM1okqkpOqXQMJb
	4nXatNfgw0lpmQMn2iZlm1U2vVWV4mSZKe1Bxgd4t0n8rs3f8piBImyNCx9fFR9NdsQ=
X-Gm-Gg: AZFdTZcBPq+IOW0uUJWwJXsTtD4TdZId1E2luYglsmB4XnvaNXu7UYrXCiW1W06vujg
	xaHQZAa70guk0PZI9Vl0/cippq5YeabIVwiqN5yXqRLFhKwaYQkXGUsVqTQR0ncyqTmoF3Y+Pql
	fQziEeO5Fr6mDU619K9xocxW7/FUNJoSbIkXbYetcRNSkyGYcAWQXh60gXJ5VxcqK1bnjgQ4Xm5
	kfl3jHX5FRtOT/aVuw7M9qN1lbGZ0wV06Hg1i3n72szSEOcyo8MtH/heqKJuW4aRfAC9i1fD2/z
	vxoJSgLAANOXrsdzB0dlZpWcpm2dRB6+PLYLItsVeL+jqJL50Gs1f9oVc7G4tQ0++/gL7wy6DxL
	DV8nrV//Y7VpR5fc1IfQre9e+oK68DvW0dz843Tl2Ekt2rizb0esg6JKEN/EPWvXgSUX4gqbSWr
	Bb8U34owvXkDgdCuCUIRVgofqleLS8UbVBDIJvhReLVLqx21v99F1deCR613gwTXZvi02TH+YMZ
	VxgvUJgNipYyDTA1spSAxC363UrXOb7sCq7DeB1ds9ekj274yl3T78eBYlgYBF2O93Df6vxB8IX
	oV9bOa3UmIG3pTGS79wlzin5ynMidn0naR7cd5cL3WDrIXR19iCo+C1qXKUOdhjtkHq7gY2vOSd
	RJysapcczCKNkazcbwo5As86eQBiLUjtzatHssxcueWk=
X-Received: by 2002:a05:7300:5b83:b0:38a:9c53:d583 with SMTP id 5a478bee46e88-38b27893cfamr5478757eec.9.1797991402352;
        Tue, 22 Dec 2026 18:03:22 -0800 (PST)
Received: from Dellsktop.tail980dc7.ts.net (mail.purplehound.io. [59.15.227.117])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300b51sm37639968eec.8.2026.12.22.18.03.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 18:03:21 -0800 (PST)
From: Yonghun Shin <choam2426@78researchlab.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: linux-cifs@vger.kernel.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	atteh.mailbox@gmail.com,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	ChenXiaoSong <chenxiaosong@kylinos.cn>,
	Ian Bridges <icb@fastmail.org>,
	Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	wangzhaolong633@gmail.com
Subject: Re: [PATCH v8 1/3] ksmbd: use file credentials for writes and copy operations
Date: Wed, 23 Dec 2026 11:03:10 +0900
Message-ID: <20261223020311.18700-1-choam2426@78researchlab.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218085542.105328-1-linkinjeon@kernel.org>
References: <20261218085542.105328-1-linkinjeon@kernel.org>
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

On Fri, Dec 18, 2026 at 05:55:40PM +0900, Namjae Jeon wrote:
> ksmbd workers can retain CAP_SYS_RESOURCE while allocating blocks for
> a non-root user. The quota code checks this capability when deciding
> whether to allow an allocation over the user's limit.
>
> Drop CAP_SYS_RESOURCE for non-root filesystem credentials. Use the
> open file's credentials for writes and write-through syncs, and the
> destination file's credentials for COPYCHUNK and duplicate extents,
> including the copy fallback.

Hi Namjae,

Writing with the worker credentials in ksmbd_vfs_write() has two more
effects that the changelog does not mention. I saw both on mainline
(db76e4b3b62c) with ext4, ksmbd-tools 3.5.3 and plain writable shares:

1. A write over SMB does not clear the setuid bit. kernel_write() runs
   with the capabilities of the worker, so CAP_FSETID is set when
   setattr_should_drop_suidgid() checks it. An SMB write by another
   user who may write a setuid file left the bit set, while the same
   write done locally cleared it.

2. A non-root user can fill the blocks that ext4 reserves for root,
   because the worker keeps CAP_SYS_RESOURCE. On a 96 MiB ext4 file
   system made with -m 50, a local write by user bob stopped with ENOSPC
   at 36,110,336 bytes, but bob's SMB writes went on until
   86,441,984 bytes (STATUS_DISK_FULL). After that, root could not
   write to the file system either.

I tested a minimal change in the same direction as this patch:
kernel_write() in ksmbd_vfs_write() under override_creds(filp->f_cred),
and CAP_SYS_RESOURCE dropped in __ksmbd_override_fsids() for non-root
users. With it, the SMB write cleared the setuid bit, bob's SMB writes
stopped at 36,110,336 bytes, and root could still write. I have not
run v8 itself, but its write path does the same, so I expect it to
fix both. I did not test sessions whose fsuid is 0, for example
through "force user = root", which keep their capabilities.

Could the changelog mention the setuid bit and the reserved blocks as
well? That would make it clearer why the patch matters beyond quota
setups, also for stable.

I found and tested this with the help of an AI assistant.

I can send the test steps privately if that helps.

Thanks,
Yonghun
