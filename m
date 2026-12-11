Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974109;
	b=Zbw5FXDO9ngFP0bG7Gi0O+Ewr4EH/KIXLfYE7bNmK52tnAzDuzGduwpWbnOt4PHTxoes
	 Du7mkRojSVU6UUXiSUAjZyzEDW64+gzNvIeEVjQESmbbOAecPPhsze1D8Xy+Ab49hjbYx
	 qQ4AI6UODeAd1Zaeh6uw9bxxQ7mOThgkc7ZFsF9XrNjxq/d+4dce6Vrkt2JjTTqEEtQLT
	 Xq2wlDeQubBvuP25wW5JRkwioXLPT9mQLAoCWawWWa5gjJBwUOb/vHlSYElThQIZkX8g5
	 XTVKvSigXFCdVX7NOGH9R0+hYh9YkQfdDsfOaYMeTPcoLjkGj7rlKhMnvD+Sd20KPQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974109;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=okjFqQgHng8XxPYWdsxf9Yravxk9aR3fXfWWsJXdGqw=;
	b=G9n+SN+y4Jd5cMfJtFkV1F8neFJBIzq9jaYSaNK8YUJVXtQO5CoH0+sfQVK16eE3AzXV
	 vFotW7cQPiiYLnC5IBfY7hLGMe5JeYccVN+Xptum5AibmOxKMwJlqotqBmITbaGcniupu
	 o83mt+k5axAxe1lsfaWROajXUki0zoiI0ALxrBZNib739M4TyyBPph7lpGB+9Df2n9EK3
	 6vultL3SRJXpU7kmE6GAyfJPmpZG0ViPtkCNvde3fmNb4o/QLd3nQaPBin2G5i6bUcgoq
	 mFJV0kYi760RkRYYoy/tzb/cMK9RFJzsslsngK8XQI8gZMpu6ZFWTlCmq4ugk9sE3Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RoOQohVT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79216606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 07:28:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RoOQohVT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AC341F0092B;
	Fri, 11 Dec 2026 07:28:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796974109;
	bh=okjFqQgHng8XxPYWdsxf9Yravxk9aR3fXfWWsJXdGqw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RoOQohVTfh2gAICLEyu0zbSEDWR1+/GXSSFm8dNiSwNGJaBG0nqJOOvoE6L58RfxS
	 8Ok+fEdimIziNYEQmwdQXajcNRrTq5QfPQXo0NAYiUHqP8ixDdcqxLcphP4FvbDM1L
	 LXAZR+TIpOdjjG1lKk6sR4kFm+3uCOjSqzC0XNOv9nB5XqmZgTWoKjTmBL9izquv2j
	 IvZjCUgEhKqCuq4Od0JpDwoqOUfrEZNjr9i4EPkI2vAGL9S0znHFvKCVbdzxCBPvZr
	 84X8W4uO79aqON3phXPftV9s3huEChLH/QGf8PPb9oeIrhplh2bNZ83uukSu8SKVqp
	 gs/GUBi+WewqA==
Message-ID: <sashiko-outbox-262778@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 5/7] ksmbd: refuse a binding request without a
 SessionId
Reply-To: sashiko-reviews@lists.linux.dev
To: "RootSys GmbH Research" <team@rootsys.at>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <1efd96c74855dde232bba729597b5c44115cf89f.1796893705.git.research@rootsys.at>
References: <cover.1796893705.git.research@rootsys.at>
 <1efd96c74855dde232bba729597b5c44115cf89f.1796893705.git.research@rootsys.at>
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
Date: Fri, 11 Dec 2026 07:28:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ksmbd: Signed-off-by uses corporate group identity instead of
  an individual
--

commit 4e775ea819edbbd50b1f886ca42f70545e689330
Author: RootSys GmbH Research <research@rootsys.at>

> ksmbd: refuse a binding request without a SessionId
>
> smb2_sess_setup() handles a SESSION_SETUP with SessionId 0 as the start
> of a new session and clears conn->binding, whatever its Flags say. The
> authentication paths, though, decide whether to derive encryption keys
> from the request's SMB2_SESSION_REQ_FLAG_BINDING bit. A request with
> SessionId 0 and that bit set therefore sets up a new session without
> encryption keys: sess->enc stays false, and with "smb3 encryption =3D
> mandatory" the response does not carry SMB2_SESSION_FLAG_ENCRYPT_DATA.
> A client, or an attacker relaying a client's NTLM authentication, gets
> a plaintext session from a server that requires encryption.
>
> A binding request always names the session it binds to (MS-SMB2
> 3.2.4.2.3, 3.3.5.5). Fail one without a SessionId with
> STATUS_INVALID_PARAMETER, as Samba does, and use conn->binding in
> ntlm_authenticate() and krb5_authenticate(), which is what the rest of
> both functions already looks at. A request with a SessionId and the
> bit set either binds, with conn->binding set, or is refused before it
> reaches them, with multichannel off too, by the binding checks in
> smb2_sess_setup(); for those the switch changes nothing.
>
> Found with AI-assisted code review and testing.
>
> Fixes: f5a544e3bab7 ("ksmbd: add support for SMB3 multichannel")
> Cc: stable@vger.kernel.org
> Signed-off-by: RootSys GmbH Research <research@rootsys.at>

[Severity: High]
Should the Signed-off-by tag name an individual developer rather than a
corporate group and role mailbox?

Documentation/process/submitting-patches.rst requires Signed-off-by to
identify a single known individual, with organizational affiliation
appended to the person's name rather than replacing it.  Without a
proper individual sign-off, the patch cannot be merged into mainline.

Documentation/process/coding-assistants.rst also specifies that only
humans can legally certify the Developer's Certificate of Origin and
must add their own Signed-off-by tag for AI-assisted submissions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796893705.gi=
t.research@rootsys.at?part=3D5
