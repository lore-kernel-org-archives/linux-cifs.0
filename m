Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796105503;
	b=Y8aaDhltUZ/N+WmR5yS7DX1FdyucslkgJqvMlMpmtsHXr53IY0ky0kt/sk28Cv6ii/b9
	 BzOi9ewAuC/kNPrNu1ghhvfqRMXnVS87h7SWWYRI7zuCfqfZbmNvb9vet5pHypj+Lq/iR
	 L1ijZnl6gRLmb7mEwQ2f9MaEjcFaw7pRGPDjE6jA0jmMMM4P75IzR4PbQDtJbiVgg8PK+
	 37ub8SH6Rjztx+gL+A23BwGpIy5PD0HQDHp72ZolsV6JqFHOLSsYT0B0MxpZ8e6nMPT2h
	 CmvX4H1RZZn3Bdv1vWXGDMRJziT/AdKjLnfkSJw1ekEs8awmiSAzoBOsXyV2pmwvYRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796105503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=NNJVwg0GQS1sklPW37CZMdO2/T6jBWQjFSjemBoVjio=;
	b=veBSYxzqQTww9LM3Kz+i6+fSIB5UyR7Kfoox/Jw75G/NeXltbjV0dcGDw0N4QdNJB2A4
	 RtCzIMGdTMWzZDfxz8y0UtnDYF1R6K4Yv7j0hoL+8tj5oc7/Yt+vzn7qnj63wx9snfrOD
	 +Z9fomU4myp5FgoK1TBXtKd4lfLGVPLc0AYAlpdKuCYGKmjrLLp94dMwncnHa+pXTzM6v
	 gM0VgF3AHyQlfyjS4dPi9vQC3ZwCWJBqe8GGiniweqAk98PHv0HayEm222c/bN/qVdG9G
	 mvsaAZ7Fq23fDTfQjSLAsz6ZcTrRMeIjBjHVBwfBA9dbo4c24yHPqLnzPFY2FnhBD/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MXZRFPXa;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A787D606A31A
	for <linux-cifs@vger.kernel.org>; Tue,  1 Dec 2026 06:11:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A787D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MXZRFPXa
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b40f4d4b5dso4918439a91.1
        for <linux-cifs@vger.kernel.org>; Mon, 30 Nov 2026 22:11:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796105502; x=1796710302; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NNJVwg0GQS1sklPW37CZMdO2/T6jBWQjFSjemBoVjio=;
        b=MXZRFPXajcuQNPl0/UYouQIHfRN+lYg4vnqwBSQpqqaj5zES2D43V8AwsmGRXQ4Bza
         aif3MNvNEIwjDHUW/upulkCA4rq80E5Tr9nS6+ZQOf1fUAy0jKT2B/6ae8okpjF83yTG
         dBXbx5rKvCbuBqeQLO9Q5JUaJpSef8CsBnPQEo4wbkkYFvqfJEc3ERpm+BNiW8HTl9xR
         zFsZRtVO0ddQeYnSiSWnp/oZMzpqNONacnIzapZdVAuTz542YB1CIcMYLmSdm3dep/B8
         IWvkgPSuAha/5o7MiG/P42KPBtC2Awehs2lcwkeIEXlXJHsivGs7qWLEgMc/eGUTrmL2
         857g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796105502; x=1796710302;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NNJVwg0GQS1sklPW37CZMdO2/T6jBWQjFSjemBoVjio=;
        b=HScmWMHIYDkqt4fkdAINm3RxQYNhasfbzJuwmH7dMtsEKhe+UQRQN9E4SpvAGS9/JJ
         YM79pD5kdXKHPl66szbzwa3+/tXH3zpM3TNK2775iBAuHxzEBZJkvOy6NI0fHWUntvUR
         HGLeqtmGisrv9ZtZ/YiA9l00ud86stGVPT2FBLMpOso2ad97S9BeGye1QT8cfxi0XbcB
         1eCgylisBd7nfgsAD5PHGUzzPzzPRaQ+hEzCdr6L0wlGlsUeUlfrnG7IGtLTHAftZlYQ
         GVvidGzXZrXgblFmz2hSG3RAlvS7sMcPBpbAFqNeX4PuZu/Z8dGTW1o7FTWDLBUltKLj
         Dohw==
