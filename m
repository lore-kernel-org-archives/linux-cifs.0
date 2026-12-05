Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796502240;
	b=Ui/fnV/jOuVcPqMac8d9RuChHSI5OLhd9RFiQcQ1v7J4v1FCe2XOCV1xNE9WPkKRv/ZI
	 JiDRUZ+FE53EdUkRsfL/Jkv62hqlwi2AubvgHTIii6mBQcEs/vdKjZhvGlMkl5t1YO7Oe
	 PEUmf9Tyoy0+jYkjtT7Ms1wlQXy6LG9owbdKNu0u7teJbT+K7CDlzIBzVT7xYX+lkIP2A
	 rU9D/Kc/5j7ny0KOwlxKOkLCK4a9TtwmkyJzagEwymqAVRGdwwAF8KyUU02hKFYqM9pro
	 lUUmv8ACq2owguIyHyxVSaIvT1PIKY8nfQGIli3/H8NJR8uobmbul9WWm5bsUSQXtfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796502240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=9Z/R+dmqOFUVHzHhXpnGGcyoKy5HoZvfchn+hHUNexY=;
	b=a+7yzGGibK9sgfwFdPPtcFV5w4XHITe6QsBLDn68xTSw5nUm61r6halCKrb3vC0p1bVS
	 sZS3DOdukGQJypheN1/Rnbxs++Cv5d4Tov39iBVzq7G9cGwWJMJLvr1n95Xb7H8W4UX+s
	 Lub+l3pbEXXckRVYnkkuYXPRM6GxMdcRxqspYcAzPUEmzXkdngEwbHTnNEN+gz/39sBn6
	 4yc1B3tNJglSk3EDNyw+ydUkny7roBlmq7E7jprhpG1cQHlT1hBximb+DRwa0ZaDDZwDT
	 aNLrF7OTw6LYNtFIj+Ju4ltr0aEz9AKU8clVXkXm7b499fkWGqaTGuh7eA11enjBQKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b="KpVi/btP";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CB6E606A31F
	for <linux-cifs@vger.kernel.org>; Sat,  5 Dec 2026 20:23:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CB6E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=KpVi/btP
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso2484775a12.1
        for <linux-cifs@vger.kernel.org>; Sat, 05 Dec 2026 12:23:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796502238; cv=none;
        d=google.com; s=arc-20260327;
        b=ONQGIHLjvvLokOIUfGrWzI3uY1JkrhW798OkM8NOCN2dw+Pa9O05mhNxGZmkalgu2M
         gNnmLaQFjxwDa2mWJDaTk0/CgJpLhm40Zvrx24x6Vu7b4JI+alZOEUM1vgUFfgS3RbQL
         zK+al+4ntJmIUFmYK30qkDdoI5zI/7nfmKhDYFJze2H6V5peckzFTCMkgVonT8CuaMRK
         C9Xt1DxlFDfBAN6d8EqDSJx2SSZJjWqYFuShIXJV/U1R6MbA133AO55XrGVYxcsdhXA6
         rPlgCRC5FG5RGQH6IrKk9T5p3dfEJD6uqBTRKfZbxK2t+Rgrv+0INXpnPJL+VUan+SJP
         Qe6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9Z/R+dmqOFUVHzHhXpnGGcyoKy5HoZvfchn+hHUNexY=;
        fh=ASLgEOWJGGm54yl/W5u/Jif+denNLG/FwI6dlS6XZkM=;
        b=TL/d8YEF+gedQdRz9wK3FfaQlzvMDwOMhbS0mD2HBmo+4MtnTx5nBU/kxfyUbmS+wS
         VrwikpOnU8LMBpn/TntwfjbUqoSXwHmH9jCreycHR5EkN/vYu+0FGA0FAIhxd+wDU++y
         yQkGZxKhgLwFG5P5on/uQZnF6Zzhb3HQHwqgmHkg+3zl1VO6yMgnw/axmwRkchtsAXXZ
         HeuqwkNnyZxsFmFv6b3UHREx3+6ZJI9qwWoWHI1Wprp7ex0pTpP25QGUWC03A4/pw/Q8
         JnN1k1QrTdD4Zdoohe65U2Q70OiZdMryXwn/Ve9Be0K4yPU1bQxyoxcNpSDUCa0flfzI
         vw7w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796502238; x=1797107038; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9Z/R+dmqOFUVHzHhXpnGGcyoKy5HoZvfchn+hHUNexY=;
        b=KpVi/btPq45EUw6yjVEmKiWETsTIikaiypu5KRxWfDwaX3TF+ADvfZw4VvwrzmXOZM
         w/h8w6vw4amg0M1Obmmlxctnh8clt8Qi9ds/+uOoUXtAvjGeVdVtuEEI0zGH/TdQBTfA
         egNLGqOIhDk5O0jWm0RyXT5UWA3jTjBNT4VvA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796502238; x=1797107038;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Z/R+dmqOFUVHzHhXpnGGcyoKy5HoZvfchn+hHUNexY=;
        b=kD1HSaFDyCNoos7Wx00bSgr97uMxJP2p5XOG5XB97EVl0EtJ4S10D1qGPqoQQw5vYf
         TmmCyfO1+0Ml9nMV20hKGfH+biue3VTvPtsDfhJHk55cv9hmTKoDz/WjXQiJ096rgpPZ
         5zAcyp4YFu120Km68uDMfsfqqWWwn+d045XuIz0o4w2zFHI660+LZKZ4CC5P8xwc6Zy8
         UvdDvQT8XYnPFZvg/gx+5QEO4aTyt6MqauElNdFAMYIKjBFi6JtPG5SClI2UJoyuC3Sm
         7iny/9ulpX+CnZlXTrQKh6IxmB5MvO8Hkh0nT7w6HA5pW480TvYXRuhUWljwp+tWxYVy
         cYFQ==
