Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798149784;
	b=PQlYTNo8I5H5jDT6D/HDeP9I9yil5tRN1UuuQ7IZrhTdy595mrfObwMeOaMJXzr41cAj
	 nQu0unMxawzi6+LcZJmvYzej1FmJdfgdD599z7Jc/X9+H1Ts9mBmdhQlkiqpKzcS2GrKT
	 VBKF1dULWwfY7j60pc5hXhRCtypvCQD6YE5XdgQFuFepWRK/IOJrqiyQKPtHNIQxH8qcf
	 oDq+Mpxlo6w1kJ0ObMifLk9Fak6HPevaUHFLnPo+gpcpfUdofxKx/hY3dP9cmphIRjw0+
	 xqnAWePkXPv9l3w7FtRjCN8QcKcrXTYIRZ6pDT9egWbVY0JiH1wDvEmQN1Z8rdNxwtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798149784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:Content-Type:Mime-Version:Subject:In-Reply-To:
	 Date:Cc:Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=5icSUmAgMhu3BkCzNjFGBtmokz27LGwjqksBYDqK7Yg=;
	b=anCfczkTRLdOdbzEcl0uEKrG9F/4ldgnDt8aEZ3HssfPCjz1t7Juq3+sma7nuGy2h3I5
	 H9ZCK4t57DOxE4Zl3O/j09tQdE/6wXh3Zt2orQ84RxZMYwRl5v2hcEGmsbRvB/8vVv14D
	 niCb1yWFMuiE1iISvfs74bAAXAXZaSx181VabGPl8XXjZDp8zkBTnZEgHK/ZrwDWSbnwo
	 +kZqNUDCLX9Mi5iBQjUruS6Q3Q9jd7ebW+HuuRLiglU/e1QowGUr+ls38r3TcKxUAUULk
	 6gTdFni+gGCpuzop+njK1yz0p0iQGUHqvAVbGLMW0PDJDS20ZFfqStUIvxmONEo4QEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S0hXhpSs;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BC3F606A31F
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 22:03:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BC3F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S0hXhpSs
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so23346055e9.0
        for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 14:03:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798149783; x=1798754583; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:subject:mime-version:content-type:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5icSUmAgMhu3BkCzNjFGBtmokz27LGwjqksBYDqK7Yg=;
        b=S0hXhpSs/SomJWkh5gz2MnyuJq59CjoVmcUcVwRdwoKu9Gg6Iey3TuwoovCWtpAnjt
         pRVjpFuNQtfyAz3V1B7n2FVKpKHigBGzjan17xXlQfIPzP6LfrO5UBOv66r3JJaQwN5L
         vz7MJQlqVnsnE+MLsuDdrPvF9kMk2r5Q/ncDclmmjOafnJml51z7UfUtq2ZP5yY4JW8I
         3t32s/YdVLH1Gu34Z5Ii5kMOpGIeJKclBontORqZ/tyiiMbSPfPQkHAD8l/gsgoZTZUk
         UkIUbLDnzNIzoWTAorGtadTbxqKmAns3XUO90lI9IwQQ6GsA7wHMizETreZ6hzfS9RhV
         zaOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798149783; x=1798754583;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:subject:mime-version:content-type:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5icSUmAgMhu3BkCzNjFGBtmokz27LGwjqksBYDqK7Yg=;
        b=nSUJ1LvR5kIMxEFrH5J+zK0Ox755MBym05EokhV+kOBxHEayJtM2lsCrigsfLZyaXk
         5pVkRVefLMwGACTg3U5N7CIw6N6Z85550uJ444tKRIlzpkQ37hgLY+bOALLPqEqMHAUa
         4mlKHjZfSloytpXIc5FytfuSnbser0NGAeHhLf5qiejB8BrxM5O2Y8zHlrOX0BI4xU2n
         MPuZQnYRqkFE7UGzb99Vkstb4lziICxySXUuZ7FOWmaZBaHmJfdm3XSYQU8XE68MuYO8
         c+6AJ14Ob1r9mTgG67o6AoBM7xWHsXxPPlfJJ8lBDslSoMmo3QFeloesDUvuIQDNgxnq
         Dhcw==
X-Gm-Message-State: AB4q+uH1VqtRunmbPsVaWUAfMpal2QahX0Asx+8Qqd5yqJIPW5XnagkY
	wh1sIG/z9GR29OxBdBlnWXJuLD7IrWnPzTL1daw7vpkb2AIq76o2DWtRLqFryk7qFmw=
X-Gm-Gg: AZFdTZdLpMhuO1M1zFigT/hV0TJCevcYbCJquGR7HOVYCm7Dz0tYKk4IUhAxoPId73S
	++YikV89YCtetzI7UBQwYRxcVe1s2rsBDEtmjBrfMi81eu0FmyUpmrvJ6XalVcAfodJ7wmrIuVu
	i2sgt7jxYd2bT9mckkiZNJuAEC/4VMW58aiDvtSpDX0ScByol8UujqJzgaApp/zI2J7lfLYG1OF
	ZY9OGQU9K0cce2xCg/oJtHkdm8PDqiU9ZBmx1UL8JW5RExwRgwRUx3NnKvHZT9blFQLsr6Fj6Wl
	QEXcXGh5ZFscsw5k8i6u/rZHr5Fk1AT2hK8Oq08Bhmzr+5HAZLXB9kJg6KoRkU6f0Sh6ktraM0I
	xdg/YjS6nDfQmt0t9YNCmKzOIz0N3Jo1rUodyPrZB+nwlfwi+HtDm+I12omqHwr5ETLywesYvry
	3fxNQ2Taw4QUHoR2LI3/xUCSVVrv+eJsJxR9PIA9bSdV2pryK4Eu/dKWOjpYIGc811YhCUkbKoS
	Dm0DF8CIwxJlMCkxBdh7R0pbk9iuJ2KwSMGckGaySydIZHv4ojdS1EJBWgA6Erfdow6kX5IrKzN
	Mh5/MQuvxvilplf2wSzweGHpw6qZdr+fCGq0gJAAJK/P/14T0KB8yM4RslmOgIu0eOvD+DALrgw
	8G3hkRpoKfQva01taQ3HPXIttcGCd0XdJNIWuyn4d
X-Received: by 2002:a5d:59c4:0:b0:4f1:5180:5a04 with SMTP id ffacd0b85a97d-4f151805abdmr4572498f8f.24.1798149782730;
        Thu, 24 Dec 2026 14:03:02 -0800 (PST)
Received: from smtpclient.apple ([2a02:587:9813:6900:7410:d523:29f4:53a5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea1423fsm14273528f8f.0.2026.12.24.14.03.01
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 24 Dec 2026 14:03:02 -0800 (PST)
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
Subject: Re: [PATCH] ksmbd: do not grant access for a deny ACE
In-Reply-To: <sashiko-outbox-287706@kernel.org>
Date: Fri, 25 Dec 2026 00:02:50 +0200
Cc: linux-cifs@vger.kernel.org
Content-Transfer-Encoding: 7bit
Message-Id: <DE8054BE-5E1B-4FC1-89BE-D52A79BBA794@gmail.com>
References: <20261224212332.66960-1-mike.michalo@gmail.com>
 <sashiko-outbox-287706@kernel.org>
To: sashiko-reviews@lists.linux.dev
X-Mailer: Apple Mail (2.3864.700.51.1.1)

This is quite a big patch so I will work on it further and post a v2 soon. 
Sashiko pointed out an important problem in its review. 

Thanks!
Michalis

Merry Christmas to anyone that might be reading this!
