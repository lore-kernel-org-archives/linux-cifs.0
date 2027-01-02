Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798892486;
	b=gtmpfV3ALAw9w22k7QwKcv9hGQRZ88eD5sn//AqboX52ltAgQkwKong2xRlBDOVApdjQ
	 opU+I05SFNt5e304YmUwb+AuEe9Bpk+2eRvNIj3ut71Gw77ge9i7PeVwiLW2B4OyPOq5y
	 rTOFuaQAQYm+BAVAoM3SeXpG/HTBsOLfRcc+10dHchibvQSz1KBHAA1R2rl5pdrvGg1Dv
	 o9yztLqPdDEvkTCPicQ4N6gKgylVK3f8zPhueBW5WfWFHp9p5aYtaeIB39k6ne+F+g8N3
	 r+20t6Ipez16UX2wWeGnoOcc1hpxiZmApJESkcEhhk2T+uySK8tE/5bWJi8G0NQbFEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798892486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yCBt6RGC8ft+vDgYEXIyqbND96m5BJHBGk2garaMHxw=;
	b=KDgTlujCbzR50U+4kvee4lKqyafiuXui9OWcjdXj5DXu9IGma5gggLKzxNXsBLGApyE8
	 fWhM4uegYt1d22yBPEi4C0TC7aeu7+/dDHUYj9DA1rKzq94PH3qCY6h2ykoDsFknT38e/
	 +0IKjbwxk/R4ofVHPfpWcyDOuUN/U7GK3/3rbcR+LGQwoLL19pDJ7UG5FZgViGLQdrrP+
	 jrGSBH+bBEkZiZ5pG3ikp9Upq0wSSliSuZ16zp+X2Jtu8SVl7NR4aqRedtR3YWl8TtIOm
	 4snu5j6QT3avhlHfDXEJLh6tS0D9BU311xVpCEVdBNadQPyevhRgYUfPjfyTznaD5Iw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mu+Ph23b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A893606A31F
	for <linux-cifs@vger.kernel.org>; Sat,  2 Jan 2027 12:21:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A893606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mu+Ph23b
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b7d5547177so79055767b3.0
        for <linux-cifs@vger.kernel.org>; Sat, 02 Jan 2027 04:21:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798892485; cv=none;
        d=google.com; s=arc-20260327;
        b=Q9UJd9uOu1fiYMFX5ywGZ5sLJo7ZJDpDg/ba88rQJ51fCettjLppQBC+QnbeeQt9Kd
         iVOOq86KeDCQufOhVC7oJ5d0Ey/Z6VhjslqetyZ8nG2H5DFqS3HRnnes7sZfLS9GGAci
         OWFyhGPbjXkW5BtocMc645Vo9IWKcoY9M5K1SQfuV3ZdLVpU7t9eQ7QjndyctJu9dnIb
         UyZ3l+sfVlOLpX/ejtukU3ORilOzcOk86mjZt7vT3RxemR8aQQZQVv9XJ/pAcHPbndeO
         muK3szE6+UUh7NSmQC0vW3qRLUesaQXIux1fh1ZOpUplmm9Ud0R1I1/RPwuVPyqT8gLY
         yk2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yCBt6RGC8ft+vDgYEXIyqbND96m5BJHBGk2garaMHxw=;
        fh=tv4I08imhO2xGpeEN6nwJZZilt1rPElNK/VTpy8soCY=;
        b=Y3CbJuJie3oUhGZM723Dcg860w5H/snXev+M6pMeHaob2AxBKTGxyZQ2iMpWSvRGJd
         1UbvJMBRkNeNyeqU5qAFwyVVhK9VHRiNDmScSC4CCkyM9Apl5nMfssXjTQpJwV2nw1y6
         ZxV+3fzzPhLB175HV3U+4PqCP+YPirsl0oz1zRcxrfK7Amz1B7uUeSyL+81iYnQtbOVh
         TBrXWjqCFslqUGdjsxeLs3JVJI5oLFIYi5FH7BSOpJoT+w7gNpOWzOkq2jVKIfzRSRJ5
         vb189AXBtoUqjLuYXZw7hYf+ODQzOgGVYbsTmdlj/KM9beNrJ+Vm/CnFbPJa6hgGrkn2
         +KaA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798892485; x=1799497285; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yCBt6RGC8ft+vDgYEXIyqbND96m5BJHBGk2garaMHxw=;
        b=Mu+Ph23bRNFIUuBEmw1DjHkKuLMIVHrP5AAuKMgMBG2HtTJZ6CoWIwBTVnyAZshapp
         BAHZ1YSgXCkuNgsIsyzmN8+U248SRzo72tF0nJ6AmKIxHmd2ywsRu7ngCPhPqdPkypxC
         AxCHGE5114tACJbEI7lrVxIzmZzk8JTRrmKzYyFoNyLzl6wAoxYhAhDWsWzdNPlq/b0s
         4Tdhz12h84RH5LLXzoU21cHBXWUgngVqAb2nDBsgzm1Z6n+KJN0+GMYJ5hiZLFNWSpKJ
         UbqOr23FFlA/tNVCdHZcaboSS4D/J64q7HhmsWzKkG2vG1hAlxJBKWepZIE+3pKO7Jqj
         0lFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798892485; x=1799497285;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yCBt6RGC8ft+vDgYEXIyqbND96m5BJHBGk2garaMHxw=;
        b=c3UTr6pl7Omf1RCJZGr3YXpVepWsEpVNTRjOo/yz3KnBODYNRTgdprKbC6xHkHMT/S
         hBQMGvlteHEYFBonbYvMltq3csDc7lSiiJ6vi44azucQKQDWQogpHWk1LwRwaTCi+MUZ
         LzM/bC2XnlQ2SaFQ2PgAe4wQxUPQOSpH4c8vTT3Uz6crezKZVBhnSwdbNI2n6BJTsNZI
         UVB6ANKl+seHMPPBq8Xf49pfBwQGkttAFl8fYlyzoGFp5WCY1HtCguSG8pbLcpWjojQA
         VI/aDdKVyQx/c3VTtT5SBK/ImZUhCAu2cgnZLFdV3TjpjJQ9fn31Hp3PMQG+76SEs4Hh
         Emag==
