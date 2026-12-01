Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796125422;
	b=FMRttFJbQUFixuY+/9LFA4tGwl1zb0IeQXR5RqjwKgL3POBB9nDeBDYquLMQMHe1sGVi
	 yUFheIP+Z2i/kZ75MPkAdWEzUYFgl3L+Ad2mwClHmS7efh2VtBA7WiaV/oO/dSNaLUkRY
	 NpAsDUptAL9J3P2uIq4bE2ttIYfQCKBbTMTe1lWNhmBbowFro1wGOj5cTZChMjRSWqyVh
	 6P1zXBnbEK8KDCab7FN32WRzQkWFFdIr4WZqYKGscb0E7J6FongqeGGxlTF3CGgP2fiEK
	 BqIVUfcfIU5YYjahIo04ZywFIo7EkX0Svm8JI5oce9IfXwsNqgqFkiKbtgZxTQ99caQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125422;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=IBs/lPvyorPp3Fxb+wPgZ23HAp8fgZu0l4xzaI9JaSM=;
	b=lvLeOAjiAiZtfZ7FTZkXyT/5SJid3e77DoJqlL+hmy2kSe0hI600bJnr+L0miBEAbnBx
	 1CZ4KENmwIMp4MPt7AchjgAeDahN7nU+L0qsIbhYbZAVvZQ47x8LSAD+m4AxZxFHpjim2
	 /kXSxMzSBnuiatktdHGzU1hHOuccXEo3YFnXD+m8m1HXEHkdG7MYGvHc+miXSoNP5A87o
	 /lcOSRAzsVBwh58IzIEtNvXAR4uf/InKjAwowaxjTPVM0p3fRj1LSrVpvRvJMKtXhLQcb
	 RxLt2HEQsy9BmY8th035LrSVW1OlKBXKEoN9X1DQeRvf25h9CXNhxTmF0oNpx24dVyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=S9tcfTIS;
	arc=none smtp.remote-ip=91.218.175.142
Received: from mta0.migadu.com (out-142.mta0.migadu.com [91.218.175.142])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79244606A31A
	for <linux-cifs@vger.kernel.org>; Tue,  1 Dec 2026 11:43:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79244606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=S9tcfTIS
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=lFjouRFKX0UM1XZdWnZfVfeRS9ZNcFne0pXNLlB6gho=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796125418; v=1; x=1796730218;
 b=S9tcfTISxyf2XS0nIsPuHWDeou6emR2KtgBXu/6VmVW7YcAFa3VjkupLMHnKzulLASUcc3P3
 PDvPUD20l4UIb/kNX46iqY5J+/wE7r1H32kKVPSdCI1YG8U9Sy0jtUTd2FpUn3ZG2ELqzChA0On
 kGfpGkVPuxHT6lGDZrIxI1jMjFq4XwILmmGpWI1Dq++bGguO9Iv/iKMUARaEe6UdFqyok64AA5U
 vF91I8hVPxkUd5HbtUfiX9B7T9dafSq0C8GqA4TP8jySTwY+/+IyV5FgfEOFFgOgMHxfBvkz1zS
 sP1gbGl34DTcFIfDVY7G1iRY289v+2oWi4t9U1j/2+C4Q==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c94e2ae436414706;
	Tue, 01 Dec 2026 11:43:38 +0000
X-Mizu-Trace-ID: c94e2ae436414706
X-Migadu-Flow: FLOW_OUT
Message-ID: <5e7b0974-9f3d-4593-8191-1db173ca1267@chenxiaosong.com>
Date: Tue, 1 Dec 2026 19:43:31 +0800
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
 <458707f0-0822-48dd-b333-f91f9be82f4c@chenxiaosong.com>
Content-Language: en-US
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
In-Reply-To: <458707f0-0822-48dd-b333-f91f9be82f4c@chenxiaosong.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Other configuration options seem to be handled like this, looks good to me.

On 12/1/26 19:34, ChenXiaoSong wrote:
> Treating any string other than "unbound" as "percpu" doesn't seem like a 
> good idea.

-- 
ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Chinese Homepage: https://chenxiaosong.com
English Homepage: https://chenxiaosong.com/en

