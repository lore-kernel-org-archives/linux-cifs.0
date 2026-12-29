Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798529563;
	b=neeEEjNi9aiMm2DbltgK35c8iJsvGNQlleN+1ewgyXEETvJyThQRL05x7i8IMhCmrcfb
	 +FtKTJ7eT+xEb892yCEZHYxX1BSUIRPxVQm9FJ/OxgGjBUyZLhQHbonm1sHtufaQMnzVA
	 H79FiUM4HCgIcPaZgMkTu7UcAx+NXJZOp5+gri+cFD/2xiWE+lWTWpvaLXtRlhAtSQ19P
	 sgofX5oiJVtnvGRVfHWte02cMRTmq4sQ6Oce2Zi9mU7IpZZnSWlVtkxBjl9lRtz8kGwCP
	 SZfT/2ykBQLlNKF7Xg7NO0P1KciMu70qJiLLFqxM/xtd5sr61XInbaZa+3HeZFHnaJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798529563;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=v2GjxEFTK+mzHrdSsLRK7JNlNjYaRkq85zpPCNTKhZA=;
	b=j3DxLRnrVTTWqD1KBEFWElle+177It1VFuDTIc8SU1ci9FLz8p5tlxS9Kbe1Qwvvcme3
	 Gadwvyg1W2+PgfY6A0e9CbhA/VVztguReaxA234AGMk3UJ0IYJ+7/sYj6iexHlNpHj7Nf
	 S5GOLvH5/TPzcBw1Md21z4bEJITPF6Kh0eqs/39PIOS85sUQwj9IogI46LpdN7+e2scdH
	 6Mn7dd+FsMGtU+nbRifXcOJr1CcUL0hy9I5NNfCRzdpvHGbVwmPcPEkBO8AIMpvDHuTSS
	 ksFR+NVNIqsHnMikpN3UpSUUjntJk7NlCoX7IS+kClLK/p8YNYauGin5tKBZLSmJN0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="T+/APoBC";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6FCB606A31F
	for <linux-cifs@vger.kernel.org>; Tue, 29 Dec 2026 07:32:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T+/APoBC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6709D1F000DE
	for <linux-cifs@vger.kernel.org>; Tue, 29 Dec 2026 07:32:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798529563;
	bh=v2GjxEFTK+mzHrdSsLRK7JNlNjYaRkq85zpPCNTKhZA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=T+/APoBCVui2oBxqp3zdYkcMMM0JO8NQLSXFHDkKLjhaGdtyJjou6IofgNZuS0rYB
	 ATw538EayV2bX3ikRsbkSnqsKA7GCRvhbHH08PLydmtIr6opMYQrQ/1Dark5KRWfOy
	 Bw2JE7+bpsKwQPvl6RxELgEgvpHlFpWCexs7a0VRnG9k6+SD+9KicoQYjPr0UXgGOj
	 2lSIRaGjFFbIwNo388UgMlZL6dlGOlGTrOgOdAGb/CwKBd5dQJycCcn3xQUCoUzAlx
	 tlPwMUXVLwZIqixEghdlotHtzHFaTB74wuYv11VDlTCuzywbKemaSuGZyYqwPsHW+j
	 K0OwP46GvvfmA==
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c598f0c533fso839343766b.0
        for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 23:32:43 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHcWd6nMof0EbAWJ4f7cLdMoVMD2uK2C0I8I2FVlr4duNBWIrcAFGg2k1BWIxTDcm96P4swU3Muv6Wn@vger.kernel.org
X-Gm-Message-State: AB4q+uH9ozdDl1RbNuKh+8uc4TTFLdx/rjhnP1dP36cI9fSZGbF2OYF8
	eHQ5Epg+ECF8IyeTpT0C7lqatnWTUs1uAUbUp6r8C1hBqsBoNQUIUfpJxSRPZV5j9JZ9krX2pPH
	soV9Zfro85AUW/UZqb/9bc0XvSgAJBIQ=
X-Received: by 2002:a17:907:85a0:b0:c55:a0c8:f8fa with SMTP id
 a640c23a62f3a-c59ea93d698mr1422962266b.44.1798529562065; Mon, 28 Dec 2026
 23:32:42 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227233530.85880-1-mike.michalo@gmail.com>
In-Reply-To: <20261227233530.85880-1-mike.michalo@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Tue, 29 Dec 2026 16:32:28 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9SYT2tXbuhaA_7HtyOwJkqgSvbeXgLbc9-nvv_eU+9VQ@mail.gmail.com>
X-Gm-Features: Aa3M54rtflzT1xCoauhFw5c_OxxBKjMn97NEk4KNtoFz-eDt9Pw914_rzF2nQ2g
Message-ID: <CAKYAXd9SYT2tXbuhaA_7HtyOwJkqgSvbeXgLbc9-nvv_eU+9VQ@mail.gmail.com>
Subject: Re: [PATCH] ksmbd: do not queue the reply of a failed tree connect twice
To: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
Cc: senozhatsky@chromium.org, tom@talpey.com, chenxiaosong@chenxiaosong.com, 
	linux-cifs@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 7:55=E2=80=AFPM Michail Andreas Michalopoulos
<mike.michalo@gmail.com> wrote:
>
> smb2_tree_connect() adds a tree connect response to the iov of the work
> even if it is going to fail. smb2_set_err_rsp() then adds the same buffer
> once more as an error response, so the reply that is sent has two copies
> of the SMB2 header.
>
> Encryption works in place on the buffers of the iov. This one is encrypte=
d
> twice, and the client cannot decrypt the reply. If the reply is signed, t=
he
> signature covers both copies, and the client cannot verify it. For a shar=
e
> that does not exist, smbclient reports NT_STATUS_DECRYPTION_FAILED or
> NT_STATUS_ACCESS_DENIED instead of NT_STATUS_BAD_NETWORK_NAME.
>
> Add the tree connect response only if the tree connect succeeds.
>
> Fixes: e2b76ab8b5c9 ("ksmbd: add support for read compound")
> Cc: stable@vger.kernel.org
> Signed-off-by: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
Applied it to #ksmbd-for-next.
Thanks!
