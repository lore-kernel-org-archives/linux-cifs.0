Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798091598;
	b=I2RKmmDpkrsE6Ndx51di15AUqrctc658tC5V029NeDfrbexvsgyPYeSVVhH8Ht5UKHEA
	 LOCYE5s/elQxjrh5FgjT6/LaMMfYf3pWelbvH+ymDvFnyjiYtfPojs4fdiEKVqbe24FZS
	 t/VtPcFWI7YdJKGrzvMBpKJmUBxfGEx5sYP5pJ0xwrTi/8WzC7EgScZP2QZOWUBDs41LJ
	 1p2BxI0nnj8aA9wUmiAgdXeuQi8SkrprA5SWb891l4W7w+kcbFUrJdt+OKfCAUBCkNuDO
	 tIZWv2fw78DrymMnHgukhljnORfh+9z00mRS/MSIUFW9Rr2EpjSasWVq97WDrRpgBpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091598;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vmGeKBWu3kxPldbEAF5VRhse9SQv7mWLtaac8XaU6sc=;
	b=aCUnDyQCJdelYJYVdAECR6aT6RPEpva8DVvhMWSW78DkJLaIauvF7Bgyr//3iY3ZDUW1
	 EcBNlh4tw34UXteIsCFAIt9k9OrD/HaffLwp2uhNCU69nE7/Ps5pPnsjD47RNPCTq6vhD
	 PS0+EvKoI0p/OvIb+k2iPZfnIxfjJ63753Sg3f1U4vQFtMkQWpE3lDauxpkGhYX1SEh0B
	 HRHutELPYBlEeUAxJQs6CtCYA3ha5uD5XywdCLrphJln+m5k4lmCkiybgQ/gSDAZeaEta
	 1UvZslzclGQhGV9QhtzLu57Y/QHmwQx78xt9j5Z085NH6ZRp32xbE1CYG7kuLJPk/LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Da66woOk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27065606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 05:53:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Da66woOk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 949BB1F000D9;
	Thu, 24 Dec 2026 05:53:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798091597;
	bh=vmGeKBWu3kxPldbEAF5VRhse9SQv7mWLtaac8XaU6sc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Da66woOkUHdii8SPZji6vt8Kgp7Mps06ta/Zg7IZnT+Vkhs+KuzEqzuMcK+P1oN1K
	 AhCYLB5dqhkryWUzRQqK5bIQp3iWZVMN6K4BpvtMTxZJ4X0i/TxLEFiWykcLwqkMU3
	 PVWXR0LO5FhaEX+opIzaE1h2gn11xiv3I2YqVmEe3iwYxchqewVsRbkNfXUWHOMeK7
	 DOfvNSoEikwFn+kLuox3Lx2kPQ8o3dNtybWdyUq4jrnzHVUSutoSctTmOYUA6yfZ07
	 u5c8YaEf62Z4aDq5eb4O3Q1Aib0LgCBc8kKIQ+aypCK3X3dioM1w3aeW1wbikwFByl
	 qsM6LYoofKDOg==
Message-ID: <sashiko-outbox-286901@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7] cifs: reject large encrypted READ response for sync
 mids
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruofan Zhu" <zhuzhuzhuzai@gmail.com>, linux-cifs@vger.kernel.org
In-Reply-To: <20261224053920.47937-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261224053920.47937-1-zhuruofan.zrf@alibaba-inc.com>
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
Date: Thu, 24 Dec 2026 05:53:17 +0000

> receive_encrypted_read() and smb2_decrypt_offload() assume a large
> (> CIFSMaxBufSize) encrypted SMB2_READ response belongs to an async
> netfs read and pass mid->callback_data to handle_read_data() as a
> struct cifs_io_subrequest.  For synchronous READs such as SMB2_read()
> or the related READ in smb2_query_mf_symlink(), callback_data is the
> waiting task_struct, so a malicious server can make handle_read_data()
> write I/O vector fields into task_struct and corrupt scheduler state.
>=20
> Only route the response to handle_read_data() when the mid has an async
> receive callback.  To serialize smb2_decrypt_offload() on decrypt_wq
> against cifs_demultiplex_thread() lookup paths
> (receive_encrypted_standard(), receive_encrypted_read(), and
> unencrypted find_mid()/handle_mid()) without dequeuing async READ mids
> prematurely, track demux ownership with a standalone bool mid->claimed
> under server->mid_queue_lock.  __smb2_find_mid() skips claimed mids,
> [ ... ]
> without invoking callbacks on a NULL resp_buf.
>=20
> Fixes: c42a6abe3012 ("CIFS: Add capability to decrypt big read responses")
>=20
> Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224053920.4793=
7-1-zhuruofan.zrf@alibaba-inc.com?part=3D1
