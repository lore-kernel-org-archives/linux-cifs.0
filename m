Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265280;
	b=1pQQ84oyU7WlM5kulNmPj2eNEyI4XzX9CE9TL6EvBTOSc0lvw+jHUwNwf/hp548pgO+V
	 8UELm3FnMHeHLom2Uwiujc329/1WOCCtWe0ysLLM5neUeGxGqLwrpAkvYAr1sqpTfJVFu
	 beDJOJU9GPiy3bJgOI9spzgWpCYc0b3K3CD5zra0pQhOfsrdwncHWCI+ihZUQ437624cI
	 IkpEyUGbQm5X8qpytHrsbr4sCfZqQ/c7Za+tBszbSBv9ojEhV0a0xg8VSyythX/nOgA54
	 tyqfZD57FgdJXKlt5zZB3s5Y9b56wU1d14C77w7DrwfjR+Voza/nrRe/ovfVyoYJJow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265280;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=PE/L8gdsTtFxnbSekex0OsoDn0X0VoKF5uxP2emxwq0=;
	b=OEl+TYvpwvfmWbutM+tIKRix69h9b+06F4K+8hg003Vvfrn7lEn1YI8KhFgIz+kM9j8B
	 0zjtq4wf/F32V5Iy7QbWMRIUC8uGs4TN/OLuldRjsGIV6DQqVmPqH0R+VGDgOzIfnb2fV
	 xEx7S5g7ccKbqLxZ2hsC5xpsr0Is6mwwM9CPstOeQdpCdmC9ODp0TCgs9kIRpuvLMpfKS
	 0cqvoBSJJM4/TUDuMJ1yjikTcWOX9EeG7FJNasJuOmr/9+Izoq4iW11Jg7C2O8fHK+ear
	 PPkFwh0qlGvYkl+WcIvEDKyNpy23XJARQaTf9E4/j63gQx37E50Cew4DTNqqinvsv/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=sVfntJvH;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D32A0606A327
	for <linux-cifs@vger.kernel.org>; Mon, 14 Dec 2026 16:21:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D32A0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key, unprotected) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=sVfntJvH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=From:Cc:To:Date:Message-ID;
	bh=PE/L8gdsTtFxnbSekex0OsoDn0X0VoKF5uxP2emxwq0=; b=sVfntJvHIwAZanjIzA3DxdVz9p
	W578CLvCloZ3K3o2cROPk97i6bMu/9FWtXOLKCR2DPiivUqWYaa64bjW1ZOo62GQgLt+lB+0xPtIj
	dMPuLyKeMG9vA3cHTVL3g0ac/aVbbFdvaLuo1Ov7+YYKoVMpr+XLCmlIWWi+GSppYzu6UVrP6Rejs
	PzEZBiKxcLrFwK8rJf0oPvWSb/lwAzmP0qT/p9+d2vpRK1PjDpNlBTN9/KlJUFwKcmqbGqg1t0voa
	o390RCSGzIbj3fTSwdbD+4cPzqbsdyDp+RyCcNf88FdxB4p/TlWqpMjwOxHE0m99KbDiqiqgOiCEp
	fHjtuC1i5cKeefkOqiP+nJm7Do//DCqT7v9/pO/ZeQVFFes1FN72QtzRFgL7sXNmsmtP98SPNDHPG
	7FErSpUNInKy87TTaz/Z7KjOISD1PXKFevp+QQjIoG1jEgn/WwqBDgLdqqYGziVAAdxR18P973/Xo
	Lx++W+z5rcDTDpVJ6x67mGXz;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xd8nW-00000002zCw-0lFh;
	Mon, 14 Dec 2026 16:21:10 +0000
Message-ID: <f8b892c0-1e37-401c-ab6b-46361e8c561c@samba.org>
Date: Mon, 14 Dec 2026 17:21:09 +0100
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
Subject: Re: [PATCH] smb: smbdirect: reject impossible RDMA credit requests
To: Shawn Shao <shawnq1@163.com>, linkinjeon@kernel.org, pc@manguebit.org
Cc: tom@talpey.com, linux-cifs@vger.kernel.org
References: <20261214115528.1001427-1-shawnq1@163.com>
Content-Language: en-US
From: Stefan Metzmacher <metze@samba.org>
In-Reply-To: <20261214115528.1001427-1-shawnq1@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Namjae,

please take this and add:

     Fixes: ee1b05589659 ("ksmbd: smbd: handle multiple Buffer descriptors")
     Cc: stable@vger.kernel.org
     Reviewed-by: Stefan Metzmacher <metze@samba.org>

It doesn't fix the functional problem, but it prevents
hanging forever.

I have patches for the real problem already, and will rebase
on top of this before posting.

Thanks!
metze

Am 14.12.26 um 12:55 schrieb Shawn Shao:
> smbdirect_connection_rdma_xmit() sums the credits required by the supplied
> RDMA descriptors and waits until that many credits are available. If the
> request exceeds rw_io.credits.max, the wait condition cannot be satisfied
> while the connection remains connected.
> 
> Reject a request that exceeds the connection's entire credit pool before
> entering the wait. This leaves waits for temporarily unavailable credits
> unchanged.
> 
> Signed-off-by: Shawn Shao <shawnq1@163.com>
> ---
> Tested: QEMU/KVM end-to-end SMB Direct test over RXE on Linux 7.4-rc7
> (0c2bc7e77f8a46125d6da37a048612fe7dd4be24). The baseline server remained
> blocked on a 4,095-credit request for at least 10 seconds. The patched server
> returned -EINVAL through the same SMB Direct READ path.
> Related work: CVE-2026-99388 fixes a descriptor-length underflow in the same
> RDMA transmit helper. This report concerns a summed credit request greater
> than rw_io.credits.max, which leaves the wait condition unsatisfiable.
> Reproduction material: https://gist.github.com/shaos26/6dc0e6c49116624393839c0c1f6592d2
> 
>   fs/smb/smbdirect/rw.c | 4 ++++
>   1 file changed, 4 insertions(+)
> 
> diff --git a/fs/smb/smbdirect/rw.c b/fs/smb/smbdirect/rw.c
> index cb142c3c50b28..515c0437e0857 100644
> --- a/fs/smb/smbdirect/rw.c
> +++ b/fs/smb/smbdirect/rw.c
> @@ -10,6 +10,10 @@
>   static int smbdirect_connection_wait_for_rw_credits(struct smbdirect_socket *sc,
>   						    int credits)
>   {
> +	/* A request larger than the entire credit pool can never progress. */
> +	if (credits > sc->rw_io.credits.max)
> +		return -EINVAL;
> +
>   	return smbdirect_socket_wait_for_credits(sc,
>   						 SMBDIRECT_SOCKET_CONNECTED,
>   						 -ENOTCONN,
> 


