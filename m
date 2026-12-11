Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796978573;
	b=jIsh0bCDjZyeOPGCSm0BFP3cnAgPcxOT30sFVw8/KIJ9PtsGikwLfyPicFn5WaZSBydd
	 fnv7QPMhPiS4lbgXK4xUb1ay2M7PaOb3BgbrLYqR2NAYPpRR523rRPsYq5BZKh36ZT/mZ
	 75FFn4vzuN836yZn/L2A9fQC36V4Pmy91HtGeqEMBM3JrRxAjwbtd2NqKY2f1+PAZFSgq
	 5Nwqm5SHENnfqTj9l53QsXKBbd1PVcgUIeuFPZsH5iP8/AP4/Sc+pJo9j6kezzC93dDFj
	 7IRoKxB+tGAEGfH3QEH6VaBS3GOVuMIt+LZt6YsipdCtHIOQD6Np0ICetk9z29xlpgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978573;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=njHHXydpn8CKQ0bI5cLM/1rFVkbMQ9Zd+LfdVLCjJWA=;
	b=WG4vRCelISZbkdEWuPFVNLgLIIXlEhEd3TxkVYr6TWhXeVg5wRrXiBzrYBiB3mlbm7Qw
	 vUl7mcSDiAb9N/zy9LAWPWkApfn8D64EbeyeCg5vb8wsRd8LcLE/RIhdYdmEE4HjG4Fne
	 m2fwm8TOaK8vRUfotWKTPngD9bsHEqjJXtItq+65RdfUnzzt08cVETRXxFTm5F258KJgI
	 uxDwfyFid4MUWXHcAGwuvH+0M5AtA8AzFM7pfKHpwTSYJQ2KW2pCSpWe8il4V1r+x7OVA
	 Gm2khIbRakFGf+zq+XR9YSCZvMvHJal1QtcTPPy+jqw+CSKMWEBCoAUs1nYT15dWLXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EAJvAjpC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FDC6606A68C
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 08:42:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EAJvAjpC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A87201F0092B;
	Fri, 11 Dec 2026 08:42:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796978572;
	bh=njHHXydpn8CKQ0bI5cLM/1rFVkbMQ9Zd+LfdVLCjJWA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EAJvAjpCxRQvKecXYViUjzwPh9cvnAZ5AanoO1YRboLMtF1LEnrgFO/vVj1xnr/01
	 c9d2kKBkeIf11brAlQLX4Ujd3N1c9s+0UEBsubm43nTJanKZxZ+aqrW0NNWEdV9fxs
	 Q+7pnPwEX/o4nUJ6bqpgMYHbmFa/w4PKUs7yfpoK9qe9jZLJTZ35JNjPNHEViVdDx/
	 IUDPTf3h0jfCsiDJYwWcvX78RtGWJWr5jj6mi1KU/Fm0IRmdqH8dp7ktcU37ABbOiL
	 GnjdJoAWAAmENUhKoBO13TUuMQs1E/HvxIKXM7JvD6V3dGQFbatJo+zedp4Pdh+M2J
	 BW1BvhLCwZcHA==
Message-ID: <sashiko-outbox-262895@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 5/7] ksmbd: refuse a binding request without a
 SessionId
Reply-To: sashiko-reviews@lists.linux.dev
To: "RootSys GmbH Research" <team@rootsys.at>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <7be5583552afbf2c6ce4b43af17602fcf06eecd8.1796976892.git.research@rootsys.at>
References: <cover.1796976892.git.research@rootsys.at>
 <7be5583552afbf2c6ce4b43af17602fcf06eecd8.1796976892.git.research@rootsys.at>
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
Date: Fri, 11 Dec 2026 08:42:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ksmbd: Signed-off-by uses corporate group instead of an
  individual developer
--

commit 2f788fab35213e7d48fef68c82ef309dd65d2cb6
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
Should the Signed-off-by tag identify an individual human developer rather
than a corporate research group and role mailbox?

Documentation/process/submitting-patches.rst requires Signed-off-by to name
a known individual contributor certifying the Developer's Certificate of
Origin, with company affiliation appended to the person's name rather than
replacing it.

Documentation/process/coding-assistants.rst likewise requires the
responsible human submitter to add their own Signed-off-by tag.  Without a
valid individual sign-off, the patch cannot be merged into mainline.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796976892.gi=
t.research@rootsys.at?part=3D5