X-Forwarded-Encrypted: i=1; AL+hErEsKRFuedTvTpbE7dP0xPyjO8rRl+p8sXfWjI5Uf6MHtOtWZfSTMZXxIphzTPnGH5NXmtZyqBmFdHXb@vger.kernel.org
X-Gm-Message-State: AB4q+uHCD5X0Gp+BONBLIuRxPTZFk1/hRvdL8eSbtkDrB7PBFUR+qUK0
	83QxNOdvNiZF9BBYm1SgwN9VgVyXpwUcwvkbVomRfUox4Ta3H24rPM9DNVmyvQ/f+LjbwXbzy2M
	StFFiG5ZCVPRaFXdLjveFsGxY3Au1las=
X-Gm-Gg: AZFdTZdpvGL1Dq/22mc64kMcvyDvUaOQHWXgpqEqGI0QWSdh9lBz10mPXa850xOMx10
	PJ2+KZtUQoQSWADN77f2GB0bSAK+w53xIGS7Ye+Z/CF5ismK8GD9mJP5gFrsJxOIbLlyjgixxG8
	Eg8D/edgXjjz98BtDKAGgiv2KcEWuuA/JcdGkG3THFqiujH65a60HnOwOwo+9TarOwJX8RxzkjN
	P9SYeBfQw7RzUleuuJvMh81v3byvgUXEQgIw2yzgWU6upGGeiiAwXj09R4ZMV4CcyY+xwRtq/PE
	WrROBbnuUG7CcLouf7g5PMlEyRiOFPa2GwZdJxadTIDCJj+fJrqY9Qz+w3O6f2Cn4lufwdvZqT0
	R7aePjvBvxQroAxXFPvBIcjVo85nVr2yIkkPeGV+PDR0WJu2aNrMlp0tDWCH56k6x8/bXuSAJh1
	qgzXgveUpFncHzYgHd1yhEtJGnFkvIKNjV9USIsLIk6PxEAszkT47n0IVmmm1EZl2FVaLb6SztJ
	rzCdDkqDnotYuRv/hKXYQCee3prVN2UfDsCmsrWN/9cN3yoVqJNZlWArnRsxA==
X-Received: by 2002:a05:690c:f93:b0:8b7:e4b3:cf1f with SMTP id
 00721157ae682-8b919363619mr98376307b3.56.1798892485282; Sat, 02 Jan 2027
 04:21:25 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20270102110713.303-2-rani.hod@gmail.com> <2027010200-unable-squander-36ad@gregkh>
 <CAJD4rqEH7QSkzxT7D3ZBawdHV1tL+z5H8zzkP1h5bRJGabMA7g@mail.gmail.com>
