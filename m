Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798664928;
	b=NtxnueqpVJnzw15jizr+/vMdwcPGQlK5JnTiOWNv8LzLTo9yqaJ0Kri07/hV6OIBa9Yj
	 ideCLKQtXWtpn0+KhEECOooaCA56F+9W3yqWtO7mGwflY+2U3JmgGixdX2/z8yuM59h1e
	 qOsez+KyKvbIFM8NkA3PZ+IzfOBOW8Z84JftcRpTCFLMmHi1KB2camKckaJQkbiZTLTVk
	 YZhnd+SAcQ6Dum6MRYYo3Og71HRitlmVUaKbMmGMI9CvGQrWiPAZmtisEgA7MFA9MNQH9
	 J+IjIlJ3EZqepck6UhS/hb4ODwu53sFp/626p8sFhtWAOUYYUA0otOYK+PD0nDSVMXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798664928;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YPo5bnyUCa6M3QLGjbQpO64rhHa14gV1sdSMOy9olEU=;
	b=B7UqWMtPimmUs+iFv/3r4outsJcRqgC2HI1wmM0A0Rw4jRkhvXnYxL3rvnOg99Sq0IqY
	 jJdBi5Ws3BYJqW3TitSvJ9epF3DacWDxBuywG+6QBDnnbRGD3f57qJmIrYKRV6Y24iTy4
	 Ce28gNINI3Y2C7vfFye9cop7mnBypYa6AIORC9orfEMbdMkguN+Kj/aiQtBrqHd9zZdM5
	 JX+NptmLcbxBbsXPeuLX33Z9NPxeAVw1R67HV20tSxdvL9mTn8LKTkZIbxikLO9XH6gIE
	 YtSLKyPFOfqt+vjUl4rg96HXg0H/FvWIeMGbRrPQskLMakVC8GnUD6ViUU7jwjzQQ1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sv3++HRv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63BD7606A31F
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 21:08:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sv3++HRv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2B7F1F000DA;
	Wed, 30 Dec 2026 21:08:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798664927;
	bh=YPo5bnyUCa6M3QLGjbQpO64rhHa14gV1sdSMOy9olEU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Sv3++HRvzi0JZECuiLW5nUyUpofk8MHL/YA6ut5MyrLmvns77rBxg5pdvSj3d5FFS
	 M4dqaUJNU3wukQpH8HcCgT05bkOpHOV1jw2QOVeBtC71qMkKUzHko7jEr1JJPydA3+
	 w4zv+vY3I/EPRorOjxF3SE5cQG0fC7GXW+Z7OjJVMu7G/qdNZ1j7Rb9olF4xQCAI9f
	 Ts2mxXBgUnNhP8iFEdYPMIX/kqK+3ybTrxWs0XtoWZDkl0B0udUSRMUyBg6Kbz5jyY
	 CXFO0xVMswCvc/WpgrPyNaaftug73DMdceDxjGwGXXQ0CUMCz9PkXL3jK1PMHn+55A
	 ONcWXiKzxtPsQ==
Message-ID: <sashiko-outbox-293309@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ksmbd: do not extend a named stream by a write of no
 data
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Bridges" <icb@fastmail.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261230205649.870791-1-icb@fastmail.org>
References: <20261230205649.870791-1-icb@fastmail.org>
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
Date: Wed, 30 Dec 2026 21:08:47 +0000

> An SMB2 WRITE can have a length of 0. For a named stream,
> ksmbd_vfs_stream_write() does not treat this as a special case. It reads
> the stream, extends it to the end of the write if that is beyond the end =
of
> the stream, and stores the result. The end of a write of no data is its
> offset, so such a write at offset 50 turns a stream of 10 bytes into one =
of
> 50 bytes, with zeroes at the end. If the file system cannot store an xattr
> of that size, the write fails with STATUS_DISK_FULL. At an offset of 64 K=
iB
> or more, which includes the end of a stream of the maximum size, it fails
> with STATUS_INVALID_PARAMETER.
>=20
> According to MS-FSA 2.1.5.4, a write of no data succeeds before any of th=
is
> is looked at, and changes nothing. Handle it at the start of the function,
> and only check that the stream still exists. If it was deleted, the write
> fails with STATUS_FILE_CLOSED as before, like a write of data.
>=20
> Fixes: f44158485826 ("cifsd: add file operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ian Bridges <icb@fastmail.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230205649.8707=
91-1-icb@fastmail.org?part=3D1
