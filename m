Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418350;
	b=VwWbm4o/3Aikn+Zm9VW7kWIjO++hoSC6JwlBF6GMKEFJTScLclsaTstCeaeTTXa5v3c+
	 5Oha98rhyhyAXOvrIQzY59z/BfgfCXEFjXPrjOWb4CbOa1x6FKbkO0qE8QRNCcjgfI0qg
	 YR7eLSH/43HztJe88++PGT9Snc1nUyfq1jmBrHTqqbBTrmAWsNDlnkoaLIhT4iuFE/HVZ
	 OQfaLqpf/7I8nBg9ar42u1g+W8LaEhr/oliSczqLxO4EZQK2WwnFv/yWl1OIMh0k5YuxI
	 FkCt6QTvtNJZC97LC5q2g+Ef/zreDF8RUqFyhhQ0FCzy91IRybWyNhQiCpryBo7eYDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418350;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FQlqVC1n0y6J/S5idlbbYTyffC/69OKMBDxAfae3zTo=;
	b=T+VHX5LhNyEOff9HK8Asa9QBmatJzDIOh/PqTTqzb4swsfxmwy3mo3gbrL2hr4mOHSDx
	 JMK0y6nW9wVGVs5wkJW6n+QlBA1V/WYprcLewUViYaQF78yLWpr4vLv74EkKDYuqHPFNL
	 RPexQnHawdwGlEl2G9ujtnXPa0/E8mRWAE6O3219BI4fp61foA5w6a/L7pAFPx2vcjcBI
	 4XMBSHbLQ+xBOvkToG0EVEd605CR99pdX7DNgqxDWOJcSoHvU0U+5l+K/dA4joVrW0JgH
	 QrrfX9C34X6Foz2ryayMIMBUvcXJ+Dq+8vHLB800eyViSnJVuMzirboSbiXQ4U5HTOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MbAZOgLj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9173C606A321
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 10:52:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MbAZOgLj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20F1E1F0156A;
	Wed, 16 Dec 2026 10:52:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797418350;
	bh=FQlqVC1n0y6J/S5idlbbYTyffC/69OKMBDxAfae3zTo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=MbAZOgLjKrCk2TB0gI/CE/0YZV2sBvBf8yiyT9s28PrHtPG+XcfzJBvWpQPT4oAxA
	 jtEGpJESgzyfUP62o7+SIKJXvkyfn5qirY1RAdXmNLhleMNzRNBq47IWy9Sf7wVMxP
	 RIfwZ4dpUpheGvRiAEfapR1Wtmj45FuKHLh8iFCuNCQ4Ag3LqisqgT410Wifvsa7Vz
	 iWeWitsEnQzNfmBeHPvza5MM1bV+1HQvs3Jjin6cxVDI1NDOPaNq3SWjxeXRVBcw6F
	 HgZH8ApKcRRNLXOcYv8iDpCrlNwAvDgI/bpWJkoqdiWtRj9K3lXpTS2hzaQe/GKj4Q
	 iVmhrtnFqPgug==
Message-ID: <sashiko-outbox-272804@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 11/23] smb: client: add
 cifs_server_wait_for_exit_ms()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Metzmacher" <metze@samba.org>, linux-cifs@vger.kernel.org
In-Reply-To: <5242719aa551d3fdda6b54e30717905aa0f25931.1797416283.git.metze@samba.org>
References: <cover.1797416283.git.metze@samba.org>
 <5242719aa551d3fdda6b54e30717905aa0f25931.1797416283.git.metze@samba.org>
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
Date: Wed, 16 Dec 2026 10:52:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] smb: client: KCSAN race on server->tcpStatus in
  cifs_server_wait_for_exit_ms()
--

commit 051b33532f35ee77af3abb890613ddc30f03ce87
Author: Stefan Metzmacher <metze@samba.org>

smb: client: add cifs_server_wait_for_exit_ms()

This commit adds cifs_server_wait_for_exit_ms() to sleep for up to the
given timeout while waking early when server->tcpStatus becomes
CifsExiting, and uses it to replace msleep() calls in the demultiplex
thread.

> diff --git a/fs/smb/client/misc.c b/fs/smb/client/misc.c
> index a0e7818d3c8d0..197f39c231198 100644
> --- a/fs/smb/client/misc.c
> +++ b/fs/smb/client/misc.c
> @@ -1078,6 +1078,23 @@ int cifs_inval_name_dfs_link_error(const unsigned =
int xid,
>  }
>  #endif
> =20
> +/*
> + * Sleep for at most @msecs, but stop early once the server is exiting,
> + * cifs_put_tcp_session() and clean_demultiplex_info() wake up
> + * server->response_q after setting CifsExiting.
> + *
> + * Returns true if the server is exiting.
> + */
> +bool cifs_server_wait_for_exit_ms(struct TCP_Server_Info *server,
> +				  unsigned int msecs)
> +{
> +	wait_event_timeout(server->response_q,
> +			   READ_ONCE(server->tcpStatus) =3D=3D CifsExiting,
> +			   msecs_to_jiffies(msecs));
> +
> +	return READ_ONCE(server->tcpStatus) =3D=3D CifsExiting;
> +}

[Severity: Low]
Can this trigger a KCSAN data race on server->tcpStatus?

cifs_server_wait_for_exit_ms() reads server->tcpStatus locklessly with
READ_ONCE(), while writers like cifs_put_tcp_session() and
clean_demultiplex_info() use plain assignments under server->srv_lock.

Under CONFIG_KCSAN_STRICT=3Dy, KCSAN flags a data race when this runs
concurrently with cifs_put_tcp_session() setting CifsExiting.  Using
WRITE_ONCE() for server->tcpStatus updates would pair the accesses.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797416283.gi=
t.metze@samba.org?part=3D11
