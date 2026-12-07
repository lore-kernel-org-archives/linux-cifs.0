Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625492;
	b=DCOUQliXdZqyxKwgMXxGlp3Fi42C7OFc7OxmFOARG8rEQC3Maj6o2DBE+ZmhRqs6Gwkg
	 smniJmi6pieKkUaU4FlFHVWOYcf8gZi5hKrJQZVgw8TgbimJ3HcPLztyuFXJc5UJvCNDi
	 KuO9qJ8o+lNYJ9DUhw5h5Vk4O+y3wwsMGPi/7xms75P1in9fQmaB+jsUikzhBw0u+LGf9
	 /BYgTg5Rf7ecVcjg0uMvRt9O8sF87UQTKPcOA9qNzkeNlaG4hCqb+Qk/iUrxWxk+dIB6v
	 5ZrgoFOD2OhlLilIF4RQ4AMKStgzu6B1DksvbGh9w1fFAvlkCdh/NGSQ+DJsG1bLLqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625492;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dca76PT1FSSesLusKo7Uq4LelqAIJ1zbMUUw7mSlVY0=;
	b=JAliZOb6qaVfapiJEMWKSRMOIE6yOy3EdbcX0G1hwJoV2FFQDO2R9rB1RZDfSigjEgBO
	 qxKhkQg7RtP7sxEPZcsvU4tSCimOQ3XYNqsz4yk31Dxkz3hmJVyyj9PLiTf4riZ7e+UPY
	 VsdbIsygb7B35m1Y9L49NOW7tiE1b/QcIYTi3LbcrcKOPVlAHKkTnNR2+eq/ZEbt/UrUE
	 TKlMHgxi+lgrUe1s8GcCw7tad7aAosJA+TFKIfAUM3brGbPKWJWvz3cHKEE5lKpHxK4R4
	 NUUPlPT0qEyu59dGCa3h+B4qaP8Nx1Lz9BbOExupQU7nO5yfgL/K/7BZTSP2J0gltSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XAQ6x9QL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9EDB606A31F
	for <linux-cifs@vger.kernel.org>; Mon,  7 Dec 2026 06:38:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XAQ6x9QL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B16991F00A1F
	for <linux-cifs@vger.kernel.org>; Mon,  7 Dec 2026 06:38:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796625492;
	bh=dca76PT1FSSesLusKo7Uq4LelqAIJ1zbMUUw7mSlVY0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=XAQ6x9QL2mMyYJGrMmqjSlI5lb2vmJAxbf2z4MCZKcgskX5Xp0EbbDqtWusgf58ub
	 Ud1bzM+13fFlQulEz5OOXXKKTVPMLIRZuaqolKDSCdtazcyYDTQNxFTTjz/70yzLjx
	 GG9mux89ef0lUWUAWbwGAWTFb96LGtPMZwyRH4coDQT++fGzpbgICI2ijarNCHa498
	 0JFYh+rqnPJSJz459/2KqJP1/8IaV2m9LEA8rbp78W1Ai67ukFUgKYdXMb9cwqiflG
	 29FbFyOmIexlL5czh4tMSrpAIO0gGEn53zYinjeRSRRKzTmgerzhoLpPERc167cNNU
	 P+nBPtvQaU3vw==
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c516a192844so395172366b.1
        for <linux-cifs@vger.kernel.org>; Sun, 06 Dec 2026 22:38:12 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGPLU+CGvNDVryTHGQ1AlX6s1WSptcL+eeQJfLipJYRFOEhphby9tLe7K7gcsY1QB7xuHSpcr5MlO+T@vger.kernel.org
X-Gm-Message-State: APuU4Z+4JwM6HpIpueFCyVbi/QY7jMZ6jV054v84j6LEHNrm3RU4MtYL
	x/Jx9YOzbdsaZfaukoLjBtbphlLTApPaThUOpMod8EXRPJl++3PzWLBR0nGU9ITspRT+DQNekTp
	tTFzW6vOT4BzjlbtkjNYDLpoWp8K6lPk=
X-Received: by 2002:a17:907:9485:b0:c55:4633:c1fe with SMTP id
 a640c23a62f3a-c554633c307mr231164166b.12.1796625491403; Sun, 06 Dec 2026
 22:38:11 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206155254.47001-1-dennylin0707@gmail.com> <20261206155254.47001-2-dennylin0707@gmail.com>
In-Reply-To: <20261206155254.47001-2-dennylin0707@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Mon, 7 Dec 2026 15:37:58 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9hgV-OGFRQ1AcnpxtbVebEG7nz=yBXGqi__P9Zmnu4sA@mail.gmail.com>
X-Gm-Features: Aa3M54rIant_O1BXne9mIVQ4Z-mtlkOBC2Gf-YCIIGzpftY2aAnxI73BTzyTzzY
Message-ID: <CAKYAXd9hgV-OGFRQ1AcnpxtbVebEG7nz=yBXGqi__P9Zmnu4sA@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] ksmbd: require read permission for FILE_EXECUTE in
 maximal access
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: senozhatsky@chromium.org, tom@talpey.com, chenxiaosong@chenxiaosong.com, 
	hyc.lee@gmail.com, lsahlber@redhat.com, icb@fastmail.org, 
	linux-cifs@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 12:53=E2=80=AFAM Hungyu Lin <dennylin0707@gmail.com>=
 wrote:
>
> ksmbd_vfs_query_maximal_access() adds FILE_EXECUTE to the maximal
> access when the inode grants execute permission, whether or not it
> grants read permission.
>
> smb2_open() does not call inode_permission() for a MAXIMUM_ALLOWED open
> of a file that has no stored NT ACL, and smb2_create_open_flags() opens
> the file O_RDONLY when the access has no write bits. smb2_read() accepts
> FILE_READ_ATTRIBUTES and ksmbd_vfs_read() accepts FILE_EXECUTE, so a
> READ on that handle returns the file data.
>
> A client can therefore read a file on which the session user has only
> execute permission. A file owned by root with mode 0611 is opened with
> MAXIMUM_ALLOWED by uid 1000, the granted access is 0x001300a0, and READ
> returns the content. An open of the same file that asks for
> FILE_READ_DATA or for FILE_EXECUTE gets STATUS_ACCESS_DENIED.
>
> An open that asks for FILE_EXECUTE is opened O_RDONLY and needs read
> permission. Do the same for the maximal access and add FILE_EXECUTE for
> a file only when read permission is granted too, as smb_check_perm_dacl()
> does for a stored DACL. Directories are left alone: FILE_EXECUTE is
> FILE_TRAVERSE there, and a listing needs FILE_LIST_DIRECTORY.
>
> The MxAc create context reports the same maximal access, so it no
> longer has FILE_EXECUTE for such a file either.
>
> Fixes: f44158485826 ("cifsd: add file operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
Applied it with Ian's tag to #ksmbd-for-next.
Thanks!
