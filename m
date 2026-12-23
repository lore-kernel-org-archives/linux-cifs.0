Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798003148;
	b=zhXF7hlQe9yCqQgVaxsonBsAcqLHshim8NJGoDHXq3NiOifrqP3US3pYBXUrdhnrYvV7
	 nDBdbOl5Unp3DaW51eFxtD7M4Vuj8i0Uy/B+ZeiF45ZVbLKkZ08BCaKoGBNy+OrH9Zjzt
	 oSZBg8FYcPvBV6tD8pvSR2kF6VpZmURMmsk6KF1SBLuxhb3h/Dc78gRGqRVZvP4vKgnSi
	 9B85rwfyfbZhwPjIhpD/5cqdnMcGuakL/273I7ykHIXTU2ExRn6oaY4+os/4sk+h2NUFU
	 ndHW/pzfzzQkPV32r6oUZ+gNcVl9nUu/0ebt/sbWRTH8Nr6SASKIdOqcpLTLckQ3vyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798003148;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=F7pS41PadTAIoSRBhH9bM1b4J8DWXCTpEs8rjAPoCA4=;
	b=K/lvIq8xZ4osnbXxxP/+C0lCMt23zXCK6fvwFgFAj8sPlMuC9uagYURQfXrzBGbUrudm
	 5i1RTVMntGcUOHos6xTC0RFftcR0gtag+iv7DvkWPCYoZQ9khO44hmPVeUn94JDpsPCAi
	 VNqZQl6L8xEqkcrphFFa2kDPwu2cOnXWOw4CcaQ9Q+f2SYA3nzvTnvwCt8yOdnfiMmLRg
	 AHqmHYBH9CFNYrym3826mrpGelgsO1kjrNCP7c2PohdW/SGHTeaSo7kJKd1rzgoy02SIS
	 GnHWNDTRjfo/BqtQGqXSWV3s9S8i6K+Y5yA54sbuyQywxUrUkRkY0TD962z+xjBa6cg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oHIg+8+W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D67C3606A31A
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 05:19:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D67C3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oHIg+8+W
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-6df5e315bd1so1428925eaf.2
        for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 21:19:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798003147; cv=none;
        d=google.com; s=arc-20260327;
        b=FDoYDP8xU/hjnrTt1poPyzjUbRDbgmDRSvry5aiifR+96/4a1gMm5VhjbsbwhQRGwZ
         aFKBJoCXt5/lQ3Ocz09uzouM7W5qMjsPkdJ24K89j+byZyampXp3oWkXQYciwqrL9XEa
         ty5+RA82D8j9xxLUSg/+9oGp/N1ys51JCW8K0iXAfHHlo495IxccifIrG9ktIXKku3pg
         yTqO7TCRf6q8/h1iI7uhz/hBnC6Is8tMLG+VYWEkK0NRmMQmocF4ycmYGIhBA0LY0jIo
         lAj/LkGq3twwycU6Oiss9LNs37WUfam8eX2wk1Ypoli6AYP6CbdoRT/dOjmFNzqEPX/S
         XerA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=F7pS41PadTAIoSRBhH9bM1b4J8DWXCTpEs8rjAPoCA4=;
        fh=Bz6eeHpr/7EGcChgcJNKr0EduSQN56oS76Sd3j5ZrDI=;
        b=SUefm8UDs7tktY6qJd9m2JFxQXYGTluFkByBLyEjOOXFHQPdjtiSvhjYswQVc92uKE
         CPXaoqHnf334iBvTuIZQbbqoGAtyHCqEYpKCzQGe+PM/tjxqHvBI/DNfk9WWIVfUBAqY
         ScA7Exvj6gmvRnNCWMi6DQTiAdRsqsvsxxsOTBjTluluNwUgxZQkLYSLl30YfOhCbDNT
         5esprT7uQQfrEXp16sDiZWEzgGm9zUICyxtciTNXd19aRjUOHkPU1ZZPBRUVbvd1MLrx
         ZAEVO1Cqpp3pUWOVLgYRcqmABp7j222nCFfrKCjvhBfu0GfqLqWZZ7MP9zF2O4bH2sYP
         sRzA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798003147; x=1798607947; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F7pS41PadTAIoSRBhH9bM1b4J8DWXCTpEs8rjAPoCA4=;
        b=oHIg+8+WCH5Cols82FfAAeTivVIxVonKNJuJoYqizoGxXb94VanwkJRPp0StaOuCEa
         1jR3E7mb+OnksAhLf8B47n2r7UE9rGn6pUEWko064IsmsNihI8FjMtiItqYbTAJpA1G+
         YCipV44o6i4SdSl1G/V/6fxAlC9rlRZWPLMPpeHK3kv7i/djogZfs6U8tkxSo6sEPan7
         s1V/o8d1nadqFRi3P8EFTtn6jPH0JwPnqdkSt19Fdi6+dTswK2ATgUPKYEnqr6JFRo8g
         qcLcblv3h7X1oflsoUxmjSG6fS2e+RJZHMnGFHLqSD3U/y1+TQOBzXcZkDSYyDe8jRjz
         /6SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798003147; x=1798607947;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=F7pS41PadTAIoSRBhH9bM1b4J8DWXCTpEs8rjAPoCA4=;
        b=0VgyMI/58nJ4Atv8IoQr9nFiigrdzA7NYPZpPz4VFMcMUywIM7hcOYLCniG7iCL4aE
         GccX2c4k1Zw2waASad8q5tcUWjARv8sMpaodolDcYldi6RJFSItXOo5JmM8sO1GfDMG6
         VcbQs2A8VA8LOmcCbwvhDeWfUuDdm/UYvwF3P6y0IqDxQnm6gKtQEfpvcfdzg10mtDFR
         FQXS6LtPMlO5A/zpU+Br4+becz085aAkUc/oU6v+w6Z//RS+4hecC7KDmZJhWqvP41W8
         zRSOxJFzQqkmkQatqUBODBQpNx0LOrUzkKv8vcrEczpa+7NHn698HePK1a6ngS9R18d3
         IbJQ==
