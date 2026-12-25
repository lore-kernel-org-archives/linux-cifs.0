Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216357;
	b=bW8Fav2SH74DT0okeE+tlCVjiQS8qPPHe3r9fHnWajhjNSWpq2MsAud/cD1wB9oml5fr
	 ErbXvgQ3gFH97IKMNtuQvCy+9IdAhOom+738UBGBN38fzhlQOU++r6FBXjW9qa3B/G/MW
	 mTTk2Qlq7Ib9hC+YaSyv/tZJTrhkMMdC6PHfVvoParjXTFHfw5LxEIJgVHen3v/mJlf+A
	 8IM5UmopKboz1KanbCt6VCg+dcIOzMRSgUluOd0MacjH/JNKtT/+fNasZxpmy4dCezVQ8
	 y/dzddYP8Hgi8Am1fRjOAosmqGYMnDFSLhw8izmhGNJe8qPtbNAr53e3L5m+vScrFsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:Content-Type:Mime-Version:Subject:In-Reply-To:
	 Date:Cc:Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=blgVb2ieCZ12K6xkLQ2TY8CXO267VCfYKecb1fJDU3E=;
	b=vNt1ms4UuKRVsvDenTlxYGavDY6L+Y6+lcYcJdgRdDghwECd0wgXkuHXRDzclFhBfS4t
	 t0XrLZdmuKNzfojWeZ4GbZxPgToOPfnvFKeWWUVxBHyIvNRDUOdG91nlKFDnVrPNdfmey
	 eCpenO4SUhAAVcT5os98HrhbWHKgzpSGOciAh0EQipltHDS1of6tyf/qse2EsLw/leT5o
	 pKlu6ncGZniy2bR36mN6hH6vwfLqwHRMyfl/BeLmtyykfjIHE7IU8jaLmku7UBYLaVf05
	 QKG0h0IgZj8Jl1c83ssuu5sVneuiWsZC3nVg/Yhhbx2Ga2FCFd63C40864VvHM/+o2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FRlj9Eyc;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE754606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 16:32:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE754606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FRlj9Eyc
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4f14dee8137so981202f8f.0
        for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 08:32:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798216355; x=1798821155; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:subject:mime-version:content-type:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=blgVb2ieCZ12K6xkLQ2TY8CXO267VCfYKecb1fJDU3E=;
        b=FRlj9Eyckrhr9NT+N8raVrQsNCl67WxvuGJ0SNKhs0NE1y8x4vqJt8h+9ZBoe76z1B
         LImH4k+Mb2jFGceVSIWct9z63uhnP2b0ZKsIoNPK6GtqnbM0bbBNzPxibo1k353cuvmO
         bO1EvsvjFXo0cZOr9lqz2gfkSDv7GiWl50j8NHhThmO1bLWKhn7d2VD4Y7ghFy4fw/su
         DMYEmlFDHLMqfrWdHY6T3quliUakluxwmh06ku3dz0CC3R+4wznAGRS2UStX6z6rxqBC
         QfW2lnVUiNLqDjtJOA5/gXfwNgNr4LUnohj46vldc+GMZoGb1b9pLJh6n2R5muErTaFu
         iIRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798216355; x=1798821155;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:subject:mime-version:content-type:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=blgVb2ieCZ12K6xkLQ2TY8CXO267VCfYKecb1fJDU3E=;
        b=V92c9Ubav1h7XPC0FxugHZqHR77EPAb6d12skw382R2dbTKMQi+E1hJsFdBj7ZZMOf
         y+jt53GVxdOMjm50PNNCrn0rMbZRrUglGmwPfMrzEBhZHxGJJrEeR0JT8JdVz3mx/pFS
         SgwLVoeuSxUbtz+tRth3ylWXaluFXS15rPHdLsavl5pu2dNRHcPVfR6OO8z556YqBOt0
         8z4bDNfZ9FcDH3gCeWqdwX5UVSKJLAtt9XKoCw0E053Q3sGKP//54XdlLqOEh4pj/AKd
         iYMzD6PbbNM/iZIl+YutKN9BrAyL5tjm9MDxUk8p0lCor1htcthRH/A2gnKNLOPWwiM2
         kMsw==
