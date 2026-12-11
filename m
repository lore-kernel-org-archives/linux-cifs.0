Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974648;
	b=y71e3bOp3U7k5vQuUi+Z/ggz8zovPz3y7wke0VmMjXoQInbd2XeyiomEU3aGtuDVEoDu
	 +vyXKMkndjvm5hD0R9R1bKrpTMYxnFboOXaE+WDvGCH0FHJgA12ERuHY79m0bm5XQ0XBB
	 Vm2h3up6L5G+sYuoY+zCGep+cd7dwWVhItB32iJhj0ZFRDER7rNfHIHf/wB6+SaSZK8dh
	 hCwk8IOZCiJIEQ8YQBWxsOsYUYJD+24sp78A/VdJ+B+dpzlVszNsT7u1QD/JVBjoyAQVn
	 PyWrenzPVdlG3OTz5Ouhhx8FU2UcqRB6j7Iy/2W2fgtASWubzkD1mv28UwKKjP1rgyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974648;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=V5gdeEod4NgJrciFZDjbxzQ8Iz4zGFz6zTeFaUg7Uwg=;
	b=gVU/EiW31z8rEuFUJotvlGGYf7i3Wjhhx4UIlgBhqxiIlEsLzj3ETy0lmIztHsTD2z/E
	 Kvhibb0YOlFQgYxgS/OgMYzyTsX20Y7seAp2vC6NrwPL+doovmxjEffZrcoM4qzteuUTU
	 HXO+9Uo0hNQsy97DViYBUv1u5eNPb3LZ1mTcht76FqbwXdslXpy+ili09e/AFwb407Jrk
	 qbFnhPE7e7r0USBt/nHF9sArLyoDzR0P4/CcBvFS0/W8GWovtRYfB2DaLHcFzst/pCF81
	 5Ax3GuLGAIgYFZyPRMugjSyhgaruMwEZlnbFjz2yENjRnKLYZtLL9jSIuLlU3WoOcWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iHwc1dtk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B1CA606A33A
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 07:37:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iHwc1dtk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C58591F0092B;
	Fri, 11 Dec 2026 07:37:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796974647;
	bh=V5gdeEod4NgJrciFZDjbxzQ8Iz4zGFz6zTeFaUg7Uwg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iHwc1dtk+lNgmGvjrHpSxdAw4ZQjgtwY99QqpGWGeH9s+G614crVgL4WC7O1PejKi
	 BSLoxCSWWPr9WOz3GeNLyn8lBH92uwEaeuNx5V5M2z5YS/q7k0IEhYYs6Bikw613vN
	 7AnpCYeascmKobCq0JDX5d9ice/CLurDu2lS+Aw9NK6a60ckh2BbS/a0z8Z3HW4LW7
	 IRPy/0XBBya74FMvJmw+pIfaY/yOPitsCafNg3wcKFy3DjA8v+MAReQJ8O6F6EZq84
	 hfYXpLxv/V2jotf+BMT3x30SlN5x+rtzyY8lp5q/Brc1Kf7YrxgWXvqtiFI0yZKw6K
	 MUD+AhPygoGQg==
Message-ID: <sashiko-outbox-262802@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 3/7] ksmbd: treat a request as encrypted only for the
 session that encrypted it
Reply-To: sashiko-reviews@lists.linux.dev
To: "RootSys GmbH Research" <team@rootsys.at>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <742acc8ba7f97c2372b003fdb8e0a5321095fa18.1796893705.git.research@rootsys.at>
References: <cover.1796893705.git.research@rootsys.at>
 <742acc8ba7f97c2372b003fdb8e0a5321095fa18.1796893705.git.research@rootsys.at>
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
Date: Fri, 11 Dec 2026 07:37:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ksmbd: missing Fixes trailer for commit 4e23a40e3e69
--

commit 8a14d2e18124a102d656b724ea0ef00f85295ee2
Author: RootSys GmbH Research <research@rootsys.at>

> ksmbd: treat a request as encrypted only for the session that encrypted it
>
> A compound in a transform is decrypted with the key of the session named
> in the transform header, and ksmbd_check_transform_session() makes the
> first and every unrelated operation name that session. A related
> operation goes on in the session of the operation before it, so after a
> related SESSION_SETUP that authenticates another session, the rest of the
> compound runs in that session although its key never protected them.
>
> The signing check in __process_request() and the share encryption check
> in __handle_ksmbd_work() accept any request with work->encrypted set, so
> they accept these. A client with a session of its own can thus relay
> another user's NTLM authentication in such a compound and act as that
> user on a share that requires encryption or with signing required, which
> both settings exist to prevent.
>
> Accept an encrypted request in place of a signed one only if it was
> encrypted with the key of the session it runs in, as
> smb2_sess_encrypted_req() already checks for a reauthentication, and
> export that helper for server.c.
>
> smb2_sess_encrypted_req() compares the SessionId of the first header
> with the id of the session, which is not enough within one compound: a
> LOGOFF and a failing SESSION_SETUP can release the id of the session
> that encrypted the compound, and a later related SESSION_SETUP can give
> it to another session, whose requests then pass. Keep the reference to
> the session whose key decrypted the request in the work and compare
> that session instead. Drop it with work->sess, before the response is
> sent, so that a LOGOFF in the compound has released the session, and
> with it the session slot of the connection, by the time the client
> sees the response.
>
> Found with AI-assisted code review and testing.
>
> Fixes: 2bebf2470af1 ("ksmbd: enforce signing required by the session")
> Fixes: 50a400cff59f ("ksmbd: add per-share SMB3 encryption enforcement")
> Cc: stable@vger.kernel.org # 7.2.x: 4e23a40e3e69: ksmbd: use the channel =
signing key for session setup on a bound channel
> Cc: stable@vger.kernel.org # 7.2.x
> Signed-off-by: RootSys GmbH Research <research@rootsys.at>

[Severity: Low]
This commit also fixes the SessionId-reuse bug in smb2_sess_encrypted_req(),
which was introduced by commit 4e23a40e3e69 ("ksmbd: use the channel signing
key for session setup on a bound channel").  Should this include:

  Fixes: 4e23a40e3e69 ("ksmbd: use the channel signing key for session setu=
p on a bound channel")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796893705.gi=
t.research@rootsys.at?part=3D3
