Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455760;
	b=ShImkWSWkmsRiW6t40xjuL6spinYLIfJ/Fp5YwVS2rLGa9Kqz8bnuUvk+uylCkzMyupK
	 zrvIqKkYa0/eSr7V41T+9JhNOZd7O0L6pflgqFBeOuLFf7NgPBxYjzH05fdwomLJXLEEg
	 D59u34Y5D48llS2eJDZ1NrEbPHNnGKxyJgajQS4RCiTxXTv5Lo3EOxMbB1g2CYV6JxHFk
	 tRNjHlTZtJt/ZJoPJrOiHqh01f98pRHxvTYX5vLmcRLhb88iTkNVqCkgQOIZwYBPYHDdQ
	 YKM3yAbAjHaxj5Ssj/8rTiMjY5jTolR/tQLQQPjAdTQxWQRmgCCG27wz+CqOF4V+ZNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455760;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LXjmDOWhvut0uVU5lQNtjhptOff6vwzIzEdV8V/EOQU=;
	b=oTbHjJK+z2OvyQ+gyGQV0lCyyVftE9TOEnPaL0O+5Othv4L+Y5vkI1AZwkClWhGsWm2D
	 WwMT7jr8+2TlLQXM1iKe9x4RQONV/rZCbsYbg+hadDufFR3vZ0EJzffgvEaMHxLF/Qqrb
	 jVyrUktCc2IZgXGiP6fqzp6ZGzEgxMXjLPaLyhitVrALJhiP7Ckd+SJo1wFZcGNkntHKR
	 830Pw/Hb1P+99hNcxpjR7YY8PbqxhgpM0EoESggmGu5SU9UPO8dHnB37LAAd/EyA5g20W
	 4/U1S+aFJxPq24Ve4Nug2rZFzaRmyUOmGtZ0AkmRS5X4EFoe9VS5Nlq62UKxfqIuCkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X7j47A0J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D02A1606A324
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 21:16:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X7j47A0J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84BDC1F00936;
	Wed, 16 Dec 2026 21:16:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797455760;
	bh=LXjmDOWhvut0uVU5lQNtjhptOff6vwzIzEdV8V/EOQU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=X7j47A0JaEnjIV9o/2+FCdqv4PFGm2UlHBi1PGd4UFHNcLTdZmgP9jz25maq0o9PT
	 LP7YxEgR2ZvXfy0CvfFyxlLgjS6L343gT+MLVxjUOE0wyaNOLhb9fERzfY2fnBDQ1B
	 K8J1njWWBvvWv3lRlm59a5M12MQzjmLyu1UUfhAmmayeircosz2hAEBh5AA2Rgxu7F
	 nPkbDvu8YklfK9ZOFaWX6t7dY6lzzN7SZFOsTkRHKA9WB9X26thcCz5cwEAOzcHPGS
	 CLxSf4tF1RkusGv/5vblnLipcwp+BJ+QHfjfkm7cRAgVz3MzG8HDUu7skJewjtSF9r
	 Enwpgz9a7SiGA==
Message-ID: <sashiko-outbox-273918@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 10/24] smb: client: wait for pending mids instead of
 sleeping 46 seconds
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Metzmacher" <metze@samba.org>, linux-cifs@vger.kernel.org
In-Reply-To: <d95b266b2fae89cb1a61dae5abdf53f8659bd885.1797453368.git.metze@samba.org>
References: <cover.1797453367.git.metze@samba.org>
 <d95b266b2fae89cb1a61dae5abdf53f8659bd885.1797453368.git.metze@samba.org>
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
Date: Wed, 16 Dec 2026 21:16:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] smb: client: unmarked tcpStatus stores race with lockless
  READ_ONCE()
--

commit 0fa7fec2d4d2f7a2180981c3b0ac26e1342ac9b4
Author: Stefan Metzmacher <metze@samba.org>

smb: client: wait for pending mids instead of sleeping 46 seconds

This commit replaces the fixed 46-second sleep in clean_demultiplex_info()
with wait_event_timeout() on server->response_q, waking it when the last
mid is removed from pending_mid_q while the server is exiting.

> diff --git a/fs/smb/client/transport.c b/fs/smb/client/transport.c
> index ec8d43c26d08a..f680d634e7c0f 100644
> --- a/fs/smb/client/transport.c
> +++ b/fs/smb/client/transport.c
> @@ -120,6 +120,42 @@ void __release_mid(struct TCP_Server_Info *server, s=
truct mid_q_entry *midEntry)

[ ... ]

> +void
> +cifs_wake_up_mid_queue_empty_locked(struct TCP_Server_Info *server)
> +{
> +	lockdep_assert_held(&server->mid_queue_lock);
> +
> +	/*
> +	 * clean_demultiplex_info() sets CifsExiting before it checks
> +	 * pending_mid_q under mid_queue_lock, see
> +	 * cifs_pending_mids_empty(), so either it sees the removal of
> +	 * the mid, or we see CifsExiting here.
> +	 */
> +	if (READ_ONCE(server->tcpStatus) =3D=3D CifsExiting &&
> +	    list_empty(&server->pending_mid_q))
> +		wake_up_all(&server->response_q);
> +}

[Severity: Low]
Can this READ_ONCE(server->tcpStatus) cause a data race with unmarked
stores to server->tcpStatus?

cifs_wake_up_mid_queue_empty_locked() runs under server->mid_queue_lock
without holding server->srv_lock, while writers such as
clean_demultiplex_info() and cifs_put_tcp_session() assign
server->tcpStatus =3D CifsExiting as a plain store under server->srv_lock.

Under CONFIG_KCSAN, a concurrent mid removal during teardown or reconnect
triggers a data-race report, and plain stores do not prevent compiler
store tearing.  Using WRITE_ONCE() for the server->tcpStatus stores in
fs/smb/client/connect.c would pair them with this READ_ONCE().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797453367.gi=
t.metze@samba.org?part=3D10
