Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798164196;
	b=o1DR14RMe1WU+nU1QSkjivrClinx2BlJJ4YuHL3FVw1XNsIPc6Oo0Z2533ClKJ9XrgYZ
	 hB687xt8Qoo3Uqw5O0CrIUDPG2X9xJMUNxKnbiUdB9xJaYOUfSBQn7xbJI4t73k0t0Lna
	 yGMK3zITdFT0KVcoya9OSE2SUMgkKdod7LAVNQBynu6axmq8KEGa7mSkIbZ7Ty5UEG31+
	 8IW5vr7xlmNK4nwGVLBACNBMlQOABhStnPWSBDHcepSVZKTIYwXONMVwhRGsfAjEQawzD
	 35H9UGasuLANTtTjxUUrsqj1Ed8TU+h7ul6otqEem28W2tJ9cLkzGu/EbOFDKVnx5KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798164196;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gw1uwLxyG2GOxfa/NKAEjJr9Q1475EYTAkgyXRJlu2g=;
	b=1wtCuilzO5kg0RwVNDkF1AUcPHUKeKdRmZ2Rf+vpd7gUJVS0r8zKRVzhW4No5M1ilpex
	 QaRbToP6S7U6BlRJmpn45FDG2XkAraEmxfgmDLGLEjCtaQJUEMaWmz7+tlzz9vKNhg0qF
	 K0ouXD12bSVqX7GeL6q3baBfPPAr3IKd9ubyHjTKP1vTQS9KKqNNWsXaiIxQ3LC/0LALo
	 czeZtOQKi27GbCGtCuNZSaM59M3OuLDQCtXniqlBmwx5TDVI5co6UdLxxEGKwDi/k+jqx
	 xmW2yOBmS/gvRS4XevgfPW5TKZ7Bk1mzBcibA5gtcu5wH492FUMZ2iwsgWnre2NxVRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NngsC1ei;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 512A8606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 02:03:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NngsC1ei
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E9011F000E4
	for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 02:03:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798164196;
	bh=gw1uwLxyG2GOxfa/NKAEjJr9Q1475EYTAkgyXRJlu2g=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=NngsC1eiuicdZE1u0ec+F1OwIYBGcDR2nNbWmliYzZwyfDIkvtW8TgPCH4nWKbSyk
	 EE0yjH/90O3Zg2GueH22fdfp03RbrSM1n92bvdm2tgZ3vpjTgzL/RJKOYTWV8km9oO
	 frFsNl+ZIkQUrsqe3oDslTpMz2+6wJmSY4QqCTlsURjypiyNDHUgOtIUGVVZWGTaih
	 cb6d2bgIfldZWlnlFpb0bTBqdmstlQvuA0qmHCc64zjhC1vu2gg331uB0PgEVttpZg
	 +jBiVpo7IUrjqg74EqnP3uPyUWG0fhOwFRtpC73S2I9li8V4MgR73P6OFCMDNSrJuN
	 Y2LkCA/zK8slw==
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c598e3634b5so566996866b.1
        for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 18:03:16 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH1xby/6Yd6kJdelHb4z/FbO5tFofUuWQbHA1uJk5MbHYzURmTZwq5DCOqtBttVXgYWinsVr0JSec1x@vger.kernel.org
X-Gm-Message-State: AB4q+uHEfuZZVu2o5LnrT8NibdWw93mFfoVQFasdmhV8FfX25pXnXcpI
	KswSoTQNOVKYWyB++IpGv369qBQemVYLGtpSJBvf0Kf5htk16ufFtB5TF6EUhUvM3zWs6Rkj3tr
	BYAmVkBpRPeTUOZ83S4d/zK+HDGClYJs=
X-Received: by 2002:a17:907:1611:b0:c52:4f3a:bb15 with SMTP id
 a640c23a62f3a-c59ea80cd29mr694443766b.19.1798164194814; Thu, 24 Dec 2026
 18:03:14 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224063958.52043-1-choam2426@78researchlab.com>
In-Reply-To: <20261224063958.52043-1-choam2426@78researchlab.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 25 Dec 2026 11:03:01 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9V23gd-OHuxEBg0tD-m9mwxA4w8ME-XsQwycVc0seJgw@mail.gmail.com>
X-Gm-Features: Aa3M54qVBxsLG3dYs3_VNQXhiod4cKkhJ0RCa4RxnUOorpuYp7rMgMGDYRUBl9U
Message-ID: <CAKYAXd9V23gd-OHuxEBg0tD-m9mwxA4w8ME-XsQwycVc0seJgw@mail.gmail.com>
Subject: Re: [PATCH v4 0/2] ksmbd: require FILE_WRITE_DATA to fill holes when
 clearing sparse
To: Yonghun Shin <choam2426@78researchlab.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org, 
	Hungyu Lin <dennylin0707@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 3:40=E2=80=AFPM Yonghun Shin
<choam2426@78researchlab.com> wrote:
>
> Clearing the sparse attribute fills the holes of the file by writing
> zeroes, also through a handle without FILE_WRITE_DATA. 2/2 adds an
> access check for that. 1/2 keeps the file position that clients see
> in struct ksmbd_file, so that looking up the holes does not move it
> and a refused request cannot leave it at a hole.
>
> Changes in v4:
> - 1/2 no longer opens a second struct file to look up the holes. The
>   review of v3 1/2 found five problems with that open: it ran before
>   override_creds() (High), a read-only open can fail for a write-only
>   handle or on remote file systems, reopening has side effects on NFS
>   and FUSE, it raises fanotify permission events, and every request
>   queued a deferred fput(). None of them applies any more, since v4
>   opens nothing. Instead, as Sashiko suggested for v2 and v3, ksmbd
>   keeps the position of a handle in struct ksmbd_file and leaves f_pos
>   to the VFS. This also covers FSCTL_QUERY_ALLOCATED_RANGES.
> - 2/2 is unchanged apart from the context; the review found no issues.
> - Rebased on ksmbd-for-next be8a00e8dd1c and tested there.
>
> v3: https://lore.kernel.org/linux-cifs/20261224012020.792-1-choam2426@78r=
esearchlab.com/
> Reviews of v3:
> https://lore.kernel.org/linux-cifs/sashiko-outbox-286718@kernel.org/
> https://lore.kernel.org/linux-cifs/sashiko-outbox-286719@kernel.org/
>
> The tests are listed below the --- line of each patch.
>
> Yonghun Shin (2):
>   ksmbd: keep the file position of a handle out of f_pos
>   ksmbd: require FILE_WRITE_DATA to fill holes when clearing sparse
Applied it to #ksmbd-for-next.
Thanks!
