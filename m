Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796125622;
	b=kU9YUdpz6crMAiG59zL2BhoIMdBTZbPZaI2fMRe+ZwehRc2HI3QdooMhdKzqGMaH2eie
	 IEvH4/qsqGI5zYONpjc28aZBkr2Roe33a/YF79IsxkWqUoXOAZSzcCJj2QYF80gxGCcyr
	 xaOcxTQ5qdgrE7RWxUKMTDaYHCczWxiVTh9y6Uo5+akpp4WV+4Bh99HBtfektiNXe+1R6
	 apzymSJXyAg6NOkVJXLKpckky3dDKFCEAnA9LvwMxJQnOCOdldsNeergn5/+sgMg/ZjqC
	 ZqBiXX92UrxdDr2roiLx63Gk67ACjSV1jy/AKTzw0LHSOgB/NjkVUXTaJNYG+A9l2fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125622;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=endlUP7U+bZX4m+VS1SNS+Yar1EFIaraA0hygnDJjvQ=;
	b=NffgS4KYbcGVQNFvoQogL6veP9O4AbIVdwpiQ2amDJDR3WUYhv6Jc1WvKtapf+Txqu1n
	 CNqpgDhZuJVOL9CftsobbEI2z0UXKcNS322/ZGWKETuGtocJCWQVQLc3ndR6zPX3QIDiO
	 nLzFbr6t68uKsLzHwTzBrWBWsBeI3+l9JFmGGvjV33bHxNamMjTq8VVkpeMowqAI1ap28
	 T1ymB5Tw64OKSWlh/qlPVeO4Zy7Qz/8XJFDOxSACM8UPcKJrJyedZHTbOgUc24gAd43DD
	 VRuRDlbrs9sz7rhyMHRvcKnkp0r+sgnLGu2hmvM6wkYrvHUdXBMWBcpQ+sXqMIayrrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=Lw0Vk2Vr;
	arc=none smtp.remote-ip=91.218.175.193
Received: from mta0.migadu.com (out-193.mta0.migadu.com [91.218.175.193])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 741AB606A31A
	for <linux-cifs@vger.kernel.org>; Tue,  1 Dec 2026 11:46:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 741AB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=Lw0Vk2Vr
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=MShktbLliymW+Vz1uv5r51NptIuLil/YXHUtczOj82o=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796125617; v=1; x=1796730417;
 b=Lw0Vk2Vri8bQMfemGe/fO/Bm1iI8SY5+ye2mD+WoJB1MBCUlFWXZdf4oX2rnXIFVyksxP+I1
 w0hbiI9SYq9XBFL7jR6Xvyn2pV3KxlDo3Zogq2EHVbzG93A6jhyXhWUcaaT7S7TX/eal/Vshca5
 fpUn+iDlRUv6nGbFmC4TlNsLrj9AkDI+9wTrc/jO4HrMU8HBr2xlEU+mOk9ABnrQJbHHnw6Cxq9
 w141I7JuPHYe4fMrLqtBFS9ZX5CrvcrtkFRdUs6U64ShX2xtu17//cOtT3oYWpEVrjmSReudyaN
 XQOGebWk4lxXo2JhhjK8wtEYQDdRCxsss9uDEjDBIhLDA==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a193d4f1c12bead0;
	Tue, 01 Dec 2026 11:46:57 +0000
X-Mizu-Trace-ID: a193d4f1c12bead0
X-Migadu-Flow: FLOW_OUT
Message-ID: <cd414cef-2cf6-4881-b2f2-95b7281f4cd3@chenxiaosong.com>
Date: Tue, 1 Dec 2026 19:46:51 +0800
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] ksmbd-tools: add the "server request workqueue" option
To: Huiwen He <huiwen.he@linux.dev>, linux-cifs@vger.kernel.org
Cc: linkinjeon@kernel.org, stefan.chulski@broadcom.com
References: <20261201103834.2280954-1-huiwen.he@linux.dev>
Content-Language: en-US
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
In-Reply-To: <20261201103834.2280954-1-huiwen.he@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Tested-by: ChenXiaoSong <chenxiaosong@kylinos.cn>
Reviewed-by: ChenXiaoSong <chenxiaosong@kylinos.cn>

On 12/1/26 18:38, Huiwen He wrote:
> From: Huiwen He <hehuiwen@kylinos.cn>
> 
> Let administrators select the kernel workqueue for incoming SMB
> requests through ksmbd.conf. The global option accepts "percpu"
> (the default) or "unbound" and takes effect at server startup.
> Fall back to per-CPU for unrecognized values so a typo does not
> prevent mountd or other tools from loading the configuration.
> 
> Pass the selected mode to the kernel in the last reserved byte
> of the startup request.
> 
> Signed-off-by: Huiwen He <hehuiwen@kylinos.cn>
> ---
> Changes in v2:
> - Fall back to per-CPU for unrecognized values so ksmbd.adduser can
>    still load ksmbd.conf, as reported by ChenXiaoSong.
> 
>   include/linux/ksmbd_server.h |  8 +++++++-
>   include/tools.h              |  1 +
>   ksmbd.conf.5.in              | 10 ++++++++++
>   ksmbd.conf.example           |  1 +
>   mountd/ipc.c                 |  1 +
>   tools/config_parser.c        |  9 +++++++++
>   6 files changed, 29 insertions(+), 1 deletion(-)

-- 
ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Chinese Homepage: https://chenxiaosong.com
English Homepage: https://chenxiaosong.com/en