In-Reply-To: <CAJD4rqEH7QSkzxT7D3ZBawdHV1tL+z5H8zzkP1h5bRJGabMA7g@mail.gmail.com>
From: Rani Hod <rani.hod@gmail.com>
Date: Sat, 2 Jan 2027 14:20:50 +0200
X-Gm-Features: Aa3M54qULidxliAoXrkiIJ2ZlPru4J5vu3pWu2dY_6MfGDQ1qi9Y5orV29dgJqk
Message-ID: <CAJD4rqFgyzxXp5SaSXRy8ZcYUz0QBXe1oqBpwqCKXk3=oXTHWA@mail.gmail.com>
Subject: Re: [PATCH 6.6.y 6.12.y 6.18.y] ksmbd: close the connection after an
 incomplete send
To: Greg KH <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, Namjae Jeon <linkinjeon@kernel.org>, 
	Steve French <smfrench@gmail.com>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Tom Talpey <tom@talpey.com>, linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

(Resending as plain text, the lists rejected the first one. Sorry.)

On Sat, Jan 2, 2027, Greg KH wrote:
> Please just backport all of the needed changes instead, otherwise you
> just diverged from upstream and future changes will be impossible to
> apply as well.

Understood, please drop this patch.

As far as I can see, 6.18.y needs at least:

  0977715850 ("smb/server: introduce struct ksmbd_transport_write")
  49f6a48586 ("smb/server: use MSG_EOR for async interim response")
  c0632d2010ff ("ksmbd: track delivery of queued TCP writes")
  146c3fc654 ("ksmbd: keep retry timeout clamp bounds constant")

The first three don't apply cleanly, and they touch connection teardown
and the socket callbacks. I don't know ksmbd well enough to vouch for
such a backport.

Namjae, would you consider backporting this to the stable trees? A client
that stops reading for more than 5 seconds can get wrong data in a
successful READ on 6.6.y, 6.12.y and 6.18.y. I have a reproducer for QEMU
and can test patches.

Thanks,
R.


On Sat, Jan 2, 2027 at 2:16=E2=80=AFPM Rani Hod <rani.hod@gmail.com> wrote:
>
> On Sat, Jan 2, 2027, Greg KH wrote:
> > Please just backport all of the needed changes instead, otherwise you
> > just diverged from upstream and future changes will be impossible to
> > apply as well.
>
> Understood, please drop this patch.
>
> As far as I can see, 6.18.y needs at least:
>
>   0977715850 ("smb/server: introduce struct ksmbd_transport_write")
>   49f6a48586 ("smb/server: use MSG_EOR for async interim response")
>   c0632d2010ff ("ksmbd: track delivery of queued TCP writes")
>   146c3fc654 ("ksmbd: keep retry timeout clamp bounds constant")
>
> The first three don't apply cleanly, and they touch connection teardown
> and the socket callbacks. I don't know ksmbd well enough to vouch for
> such a backport.
>
> Namjae, would you consider backporting this to the stable trees? A client
> that stops reading for more than 5 seconds can get wrong data in a
> successful READ on 6.6.y, 6.12.y and 6.18.y. I have a reproducer for QEMU
> and can test patches.
>
> Thanks,
> R.
>
> On Sat, Jan 2, 2027 at 1:27=E2=80=AFPM Greg KH <gregkh@linuxfoundation.or=
g> wrote:
>>
>> On Sat, Jan 02, 2027 at 01:07:14PM +0200, Rani Hod wrote:
>> > If a client doesn't take data for more than 5 seconds
>> > (KSMBD_TCP_SEND_TIMEOUT), for example because the network cable is
>> > unplugged, ksmbd gives up sending. A part of the response can already =
be in
>> > the socket buffer then, but the connection stays in use. When the clie=
nt
>> > reads again, it takes the next response for the rest of the incomplete=
 one.
>> > A READ then returns wrong data, and the client doesn't get an error.
>> >
>> > kernel_sendmsg() only reports the timeout if nothing at all could be s=
ent.
>> > Otherwise it returns the number of bytes sent, and ksmbd doesn't compa=
re it
>> > with the size of the response.
>> >
>> > Treat an incomplete send as an error, and close the connection after a=
ny
>> > failed one before another response can be sent. The client reconnects =
and
>> > repeats its requests.
>> >
>> > This is not a backport. Mainline fixed the problem in v7.4 with commit
>> > c0632d2010ff ("ksmbd: track delivery of queued TCP writes"), which add=
s a
>> > send queue of its own to the TCP transport (about 300 lines) and depen=
ds on
>> > other changes that are not in these trees. It is already in 7.3.y. Thi=
s
>> > patch only does what is needed to keep the stream intact.
>>
>> Please just backport all of the needed changes instead, otherwise you
>> just diverged from upstream and future changes will be impossible to
>> apply as well.
>>
>> thanks,
>>
>> greg k-h
