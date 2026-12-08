Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737902;
	b=L5bnSLUxdLxVKXlHIvne3g/Btj1q+1xT5aVYwnhyNxqU43N3nSVPmzvd/xbCNewfGJxt
	 J9S+UhJJmRkrGZZHh+MawvGCEQKTOSG2aWYBUHFDZLeKivmZfbRAWvJ9NLrilo4iAz9ma
	 g+K4bXyvTKgaKsJyxEjnL3HM/rnxoV03mIBya01is08J+CO0y5p0dpJ0ECUs3Frl7mOqM
	 gsNmC1cbalOoRNDtSb/1Uq/+NrfDAzuzTzA712CRdJQhT4+//bwSD4DBGJ8JCiDC2MEYZ
	 XvVv+LaQra2UzLjgUZaTx2O3DOy1DT6h9DfxDfA2Jq05932A0yuaKDQspLnkeQAQwEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737902;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=NBuc0oay1u6maQG3IUhr2hMfpw1OuijPlWCjX3yNsbA=;
	b=Zk+GSxL2blfOM5bTpv1drmLnxglPSfJjlfNH8UhQ1jjm955O9KDw4RbS258zgN4Fa7nF
	 A2WgR4MOl/T3YIac7l/pIzq55fGOrNUyN/75gTxwpcVuk5qPP5tVjBjOt7YtgnDK9TCQV
	 fq5AcXzEDbqGcJN2Q32q7l5iDJbEEM+VlXCFlC5BQ+zceHDcEsIDCo8b3K93QgEiSNYtb
	 QY+zOol7KZQ4Uq925ES4ZXd05I+D7aJ4pdcKfA2ocV1nv0oi0706Tb+97DnJQ7w3qZt4M
	 UE6QR1GvsiMgf2aDl2zC21JYMwFWdgrZ8LJBzUzuGAozIwwZ6QQ0OBU2tvU7gXb8FKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=iyOre2+Z;
	arc=none smtp.remote-ip=95.215.58.175
Received: from mta1.migadu.com (out-175.mta1.migadu.com [95.215.58.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23A2A606A32D
	for <linux-cifs@vger.kernel.org>; Tue,  8 Dec 2026 13:51:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23A2A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=iyOre2+Z
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=7M0j8wBM9ypaZ/wYwQcvNME62vQ9wNvrRKbFbHH91gc=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796737899; v=1; x=1797342699;
 b=iyOre2+ZhO/UEPXStxsWtZ5A8w0EKBLYbWhrlPRhvn/VBjG7NfnWwLJxvL3Rk7oi4qE4vM7D
 1Inn9Ee06Vn5fI+/GY8BTowYBmWPWyTh6RABLZn/09goVnnVPFKW9wgvtV7j8jMNgEX5f2j/pxe
 PaY7P14wZKHWOG2c6QSxBUdJN4jJsX48uNo/xOzzTeKzns5rzECV6MX92blt69iBEQCwOV2HXFd
 3pLINQ4DH3Q/760GU69czL0o2nbZ0Zc0/VZNOAVV0YZLukeCakDHwhzENlj+1yF+Ev+IPe6LVtH
 twG7WTCShJQckVHjCdoQxrmjD/4y731uxMNf4FopMeDHA==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 60932920739067c2;
	Tue, 08 Dec 2026 13:51:38 +0000
X-Mizu-Trace-ID: 60932920739067c2
X-Migadu-Flow: FLOW_OUT
Message-ID: <02af0ade-f3f3-425a-b8cb-5601cba81985@chenxiaosong.com>
Date: Tue, 8 Dec 2026 21:51:31 +0800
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
Subject: Re: [PATCH 0/3] ksmbd: use smaller reply buffers for metadata
 operations
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: linux-cifs@vger.kernel.org, Huiwen He <huiwen.he@linux.dev>,
 sashiko-reviews@lists.linux.dev
References: <20261208070059.3814645-1-huiwen.he@linux.dev>
 <sashiko-outbox-255916@kernel.org>
Content-Language: en-US
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
In-Reply-To: <sashiko-outbox-255916@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Wow, Sashiko can now send review results by email!

On 12/8/26 15:22, sashiko-bot@kernel.org wrote:
> Sashiko has reviewed this 3-patch series and found no issues.
> 
> -- Sashiko AI review · https://sashiko.dev/#/ 
> patchset/20261208070059.3814645-1-huiwen.he@linux.dev

-- 
ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Chinese Homepage: https://chenxiaosong.com
English Homepage: https://chenxiaosong.com/en

