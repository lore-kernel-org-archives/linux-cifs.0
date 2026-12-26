Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798317049;
	b=W1sVhA004s0ku52hWZz8cBrXjdeXQVvlfKR2LjaHuYOw920vCKeI3bTusStPqkKYVqPD
	 N8LmfpTUzn/EKrAw1zam1HtXNx2idOfj3GxH5LuFpgJ5a6aHsG34fl0ocDHYW+xir6Q1t
	 4jU5eXPUG3iN8QvNXzRVeig00Fo3sITqa3Cx3MD6DErnUBAr4THCCmpSdtLbWJN9JQstc
	 FXu+TJrHKdFltWP+7kKbnvfbtJXDxFjllsSo78yrD7bqa1bTFWU+r6ti8V4CuEks6HiiB
	 DNjZBiyPGYJ3mQdPrwzDofJj5NbgbFf8ZlsNJza/aL+7TIHA/XQhwyhcLjrsbrm8ShA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798317049;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hRAujljCAxnAW34Oz9n+uIMkWUBZemM7WEK8ihWOaYU=;
	b=bMFGr5hV42ANkCKRNS1w2gplChmku5ieqq1Oj/EqKMnsCqFqMVhhkJSMQrI5oR2AWdtd
	 mK1N3cgpGg+5kLm2O13Iu0OnQ6bIBJJivTLroQhpqVewxgnjR1UFtirtbNjReBt3ej0Wl
	 9AH0Dw1RmYOdhN/YqGCnBzH7xYK9oNO4C1fCjKqL047ISoFY4RnV+4NeU6qo9YNUO4ldX
	 hM9/fuJIpOdfxwh4RPSZxQWStTa/MaQZzmoSRmIq1DgNIB071tewSFOxPLPCm86hJIZuJ
	 U8Uwop4y78YYjz6Y4Y1kORswnDVQnIvHZD2GLN/iHRZVNcnoo1BrgG5KLwTeZmC1svQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PimT+gZ5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58280606A31A
	for <linux-cifs@vger.kernel.org>; Sat, 26 Dec 2026 20:30:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PimT+gZ5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C58BA1F000D9;
	Sat, 26 Dec 2026 20:30:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798317048;
	bh=hRAujljCAxnAW34Oz9n+uIMkWUBZemM7WEK8ihWOaYU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=PimT+gZ5Hz5PsvX5AVoRSV2FyeWw74mb2CNy8QomJXKrl9InYVCScJvcb9yMdyzYG
	 fo6LLzIxn/L98X0kU3eqKjHnuGhyrh5XlRHsn9jkqhz4VEgoxYCdTanzTXQtm7tIHO
	 kSxMYxe9nGa5IZhs+S9BCKEfuuBwrwGDqdhKyuCW+BgosxAG+HGPDX9N9pV/wJ7nEs
	 j4zr7ovgo2rB8ivd+d49ziJp094RUViyxg+nNSvs4lOsYjo0RQA61Hf5PXGJmbUN3F
	 +BbsWAsDOZOeMK0Ha3rVgW3vIuFQEH8oog6HPOpMDnb+V3qS343XlhGQ10jaHLeTMo
	 rEoqIJjjjmJEA==
Message-ID: <sashiko-outbox-289233@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] smb: client: fix data races in STATS2 per-command
 timing fields
Reply-To: sashiko-reviews@lists.linux.dev
To: "Frank Sorenson" <sorenson@redhat.com>, linux-cifs@vger.kernel.org
In-Reply-To: <20261226202046.268131-1-sorenson@redhat.com>
References: <20261226202046.268131-1-sorenson@redhat.com>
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
Date: Sat, 26 Dec 2026 20:30:48 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] smb: client: num_cmds =3D=3D 0 WRITE_ONCE race clobbers stats in
  __release_mid()
- [Medium] smb: client: unconditional atomic64_add hot-path cost in
  __release_mid()
- [Low] smb: client: missing Fixes trailer for commit 433b8dd7672b
--

commit 3097d5339167464fd52b6939a23e43bed19dd3b0
Author: Frank Sorenson <sorenson@redhat.com>

