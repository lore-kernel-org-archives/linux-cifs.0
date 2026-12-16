Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455334;
	b=Rqgmqk5i8YttyDjCTXtV36+ptiDeCaYxM03rAI3ZN8OR33/eZkOC4i0kjIp7irGp5+BU
	 ipdVJMSgy8A0Xq/xuXXgZVJpTDvycP5TRPzmQxVtWFGxDHBtAiRHi6o3eSObnDRgbYjG7
	 EPr0uYl7UQwsRoNKhUTJU0QQV0xAVNqW3ZqRvQN/ikuGhvBH2cqYiXgKHM3KUa3Rhzfg0
	 ct0R9YS8DA3iHj7sn3rNBN5B2FXUPlOyOgm0Ief9VDs9NBuOR0tIIn22hGxNLWseE3ODL
	 fj+2yAsULd7dGygz230YfNo00O8IgfJ+fQOxOwZgBWBwjjHq3NWIgTell1yZUcmBXkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455334;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CTUAQaw3u3bON6AsLV7tbvL0/8JXL/9MqGB9JpdXJUA=;
	b=SIUaml1197/hqx/PjNGmUSKgv5vP80s1VWTz1LPBBC+FAQQueO1Qsj2AmbSqlMzeWL1A
	 cPUK+4iGLsvduJ25IhU50NFxW5iSC4UP5t3THosjEL+rEuBdFAP69E8AhDIa/OQLe7W1W
	 xWSWhMKP9W1gkZ16zPlYQgQInHx0XCTls2jFwKdTfftcxidfGvK5oBCtbvALMffA7XrVO
	 TLLyP3rXO5j5kkrwGEc4VrYFZfiKeGiaQJb9Z+RmOuU4aoIvoj+HuPOBH+g4psNfT1fRT
	 LPi/IPFcifvJyMoZGXAdjfNiR2sryRx94YFOraCzZXhFHfkXipQhcZoGsGojkX51jFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pmb2z8Aj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40066606A333
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 21:08:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pmb2z8Aj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 050F21F00936;
	Wed, 16 Dec 2026 21:08:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797455334;
	bh=CTUAQaw3u3bON6AsLV7tbvL0/8JXL/9MqGB9JpdXJUA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Pmb2z8AjHDNwhV5yxq1oKxwsa0X6NyGi5GGSHn+y6fgVLKJFRM9FxnSz6ZYodxF1r
	 4WGPqBn+DhF3+vHaZ/dprBz6qxep1gooNNUMS7IvlGq0Cc9PR3OuFHwAnwcudRyEdx
	 DDHlxTLCya/e7VWO9Ha7GgTNB/Sl4/1feU1gpDgrpIUWl4wEum0+3lSCZMSgP2Wca4
	 VCWHkUMkr4V/qCcv0+/z2WxnHkUqgBoKC2oj/MQPMDWRChQY9eCGzw8g6gUgY8jPIm
	 GqWMIKFjTebod0l6g/1TDF62+DkoKXcpWpDQz710HLtIvToXNVCFzrku/IRWwpmIuM
	 bB7w4LeLbeVjA==
Message-ID: <sashiko-outbox-273896@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 12/24] smb: client: add
 cifs_server_wait_for_exit_ms()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Metzmacher" <metze@samba.org>, linux-cifs@vger.kernel.org
In-Reply-To: <c67dcd469c2153b82c1951a75c11dda9331d5dba.1797453368.git.metze@samba.org>
References: <cover.1797453367.git.metze@samba.org>
 <c67dcd469c2153b82c1951a75c11dda9331d5dba.1797453368.git.metze@samba.org>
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
Date: Wed, 16 Dec 2026 21:08:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] smb: client: KCSAN race on tcpStatus in
  cifs_server_wait_for_exit_ms()
--

commit 6295ca6cfeb44ce545ee2216a244ae1c0cf23781
Author: Stefan Metzmacher <metze@samba.org>

smb: client: add cifs_server_wait_for_exit_ms()

This commit adds cifs_server_wait_for_exit_ms() to sleep until a timeout
expires or server->tcpStatus becomes CifsExiting, and uses it to replace
msleep() calls in allocate_buffers() and is_smb_response().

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
Can this trigger a KCSAN data race report on server->tcpStatus under
CONFIG_KCSAN_STRICT=3Dy?

cifs_server_wait_for_exit_ms() reads server->tcpStatus locklessly with
READ_ONCE(), while writers such as cifs_put_tcp_session() and
clean_demultiplex_info() use plain assignments under server->srv_lock.

With CONFIG_KCSAN_STRICT=3Dy disabling CONFIG_KCSAN_ASSUME_PLAIN_WRITES_ATO=
MIC,
a concurrent cifs_put_tcp_session() store while allocate_buffers() waits he=
re
will be flagged as a data race.  Using WRITE_ONCE() on server->tcpStatus
updates would pair with this lockless READ_ONCE().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797453367.gi=
t.metze@samba.org?part=3D12
