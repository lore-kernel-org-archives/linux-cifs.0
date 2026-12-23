Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046227;
	b=yHTEewEI/3pyarr/uoszQss66cxjUJiTPXuQmWYUo4DAg251zR1SWxfud4wcUbjzZ3XQ
	 Wk5rsR2rUcIgm8MYIUjMj2BD+f3Sxxd8PyC1RRy1KflBD8vPU/GhX5cpZmNgm84Vq6H5M
	 7V8UkYW8j1uO142lgK+TY2+wa0lAfHN+hynY9VXpclA0YJl2tUD9RqbCjKiX6sPP6oSKY
	 nHL8uuPwiRsOJ8MykXWf0FZtlWpURXJCyZvk5BDIwbnLMVfoqBOTMN9pjKpub3vtcryUo
	 XCVk89gdHxlwRoE6Xp7WbnyF9hRNfW4pcvAr3W5APwVktGTD8+2633jayGJyhZIGjWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046227;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LTTT0zhRFY0hew4ZTyLjTXVj55tda1i2OQ5V6tuKh7g=;
	b=YjawiqTZfwKUXfFPqZgBFOXVYeYt7xcGMUv8MvqKisx/NqVY8el5pun+y+Z6zVR6G6VW
	 Pq+wkGJodPKNi01IztipV9KNOd5qW+PP/XuS1+9Z90uMLYMBBS+LRzl0326xCIoJUYvAK
	 S1yU/8SQ7JyXUV8VSEp41l+lTRleZRpdKhPJUVONWWLBBYfKgBB8BrZuQmr8R03XCqWnH
	 Q5woQy9zML+mgg6xyJo9Fc5IiupVyr8dX0colSgWxV8kSP0STlCId1dLKvRbal3rxXwuV
	 /Ium9I/BRBqjegHI+CqIwK7/fnb2D8jk7QdCnJXcv2qas9NCCFNwocGJF3dhwa8fTsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nb+DeeHD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEBF7606A31A
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 17:17:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nb+DeeHD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75D801F000D9;
	Wed, 23 Dec 2026 17:17:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798046227;
	bh=LTTT0zhRFY0hew4ZTyLjTXVj55tda1i2OQ5V6tuKh7g=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=nb+DeeHD79zvNjTFMSxquYD59Q11eI3KHMXsmOjYkz+iDw/jvPn/iCfxVJQEbpptH
	 jRrSHAfSusQ+voZfddQYX0qNPwLa8zDrS4EdRTpy8uGvcrP3n+XYGIYn0VgRhe+RlV
	 uKy6JPXhX0PC7j7kYlNJAxAkeQPIpf4c/COQKSBXdAlUnfMN6QrT8tfgwaIJtBsaCP
	 2z8a2cSICOIkyjgttPH9HfYTAOzmHdXdFeXRZSKPBqK0xf1fylm/WCY9aXizUcV1oh
	 qu5FqjZW6szWuODe0eDgM9I4hmFyxLh5TLSwmQe9IFLVYAM4RCE0xauWf7ZUbIGUAl
	 avwlCr7DhGK/g==
Message-ID: <sashiko-outbox-286465@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] cifs: reject large encrypted READ response for sync
 mids
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruofan Zhu" <zhuzhuzhuzai@gmail.com>, linux-cifs@vger.kernel.org
In-Reply-To: <20261223170151.75573-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261223170151.75573-1-zhuruofan.zrf@alibaba-inc.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 17:17:07 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Critical] cifs: NULL resp_buf deref for echo/write mids in
  receive_encrypted_read()
- [Low] cifs: missing Fixes trailer for commit c42a6abe3012
--

commit 9c307cf1633d7e0fff221433899e912624d05fdb
Author: Ruofan Zhu <zhuzhuzhuzai@gmail.com>

> cifs: reject large encrypted READ response for sync mids
>
> receive_encrypted_read() assumes a large (> CIFSMaxBufSize) encrypted
> READ response belongs to an async netfs read and passes mid->callback_data
> to handle_read_data() as a struct cifs_io_subrequest.  For synchronous
> READs such as the related READ in smb2_query_mf_symlink(), callback_data
> is the waiting task_struct, so a malicious server can make
> handle_read_data() write I/O vector fields into task_struct and corrupt
> scheduler state.
>
> Only route the response to handle_read_data() when the mid has an async
> receive callback.  Otherwise complete the mid as malformed and return an
> error to the synchronous waiter.
>
> Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>

[Severity: Low]
This is a bug fix for receive_encrypted_read() routing non-async-read mids
to handle_read_data().  Should it include:

  Fixes: c42a6abe3012 ("CIFS: Add capability to decrypt big read responses")

> diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
> index 54f6d5433653f..21e9fd2acc664 100644
> --- a/fs/smb/client/smb2ops.c
> +++ b/fs/smb/client/smb2ops.c
> @@ -5522,6 +5522,14 @@ receive_encrypted_read(struct TCP_Server_Info *ser=
ver, struct mid_q_entry **mid,
>  		cifs_dbg(FYI, "mid not found\n");
>  		smb2_add_credits_from_hdr(buf, server);
>  		rc =3D -1;
> +	} else if (!(*mid)->receive) {
> +		cifs_server_dbg(VFS,
> +			"Unexpected large encrypted read for sync mid %llu\n",
> +			(*mid)->mid);
> +		smb2_add_credits_from_hdr(buf, server);
> +		dequeue_mid(server, *mid, true);
> +		rc =3D 0;
> +		goto free_pages;
>  	} else {
>  		cifs_dbg(FYI, "mid found\n");
>  		(*mid)->decrypted =3D true;

[Severity: Critical]
Can this trigger a NULL pointer dereference on mid->resp_buf for async
requests that also have receive =3D=3D NULL?

smb3_receive_transform() routes any oversized encrypted PDU here before
decrypting the inner header, so a malicious server can send one for a
pending SMB2_echo() or smb2_async_writev() request, both of which submit
mids with receive =3D=3D NULL.

Because this branch runs before handle_read_data() checks
shdr->Command !=3D SMB2_READ, it sets MID_RESPONSE_MALFORMED with
mid->resp_buf still NULL and returns 0.  cifs_demultiplex_thread() then
invokes mid_execute_callback().

fs/smb/client/smb2pdu.c:smb2_echo_callback() {
    ...
	struct smb2_echo_rsp *rsp =3D (struct smb2_echo_rsp *)mid->resp_buf;
    ...
	if (mid->mid_state =3D=3D MID_RESPONSE_RECEIVED
	    || mid->mid_state =3D=3D MID_RESPONSE_MALFORMED) {
		credits.value =3D le16_to_cpu(rsp->hdr.CreditRequest);
    ...
}

Both smb2_echo_callback() and smb2_writev_callback() dereference
mid->resp_buf on MID_RESPONSE_MALFORMED, crashing cifsd.  This is a
regression, since handle_read_data() previously returned -EOPNOTSUPP for
non-SMB2_READ responses and skipped the callback.

Calling smb2_add_credits_from_hdr() here also bypasses mid->optype credit
accounting and max_credits caps, and conflicts with callbacks that call
add_credits() on MID_RESPONSE_MALFORMED.  Reconnecting as
standard_receive3() does avoids invoking callbacks with a NULL resp_buf.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223170151.7557=
3-1-zhuruofan.zrf@alibaba-inc.com?part=3D1
