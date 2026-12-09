Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800556;
	b=x1JY3758b5qA4ZDClFCRCDbDdEVOS8rApnVfRgIqXG9Wv15/XKr1YOdiEvMwnXMJWSws
	 sfcrb5Wf9gJVpPvMGWonmDNhrRXD+6Z0sS6AVCbmLG3FfVnfSksZcZvESoAGu11Fsd3yi
	 8UR/2P8q0pYEiVl5KfpEdh5HNN2W+DxzjzKgeaSfHWISZjfBqX4yTRUJ2PkRE8Q/IQlLo
	 TQYLppxSHfZdJ9CjUzXi4fLrNcsjCz3/P03K8EkeN1S6BbxwdaZyEd3hAFwJVC/v4bzNE
	 2eQPvRvbfljVEOH1UhdB/X6nyAPjBsJB2bOpR+4b+WrNndidT2sm3eBDF5DjyKhhXtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800556;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=IDeLCa2saSMVOmALObIilMH+e3e6P3x5FUyYswuJErQ=;
	b=J+TAftl1ZvYqvvByhHziAC8Z/C4UvzQHVkUVhkq++TZ7MwxDQxW2vMOOFx0BfGCgrXXc
	 3AVtv1jwvnnddvxNLI20pJGLGNby0YJwtWdy5GlG+P+T4cROWRB2t50SsUrf+PA3V1a5n
	 LKJ6ll7g3AykZDFhFDyvMJ44t2vH9PxB8oW6PAGK2bD7V6J3/HBJI5bf9DHSCTEn7dzsP
	 pOoyqFOfXVycZP7Typ6Bh0BHZxD+QSOBo07F+Jcgq7WhscscJwciEp7Lnt/ztBOiUSexM
	 rWIYiq99B0B2/9E/NzZvBgSxlbn+bvH89HkiUSGGLhg2iHO4dhxHhMjkyJdQ6SliNrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=lkhHcj+A;
	arc=none smtp.remote-ip=91.218.175.114
Received: from mta0.migadu.com (out-114.mta0.migadu.com [91.218.175.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4D12606A31D
	for <linux-cifs@vger.kernel.org>; Wed,  9 Dec 2026 07:15:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4D12606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=lkhHcj+A
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=eOeRZ2KzXPxVXH5kx4Ww1dbt7f+myvL8lFbLgBFoR+c=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796800552; v=1; x=1797405352;
 b=lkhHcj+A1KSM6e29sCPdeOCjKj7v3we80+Q8Kp8obM5tQqiiL2h4grjZ8kJjqCY6HC8oOzmC
 qNQhAAEOAFwDszB6+7bXRPGTeQgsOsbDeh8nvR14vN6UcFPsXKORfx4Zi7Hx66zUDckzyxeK7Cg
 nxWAqG0XqwqdpYsywtSc7liEUcThLY/4CsM9oXmE9eGd5ZjuKlkyTglzFwP0Cy09/+h6YWnqvGM
 bfuFgZUajUxtvrVWPfKowEkh+erI/bNrdKfQeP1iZVIq7xnYHRMZMO1rC+U9SRFDA65ErHBfP5/
 anJuZCbHbFBAadQSDuBtAEX1Y/519cNmO0FojLUXEKK2w==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2413e7c78e32b5bc;
	Wed, 09 Dec 2026 07:15:52 +0000
X-Mizu-Trace-ID: 2413e7c78e32b5bc
X-Migadu-Flow: FLOW_OUT
Message-ID: <d5bcfe23-b5df-4c6a-a145-1fc25b97e9f4@chenxiaosong.com>
Date: Wed, 9 Dec 2026 15:15:47 +0800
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
Subject: Re: [PATCH v2 0/3] ksmbd: use smaller reply buffers for metadata
 operations
To: Huiwen He <huiwen.he@linux.dev>, linkinjeon@kernel.org
Cc: linux-cifs@vger.kernel.org, senozhatsky@chromium.org, tom@talpey.com
References: <20261209070135.4131681-1-huiwen.he@linux.dev>
Content-Language: en-US
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
In-Reply-To: <20261209070135.4131681-1-huiwen.he@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Reviewed-by: ChenXiaoSong <chenxiaosong@kylinos.cn>

On 12/9/26 15:01, Huiwen He wrote:
> From: Huiwen He <hehuiwen@kylinos.cn>
> 
> This series reduces reply buffer allocations for common SMB metadata
> operations.
> 
> Since v1 [1], patch 3 also caps the space reserved for POSIX query data
> in compound replies at the client's OutputBufferLength, as suggested by
> ChenXiaoSong.
> 
> [1] https://lore.kernel.org/linux-cifs/20261208070059.3814645-1-huiwen.he@linux.dev/
> 
> Thanks,
> Huiwen
> 
> Huiwen He (3):
>    ksmbd: return long pathnames in standalone POSIX file queries
>    ksmbd: shrink reply buffers for CREATE, SET_INFO and CLOSE compounds
>    ksmbd: shrink reply buffers for FILE_ALL_INFORMATION and POSIX queries
> 
>   fs/smb/server/smb2pdu.c | 208 ++++++++++++++++++++++++++++++++--------
>   1 file changed, 168 insertions(+), 40 deletions(-)
> 
> 
> base-commit: 43dc36660aff09d415b2949d3498c94763798b21

-- 
ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Chinese Homepage: https://chenxiaosong.com
English Homepage: https://chenxiaosong.com/en

