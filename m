Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798676387;
	b=SubgayAY42S9aARiqXhzz/VjuT9Niq2ykM3SUXHXw0IV0JgKOXF9HNRmVu5/OAQVCl64
	 Jl0ugy5GQ5O0/+Fov2kFb3egvF36RWNQcCbx4/asu4nFZBAgLtU+8bIQcL7unO2/jgQmS
	 ikyrAOnA4bpAES19y0Y6cnHuEeSOqv7hkDL/RGpQldn8zOULPVlXSg8lOyu2SuJrtQdQY
	 Gsu8jUTjSB4qDrrQ/EyXPBfP1QgYAvcvfiPBUW8MTzhsSwE3Tqufknf8TeAw8zkRiaXDK
	 JIILLmWJrCYlffqiUd6LRuO/tarnBx8Xn06yI0K+9W23FOdUF5L8rSFlyEJ8j4PYevw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798676387;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NXCQOMpF5id0Wue5GSN9Uny3dJfk5Dz0B2gmyHXk1Rk=;
	b=wYFPHhGg4jkyap3OksnQ+DxQMmJOVjYUfeWyCJWQfAkP8n9ll8h8F4pKimgJCByIM8cy
	 BTf/Y27JIhF2Zr4iwddWY/CW8F+KYNiS4FT2KL6q8WN5XX1V41n50fyr6qunPPdkkUAbd
	 uU+OhqdI2+cZM2yXTP9/ZK3uqXzEnvWsuiHsYngHFYR3mcsfU+F66zept5h2RbDE1tSea
	 2xQFiHmFz/17SXY5WMWB6CzgBGnGWyHnDatl7RC4W1pJB+l/qJWEgnzoE3hh+RzwXQ2kM
	 jOcxx9xtRO7F8CYu8gvmrTjQXkG91U2pIlTV9GTG/GHnxdYC7e9TrkUvVdZhrXp0TEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBRBpDxs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF446606A688
	for <linux-cifs@vger.kernel.org>; Thu, 31 Dec 2026 00:19:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBRBpDxs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90A821F000DA
	for <linux-cifs@vger.kernel.org>; Thu, 31 Dec 2026 00:19:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798676386;
	bh=NXCQOMpF5id0Wue5GSN9Uny3dJfk5Dz0B2gmyHXk1Rk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=oBRBpDxsP6BQhzfsbybYICtSngbTL8WEKRH81YLeP3SJNJBUAoq8zCU4ceFyV09w8
	 pHOnEF/oYFWcuPDpX/A1ddKbI4MaCXW8i3K44sYplAl3YDNp2HKqf+6gJI1/MPtX+9
	 xYnkOzfZyjg83xy6FrKSVE8KTGY+oG/xmk1yNpjeBII5KS9pm2omfQKEmavHG1iy6j
	 a/Ehvviv8wGJIcy07Dc2frl1/iDuIIhuomT4qJR0WEaN4gmOUX/ndcXG2n2YwAlKoj
	 Zhi7ytj0Go6hAJOowEY6u06cBB4sDTxg+STphmGoh2/JJNYd+UNNK/Jj1HzBfzyz01
	 qLnPguWURjSkQ==
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6de3e5774a8so3372839a12.0
        for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 16:19:46 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHcV0GO1kMmVxo+XvI7NtVQ5diFFamfCWOiaqYtP1f7g/4ZQk1mUzNWEngF1m6y+uSZRR5xuboBftHA@vger.kernel.org
X-Gm-Message-State: AB4q+uGSfc+UwV6PyKTxaNIkn6CgX4s4EOYVdwAboPDD5twuqFXlakIH
	lRVmxN4+WVi3oaoNl90YpJtwpidgV/3UsZnivH/plJvBhQg6OjfabuEVIrXOWR2OQaFAKv84SsE
	YKmRJ8yn6X46McENa2kO6WN+On31+lxU=
X-Received: by 2002:a05:6402:c509:20b0:6bc:a8dc:54eb with SMTP id
 4fb4d7f45d1cf-6d2fcc61492mr9595336a12.1.1798676385313; Wed, 30 Dec 2026
 16:19:45 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230205649.870791-1-icb@fastmail.org>
In-Reply-To: <20261230205649.870791-1-icb@fastmail.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Thu, 31 Dec 2026 09:19:31 +0900
X-Gmail-Original-Message-ID: <CAKYAXd__Aoy_dYKj9NWrbq2t+yiZ7djE4w758C71P3BnnY91Lw@mail.gmail.com>
X-Gm-Features: Aa3M54pjzUEkYST45o4PQqzBS6lPwLkHlU1GtTsn1bM55o1Pei8vEyESfnZgg-g
Message-ID: <CAKYAXd__Aoy_dYKj9NWrbq2t+yiZ7djE4w758C71P3BnnY91Lw@mail.gmail.com>
Subject: Re: [PATCH v2] ksmbd: do not extend a named stream by a write of no data
To: Ian Bridges <icb@fastmail.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 31, 2026 at 5:56=E2=80=AFAM Ian Bridges <icb@fastmail.org> wrot=
e:
>
> An SMB2 WRITE can have a length of 0. For a named stream,
> ksmbd_vfs_stream_write() does not treat this as a special case. It reads
> the stream, extends it to the end of the write if that is beyond the end =
of
> the stream, and stores the result. The end of a write of no data is its
> offset, so such a write at offset 50 turns a stream of 10 bytes into one =
of
> 50 bytes, with zeroes at the end. If the file system cannot store an xatt=
r
> of that size, the write fails with STATUS_DISK_FULL. At an offset of 64 K=
iB
> or more, which includes the end of a stream of the maximum size, it fails
> with STATUS_INVALID_PARAMETER.
>
> According to MS-FSA 2.1.5.4, a write of no data succeeds before any of th=
is
> is looked at, and changes nothing. Handle it at the start of the function=
,
> and only check that the stream still exists. If it was deleted, the write
> fails with STATUS_FILE_CLOSED as before, like a write of data.
>
> Fixes: f44158485826 ("cifsd: add file operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ian Bridges <icb@fastmail.org>
Applied it to #ksmbd-for-next.
Thanks!
