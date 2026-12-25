Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798181994;
	b=JQSU3AazQs+FxvVgT3dWutFsv+CrzR4ZP1urjG0d16KtVaHdXQoRX1d5Re1S76487WHL
	 Oic0Ycr2P8SfA0DOLvGzCKiy+n8fHQvomz+9hX9neSBLgc55Shv4osdZV6M98vA3+jOLF
	 r6c265FnXGlGN6zMD7xFTeR3Uda+eSxrvnVaPXv2xOzdKMTBY3YsdEqxPecPnkt1jiGJj
	 OclFAR3pHFMPP7J2FIy2551XR+22VONHiw6VjxiJQS7RBGeVxd2cUI0xg9+2+sRZPzHRX
	 Uhv+nnGvsFFxG/oE6M55OgwiWSXO+yUNmIJdXhCB81qunZJndD/j/MpcOJzUNfvzC1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798181994;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=+fbXEZktcdF62qC6N5YA7lCbDoMwlScwDqOKfK7JaMQ=;
	b=zQE4s/1eYiXjo793doi+vSGP/EgkH7fGN0UJQZWQoMXd9wwIrbwq+0YUKXWhobu2g4/z
	 qHmNcCs0IlgQSwr4/Q7LbT226hgxfg5WBOUu+Hc8vhXWKLrf1WvsIJl+hNBih6u79YRAr
	 PNMVrA67pDp+wlN4SlNxGvBjhRohjgmuU173fYSC0dU2D7pAJIEdJZtxKaIfb6zGofRix
	 aUHZZheCkqFl9Yo3qOh14y88J5qkGzMePP5taPjxWgnE022dOvZGPu9XwhdRQafBN+ugV
	 gBtSKq50t+brMP1Ew1Z3hnvx/+8tI7VkiiZVCnke2Fi1KvlGi5IridAQFMTSKm2fGVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=MSAqtJwk;
	arc=none smtp.remote-ip=91.218.175.33
Received: from out-33.mta0.migadu.com (unknown [91.218.175.33])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9534606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 06:59:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9534606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=MSAqtJwk
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=c2/4qU1jAgQlDqOaDSX1lci8VSzA/8br3YcjUcuGSKE=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798181990; v=1; x=1798786790;
 b=MSAqtJwkPaPsoDuldh2ikP6U99B5gY6EXKTG618rnUAa99JOwi82GFtDMouGCYc52AEwCXRo
 sUQl/nUHgKmYE3YfrViqKwN1+dRwoUSQ0w3o/YB6hcwWuGwj/+Lrhzfvd5pfJHjue9b9eiqkVGj
 gmvWdzwkJ44LJsi6ds6e3wBnaqXOwHYhHCKfzEx93QPb6Vq3V7nvpz4oHcF/x4TpYijNID7VZnD
 P7nxG77bhwSe92LLQOC0ZZ3WBd0DyEyqigkGrb6JOjKm1l2gPxCIfCVSQEi6V1Y+Db6pXI5BGqM
 iT+iJhN3NWuldek/fI9qQkOj4O0ka/b7vx8pSy+59mP/A==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6e1af3ebd9c73e90;
	Fri, 25 Dec 2026 06:59:49 +0000
X-Mizu-Trace-ID: 6e1af3ebd9c73e90
X-Migadu-Flow: FLOW_OUT
Message-ID: <78984def-1448-4321-8320-1ea86935347d@chenxiaosong.com>
Date: Fri, 25 Dec 2026 14:59:42 +0800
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
Subject: Re: [PATCH smb3-posix-extensions] FSA: allow rename over files with
 only POSIX opens
To: Ralph Boehme <slow@samba.org>, linkinjeon@kernel.org, pc@manguebit.org,
 tom@talpey.com, senozhatsky@chromium.org, Stefan Metzmacher <metze@samba.org>
Cc: linux-cifs@vger.kernel.org, samba-technical@lists.samba.org,
 ChenXiaoSong <chenxiaosong@kylinos.cn>
References: <20260805082018.309542-1-chenxiaosong@chenxiaosong.com>
 <20390239-0e72-40ee-95d5-1f6235ff8c46@samba.org>
 <47938248-0b4d-49c3-83b1-88b657f93543@chenxiaosong.com>
Content-Language: en-US
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
In-Reply-To: <47938248-0b4d-49c3-83b1-88b657f93543@chenxiaosong.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Ralph,

The fix patch has already been merged: 
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=2d99fbd7ad36ef288700f00102aaee11bcae04b4

It seems that this PR is also ready to be merged: 
https://gitlab.com/smb3-posix-extensions/smb3-posix-extensions/-/merge_requests/11/diffs

On 8/5/26 16:40, ChenXiaoSong wrote:
> I have created the MR:
> https://gitlab.com/smb3-posix-extensions/smb3-posix-extensions/-/ 
> merge_requests/11/diffs
> 
> On 8/5/26 16:30, Ralph Boehme wrote:
>> Can you please create a MR on gitlab?
> 

-- 
ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Chinese Homepage: https://chenxiaosong.com
English Homepage: https://chenxiaosong.com/en

