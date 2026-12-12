Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797100070;
	b=VIHq6swP1n0zWw/XfrSnd/QaPJ3FdQ+oatTUAdC+ftyBof2eW6cV4Y0JHWemX0kq1xkO
	 SgkGW3TAFmG/9MsOhZqHSNY4kbCX7CAwt+hzPN1OxOaIPELsuRBRViXY5W46wgMJ2QI+g
	 lRV/1caVtocyrWRDkoNRt7rZN+OjEA8akG5hhPMnJzIT1Nb6nA8+Lo1kKQOxmhMjCv/JJ
	 ViaDy75xzHwcrf8YwaPvl5n0DJ24TTJTASuBnwu6cV9WUb5gz+eJiefOoaPn/awdqTeLa
	 vH/ISIQ+BssmUe/nG6IMp3Qnh6ohKGDYYaHqeDgqLduSlaaHahAwhY/qJdFdqYRe4CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797100070;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ycxgUfTKLO1rZjGRXStR4hFskBXG8p0bE33RS6UvzIE=;
	b=0HNtzZCUbYTW2vwfPc3IXLf5xYwF7F5pDwVOMV5+6Au7u3Z5dV5tMCJCYXUlqk/pYs4Y
	 pTlz2vaYupXoQSPDI/ccR0Hyd5JY4wJTYBpKF53qxHEPE7VBR8M9FBnypc9LZox2NrTnP
	 Bas4TfvDxlloiXDjatZbo9VTyugSb8aE7mPMx35uL3EVgjlG4gIblMmOvcN6uHEOqP3P3
	 yj0nooKHdfdFJleyZEVUBY79ltsdhDrXWdlKIIIi4DrCTcOpoBFJocEW2NQ4ABSw8/Ol0
	 FlzvdR+Fx7mIPbG2pEtAAT7beHreVh7wPrGfaP99u1uQGud0S+P4RBb02TcTMXcYoGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JCPdpmPW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 837B5606A31D
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 18:27:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JCPdpmPW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C738C1F00936;
	Sat, 12 Dec 2026 18:27:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797100070;
	bh=ycxgUfTKLO1rZjGRXStR4hFskBXG8p0bE33RS6UvzIE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JCPdpmPWrP3Kc75MwBM5HTQ7tJDCQW7ichKT+l+A2GSLy0BPzbZGHV68UO0tJxYch
	 z3TThZgsFVw13Iy5vqYJYSLRsbDogRVR1tuvWCAIDJtZEgRUu3KFMLBwr8Yx6BJbyx
	 5s1SFTrHYGLxT0Kso0hdVbUb+C+nNXtfoz9FKpt0IkCvTr8GWu55UNtmKaypixDg7O
	 MbXxNFgn+JRoYFCTSEbL7m9rdk28K7hbL8TDXdJNMDDnJLfkJE1X4Qw9EF/0sSOVK3
	 Sd+7KNyhHN2F0XM7VJrRaX3rAH3luJR5VdT6sE4OtCuf21u+8XVsM2KJkOS2q02PGr
	 BavBn3uaW8tIA==
Message-ID: <sashiko-outbox-265883@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.6.y] ksmbd: fix share_conf UAF in tree_conn disconnect
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Seong Hyeon" <ihopenre@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261212181736.59174-1-ihopenre@gmail.com>
References: <20261212181736.59174-1-ihopenre@gmail.com>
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
Date: Sat, 12 Dec 2026 18:27:48 +0000

> From: Nicholas Carlini <nicholas@carlini.com>
>=20
> commit 5258572aa5fd5a7ed01b123b28241e0281b6fb9b upstream.
>=20
> __ksmbd_tree_conn_disconnect() drops the share_conf reference before
> checking tree_conn->refcount. When someone uses SMB3 multichannel and
> binds two connections to one session, a SESSION_LOGOFF on connection A
> calls ksmbd_conn_wait_idle(conn) which only drains connection A's
> request counter, not connection B's. This means there's a race condition:
> requests already dispatched on connection B hold tree_conn references via
> work->tcon. The disconnect path frees share_conf while those requests
> are still walking work->tcon->share_conf, causing a use-after-free.
>=20
> This fix combines the share_conf put with the tree_conn free so it
> only happens when the last reference is dropped.
>=20
> Fixes: b39a1833cc4a ("ksmbd: fix use-after-free in ksmbd_tree_connect_put=
 under concurrency")
> Signed-off-by: Nicholas Carlini <nicholas@carlini.com>
> Acked-by: Namjae Jeon <linkinjeon@kernel.org>
> Signed-off-by: Steve French <stfrench@microsoft.com>
> [ Backport: drop the ksmbd_counter_dec() context that does not exist in 6=
.6.y. In 6.6 the disconnect body is open-coded in ksmbd_tree_conn_disconnec=
t(). ]
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212181736.5917=
4-1-ihopenre@gmail.com?part=3D1
