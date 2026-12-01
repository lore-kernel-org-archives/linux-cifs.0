Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.241
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124892;
	b=faqVsLnqXW2WZpYfXPknEnB6tJa+QTu2Rj7+mIrC9/yJ6v9wf7C4zJXEwuvlVEMJtx22
	 os8pu1fY9+fU6m0Zb4Sr+HMT4jUxw1k+FmwIHAZ5v826Jx/Uj5oRsyDQtQnounchCOIGA
	 lIBhnNbQEVo314hVmNqDrVzKlFHxB5eZzACKqm98BKpyW7TwHON8vGdmCbSokyyttUvfZ
	 mUybxyUIcFDc935tiNr+hlweW+I+rYPCUnVEhwIo5N1xB+nxdJwNtxlUtBub1YRJTA8qN
	 BhLT8OwirMf8qcl1cMozKTo4N2PQwpVCh4i/vmzoQOSMBQjajL8v8RcCXSbXL+sosEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124892;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=cvJmRT6pzOFYL/Zo4ykp3peZYjluCn1+xpQoFr82Y1g=;
	b=mA0M9zkHup7T3HdlAzoAl0HSFoqwdEh129VEaEWYyev0dDbm/D7dCb5WzX8L46leF09S
	 9mhpt+ARsAMKkiSTbVBE5CkN1oVkO14NH0EB1AEUKWJPd6EuOHakDKi2hQaZg2wr7xJQ2
	 Di6ITWX7tmYmp3vnb8uV9vkdHfM4vd0+B24tES9LaezuU7WySEyJqUiXdTcc/L+0n0cE+
	 QOn57PmmNQQTyFwY5aft20Gqlp0E6A8/aV9ZMQrpdcRIklJr62NJUOwjI1754AiikQCHr
	 yTWhcV6W4BmHOsG0fpoUtQOegGrPBzajEuhs42U87HpB7T5fD1cRQO6iccBjT9jy4/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=ntKhwDFF;
	arc=none smtp.remote-ip=95.215.58.241
Received: from mta1.migadu.com (out-241.mta1.migadu.com [95.215.58.241])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B601D606A31A
	for <linux-cifs@vger.kernel.org>; Tue,  1 Dec 2026 11:34:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B601D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=ntKhwDFF
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Ncx2prD3jMMNFr9ZY0HGirfXem5d07TWDT/5RSGcpW8=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796124888; v=1; x=1796729688;
 b=ntKhwDFFW7AdlfqOa0541rZG4PEdHjSLBoPMUr6LGOtEF6yFKxKotrVM8LTmn19GGYxx0tn8
 Lg8bo+obVhfVznnKx+BpIK0pY0iTF9JrhRDwh8KlJ87xZX8+yqlvsqszmChRG5CRrqExQCD5pqv
 6Qg2SgMELzVGG81j8P0sgHtorW5evI/cEGFZ9Dt1/fUVc38rA+1nbWUJhrQdhDUsORIoEW/X6AS
 yl6/bPgEtsWjzlZzlSDbR/reAuvmzbIiTZuVy9PhYN40WsdLo3fRkBcrtMM6ag9+FADdUS/liu8
 P618HnCrOJhnHC4SqJNrjesHuOjObTO7qhfPe6EtjYkMg==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 78ac76046c126ab2;
	Tue, 01 Dec 2026 11:34:47 +0000
X-Mizu-Trace-ID: 78ac76046c126ab2
X-Migadu-Flow: FLOW_OUT
Message-ID: <458707f0-0822-48dd-b333-f91f9be82f4c@chenxiaosong.com>
Date: Tue, 1 Dec 2026 19:34:42 +0800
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

Treating any string other than "unbound" as "percpu" doesn't seem like a 
good idea.

On 12/1/26 18:38, Huiwen He wrote:
> +	if (group_kv_steal(kv, "server request workqueue", &k, &v)) {
> +		g_strchomp(v);
> +		if (!g_ascii_strcasecmp(v, "unbound"))
> +			global_conf.request_wq_mode = KSMBD_WQ_UNBOUND;
> +		else
> +			global_conf.request_wq_mode = KSMBD_WQ_PERCPU;
> +	}

-- 
ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Chinese Homepage: https://chenxiaosong.com
English Homepage: https://chenxiaosong.com/en

