Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796266025;
	b=S0QS2ux4TPQj0QhCXylofzIj1M4edVPDyEplmrdjhSM3jIQUWTinQFTIhjVWE3wceiBV
	 re0M1jcMGIzv5Qa/LeM8yv2eg0JGWC/VlObEUIexZCROBnjA7UfKb2v90r/7H9RTDf9U7
	 /UQ+MUsob2goEUmINaQCQldIWycCr0dyZ2MdpM81YPPIiZwbsEza7bm0GlZGAQRO7AHMm
	 I/JWg31DBd+JO+EHyECrHnGKtjIcmvo216FoPQUhbqIn7/OfR8+OmWXEhCAAqvAYyKBza
	 V+8kuQYaFPOh/M2eUsOX930b1sJTkPEmoQzAkn+H+VokMRNXhRQJhJd450Yov50HxPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796266025;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=84tszUpafMX63TP89jpgpwTGgpaSFWbx58xxGF/qr7Q=;
	b=tj9nNQI0iWjfMtwEV3RSt2Cus/rNpt7EfRIwH44yHm2VvJ88ytyKGgGfM8px1Xqy0mEv
	 o8CWeKCcoAzZd2/4thOgC7+PGHLTXYKrKUvAAOmSp3JMLC51AwdFFF6B6AmEVkeyaFdsJ
	 Cxdbce2q03S3HbIxRfQx0dJwL3k0XkVlpF15tcvHzULpjRWty0PAOL1QUdsHw+O266D8F
	 vRRAXZXJh88Wbji/2QfgHB56Z8hMVD1ACanbnU3dtEj3wnnzfcfcW/MXUNRJBFd9jVJFu
	 x7Ix+WLKwQC2a3diy6uRId81MJgLbFBRZQ0/xyY5NWaK6GUZP9B0VbRvYkeoCMQ+s8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fZlHSu8f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2237E606A32F
	for <linux-cifs@vger.kernel.org>; Thu,  3 Dec 2026 02:47:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fZlHSu8f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C17DC1F00923
	for <linux-cifs@vger.kernel.org>; Thu,  3 Dec 2026 02:47:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796266024;
	bh=84tszUpafMX63TP89jpgpwTGgpaSFWbx58xxGF/qr7Q=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=fZlHSu8fZLDWmoPWFbIf7lSXSxyhWbGkgVqOVBPm3+eTiPImxKtI9bBqoh6Ae3beM
	 9y7dft59Ky14g/Ggjj/z5I+rGQNPBRAS9EQX0qMHBSdjxE/sDd5rsICICWvOpJoHhH
	 TMBrj1vBFBGRA+vMr+FFKKcid2d6nknxPz6fBCbo2bpj3U1Ljc4mWcIbX4zQK6LxBT
	 dBqj9w/fXKmnzhX30AawEswt+tjgk3alBegp9qDSW8ok9HqEuLoZJvBIhFeaZoweJi
	 aj4UaA7x7dh4gEfHvGFSR7vKkbF80TspkdPBl5j670SgnVIIKGXHrqinb7lP7+OqJC
	 UnmvrHfOIYsCA==
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c4d5b2db4bbso94948966b.0
        for <linux-cifs@vger.kernel.org>; Wed, 02 Dec 2026 18:47:04 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHqvmFiWC+q6vQ43ioOzsKVJleq+GUDOUuXyHy4oGsvA7xukS/M/djkVDhkXvbq2idCW9nLKmMydYYA@vger.kernel.org
X-Gm-Message-State: APuU4Z9O4ydnO2Y3vo5nAaxNA7o8fTwzm2TINCnPKD3uI4RwszhTLQMc
	5LdnH/OmpTYRrp1YBUnaSrGt9w7Cazu18ahCuviR3aJ+4WEmtXITFu2bPVUCdOXwf1nu9liBynW
	l8U43d29J+thQTED+jOBX+5zdRm37saE=
X-Received: by 2002:a17:906:eecd:b0:c42:bc58:f21 with SMTP id
 a640c23a62f3a-c5248fddd95mr40800666b.15.1796266023320; Wed, 02 Dec 2026
 18:47:03 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796244426.git.metze@samba.org>
In-Reply-To: <cover.1796244426.git.metze@samba.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Thu, 3 Dec 2026 11:46:50 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9DscctwO9nE-GrcNC8NOH40j9aieFY0dhcvG6SguYaAA@mail.gmail.com>
X-Gm-Features: Aa3M54r9wW_JYWejymQoJa1MnR7qnB76RhYep6PIFagTu1MCFIJxiUbgWJyMZLw
Message-ID: <CAKYAXd9DscctwO9nE-GrcNC8NOH40j9aieFY0dhcvG6SguYaAA@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] smb: smbdirect: don't use the iWarp port mapper
To: Stefan Metzmacher <metze@samba.org>
Cc: Paulo Alcantara <pc@manguebit.org>, Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, 
	Tom Talpey <tom@talpey.com>, linux-cifs@vger.kernel.org, 
	samba-technical@lists.samba.org, linux-rdma@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 5:49=E2=80=AFAM Stefan Metzmacher <metze@samba.org> =
wrote:
>
> Hi Paulo, hi Namjae, hi Jason, hi Leon,
>
>   - "RDMA/cma: introduce rdma_set_iwpm()" lets the upper layer decide
>     whether the iWarp port mapper is used for an rdma_cm_id. If iwpmd
>     is running, every listening and connecting iWarp cm_id gets its
>     port mapped, and a connect asks the remote iwpmd for the mapped
>     port of the remote listener. For kernel users with a well known
>     port, like smbdirect with port 5445, that's more harmful than
>     helpful: if the iwpmd state on both sides doesn't match the actual
>     listeners, e.g. a listener created before iwpmd was started, the
>     connection goes to a mapped port nobody listens on, while it works
>     fine without iwpmd.
>
>   - smbdirect uses rdma_set_iwpm(false), so iWarp devices always listen
>     on and connect to the requested port 5445.
>
> Jason, Leon: the first patch is needed by the smbdirect change, so I'd
> like to take it through the smb tree with your Ack, if that's fine
> with you, like "RDMA/core: introduce rdma_restrict_node_type()" for
> v7.0.
Looks good to me.
I=E2=80=99ll take this series through the ksmbd tree once they have acked t=
he
first patch.
Thanks!
