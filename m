Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595263;
	b=W5z6xlgWQCSCYzfpLPHZmjXqW+bfnNvUEYnJPPriHrwDdPbtin7ghHwqB9cmnOUt1DuO
	 Ul+CHgC8aV7hpHvxax7j39q0DWMB4quo13gNRurWVAkZRjS1mwWLJp3MJEkbkOZsY9kyi
	 gyI3iodJqSaRgNiDhJkl9fOQGufSe0n2ucH84IQ0KjOpFiL5AdKXcOV1BLwtgIlJ/O9E4
	 SWWwQix7UAIr4cyA/t83iv0/QcZFVDJY/++Mud1Yy6gG8DtEBxDI610jAWCq2LbPqjCOg
	 y6B9B6+WwEQutpKcC8NTOXANJ025Yd+krpY/b1A0LNLCIQkX3yP+kHYBQcbTrlCpB5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595263;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LS9xwEqhUmuj4+ND2cAMNXjoP/WgGzUtvJJD/moObZM=;
	b=cWSWQFzux0tKn8BHxbbHuMNW1Ix++A3OIBNTu3A18rLorLM1h3qmqd205yJxaqe1byHv
	 BFjRxzWSl9pMqzrecS8EMfcrJiIxWle5S/oP6pAnrYDkL7ESpAVYq9IkgqdlQV5++Y4dY
	 KH6bPMAwo47aOSdYWjG1d/En7qQBZT5aviUWvsyEETVsWX9yMA6+0OTLSvrVncB7NpqKJ
	 TSRLyX295TQPRjW4yrcb6JFLh6lgUuHv7utr5PSG+yHSiDDaYwhMO6ykjVJW4vNYuewW/
	 XTtuGqXGvCAe2RBi4FgNyTfqeMLxuECMOivKrv6ELZYM9gsceg2A/U8pHuH+d0HxMwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JnW3TAv2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BBAD606A32E
	for <linux-cifs@vger.kernel.org>; Fri, 18 Dec 2026 12:01:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JnW3TAv2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83F1D1F000DA;
	Fri, 18 Dec 2026 12:01:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797595262;
	bh=LS9xwEqhUmuj4+ND2cAMNXjoP/WgGzUtvJJD/moObZM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JnW3TAv2HnZiLEwFZLHntB+Dylvs8vWVUFEsW5XZEnfVtLg52xKzHTi32NkXwGr6N
	 fKke5hEjJEQlqARPF+6TNb/mWDEVlPzzDJ8m1ad+1E7QZY/JJOhemeRQ8ms4pGmmWu
	 f8h/m9Z21aIZnExoAB6rsH3e47FbrQLwBVoBiLEGga+zfhjjiLXjv7em4tkm5naD7j
	 TttWNbEGlsvNFjvqXxe5AShYPMIOYee1g8sn5JBTQFjg6CQXcBaq24wYNmVaUqRDdI
	 Tov/yEVBv/OxKkWOfpGvcvT7o3/fBnHOYC+vGIipryqxypJJdrJwg93DHtjQE7/do0
	 FWIlG/c4I55ww==
Message-ID: <sashiko-outbox-277529@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7] ksmbd: build a response when the connection state
 stops a request
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andreas Claesson" <andreas@aclaesson.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261218-ksmbd-conn-state-rsp-v7-1-a1773b3e0479@aclaesson.com>
References: <20261218-ksmbd-conn-state-rsp-v7-1-a1773b3e0479@aclaesson.com>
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
Date: Fri, 18 Dec 2026 12:01:02 +0000

> From: Andreas Claesson <andreas@aclaesson.com>
>=20
> __process_request() does not run a request when the connection is
> exiting or needs to reconnect. check_conn_state() then writes
> STATUS_CONNECTION_DISCONNECTED at the start of the response buffer,
> through a struct smb_hdr, which is the SMB1 header, and
> __process_request() returns SERVER_HANDLER_CONTINUE, so
> __handle_ksmbd_work() goes on to set the credits and to decide whether
> to sign the response.
>=20
> Since commit e2b76ab8b5c9 ("ksmbd: add support for read compound") a
> response is only sent if it is pinned with ksmbd_iov_pin_rsp(), and
> check_conn_state() does not pin one.
>=20
> For a single request nothing is sent. On a session that does not
> [ ... ]
> is_chained_smb2_message() into smb2_end_compound_rsp(), so that it can
> be used here before signing.
>=20
> Fixes: e2b76ab8b5c9 ("ksmbd: add support for read compound")
> Signed-off-by: Andreas Claesson <andreas@aclaesson.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-ksmbd-conn=
-state-rsp-v7-1-a1773b3e0479@aclaesson.com?part=3D1