X-Gm-Message-State: AB4q+uHjR/nJaCcHQ5ncDgJcZoaAgYH3/a5vMN05MOVXNdskfOd7C71X
	AnZK4obt8jbGFvioFYdhuogbxKjbcwOvV85hDj8ofA8vWeCHr8jwSGaO
X-Gm-Gg: AZFdTZcMiPPzSA9OekOh9nw4MuQ+4JDl+uoLFwGljWMoSrk7N3uQUWh1qI293xXCWrQ
	vZXegZW9AaWjfu8NW4QGUwtU/sYSExXachr8uXh6wzyznAtEM+5yVKYx3lYRR7ov0AYgGeWw8oO
	61WMQf7yljVnHcGReaS/baz57BpI52XkXlwYreRpE5AMoWRDV7JimNm78/nsGnWfrBTIGFc5e7I
	4tSiXDjLJJmjuLVJ+9dl81GC+Ir90ZiDca4FroSEnNjHqhwqNuWM8bWIW7BPJ0Mqf1l7Vhk/xfX
	Jd3K2Sq1dd7Hvfd59mCWmx8pLcEJuXPaYrKYZCl4jQMiXCozY54t59ENCilWPnbmuub6/xFzsJd
	0rafINfajWz3vaWtLPk2mHtKQ4P332KnzeuaEYgHuzPtVhQ+M3tC4fPLemPywQoqcJwN++2YWhJ
	oHt0K0Qi+nXCIK66QvsdWbvL0AoE9jBZD4wVR6BHTpRAWzUB1nB2KVYS1bjjGiabuE2TlBUizCP
	p1sgCCO8ai1/xy88gu7iMSRwO9iB1lICAR7s1lT5G+40Shi7KEEpZUboULbuP8+B98EdcACWCDO
	kvu9YdDQ+l5aq3+beORAtTeX+jAP6iT7hiKNqO65aUScbdSfx9czM9uEv63gintMeoMcmM+RWAx
	ksqJUZdkjaC3Uf9/HrKiLP9kDkLRWHP51W1RFXm/wwInFwI/EdrgOBI8=
X-Received: by 2002:a05:6000:2c02:b0:4f1:502b:4ece with SMTP id ffacd0b85a97d-4f1502b4f3dmr8906298f8f.56.1798216355129;
        Fri, 25 Dec 2026 08:32:35 -0800 (PST)
Received: from smtpclient.apple (athedsl-4450069.home.otenet.gr. [79.129.215.5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a372csm19011129f8f.16.2026.12.25.08.32.33
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 25 Dec 2026 08:32:34 -0800 (PST)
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
Subject: Re: [PATCH v9 2/3] ksmbd: parse SMB2 CREATE contexts in a single pass
In-Reply-To: <20261225141750.55994-2-linkinjeon@kernel.org>
Date: Fri, 25 Dec 2026 18:32:23 +0200
Cc: linux-cifs@vger.kernel.org,
 senozhatsky@chromium.org,
 tom@talpey.com,
 atteh.mailbox@gmail.com,
 chenxiaosong@chenxiaosong.com,
 chenxiaosong@kylinos.cn,
 icb@fastmail.org,
 wangzhaolong633@gmail.com
Content-Transfer-Encoding: 7bit
Message-Id: <4EFBD4D6-B1F8-4BB6-810F-F1D65EBFA95D@gmail.com>
References: <20261225141750.55994-1-linkinjeon@kernel.org>
 <20261225141750.55994-2-linkinjeon@kernel.org>
To: Namjae Jeon <linkinjeon@kernel.org>
X-Mailer: Apple Mail (2.3864.700.51.1.1)

Hi Namjae!

I tested 2/3 as part of the v9 series on 63882ae6933, with durable handles
and leases enabled. Each step of the series builds with W=1 without
warnings. smb2.create, smb2.lease, smb2.durable-open and
smb2.durable-v2-open show no new failures compared to the same tree without
the series.

Tested-by: Michail Andreas Michalopoulos <mike.michalo@gmail.com>

Best,
Michalis
