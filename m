Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796175826;
	b=FLSXr2FUA/wo7J/z2kbTojIFbgEe9JmlCWZpQYTAyiw96o+ZVakhDgy+ldApZ8x4Vzc5
	 j+5mOQL6RPHX1ZoA/mU3O6ofiQHqthnHroiSQSLr5I/vd+l9+uMlSGCA28sWuW54euG5S
	 /EkIBS2mFNFKP7hWMqjGamLFivInTUKfXSAQfsKiZXcs5WgAdxP+upPIuWnJM7bqbPBCx
	 W5akjYg/rHkyRluAe3e7qJKZcXnvP79Moudx45Wvtw2PBtINdVb3cqodAOwtKrm+Yd+bb
	 qX625skF6u1BksDamXlNY5oBO9CZIUyrcZK2OSFEloxoiTNBF9P/1npY2Q4JO8zqh4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796175826;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=CMoHbGpj5vkjWlOWHrai+mpVDWz37lNsCpAiHbqXVNk=;
	b=CVTJcJ8YBAe4fG8XQ+S0pgVqKDux9exXrs+jGNqX7L1zJkRJzoLLBYi9Ycyz8+mkojlw
	 i+YM4PugxplGULGoU6lgxnjKFCzgM8J87PWt7+zFEtSvqGDUzlFFrgnqmPLUkWvWaA/YZ
	 fUEH0OR2ZHhvAxxeKRMr7iIhpNk79YHai8jyx2k3Tpqd0b8avXfa7Woss0G6xZtRmrmhx
	 PIK8h4SaqB0zq7eddiBqeRMb9pUJA/4PHPb/beouEkvMkb7aU2vpTsjigctdSLwPHJNgk
	 e0MOIXnvAYuGxpT7EygU5+O0mq5kowgP+VRYSsTPFTZl0Wy2TttukTdq3Y0YzHkeyVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=aXTfwkla;
	arc=none smtp.remote-ip=95.215.58.149
Received: from mta1.migadu.com (out-149.mta1.migadu.com [95.215.58.149])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02DF6606A31A
	for <linux-cifs@vger.kernel.org>; Wed,  2 Dec 2026 01:43:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02DF6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=aXTfwkla
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=6FGe2fo4U342/KSI4gO8le/z15NCTWqhBVNx27ZelMU=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796175823; v=1; x=1796780623;
 b=aXTfwklam9waMITvcryH0TqVWweq2KRYcBD8M4gzWCJjCXw+EM6jrtg7gj77ikH3vKSH62WC
 3KgNtIkZz66w1RxSb9Sx5HODKScRGfoEfwp552IdL0pP5u3YeXNyoocWYgLUmP6tM0tFjsuySr2
 rEPMbjpP4et455c8eXAUlBt6cCyKbWlK4a8/JnO6MlhZYodjw+yaDBXqQVk9civ4qEmWTYOYGn0
 LBkCcS4ehyKEW5f2vIkK780c5r7TVAlWOAqVn62oWWdKzc+9H0h378Rxxnwn/83Q3HZzaTDeLHD
 QMKwuxxZXK7E95JZo9aWwpQJhORYtEXi8kY3FnkqH7A+g==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a59645b0b2eeff68;
	Wed, 02 Dec 2026 01:43:42 +0000
X-Mizu-Trace-ID: a59645b0b2eeff68
X-Migadu-Flow: FLOW_OUT
Message-ID: <ec46c9db-2ef3-4fa2-9738-e9cf8611bd61@chenxiaosong.com>
Date: Wed, 2 Dec 2026 09:43:35 +0800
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
Subject: Re: [PATCH v2 0/2] ksmbd: fix delete-on-close of named streams
To: Ian Bridges <icb@fastmail.org>, linkinjeon@kernel.org
Cc: senozhatsky@chromium.org, tom@talpey.com, gael.blivet@gmail.com,
 linux-cifs@vger.kernel.org
References: <20261202012941.2332340-1-icb@fastmail.org>
Content-Language: en-US
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
In-Reply-To: <20261202012941.2332340-1-icb@fastmail.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Could you share your functional test scripts?

On 12/2/26 09:29, Ian Bridges wrote:
> Scripts
> opened several handles of a stream, marked it by delete-on-close or by
> FileDispositionInformation, and closed the handles in different orders,
> also as a user who cannot write the file. The marked stream was removed
> only at its last close, and a new open of it failed with
> STATUS_DELETE_PENDING. On the base the stream was removed at the first
> close, and a READ on another handle failed with STATUS_FILE_CLOSED.
> Test delays held opens and closes in the race windows, and the stream
> was still removed only at its last close. With patch 1 alone, every
> test gave the same results as on the base.

-- 
ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Chinese Homepage: https://chenxiaosong.com
English Homepage: https://chenxiaosong.com/en

