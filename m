Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099179;
	b=WcEyOPqYPszV9Djg/ElwM53W0MDM9F6HhRkkreskN7iVkV/oMacTRZUO3+T82ov5WNDx
	 jYJghxFJJKejUSSpAg8rrfmHjWPvGm4LDlgp0FVGhGe9qkGT6IFLDAVdg2a/VeBRGelpD
	 SjW6/Eg4N4yPmW6aDjFVAEmcoFztXc5G7EsLAWO5yGPI/dZG5QWYbIiqwDDzMthV88Tvw
	 mpcoaQy5g4tPG8aynV2eq9sy5qkaVKf0gFj8IRYvc8sbP7bZDrNOSvwAdFoYLv2qSIYuw
	 x3zAoU4ktJKTtb1aYgN8BhI4sv9ORXpoGepFT/zi0FXDj+67DhsGa9Ltct+m8c24tqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099179;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tfIa82+g6fO1KUyurItE27aO82YHzd0X4klXrOUx860=;
	b=dPS1Oj5jifkZBjnr6Jg+8077KhsxAaI+IXtOF5AgP+JvhchQ1oCGSD+PFcJJaZaONskt
	 KBung47xuR48bXke+0orSKp94MWud0uMqE2BwElJtgZsnQrBjgA57IPlgt/kFeyKY9TF8
	 mOZfwn0pH7RmtrpEgs345HOuekUrgKXnlNkxlhW21HDrYsn8IrBGQKYcInLkchU8VFKTi
	 BCk1Jh8VVmCwG9GKyErOs7+4KOGf2aPG4ReGgiPwMMMERk8V2NbchDwAsd+T0GOVd6MZn
	 M7VkvoYbbByrgSWRueWyK/IMlDMhZ7l81wNYCT4g1Kkyf9DGSzmgXPLVAWhn7k/BKrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aNfKRDga;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD21B606A31A
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 18:12:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aNfKRDga
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 650FE1F01562;
	Sat, 12 Dec 2026 18:12:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797099179;
	bh=tfIa82+g6fO1KUyurItE27aO82YHzd0X4klXrOUx860=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aNfKRDgaOoGj7FWuB3J0X1ByU+QQ+KzCz1xubaqy/Tidf/5WJ7pxLbH6VleLnXUKI
	 IhMS4t7JQWyDwBp1zEMRrAmzaPFd/jlJgC8PXFWmYgHMOrVmkE4NFm/tguL8bPWASk
	 r1x4lhrCqsJgElQElso77df79nMcjX2e8FIrseHsmIarJpXujaSgfVNzjqh4wjOpdJ
	 y3f6ZnimtThPge0CS7Ifyb/9AnhNnx+a9tmuJ4JYXZUAWGjOU57Wr0vWT0K5QnHEQb
	 m1njVrK0YcshOyJaFt2BMGUHQYEKxtInuobTHyov05lFmDVUXHXHl1VXSHK0tH5bxb
	 k/IS+4iDbveEw==
Message-ID: <sashiko-outbox-265859@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.18.y] smb: client: validate absolute native symlink
 targets before NT fixups
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Seong Hyeon" <ihopenre@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261212175922.34092-1-ihopenre@gmail.com>
References: <20261212175922.34092-1-ihopenre@gmail.com>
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
Date: Sat, 12 Dec 2026 18:12:58 +0000

> From: J=C3=A9r=C3=A9my Jean <Jeremy.Jean@oss.cyber.gouv.fr>
>=20
> commit 23c240d9509e15f72e4112fc95f0160ab32ec430 upstream.
>=20
> With symlinkroot unset, an absolute target is copied without conversion
> to an NT drive path. Later code still assumes an NT prefix is present
> when modifying the target and calculating the print name length.
>=20
> For "/ab", this causes two failures: sym[5] and path[5] are written
> past their allocations, and plen -=3D 2 * poff subtracts an assumed
> 8-byte prefix from a 6-byte UTF-16 target, wrapping u16 plen to 65534.
> That underflow causes another overflow: memcpy() copies 65534 bytes
> into a 24-byte buffer. A user with write access to a mounted share
> can trigger these bugs with default settings.
>=20
> Validate the NT drive prefix, including an ASCII drive letter, before
> accessing fixed offsets or subtracting the prefix length.
>=20
> Fixes: 3363da82e02f ("smb: client: fix native SMB symlink traversal")
> Assisted-by: Codex:gpt-5
> Signed-off-by: J=C3=A9r=C3=A9my Jean <Jeremy.Jean@oss.cyber.gouv.fr>
> Reviewed-by: Namjae Jeon <linkinjeon@kernel.org>
> Signed-off-by: Paulo Alcantara <pc@manguebit.org>
> [ Backport: sbflags local does not exist in 6.18, use cifs_sb_flags(cifs_=
sb). ]
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212175922.3409=
2-1-ihopenre@gmail.com?part=3D1
