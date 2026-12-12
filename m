Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034203;
	b=DY2MxBj2WRF90Qo4S31k36qfmFRxsbJizLSMzrrDiW6PNcB/sOjmOj7NPVRNVSVtJc/S
	 EuzS7WEeqw1wvLc07jCzm/x9KL1d52cRP89As4d3e7wTl8R+U4PT6c7WiNim1hEv49+Js
	 QTfAIrZhct0E4eWtfhtrWjHhM1cU4QJaBqGr5mHDS3NkWwzdiO7R2a/V//zvNQo9DJMME
	 mbOTkSKpGBm2YkxUZ03BghhJEZrYW563h7E5ygMO5z9Cjrt6rMifUNaW9k4vkeWZQlEoN
	 rRKLBicwRTqiawUlIoMZfv5r4VX5zP2VB0bpeRf/Hx+XmnQgUrmANIHMdxtUJDzi9kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034203;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:Date:MIME-Version:Content-Type;
	bh=zDHy23FVdGwfkialmS1NLQPUStSepKUZ5lcMJMVTlx0=;
	b=Exi1AklpU6AAIMbsHyoezWUMKl5bqMFyxDd60g5+mLXgEHkbjpJbhsQOem2MElOg/roo
	 nJP9MH2EKmggZDZrfdRQtdab/QWntvdbqbs7XNVHzpUrxB+a2UspabYXHN91tyNQCPHrP
	 564C4BWDKvPqelTX3OCUZOu1TLaEypN+CgTy09f/t+mZ4mxuc2c5WqCU7giIbxZ340k/J
	 lK9Yx8RWKGJdVJ3mAA+CyN7aWO0W9vTFiODzqA0q76pdWMrTdvXi4BUx9VLg4vYglC/c3
	 3RY6u7+kY1Ib3ta7h0+68A984UMt0wJq5wxDzvtZObtypSY/fE3DuYPXbjT8LSbfAuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=3FLq+p1a;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B54BA606A31D;
	Sat, 12 Dec 2026 00:10:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B54BA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=3FLq+p1a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Type:MIME-Version:Date:References:
	In-Reply-To:Subject:Cc:To:From:Message-ID:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=zDHy23FVdGwfkialmS1NLQPUStSepKUZ5lcMJMVTlx0=; b=3FLq+p1ap5n7giZ1TQy5TmOYvj
	f8mlIdijre5Zf1MebQPjbGFvYSb4b3S5jW8bm37J9emYCwQhZle6j5xxx9XlrkpQcKmIflsqJFJwm
	UbogpFpLmZ05h9FRj4f+jkKOh1BheTOIWwllyKQi15XkYyhHjjjkVGVwQystG8+FeMBQzA9pHIIZp
	byO63gJosvkjdQXjc/sDoy6lzkvx64izQqCUZ0zqARlDC5W9w1C+5gDxBOAFEgUFByRmKy++UVTtR
	ampAch8KOAqVRVtV4jk/9CECLAu4jkR2SW9E5N11ly4kRc0HV92dWL8BgZ1kIwHETX4wa08953xKU
	Xv2giIsw==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xcAgZ-00000000IXO-2kdT;
	Fri, 11 Dec 2026 21:09:59 -0300
Message-ID: <f42c90263da2fcc52cc8eeeb97952a78@manguebit.org>
From: Paulo Alcantara <pc@manguebit.org>
To: Piyus Kedia <piyus@iiitd.ac.in>, Namjae Jeon <linkinjeon@kernel.org>,
 linux-cifs@vger.kernel.org
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>, Shyam Prasad N
 <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>, Bharath SM
 <bharathsm@microsoft.com>, samba-technical@lists.samba.org,
 linux-kernel@vger.kernel.org, Kapil Vaswani <kapil@presceralabs.ai>
Subject: Re: [PATCH] smb: client: check the cifs.spnego key lengths against
 its payload
In-Reply-To: <20261205101555.227652-1-piyus@iiitd.ac.in>
References: <cifs-spnego-key-lengths.20261205@iiitd.ac.in>
 <20261205101555.227652-1-piyus@iiitd.ac.in>
Date: Fri, 11 Dec 2026 21:09:59 -0300
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Piyus Kedia <piyus@iiitd.ac.in> writes:

> The payload of a cifs.spnego key is a struct cifs_spnego_msg followed by
> the session key and the security blob, whose lengths are in the header:
> sesskey_len and secblob_len.  cifs_spnego_key_instantiate() stores the
> payload as the request-key helper sent it, and nothing keeps its length,
> so the session setup code has nothing to check the two against.
> SMB2_auth_kerberos() copies sesskey_len bytes from msg->data into the
> session key and sends secblob_len bytes from msg->data + sesskey_len to
> the server as the security buffer; sess_auth_kerberos() does the same
> for SMB1.  A header that claims more than the payload holds makes both
> read past the end of it:
>
>   BUG: KASAN: slab-out-of-bounds in SMB2_auth_kerberos+0x3a8/0x5b0
>   Read of size 4096 at addr ffff888040f862b0 by task poc/9451
>    __asan_memcpy+0x24/0x60 mm/kasan/shadow.c:105
>    SMB2_auth_kerberos+0x3a8/0x5b0 fs/smb/client/smb2pdu.c:1809
>    SMB2_sess_setup+0x1b4/0x470 fs/smb/client/smb2pdu.c:2087
>    cifs_setup_session+0x49d/0xaf0 fs/smb/client/connect.c:4240
>    cifs_get_smb_ses+0xf4a/0x14e0 fs/smb/client/connect.c:2535
>    cifs_mount_get_session+0xc0/0x2e0 fs/smb/client/connect.c:3660
>   Allocated by task 9458:
>    kmemdup_noprof+0x2b/0x60 mm/util.c:138
>    cifs_spnego_key_instantiate+0x3a/0x80 fs/smb/client/cifs_spnego.c:28
>    key_instantiate_and_link+0x314/0x330 security/keys/key.c:544
>    keyctl_instantiate_key_common+0x240/0x350 security/keys/keyctl.c:1228
>   The buggy address is located 0 bytes to the right of
>    allocated 16-byte region [ffff888040f862a0, ffff888040f862b0)
>
> Check the lengths once, where the payload comes in, so that its readers
> can rely on them: the header has to be there and the session key and
> the blob have to fit in what follows it.  Only an overrun is refused; a
> payload with bytes to spare after the blob is accepted as before.
> ...

Applied.
