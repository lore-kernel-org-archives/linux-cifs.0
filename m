Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034236;
	b=X2z+L4j0nkthI7KY3BX8HPssAoAjyIPjuONko1ieEXU2f/sO5l534O80854JpV0dvsYt
	 VMbedezhPY7MUMS3xnr5mIV7s2DYo/oJyHGY05Je/vIl+0kmhWnhRKwk1ULzTUbMchK+5
	 DlIwhcwN8rpydt7YiGx3ImQBE8+i3Y6G6EjmQ6cJacpUnYoO3GVuZuX1KSoN4P05AZUyb
	 Ld9nLbLWpwFGNe/jtDemgxCpozbGpyz51E+pMzUQJcDdHBmNxsj8pXdn0g/jdBZgsb2qe
	 es5qSKUUyGAU6XCbCEDohUSIleb6SkIU0NxtbeoOQ6A66BqwC80dtlRj4Q61eeXu44w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034236;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:Date:MIME-Version:Content-Type;
	bh=kUV5hLM9fUceEJMOUbzP+pZfc/p5s9qVdJSFIw3loZQ=;
	b=eSw3e0nNd1cZmPIJergJhaJJorgk/MkDSWRwHjRVxAqYBC96jx7e10n4ROlH48gZ935v
	 M4/ZYU8V9orTz1lOXExVCtVHLMZ1foSKClwp6JEJ4FQLIy3wfwfZU0ZJhBYkJ7x6tRxXI
	 j/sIIUkVbYbEQwA+NF1FranScpA/F+rK8FG0bc5nMbSUy4uZ1yBeo3eMWj1/uzLGpCwJs
	 9oRk+flDAHWIw/hWPxjWCInPV6vYP07yNEVNLv8hi8FbCRVH53tnugnoXkSYDEH+ug6Sx
	 JLUiHygH/JtsOOiJIxoQJbLN2N5gXmXoMw7AqoZn7MGquQ61OdSapJJ/x/LySUHQNFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=Fs3vL56z;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62A65606A31D;
	Sat, 12 Dec 2026 00:10:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62A65606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=Fs3vL56z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Type:MIME-Version:Date:References:
	In-Reply-To:Subject:Cc:To:From:Message-ID:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=kUV5hLM9fUceEJMOUbzP+pZfc/p5s9qVdJSFIw3loZQ=; b=Fs3vL56zaN+StVFoQC89foyB2a
	MNiBgW5q04pxQzakHDH40FAF4ilqmaqKNY3BmM95NF5eYzrkbbQoaZAJLw93x047LzHTxn4tQnnfC
	acsAwqbZscZ3kv967wro/c+Dsjw3pI2wYak4g+SFvtBPZbvLxf32EyQVfSVkFeS+t4XfV7N8t/cGX
	g8Nw6/Ain8D/G7Rg4tvbD9ei1eZeY537glal4ooHPEOhp9RTvHBULdhGIzpV2jBhMDThnE72Dqrdn
	nyZCCJYg8QTFILIAbt62G4fyas62zzq8UeI+fbqU+acyqIgM6znsDQDRjZiuReIogk9QgY37Heo95
	VBxVQnMQ==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xcAh8-00000000IY0-3msr;
	Fri, 11 Dec 2026 21:10:34 -0300
Message-ID: <0d3f5873a4d4e60955d655bbc8221dae@manguebit.org>
From: Paulo Alcantara <pc@manguebit.org>
To: Piyus Kedia <piyus@iiitd.ac.in>, Namjae Jeon <linkinjeon@kernel.org>,
 linux-cifs@vger.kernel.org
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>, Shyam Prasad N
 <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>, Bharath SM
 <bharathsm@microsoft.com>, samba-technical@lists.samba.org,
 linux-kernel@vger.kernel.org, Kapil Vaswani <kapil@presceralabs.ai>
Subject: Re: [PATCH] smb: client: check the security descriptor length in
 CIFSSMBSetCIFSACL()
In-Reply-To: <20261205201300.525112-1-piyus@iiitd.ac.in>
References: <cifs-setcifsacl-overflow.20261205@iiitd.ac.in>
 <20261205201300.525112-1-piyus@iiitd.ac.in>
Date: Fri, 11 Dec 2026 21:10:34 -0300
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

> CIFSSMBSetCIFSACL() copies the security descriptor into the request
> buffer at data_offset (84) without comparing its length with the
> buffer, a cifs_buf_get() one of CIFSMaxBufSize + MAX_SMB2_HDR_SIZE
> bytes (16588 by default).
>
> chmod() on a cifsacl or modefromsid mount sends a descriptor that
> id_mode_to_cifs_acl() built from the one the server returned: since
> commit f5065508897a ("cifs: Retain old ACEs when converting between
> mode bits and ACL."), set_chmod_dacl() keeps the server's ACEs, except
> those for the owner, the group and three well-known SIDs, and adds up
> to five of its own.  So the descriptor sent back is longer than the one
> received, and one that arrived in a single response can come back too
> long for the request.  A 16352-byte server descriptor (213 ACEs) makes
> chmod(0640) copy 16524 bytes:
>
>   BUG: KASAN: slab-out-of-bounds in CIFSSMBSetCIFSACL (fs/smb/client/cifssmb.c:3986)
>   Write of size 16524 at addr ffff888049550054 by task poc/9447
>    __asan_memcpy (mm/kasan/shadow.c:106)
>    CIFSSMBSetCIFSACL (fs/smb/client/cifssmb.c:3986)
>    set_cifs_acl (fs/smb/client/cifsacl.c:1723)
>    id_mode_to_cifs_acl (fs/smb/client/cifsacl.c:1903)
>    cifs_setattr (fs/smb/client/inode.c:3490 fs/smb/client/inode.c:3592)
>    notify_change (fs/attr.c:556)
>    chmod_common (fs/open.c:686)
>   The buggy address belongs to the object at ffff888049550000
>    which belongs to the cache cifs_request of size 16588
>   The buggy address is located 84 bytes inside of
>    allocated 16588-byte region [ffff888049550000, ffff8880495540cc)
>
> SendReceive() refuses the request afterwards, since it does not send
> more than CIFSMaxBufSize + MAX_CIFS_HDR_SIZE bytes, and chmod() fails
> with -EIO, but by then the copy has run past the buffer.
>
> Refuse a descriptor that would make the request longer than that
> before copying it, with -E2BIG as CIFSSMBSetPosixACL() does for a POSIX
> ACL that does not fit; chmod() then fails with -E2BIG.  Such a request
> could never be sent, so nothing that works now is refused.
> ...

Applied.