X-Gm-Message-State: AB4q+uG27V99WPljc33RwGW12+K+wiil/GBRdAo5acXb34vgweOdig9U
	b409iqC4hqLoi7S9QB+n5VOLeHoHKWzOHImdFheD8NemDsh7H4zYmo0O9eFquAhcjiz4Aku0pCz
	H43OwyANR5FFt4m3QUSnnSn6uH+qsZ22nQwLHWnGHbhtzq4iq8dpHNpBYG+5O
X-Gm-Gg: AZFdTZeixW5Ssw1OFD+H1/FFvjGleNpn3E/t3A5f1a9982+TomhURMViHJE+6N3slHq
	RQ4U0syPfAxtWBplSJr//b5aA96nHdxdOsNdKdJ13PC6ZAA2qD1ItziyInltdWegkF+Gd/VdpkP
	mROkItZ3GFJ/yBht3H5UsVAfWSbM3Li39VByh/S+cSHkxBikpR30Kmf72qP1hCSp6Oh09Vv8Jm7
	oD99tPuxC0Cn/DdWtTAdEOH5YjElQuKaL4wUCmZ3f4c9xYEUnaBdpL3YQ8uJJC1q7icJG9w3oS+
	lyfFxoPdnsRJ1xlNNd1EQ659Y12Vqd7jrq0+pi+xJwB9zzciyXzWsr32tVWdR5zCVdjRqARg2og
	/dw/yYgxB36YkrGzSpBN0OMQoW7G0mSLSMBDCe0vDe7FS/hJoWw0sNHr2D0kvXniklErKgWGABc
	Ftlu1EbIr4V1BkrV7rt6wXDGvu9UjqbmM3VC0Bw9Asx202OMsgLgkuXlc=
X-Received: by 2002:a05:6402:5d4:b0:6bb:1309:f0b6 with SMTP id
 4fb4d7f45d1cf-6bcc04e5214mr3633515a12.1.1796502238003; Sat, 05 Dec 2026
 12:23:58 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <ksmbd-match-pattern-overread.20261205@iiitd.ac.in>
 <20261205101738.229603-1-piyus@iiitd.ac.in> <CAKYAXd8YjBiFo9=9gZw1U37Lci7yi0BC1yiqA8AtSy73nR_MMQ@mail.gmail.com>
In-Reply-To: <CAKYAXd8YjBiFo9=9gZw1U37Lci7yi0BC1yiqA8AtSy73nR_MMQ@mail.gmail.com>
From: Piyus Kedia <piyus@iiitd.ac.in>
Date: Sun, 6 Dec 2026 01:53:46 +0530
X-Gm-Features: Aa3M54p4o-0rMTXradXSkEvSRm0sgp211uAh1zeqG4biqFRpaAQHnlQAFERefJ4
Message-ID: <CADq=QSxdAeMuR6YEwskFtpvfaL+avyGC7_QdkELWP==P-ncSZA@mail.gmail.com>
Subject: Re: [PATCH] ksmbd: do not read past a directory entry name in __query_dir()
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: linux-cifs@vger.kernel.org, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Tom Talpey <tom@talpey.com>, ChenXiaoSong <chenxiaosong@chenxiaosong.com>, 
	linux-kernel@vger.kernel.org, Kapil Vaswani <kapil@presceralabs.ai>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Namjae,

Sorry, somehow the patch also went out as a reply to this thread. We
have submitted another patch with the fix you suggested and have also
tested it. In particular, we removed additional allocation and copy.
We reused the bound information already available in the code. Please
take a look.

https://lore.kernel.org/all/20261205195745.508424-1-piyus@iiitd.ac.in/

Thanks,
Piyus

On Sat, Dec 5, 2026 at 6:11=E2=80=AFPM Namjae Jeon <linkinjeon@kernel.org> =
wrote:
>
> > @@ -6832,6 +6833,16 @@ static bool __query_dir(struct dir_context *ctx,=
 const char *name, int namlen,
> >         priv    =3D buf->private;
> >         d_info  =3D priv->d_info;
> >
> > +       /*
> > +        * The filesystem need not NUL-terminate name, and the checks b=
elow
> > +        * read it as a string: give them a terminated copy.
> > +        */
> > +       if (namlen >=3D PATH_MAX)
> > +               return true;
> > +       memcpy(priv->name_buf, name, namlen);
>  Could we make the veto check use namlen and check the name directly?
> That would avoid copying overhead.
>
> > +       priv->name_buf[namlen] =3D '\0';
> > +       name =3D priv->name_buf;
