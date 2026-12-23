Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012727;
	b=x8BW8202cR9KKW+oWInevAQFYZTymFKxsFaMwjJPZq8GGLcCjqLkjMywleRp/2dF5ofU
	 qIJOc41EGmO5jWHfa3xGcRbxkFrnRKiG/pz+pu5SfilU5JH3rcafxzVibF4tvhNgRSklw
	 I5vnKCT8lvsqoFca+SLlgFt/qxFO4HuC9QrpXgDpazyTmM9mhBWLcY12kL2slDH3Ptd/p
	 rFOnwCuWvUDN1SVOoyokwYbH44wuvXX8g5dW5b7T4HOtFfo7hp31uFh0l0XOSvhUWAV7L
	 JoappoalvORlN4pK6KajuXHQZeVYFjiWkxjo8Dk/9CiXKTxNmlSRm7l+xXWJ3gRVPfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012727;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BTgNSxccDDwMDjfTMxjFCsnbqJTA1WpZ000pTxPRBTg=;
	b=cGvjmfDY8ohfWVc8m2pDvZMt5pDNfhKioTApBSsq+2blT9z+2teOL9/+wg5vtY6XQn84
	 5t0qswGt/IrLJle8eYg9wGl6s0WUUg3acppHFprDLsYcA4uK8Yvl+Zfrn5+vpsEgbTFTP
	 n477DIA1tTdTyoKZqXYKnAT5c/uOUmEcUCg2m7utpsOUS6Otz5wm4Vj0ciUTsBZpKgm6q
	 JsjEnYA0or3kvns9MtKUh/vq30lxE3BwANFe+HMjGJFgyds6d0vU+gnaZthT3TsviXDOm
	 dYUk9zzl/PsVXRqF5hKiEsDbyZg7RdDZZs73kmwHP0c4nkbKKTuaURZ5RBg/7rw800g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lFg+g9y8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63862606A31A
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 07:58:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lFg+g9y8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D690D1F000D9;
	Wed, 23 Dec 2026 07:58:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798012727;
	bh=BTgNSxccDDwMDjfTMxjFCsnbqJTA1WpZ000pTxPRBTg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lFg+g9y8Ymg1OlqZupcN6JPhWIBWEEjvUgV3Tz0O+Uj/I5YSDGZXum5qeA6vEGQp1
	 LeGD0vX0wTF4JOKHTqf7+bA9F1S1/8I8BMeCsv3CgfRqL2dT3HjIV8D8sn5xvReWFY
	 6+4gJo1xuIdK3knUZb4oGjh3IlZI+6Y72eVbew4nlxm6uXjCLPK3FKeXV3wj+ozvNQ
	 Qod+Am8EZISeub17Xn+hWaCd8ZHfOg8uKHjPZ/E0RfqAUTep65OhblUmRa8uWMK13l
	 o6lDCTbX4ihfVp83NobX5KuP22O1qB4UgqhwtvMAC02hkZE5dLCtBHkuKQs04CBDN0
	 KoIlDHmZrBNdA==
Message-ID: <sashiko-outbox-285750@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] ksmbd: check the stored DACL for delete-on-close
 opens
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hasan Flayyih Abdullah" <fleyah33x@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261223074658.1563-1-fleyah33x@gmail.com>
References: <20261223074658.1563-1-fleyah33x@gmail.com>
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
Date: Wed, 23 Dec 2026 07:58:46 +0000

> smb2_open() skips smb_check_perm_dacl() when an existing file is opened
> with FILE_DELETE_ON_CLOSE. The handle then gets every right in
> DesiredAccess, checked only against the file mode and POSIX ACL and, for
> the deletion, the parent directory. They can allow access where the
> stored DACL does not.
>=20
> For example, a DACL set over SMB that has an ACE only for the owner
> leaves the mode bits for others as they were. Another user is refused an
> open for FILE_READ_DATA, but the same open with DELETE and
> FILE_DELETE_ON_CLOSE succeeds, in a directory that the user can write,
> and reads the file. In the same way, a user whom the DACL allows only to
> read can write the file if the mode allows it. The file need not be lost:
> a second such handle can cancel the deletion with
> FileDispositionInformation after the first one is closed.
>=20
> [ ... ]
> Found, and the fix and this changelog written, with an AI coding
> assistant (Claude). Tested in QEMU over SMB3 with and without the patch.
>=20
> Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
> Signed-off-by: Hasan Flayyih Abdullah <fleyah33x@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223074658.1563=
-1-fleyah33x@gmail.com?part=3D1