> smb: client: fix data races in STATS2 per-command timing fields
>
> KCSAN reports concurrent read/write races on server->time_per_cmd[],
> server->slowest_cmd[], and server->fastest_cmd[] inside __release_mid().
>
> These debug counters are updated by every thread completing an smb2
> request without holding any lock, which can lead to inaccurate
> accumulated totals and min/max values.
>
> Reduce the data races by protecting the statistics updates:
>  - Convert time_per_cmd[] to atomic64_t and use atomic64_add().
>  - Use try_cmpxchg_relaxed() retry loops to safely update
>    slowest_cmd[] and fastest_cmd[]
>  - Use WRITE_ONCE() for the initial assignment on first completion,
>    accepting the narrow race which might overwrite the very first
>    statistic.
>
> Update cifs_stats_proc_show() and cifs_stats_proc_write() to use the
> corresponding atomic and READ_ONCE/WRITE_ONCE accessors.
>
> Signed-off-by: Frank Sorenson <sorenson@redhat.com>
> Link: https://lore.kernel.org/linux-cifs/20261001223817.2542012-1-sorenso=
n@redhat.com
> Link: https://lore.kernel.org/linux-cifs/20261021031451.3376404-1-sorenso=
n@redhat.com

[Severity: Low]
This fixes data races in the STATS2 per-command timing fields.  Should
this include:

  Fixes: 433b8dd7672b ("SMB3: Track total time spent on roundtrips for each=
 SMB3 command")

[ ... ]

> diff --git a/fs/smb/client/transport.c b/fs/smb/client/transport.c
> index ea1f4fe42ee5e..62ba02b20a07c 100644
> --- a/fs/smb/client/transport.c
> +++ b/fs/smb/client/transport.c
> @@ -66,16 +66,26 @@ void __release_mid(struct TCP_Server_Info *server, st=
ruct mid_q_entry *midEntry)
> =20
>  	if (smb_cmd < NUMBER_OF_SMB2_COMMANDS) {
>  		if (atomic_read(&server->num_cmds[smb_cmd]) =3D=3D 0) {
> -			server->slowest_cmd[smb_cmd] =3D roundtrip_time;
> -			server->fastest_cmd[smb_cmd] =3D roundtrip_time;
> +			/* First completion for this command: initialize min/max. */
> +			WRITE_ONCE(server->slowest_cmd[smb_cmd], roundtrip_time);
> +			WRITE_ONCE(server->fastest_cmd[smb_cmd], roundtrip_time);
>  		} else {

[Severity: Medium]
Can this branch clobber arbitrarily many later min/max updates rather than
just the first statistic?

CPU0                              CPU1
__release_mid()
  atomic_read(num_cmds) =3D=3D 0
  (preempted)
                                  __release_mid()
                                    atomic_read(num_cmds) =3D=3D 0
                                    WRITE_ONCE(slowest/fastest, ...)
                                    cifs_stats_inc(num_cmds)
                                  ...
                                  /* later try_cmpxchg_relaxed() updates */
  WRITE_ONCE(slowest_cmd, ...)  <-- clobbers accumulated max
  WRITE_ONCE(fastest_cmd, ...)  <-- clobbers accumulated min

When CPU0 resumes, its unconditional WRITE_ONCE() stores discard every
try_cmpxchg_relaxed() update that completed while it was delayed.

Two threads racing in this branch can also interleave their stores and
leave slowest_cmd smaller than fastest_cmd.

On weakly ordered architectures, the unordered atomic_inc() in
cifs_stats_inc() and atomic_read() here can let another CPU enter the
else branch before the initial WRITE_ONCE() stores are visible.

Initializing and resetting fastest_cmd[] to U32_MAX (and displaying 0 in
cifs_stats_proc_show() when it is still U32_MAX) would let both fields
use try_cmpxchg_relaxed() unconditionally and drop this branch.

[ ... ]

>  		cifs_stats_inc(&server->num_cmds[smb_cmd]);
> -		server->time_per_cmd[smb_cmd] +=3D roundtrip_time;
> +		atomic64_add(roundtrip_time, &server->time_per_cmd[smb_cmd]);

[Severity: Medium]
Should this skip atomic64_add() when roundtrip_time is zero?

roundtrip_time is measured in jiffies, so sub-jiffy completions on fast
networks or RDMA commonly reach __release_mid() with roundtrip_time =3D=3D 0
while CONFIG_CIFS_STATS2 is enabled by default.

Calling atomic64_add() unconditionally dirties the cacheline on every
completion, and on 32-bit CONFIG_GENERIC_ATOMIC64 systems it disables
IRQs and takes a global hashed spinlock in generic_atomic64_add().

Guarding the update with if (roundtrip_time) avoids the atomic operation
in the sub-jiffy case.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226202046.2681=
31-1-sorenson@redhat.com?part=3D1
