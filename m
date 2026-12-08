Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760961;
	b=X8fTYI/Cog14gAGC4/qZalraO9BEczVMv3fq/SCWO3lVVDJtm8B4AIuKHBp/za+17lf/
	 yTDsGTe62lv97sdEyiY04kyJA7o7azsjMRmwA2x4iFR4lxMDdKuQqRDx9thpJBF5mVL6G
	 kDoiGEFZbPhYu14sjx2lQJplMXes8vQbMDzkGwAwZrMXinDhswJ9oz1lmwEboVNpLwPo5
	 z1yZT2rZ4LhGS4yG5DJ/4OfcEvr2rKcRO+ktn7lEyGvVXzxulB1Zjp5mDUkgenJEpsMK4
	 /oy2c35lw5d1cZP/au/fqmqEvqboZby5bkigReefoMOymjXvU+G3xFL6o1e2USIeR4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760961;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=O99taUjGJsjDjKzVcpAZjS72y/6oTakr3Gi9EWuqf2Y=;
	b=CcWQedn+Cj/+oq8pqobpQFjZ6exGHH2yttdoHXxpANIPEG5/nVU/IU6ZNZea0HYi9/aa
	 5jiI32kV2No8YBTI78OrCGSZGUZ1s40S9c8RBrSUj5TZF8LvWepdJvlrIP1d/6wBWFelk
	 4QNVIMaEC9sA1eT3EuULwhEd1zEMjV6OxUycM1jODDWMb8PnSYK1fgtcBTqdq8cWnekoG
	 qllcQEMQK6ib5PVUB0mTxFimEzrkO4IE/kycXdLE44vt11T88ZjLawV76iwMEi1/W4YKd
	 X4prFap/Igm3ZmOnYcylKaERuDZgnOmApI2DQP1St00rCzPAsx1oH+/ksJLe3V/5dVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=onfEh6fC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0C48606A31D;
	Tue,  8 Dec 2026 20:16:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=onfEh6fC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F3411F0092B;
	Tue,  8 Dec 2026 20:16:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796760961;
	bh=O99taUjGJsjDjKzVcpAZjS72y/6oTakr3Gi9EWuqf2Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=onfEh6fCwGCeW9XFI3iVqeofsUlswMX/ZNyv8yXYNglQH2c3uhmIU28ahsUK8Lna5
	 9MwhfmI15me4weI0zT4RiBqN6q9/w/RAYeAblViMvTK9bxqtWQoBo1WQhyxD5XBbyX
	 X1FDC4hUCqd8mfs5W1TAaimLoJZImkTK8KvwYWdeLArtJdukstrk/OZNu2dGedZ7LQ
	 vKOIbcGmqdnCyLFMj6m4+X/yLFeDep9WKX/8XsB/vlYW8+DprUwHCR5g1TGYEvHcBE
	 7E9oH3Oa9ubC6GT3y+YHy3faLmf2EKtCcrth5pHuMe7msnr9Ui+4LyTgkfne8rcvIX
	 xqOVWRy2irSKw==
Message-ID: <sashiko-outbox-257399@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 00/12] Add f*_xflags_{rw,ro}_mask flags to the
 fileattr API
Reply-To: sashiko-reviews@lists.linux.dev
To: koraynilay <koray.fra@gmail.com>
Cc: ntfs@lists.linux.dev, linux-cifs@vger.kernel.org
In-Reply-To: <20261208174557.468649-1-koray.fra@gmail.com>
References: <20261208174557.468649-1-koray.fra@gmail.com>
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
Date: Tue, 08 Dec 2026 20:16:01 +0000

Sashiko has finished reviewing this 12-patch series:

- Patches 1-4 and 10: no issues found.
- Patch 5 ("fs: add VFS implementation of xflags masks to fileat..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 6 ("fs: add UAPI implementation of xflags masks to filea..."): 2
  potential issues (1 High, 1 Medium)
- Patch 7 ("fs: add missing FS_XFLAG_PROJID xflag"): 1 potential issue
  (1 Medium)
- Patch 8 ("fs: let filesystems report fileattr masks on get only"): 1
  potential issue (1 Medium)
- Patch 9 ("fs: advertise COMPR/ENCRYPT xflags in file_getattr()"): 1
  potential issue (1 Low)
- Patch 11 ("ntfs: support the fileattr API masks in ntfs_fileatt..."):
  2 potential issues (1 Medium, 1 Low)
- Patch 12 ("docs: add fileattr API documentation"): 1 potential issue
  (1 Medium)

Detailed reviews have been sent as separate replies to patches 5-9, 11,
and 12.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208174557.4686=
49-1-koray.fra@gmail.com
