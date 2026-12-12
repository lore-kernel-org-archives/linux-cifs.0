Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034264;
	b=TbHopjSS2uePRo1paJKcKJI4FjLPVd/1aReLvVMiDHU9xASnIw+RodnxI1O+bfRFz7bk
	 JD0neCKYjwncqG7SbibMYL85pMNzVslWcwztiHyAzsZAbP3OnX+uUJO2XwT/wARubnAtN
	 ul1mYR+mUbFkPSt3WkXkxpJGMdVUjh1iHcb6r47mXdLL32P16ps1CMt+8lLq5zp6yFvW8
	 yGUUhvSV/xBR2sh8k01oLoRgmp/miHfkLMAPeAor+0Yigr65JSTWuBINiyTgaXGETmo7e
	 3sW2CQy7jw7ynytUum178Q0ImI/XJ4DKnjmwsidDOb2yPClLys8EHCJPlOgyVrj4d4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034264;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:Date:MIME-Version:Content-Type;
	bh=Kbt1oiZO6CLEclwVAH3mnbfOOT0vI1LRO5ZRUsNAVcA=;
	b=xXCvgtHVJjCYeLKbPBg2WpMZIeJDEn4W8xY8MLBSRMxlHwdPUQM9aTOReH+/vFG01rd+
	 DmWiwrgPMXc88Q1ppgiXNNYlHvjtLHNzqiw+joKslmzNydYzE03kPr1PHi47M+K84rLam
	 R7Wj9ufowBfZDnXCUUfr0gzlN6znI6fgQf8HEKg3/XUbMdyD2WIj1F2yzrYHAZk3/d2Rw
	 VKH05gjRNrnl8Pa/H4ZUZJCEeq5NzKM3OkBak97en0syggjpmv0xfpwl/3rFwrbaVE28P
	 4nW9F17em43tIvOxaQhRXxRa91XNUkOFKMmnrozsgcPy3KblaDXlHTFKmfQJDcW0wrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=oo5GAdMU;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39C60606A31A;
	Sat, 12 Dec 2026 00:11:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39C60606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=oo5GAdMU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Type:MIME-Version:Date:References:
	In-Reply-To:Subject:Cc:To:From:Message-ID:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=Kbt1oiZO6CLEclwVAH3mnbfOOT0vI1LRO5ZRUsNAVcA=; b=oo5GAdMUFwlvnPKzkEaX+EFSfF
	e3rPHbcQL3IjU0O4MzqCEj/mxh5jRQJ/MEDwbAGkh/E4z0AJzTal6iMXcX4v/VWpLxpBIdpX1pw1h
	JlbWNCeOOHPrHAEvzxxtkqOtZ8OyE2DTzO2UyKn9r8Kcsqzz/J/Bqm8QpboUHn2uCzgNf+PPB1w2z
	Y0l+ZPBlP0gW1AD36Zg/+BByk9uhuv8wdL0GZ6prbh9BzYKHaWLm7GJRzfzYn3New4cU0TuO6GcTR
	w+Jk6pUa8+mIF+89n+Xlk9OnwFfMZk6hShckEEmu6yp0Ve/IpWhjHyystYZFKfGNiEiEkHh902syt
	DMzDvaFg==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xcAha-00000000IYa-2QRd;
	Fri, 11 Dec 2026 21:11:02 -0300
Message-ID: <04062bc7ed66b9127f180e619b67a6cf@manguebit.org>
From: Paulo Alcantara <pc@manguebit.org>
To: Piyus Kedia <piyus@iiitd.ac.in>, Namjae Jeon <linkinjeon@kernel.org>,
 linux-cifs@vger.kernel.org
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>, Shyam Prasad N
 <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>, Bharath SM
 <bharathsm@microsoft.com>, samba-technical@lists.samba.org,
 linux-kernel@vger.kernel.org, Kapil Vaswani <kapil@presceralabs.ai>
Subject: Re: [PATCH] smb: client: check the data length in SMB2_set_info_init()
In-Reply-To: <20261205201424.526865-1-piyus@iiitd.ac.in>
References: <cifs-set-info-overflow.20261205@iiitd.ac.in>
 <20261205201424.526865-1-piyus@iiitd.ac.in>
Date: Fri, 11 Dec 2026 21:11:02 -0300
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

> SMB2_set_info_init() copies data[0] into the request buffer after the
> fixed part of the request (offset 96) without comparing its length with
> the buffer, a cifs_buf_get() one of CIFSMaxBufSize + MAX_SMB2_HDR_SIZE
> bytes (16588 by default).  It has been so since the first caller with
> data of a variable size, commit 366ed846df60 ("cifs: Use smb 2 - 3 and
> cifsacl mount options setacl function"); commit f46ecbd97f50 ("cifs:
> Fix slab-out-of-bounds in send_set_info() on SMB2 ACE setting") moved
> SET_INFO from the small buffer to this one, without a bound.  Two
> callers can pass more than it holds:
>
>  - smb2_set_ea() builds a FILE_FULL_EA_INFORMATION of up to 16644 bytes
>    for a setxattr() of a user.* attribute.  Its only limit is a check
>    that adds the OutputBufferLength of the server's
>    FILE_FULL_EA_INFORMATION response, as an int, to the size of the new
>    EA; a server that answers 0xFFFFC180 makes the sum wrap, and a
>    16384-byte value with a 250-character name is copied:
>
>      BUG: KASAN: slab-out-of-bounds in SMB2_set_info_init (fs/smb/client/smb2pdu.c:6000)
>      Write of size 16643 at addr ffff8880436b0060 by task poc/9452
>       __asan_memcpy (mm/kasan/shadow.c:106)
>       SMB2_set_info_init (fs/smb/client/smb2pdu.c:6000)
>       smb2_set_ea (fs/smb/client/smb2ops.c:1329)
>       cifs_xattr_set (fs/smb/client/xattr.c:156)
>      The buggy address belongs to the object at ffff8880436b0000
>       which belongs to the cache cifs_request of size 16588
>      The buggy address is located 96 bytes inside of
>       allocated 16588-byte region [ffff8880436b0000, ffff8880436b40cc)
>
>  - set_smb2_acl() sends the security descriptor id_mode_to_cifs_acl()
>    built for chmod() on a cifsacl or modefromsid mount: most of the
>    server's ACEs plus up to five new ones, which can be longer than the
>    buffer holds (a 16504-byte descriptor from the server made chmod()
>    copy 16676 bytes).
>
> Check the length where the copy is, as commit 33eae65c6f49 ("smb:
> client: fix OOB in SMB2_query_info_init()") did for
> SMB2_query_info_init(), and refuse data longer than CIFSMaxBufSize with
> -E2BIG, which setxattr() and chmod() then return.  CIFSMaxBufSize
> rather than the 16492 bytes that fit leaves room for the padding
> smb2_set_next_command() writes into the buffer of an encrypted
> compound, and is the limit setxattr() already puts on a security
> descriptor (MAX_EA_VALUE_SIZE) and SendReceive() on SMB1; a descriptor
> of up to 108 bytes more, which chmod() on SMB2 could send before, is
> refused as well.  The other callers pass fixed-size information of a
> few dozen bytes.  smb2_set_ea()'s check is left as it is: with this, a
> negative OutputBufferLength can only let through an EA that fits.
> ...

Applied.
