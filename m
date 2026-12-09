Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796796448;
	b=07vVNZEBZr3lXUFiAjJQq7YJGWLAclo7qJkj+GYdERTcqU/w8nFNLLh7+lw7TNDixFL/
	 csBUJItUYQdK4w8GkCBPdN/4EPnNJij0gGMiKbrYSNgf9WJAuY8k0US7VofMQGFXeKDWD
	 uncb+cjuDskn7UjiiAzKURTub0vJ92Ba6cbNrVxFVETceiKOtgIJMtAQcAOSxCHZy2HmL
	 U7UFbMU+/oMGMXK8bB1afpoRcvSkhynAcOsnS99Em1kslH4NVumoGX2bf5sPgDvK/WJb0
	 hx3Ty40dEgOojt+T1VCTCuASHWfX7AFJ2Bt8pB7EYmN2WndrzizCFMHCk5rkjK8gJRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796796448;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=gu238LkMK4iq4q0JPCNMuRM5TaoXu/I408+cguH8i+0=;
	b=m+Lu2J2+/XAMqFzhiqhY0nWIOWohDXEGxlmTFJyRVCoWV//wagRzL0cOD5oMPZi91AXV
	 YxZkbDQhA2r/T5BJGtpzMsG+xaZdoq/u3osU8zE7a/xSO1bzd4c009HPUSsRSmuWQJ7U2
	 h5MwL5CUUlKdBkyu9pQvLYVD9t1F7QWjJKNplHcb+i1LH2kVEaVvUzdRDNaHYngKJS48D
	 hMlL8OIxmHjv42Fph+yyRD3B4E02nKw3Z4tAMnVi9+wQtYykD6QP+UyUJbFKca6J1AuR7
	 Ni5COwXgviuirFxsUBMpzocQg4zYOwgMvUBKKPstYvu7oE51bj0jrnz/qL+etOziARQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=lhv0NMGh;
	arc=none smtp.remote-ip=95.215.58.14
Received: from mta1.migadu.com (out-14.mta1.migadu.com [95.215.58.14])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F822606A32D
	for <linux-cifs@vger.kernel.org>; Wed,  9 Dec 2026 06:07:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F822606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=lhv0NMGh
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=IztsizVvvXOZ6DrP7JxXUmybpXR05TdJEM2cKUEiadc=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796796445; v=1; x=1797401245;
 b=lhv0NMGhGeT3iRC7HsQet9HQ9Jbry3uDVbDCUDLsvg2+ZKlfJdnSasEO5NSVOg6L8u5OyEH4
 /RI83gjR8oSm4tOlTEgpCQEznWt4UQbVDe3ATHVd49CkUnfpN0b41V6N5TmBvxKE720JuGiwc4Q
 TUBTa9nkoyIeVUnRIfM4u3SZ9dr18j2CmLg8ujx3uD6yx5iWTQoC0CxiIy4Ne1Y0hwFmET50yM9
 dM1g/cpN5Z96g06W2eoao0mBGPfoy4Nj5WmWdTckp78J9vWDia0ZzndONKQ0Vqu+J81J38SGwaK
 tbgcDxwfzvlscV5S8ivhkQWGkBIoajkoWmPLkrxrs560A==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5001d398e300016b;
	Wed, 09 Dec 2026 06:07:24 +0000
X-Mizu-Trace-ID: 5001d398e300016b
X-Migadu-Flow: FLOW_OUT
Message-ID: <9159fcc2-ff7a-4429-8b3e-1ff5fb41ff70@chenxiaosong.com>
Date: Wed, 9 Dec 2026 14:07:20 +0800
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
Subject: Re: [PATCH v5] ksmbd: build a response when the connection state
 stops a request
To: andreas@aclaesson.com, Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey
 <tom@talpey.com>, Ian Bridges <icb@fastmail.org>, linux-cifs@vger.kernel.org
References: <20261208-ksmbd-conn-state-rsp-v5-1-4772b740f4c3@aclaesson.com>
Content-Language: en-US
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
In-Reply-To: <20261208-ksmbd-conn-state-rsp-v5-1-4772b740f4c3@aclaesson.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

There is no need to add the Assisted-by tag for now:
https://lore.kernel.org/lkml/20261013121501.3738437-1-sashal@kernel.org/

On 12/9/26 05:33, Andreas Claesson via B4 Relay wrote:
> Fixes: e2b76ab8b5c9 ("ksmbd: add support for read compound")
> Assisted-by:Claude:claude-mythos-5-2
> Signed-off-by: Andreas Claesson<andreas@aclaesson.com>

-- 
ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Chinese Homepage: https://chenxiaosong.com
English Homepage: https://chenxiaosong.com/en

