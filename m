Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625473;
	b=OBI5KZmYbvDDQxpWUuu7etVYzpBW6tAt0w5HBeqQoEa5hb7wU9hRf5Kc2BDorrovBji/
	 ydZv4HD19kOmpm1C2j+f9Dbjh6kCaTtRdsAUyHrj7njGFrRjS3ydpwuZwSjA430nR+3pZ
	 Jrfnu+gG2jTHs/IqlX/tA61h+cVzhdpzpP709mPDalrdFkanf9/nQTJ56uASnsWAfdudT
	 L9EjQ4XGvK6sBFGCYM1JEMb5zXcWYZlPBniyAODeJ7bThbuaQrJX6U+XaCz3B0cdmih7X
	 gdb00/7b04NZUis3LX6FO2ljEIqCzJ4csGLUpFHw19WEScv+RsYnfV5Fj5dNzTT/P+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625473;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gMmRPqz0HjZYfYZHEzseBNmXSzwwnMhbt/7fs08hLRY=;
	b=2E2mRV9Yc3zO6bsq0y5vC+vWjlfkf9Rh64UU+vBzrQraE4qBgM/AwsFbGjG1CFdSt1mS
	 StdqvY/ykPgBq8NO0wUGKXl80aU2uU+21Azav9AuzNB4HCrjBOSxOysFU4VJ/XwTGShWu
	 cPiVrUHpssFaSEdjh58grDF5n9idafoqXzW1JDVIB+4RAcdFXgJxKm+5ofUJYUMEdVQWX
	 wTfxz9uauFX3V7WWOTgi8d2/Fbzad35gx6VDiaS8nnnZA20sGVfweQ7y4m2LCZNnSqs13
	 ksE5573hz6F9xc2zmqvbJU8NoPnPkD7QU6UW0rDOr40wvwgaGZPhj3i9mkU1S54X5jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OjKz5Pr1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BD32606A31D
	for <linux-cifs@vger.kernel.org>; Mon,  7 Dec 2026 06:37:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OjKz5Pr1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D46441F00A07
	for <linux-cifs@vger.kernel.org>; Mon,  7 Dec 2026 06:37:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796625472;
	bh=gMmRPqz0HjZYfYZHEzseBNmXSzwwnMhbt/7fs08hLRY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=OjKz5Pr10b3gWJGZrqWTujI1+BfGijtsiEdznSnt5kB7aLf29bhE9j1M7Km84rVPd
	 kxhoBZWvjzXxODQAEH6DxCV3kXKZyH3deqhZBpvOu9/glPOYQNW/tSLM7ASSrIl8aw
	 87slSrFQLQWX8b0rnrK2IRsd5wQosL9XpI+WDy37bg3tNt95iI47H8NTAFvhmRBFbd
	 nIGNlU7r8cR2CvIAVCSOgG1ctQHxGUZ9ilAiwXnwMjOcwAEQyrhMkgp6zLxSGdXQdp
	 YFk7kkckNpUl4uOEfOoyIFDazhPqPI1QdHvl2k9iVoYGxCbvQsZp/TL7pS+iIWUN7k
	 FjqpYTji/ANDg==
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6bc4867022dso3185418a12.1
        for <linux-cifs@vger.kernel.org>; Sun, 06 Dec 2026 22:37:52 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFDPnRFj+D/vBPuvFPHukw85nUvmm+GvGkjz+7T84WtYpje8/U1ZxIhDE02/LPrhp7dL2jFrCl+buP9@vger.kernel.org
X-Gm-Message-State: AB4q+uEY5lBYKv0WuTgWn+CJegBhsWaY5L7bbCKSkX7LDGIu/8Rxe9zX
	ujaN1XrTWAMPYn7KlMHxOYsoRdVd3tCuOutVK6ihpX6+e3Z5+rKYxv3kjBLE2qCu9LVVJUGeH6p
	mALdTpFhfm6S+WvNr/lritFJW1sQ/A/4=
X-Received: by 2002:a05:6402:c746:b0:6bc:2470:e2f3 with SMTP id
 4fb4d7f45d1cf-6bcc1c0cdebmr5100749a12.31.1796625471558; Sun, 06 Dec 2026
 22:37:51 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206205605.1574119-1-zong.carry@gmail.com>
In-Reply-To: <20261206205605.1574119-1-zong.carry@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Mon, 7 Dec 2026 15:37:39 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8Q=cfDWXX7vRXW4bRWRSkfh0yVoasD97dQG_SKGS2eDg@mail.gmail.com>
X-Gm-Features: Aa3M54o_XgYYE9yWzqcV0VowMd3_uQvd3N_RVWjG18Ba_ZMnFwvd8ByNQC1FsEQ
Message-ID: <CAKYAXd8Q=cfDWXX7vRXW4bRWRSkfh0yVoasD97dQG_SKGS2eDg@mail.gmail.com>
Subject: Re: [PATCH] ksmbd: do not grant FILE_SHARE_DELETE in smb2_set_info_sec()
To: Zong Cao <zong.carry@gmail.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 5:56=E2=80=AFAM Zong Cao <zong.carry@gmail.com> wrot=
e:
>
> smb2_set_info_sec() unconditionally sets FILE_SHARE_DELETE_LE on
> fp->saccess whenever a client sends SMB2 SET_INFO with
> SMB2_O_INFO_SECURITY.  This mutates the open handle's share mode after
> SMB2 CREATE has already established it, silently relaxing exclusive
> opens (ShareAccess =3D 0) so another client can subsequently open the
> file with DELETE access without receiving STATUS_SHARING_VIOLATION.
>
> Furthermore, because the assignment runs before the
> FILE_WRITE_DAC_LE / FILE_WRITE_OWNER_LE permission check added by
> commit 44df157a1183 ("ksmbd: add a WRITE_DAC/WRITE_OWNER check to SMB2
> SET_INFO SECURITY") and before set_info_sec() validates the security
> descriptor, even a rejected SET_INFO(Security) request returning
> STATUS_ACCESS_DENIED or STATUS_INVALID_PARAMETER still widens
> fp->saccess.
>
> set_info_sec() operates directly on &fp->filp->f_path and does not
> require FILE_SHARE_DELETE_LE to be added to fp->saccess.  Remove the
> spurious share-access mutation so the share mode negotiated at CREATE
> time is preserved.
>
> Reproduced the share-mode relaxation against unpatched ksmbd on
> v7.4-rc5-gd14d00a5fea1: after client A takes an exclusive open
> (ShareAccess =3D 0) and client B's DELETE open is rejected with
> STATUS_SHARING_VIOLATION, client A sends SET_INFO(Security) which fails
> with STATUS_ACCESS_DENIED (because the unconditional mutation runs before
> the permission check), yet client B's subsequent DELETE open succeeds
> with STATUS_SUCCESS.
>
> Tested against the reproducer on v7.4-rc5-gd14d00a5fea1.
>
> An AI assistant was used to help draft this patch and changelog.
>
> Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zong Cao <zong.carry@gmail.com>
Applied it with Ian's tag to #ksmbd-for-next.
Thanks!
