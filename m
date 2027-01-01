Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798795253;
	b=kHSaRklj1xi55gPI4zmmrOBEq/GoHbpiF/jBpnW9EXdb2rAsXeVhzwXb6RY5A1vDekRe
	 PXamPOKjEKnMPZFEA+r0+s1spzG96TEVgemvyXryoT1YgPIhzsmiInA9Wd+phGEGATn9r
	 zEVL5Q4d8wdae2UXCiz0ecm/qN4IXdexVjRdQ6sk+JSvY+tYHv8wlhlx3GSj7SOYh8aql
	 SFwOENXv1i1jrE+9qhKeRsXJw3I6ta20nh6Zz1SWkYPOB2RR21cNoYeOv1kRMzFsj0eSv
	 2XtPa5heBjzZRg4JLTJbQCJ0baGd4d8gAVnLtatoo5mXIx2d6rU+S88bi1gxsTYAo+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798795253;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2hHEGoA6rw3J+5PY0i8e3NtRxGJdadzMWkBXBJEbzWY=;
	b=DTAhmhVwkUH3S2VxgNl2yJ6RBZR7jo5C2wpOCCV5AJCjUCIAX3FSH91Lrrhz87nfcV9h
	 NGlYZRYy9C01E5x0xdOh58yd5n4VD157fof2RJE4BlGvgtEXv/KhpeAfJ3yq1MmlysKps
	 1lkhP7yvYjgs7rxvC6tLx4XxBu2mCnZr7V8if06KY3H9+NL5UN/FrBsRHnvOHeqEbq/8s
	 M9l+Ugg6d60FXmCA+aWXo1ptDS7AaJaUw3bazGhn6+bHIhoge24sVmLDJPSLjqhCvk6iF
	 DW39UiWpupeyzDVUQWatoNR62L6WkszDBDZk4xaz7krwtCaZbMx5BrKxwnxlOHlfyDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=clAIo7p3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A1CF606A31F
	for <linux-cifs@vger.kernel.org>; Fri,  1 Jan 2027 09:20:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=clAIo7p3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE03D1F000C4;
	Fri,  1 Jan 2027 09:20:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798795253;
	bh=2hHEGoA6rw3J+5PY0i8e3NtRxGJdadzMWkBXBJEbzWY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=clAIo7p3DZ0wKuP3DBymflnkISLIS1wbTwARDldCmO4BDHrPGr74vjBHbNgtXaB+w
	 gaee7c4Cq60UUqgl+NCHSBEvQi+yUsEQfMEfhDMqX3sorwfKRdtqc0ANCPG1Nu6nnX
	 GE4blMUb6aE9dt2nD8pRdHYv+iLJtj+wnROe11n/83H1rvjaa16h9y+nSaVeBgMnCd
	 73sR5UfIxtQyXglIW6F7iv/3qY81jSx954IU4C71s5qWcqH/r95eHeNYesvfwEQm7x
	 6gVwrI1tUCNcnWOvvVvcaSQ7QC48HORNEeZ0vo4T6/XhJ6Z2uDn9vd1V95uVbl9sxP
	 IBmemdiiF+7Rg==
Message-ID: <sashiko-outbox-294620@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.12.y] ksmbd: refuse encrypted messages that are not
 SMB2 requests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Taylor Phuong" <macncheesetay@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20270101085917.24795-2-macncheesetay@gmail.com>
References: <20270101085917.24795-2-macncheesetay@gmail.com>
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
Date: Fri, 01 Jan 2027 09:20:52 +0000

> [ Upstream commit 6639b6928ba22dd6750ff3c6f6de77715cf46d50 ]
>=20
> ksmbd_verify_smb_message() accepts a message that starts with an SMB1
> NEGOTIATE header without calling ksmbd_smb2_check_message(). On a
> connection that is already negotiated, ksmbd_init_smb_server() refuses
> such a message, but it only sees the outer header. If the SMB1 header is
> inside an encrypted message, nothing refuses it after decryption. The
> request is then dispatched as an SMB2 request, although its offsets and
> lengths were never checked against the size of the message. The command
> handlers rely on that check and read past the request buffer.
>=20
> Close the connection unless the decrypted payload is a complete SMB2
> request.
>=20
> This is a partial backport. Upstream got the check in
> commit 6639b6928ba2 ("ksmbd: handle encrypted compressed requests"),
> whose changelog does not mention this problem. The rest of that commit
> extends SMB2 compression, which this tree does not support.
>=20
> The follow-up commit d00f935ad0f1 ("ksmbd: fix smb2_cancel()
> use-after-free during request decompression") is not needed for this
> backport. It fixes the part that replaces the request buffer, which is not
> taken here.
>=20
> An AI tool was used to help test and make this patch.
>=20
> Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
> Signed-off-by: Taylor Phuong <macncheesetay@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101085917.2479=
5-2-macncheesetay@gmail.com?part=3D1