X-Forwarded-Encrypted: i=1; AL+hErHCE2hWAhugo/WCSjuDfwjjrDHhTl4GkqV0O5Ylms9DG9N5a/7OyDR4nOdnIWQpNj5wQ1/W0M4UaZyd@vger.kernel.org
X-Gm-Message-State: AB4q+uGwCwI4pjm0/S8TfFucSsOihmKTozG1h2JzIPjtAiE5B/XTwi0t
	ee9clFsW4aAEerNOfQ1HAujYeRJJukSsGiH0cZhsLLXPRpQtG0V2iUIgTYPdxm4Wp1chiKOQKXk
	8WD7Ikc2r8EgFDJaJmXLrbCCcVMJd5Xw=
X-Gm-Gg: AZFdTZcpFCEYa7CQGNhAnKUoCVOSFmmnOVTSDMt6ZMSqiE2jDtmTifnQE76JSZUdxL/
	TSd7cDX3Z+DexQCtpihs6Kij17tb+42BUG7fFVdWzD5L31exjDAWfzbEkSzy4ZPp6stlU8fI9P1
	YvF5jRuLEJCQKF0QpIBUOHbkZxBiW5cpZ0lraytEuHHpcWHUe3t5PKgrjzc5C7+i7F4fCK6qFoV
	tcTkGANIwiTUd8KVddNbL7dGCd+aq+LP+MOyrjG3HGCIaWQ94sDYOy4pm0vlXAnIR+rwq+SQQD8
	LpC0GoDvNSu2jIB1HHYf0T6waQyqcIJq5dh+fmfZ+LGTvBeRpoPni2wEhJvWIWs/+imUZba2YEn
	GI0hPHckPHUB06H7RtoS1jHbTohIOg2CddHQR1ZJR4qhWOyT5Fz81Lmst8UCXVXNyGs4ZuGq97W
	NzCYg=
X-Received: by 2002:a05:6820:198b:b0:72a:6c2f:e525 with SMTP id
 006d021491bc7-73ac8a166eemr3277295eaf.80.1798003146801; Tue, 22 Dec 2026
 21:19:06 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222160137.540-1-fleyah33x@gmail.com> <CAKYAXd8L=ZOnmtRr+-CdLa2FN0=ZDMjJG2zLGuRwqyZ5wQdcvw@mail.gmail.com>
 <CAMaoWPefoU98kxYMNSHE0M3-vW6GJTjQqiQKxiZ7w_HG_Js__A@mail.gmail.com>
In-Reply-To: <CAMaoWPefoU98kxYMNSHE0M3-vW6GJTjQqiQKxiZ7w_HG_Js__A@mail.gmail.com>
From: Hasan <fleyah33x@gmail.com>
Date: Wed, 23 Dec 2026 08:18:54 +0300
X-Gm-Features: Aa3M54otzo8YQcIfaD2mztiuZXkPq7K1cqVgCA6QfS9jnQ7HR6Pbt40RBet_Mpo
Message-ID: <CAMaoWPcUjsV=bABY8uiVjnpawyduOQYwW=uSBhEA9tMd+Fcoyw@mail.gmail.com>
Subject: Re: [PATCH v8 1/2] ksmbd: count group ACEs in DACL order for MAXIMUM_ALLOWED
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org, tom@talpey.com, chenxiaosong@chenxiaosong.com, 
	icb@fastmail.org, linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Namjae,

Sorry about that. I sent 2/2 together with 1/2, but Gmail rejected it
for all recipients. I have now resent it, unchanged, as a reply to
1/2.

Thanks,
Hasan
