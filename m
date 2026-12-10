Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891814;
	b=LS56mtMJ7tUiZLuF9Sf+Kc3mAesvIAfZNJ6cFYGoHXze9yEugs//Hq4VTr4srNSf1RcX
	 DB4AfuRXyQinBwo3Z6JlPi0FundJa3ffJU69oeob1IlqUjic27m67VDn+PJnJdTRQmhnl
	 B1+gtLIUdf/EjLcQQ7D0bW2VtOcy2ZnWeKTSeaF4I6DTZXeXRIv5GB2/wOKzq70fj93Gh
	 WtpIAjoERB2F8vH+iSwMfqPWzHo4ETZogA8xyO1Y/5Zw3qEKNcSiI+LIla9FqxTaE0ekJ
	 3Bd784GOhdnUXMP3enupoRCRtp+BWZpAVNAj/7jcIWRuC9HfFW5/27uX/pHhrZHPxYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891814;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JrB249aa6LvC2Xpc7jb+kwMmH7pNtyr+4ssePvb/SOw=;
	b=XIBw9TqxaaoeD7CcpZNfispJMdLNfIAY3kKPKQDFacW3vXyX4DMweTFCJbgqTNcRmah5
	 jRjxmwPpmRAz463JBTLR4GofUvY9+xBMgSBCj+8pwQUqwiuP+bCAa9KTO5XzRgWC41bd9
	 HOCgJUM3wuCkSUoNio3J4JOqgkv6u8BGMIcSwlhjHeqdegsZDG9bTBFS+uF55MHSF+Y+j
	 DffBh6+yWdTvMYMyYF6bWp1NODRieOf/3UligSbDXNQNKZFgjpjJtsBPPzEHW8h8SGZ5w
	 /Cepk+ko7BByK69U6wJJEl5VMjEVhPRGeGaPY6pm6c6xAHtvM87G7nQCt0hwveKKf+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RRlKoTMa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57F5F606A339
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 08:36:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RRlKoTMa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D72A61F00A04;
	Thu, 10 Dec 2026 08:36:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796891814;
	bh=JrB249aa6LvC2Xpc7jb+kwMmH7pNtyr+4ssePvb/SOw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RRlKoTMa475pWHv61Bk5kX0t4XDidoeeaAnVgWumRvmTlgO5n/wkRyIDWawfWQTV1
	 QgtYFYW8toNM31/nV37U7bZkGCbA0QF50EGiE80j7OcKowXx0GvkH0c+jGQSDD9yoQ
	 fJnBHxHvQ9JmCOgBNvenhcFYWQPS3Cri6E5WVAhXCuKazCmekJ5xCilloTDtrSqfuY
	 sguc3CwfRNr/8IOjlEUEiuyaLKTNZUZv6IxMa0MiBoJTTdhfv27HOyfsSs11v36O2B
	 KSZb8PDWtw2GFRS9Elt8MJHyVVYAP/L45a53lWgY36pkAhA0GEumeIJASu4bsBaijo
	 3sxsTPK7y0/uw==
Message-ID: <sashiko-outbox-260542@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 5/7] ksmbd: refuse a binding request without a
 SessionId
Reply-To: sashiko-reviews@lists.linux.dev
To: "RootSys GmbH Research" <team@rootsys.at>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <f47df1153ac488417f8ff5769ddc9056b03d88c5.1796889999.git.research@rootsys.at>
References: <cover.1796889999.git.research@rootsys.at>
 <f47df1153ac488417f8ff5769ddc9056b03d88c5.1796889999.git.research@rootsys.at>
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
Date: Thu, 10 Dec 2026 08:36:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ksmbd: Signed-off-by uses corporate group identity instead of
  an individual
--

commit 38a8568de842d5f9b35b8af29f7ff0b3acaccd64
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
Should the Signed-off-by trailer identify an individual human contributor
instead of a corporate group and role mailbox?

Documentation/process/submitting-patches.rst requires the first
Signed-off-by entry to identify a single known author, and
Documentation/process/coding-assistants.rst states that only humans can
legally certify the Developer's Certificate of Origin.

Without a personal Signed-off-by from the responsible human contributor
(with any company affiliation appended to their name rather than replacing
it), the patch cannot be merged into mainline.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796889999.gi=
t.research@rootsys.at?part=3D5