X-Forwarded-Encrypted: i=1; AL+hErHgJ7PoGqIC/aElxHgpRAKFL6S02+ZGyA6ZApG75Urzb2DiYgA+RX+O5ayfvrrH0Hn4TLp9Ppbco4TV@vger.kernel.org
X-Gm-Message-State: APuU4Z8HddeWruAyDK5y/YSqFzPuXDx1ryVWnCIB1rjQ/nLjZUraqSet
	C/1KofEOuywLK+NzsO4Zm64OXYLvaxzxdR0NznWNl8LeYjSrKUZsFjPz
X-Gm-Gg: AZFdTZetI89KcrRCZ5IS0heg4CDj5boMEmd1p3CSDyPKunV9f3Tim+tXKvGnuEGuVEw
	NEpsjb1xlxC5IqELKrYldsENeRNgBlWe7bMGe+Yyl3n3eZUCTGFIVL5AWElDnJ9DeoYHyzusE0q
	NN6Ggwa+wGRlg+8prtfvi9nuM3xWAswIxMKwmDozrA7ttYTPfzGAG/GWcTH17pMR5FL6J1cpCjn
	xUxHbmVYx1dQineJDj3CuzRZk+sezJAQMEMtKix9EUZNtWQV4XZIm33oQmOp8ae/Fw55B7NgBth
	d5nLyRDUfsUk247IqUxi27u/ZMSsg+JqHALuOM5RIMBYvoBEROy5Rx2Zwv5ob0SvDQmG70GucO2
	KzOqU39f46KmsRb+I26uHb8nzT5U5dwMdh1ZogcaigAGYZPN/DQ/givXYuphYnbJl46YO2a+o81
	aLpyNnxlV5fUHNQlHb32cNvO/1vD7vXhdcnhPiJ8R/JFDtHDzP9STgUe18OsSLrVfdHP8OgV1jF
	TvMYH+OVaxy+xPohaCzx/Wh/kMi87ql3UVfGSzs+8frAbnP6cf59+lnBapVTf2Ogw3Ukt3piHr8
	ntgr9l2Nm3pm0O309XKssOfL5pzOT6rMz1Z/ju+0ZH4PXp1K+jHzKxmePcSr/DKcYD+9yoeKt+l
	N/yvgR+c7AzVzzg==
X-Received: by 2002:a17:90b:5289:b0:3ac:c005:cf07 with SMTP id 98e67ed59e1d1-3b41c92c416mr36969219a91.42.1796105501989;
        Mon, 30 Nov 2026 22:11:41 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([2001:df6:11c0:e720::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm57868064a91.3.2026.11.30.22.11.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:11:41 -0800 (PST)
From: Qican Ma <goonsomeway@gmail.com>
To: metze@samba.org
Cc: linkinjeon@kernel.org, pc@manguebit.org, sfrench@samba.org,
 linux-cifs@vger.kernel.org
Subject: Re: [PATCH v3] smb: client: protect server->smbd_conn with RCU and
 refcounting
Date: Tue, 01 Dec 2026 14:11:34 +0800
Message-ID: <179610549481.79089.15077554643893651374@gmail.com>
In-Reply-To: <eee2f3e6-029c-46d0-9481-78f175b1f5a1@samba.org>
References: <179570959875.92741.4311009098248753929@gmail.com>
 <eee2f3e6-029c-46d0-9481-78f175b1f5a1@samba.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Stefan,

Thanks for the heads-up, and good to know this is already covered.

Your series looks clearly preferable: it is tested on real RDMA hardware,
covers the smb3_negotiate_[rw]size() zero-limit/NULL dereference that I
had not addressed, and avoids the extra synchronization complexity in
smbd_destroy(). Please consider my patch withdrawn in favor of your
series; I will hold off and review your patches once posted.

Thanks,
Qican Ma
