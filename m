Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798764217;
	b=WN1Vo6dZNhsL0gT2EReZGGeoxQu/daRhU47nPIZS5k7Fw++/dExuJ+pRtCo7xitxeRAf
	 CGQfg+0dz8rMN4qDwcRUNFuaBOZbJ8dOqbplrMnM1zpXbOt0l7bTgZCpEKqBNEbvWwGpk
	 G4YCN5vizaUdgdEzoeDGVHNYYqumWOGGsMq7RXOFo6hLu/lqsBWGwHCDEYiqCI3Zq82vy
	 0tHVdDpVzzylQ88z1UqYkpXlk49e1HsD9WdBc9oD+r5UTR4IJ0oLPF1kgr1Z7Lc6FtxIx
	 4u5DWhS/MM4YQ8BN5ZeTA0qAnAHnvPhRqBKQB5jTxx1K4DOGMFPMdPlcrGggmWkJIuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798764217;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MHXL3w6pmBNYMOwwgBb7VNBlvJpkrFnqNDjRqpUmz8U=;
	b=XSAh9H38GVj6s0Tw3JynOs/9sBcKBLvSYvVWVZRNH5hWeGAfYRc5tp52nhNS7LnqYz0t
	 qhoiH2iG9v0FwxfLXa2htoq7W68RDKuATbiqlutc+HjzXL9Lz0kHoIKwihPo/fgB3SkAX
	 DwUXGrr5Sy/L/Rxmr1X5LsEYXC5GlBfyCTY9oMFYP7W26BLCQvI7AagkYMZFuxMUjhPWN
	 G/EIQQVZ5UpjO5roOsu9OmeF2OUaJ0LDSNubAs99AbS5T0zJQ+cG2J64QGcwhOIPwcQyk
	 7uOeg1Iw/iR6CfVsuij0sQSrQVuycuzqok8VP8MyHoBFAYVJX30jo7PCZ8miUwA6aUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YeYepPEA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 852E8606A31F
	for <linux-cifs@vger.kernel.org>; Fri,  1 Jan 2027 00:43:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YeYepPEA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0582F1F000C4;
	Fri,  1 Jan 2027 00:43:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798764217;
	bh=MHXL3w6pmBNYMOwwgBb7VNBlvJpkrFnqNDjRqpUmz8U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YeYepPEAc4D1AXs1V78Mjx0/h010kMrWRXwBzkYXENHyrmwJPZo/AFIdtfS1DmsOx
	 r1yk32bsLm0z03iXJaoKUcOmyngaRBcunmTD/S8hPU7rY8BIllLI7mb4mDvCb2bA11
	 UljZlqgRgDGJZYAwytZ4gLIC0TTPCrYKyVejdvg8RaaKrVbrwvMZQhhQeodY5OPREv
	 jTsLkraz1qyYJb3MCgIcxo0de5s3proKbtoBqCyAvN/jAhiAG8jSvZqURoF/KR43C8
	 7qGeFnhqG/I0yT+D6kzNZTWJ/jqutBKp/abFrpE6U/bkZeUr/FnVoeZxl8utJhdnu1
	 hmxtbDPvdeG+w==
Message-ID: <sashiko-outbox-294402@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] smb: client: use the PDU length for READs in encrypted
 compounds
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?T3JrdW4gRW1pbiBTYXLEsQ==?= <sariorkunemin@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20270101-smb-encrypted-compound-read-v1-1-f72997454d5c@gmail.com>
References: <20270101-smb-encrypted-compound-read-v1-1-f72997454d5c@gmail.com>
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
Date: Fri, 01 Jan 2027 00:43:36 +0000

> receive_encrypted_standard() walks the PDUs of a decrypted compound
> frame.  For every PDU after the first, it copies the rest of the frame
> into a new buffer from cifs_buf_get() or cifs_small_buf_get(), which
> only clear the header or nothing at all, and sets server->total_read to
> the length of the current PDU.  server->pdu_size is left at the length
> of the whole transform frame.
>=20
> smb3_handle_read_data() still passes server->pdu_size to
> handle_read_data() as the buffer length.  handle_read_data() only checks
> that DataOffset + DataLength fits in that length and then copies the
> data to the read iterator, so a READ response later in a compound can
> point past its own PDU, into the part of the buffer that was never
> written.  That memory holds whatever an earlier response on any cifs
> connection left there, and it ends up in the page cache or in the user
> buffer of the read.  A malicious server with an encrypted session can
> do this by answering two outstanding async reads in one compound.  The
> signature check does not apply, as the message was decrypted.
>=20
> Commit f73726b83e47 ("smb: client: fix server->total_read for compound
> encrypted PDUs") made total_read the length of the current PDU for
> smb2_check_message().  Use it for the READ handler as well.
>=20
> Fixes: b24df3e30cbf ("cifs: update receive_encrypted_standard to handle c=
ompounded responses")
> Cc: stable@vger.kernel.org
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Orkun Emin Sar=C4=B1 <sariorkunemin@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101-smb-encryp=
ted-compound-read-v1-1-f72997454d5c@gmail.com?part=3D1
