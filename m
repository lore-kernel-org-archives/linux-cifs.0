Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796278471;
	b=okjeHBbbjAu8g4QOaAT9/1W95WALqDf7gtTb1O4mhh+hO5BUih2vPM/iWBHdnrInBies
	 0ClAfNaI5ym6wHF1TXcKHzOwqnnbrO9cIoorxxxH6jx00S1wFdeEfGfFtZrJ7ZDHVfQLu
	 k6pdAxTLdH+3OAD1ObRzf/D9mguKFrAAEpttKGzJsvpf+8mW9kcbrcIZbML276gVAlQyU
	 193irpP4M0P6zSO9DPRsA1VFLhacvITXofTEG4lRK0pKB/n32kVph9TVg+6IddUZVejgS
	 D7q2VoxA5KoxmrTcRi9PmTESUcHpXmOhQrOuinfpt2Gb3BZ/vVcVsxl6EdtCWTWM7mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796278471;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EsTO3vJ7ZHFIQYtIzcSzy9IloEt6fmMIB/BWAKXeu7U=;
	b=s1VihD8yEf5oTYmjzfvf05zAY32Yl246yk2Tev7mTy1voeJH6ffUNiTEHANcruYVnvZ/
	 K4l+ZSexOx6Rlra9aApH/t5Bnj4zzhKVxaXwqOq7938+XyjYtjuuxiR/d3K4RniScUWzE
	 +Vvm6ZgBHzPExjW4mYggUiWPKzCArgy/6g+zQ0r1WEiM7bmT20+oLjhDHI+4UXIDvS+QD
	 AIbmkze/MFUZWzL8YjB77e0sKR+zsYkvhrYb+h5arowX+OG+XcjhZ6kFOZy01mndkUZzb
	 rFFyKIrs4y/pVwLkjSvp27hd3m70HF97CVs7LMQjjhsEqCSIRkUdmhO6B5J95BCYxug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RikzqeuB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59D9C606A322
	for <linux-cifs@vger.kernel.org>; Thu,  3 Dec 2026 06:14:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RikzqeuB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC87E1F000C1
	for <linux-cifs@vger.kernel.org>; Thu,  3 Dec 2026 06:14:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796278471;
	bh=EsTO3vJ7ZHFIQYtIzcSzy9IloEt6fmMIB/BWAKXeu7U=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=RikzqeuBVkTaTDtlqAe61cb9FU7x0mx6kRPhg/5bB+ecZR9BqHEJeBRDvanUDkInd
	 5LHO8wrTjfhEidjurktk7EXq3R7rDG/3H4myDBh++kgW0lH2NL6KviYbzuU6t1VLsk
	 jiJxP/0g4HZFjR3pOm5KaUOS42ekaLg2HlLuPZJFOEe8PlqZMvOpgeCkZ3Fj7vRj7E
	 NnyCICmIbL/lFIRZAy1Z++rjI0hssACTIpoB1hdqmcqkdUvLokxGI59+puyvvHEKgn
	 d+9WdZPIT2e5MxCRj1MeC9/iODRjVb1mpsmoc/l4ePlIqSp5ATLhNRxiShPGaSnPEF
	 CC5wlUCwb0t/A==
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c40e30c26a4so107862566b.0
        for <linux-cifs@vger.kernel.org>; Wed, 02 Dec 2026 22:14:30 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH8v0QG9xYpe/erqLEvUOjp6P4M8kUGcmKJDCvSqR3kW+8zYQDC22Rjv4KjjdXTTUXIBC/GTLWdis61@vger.kernel.org
X-Gm-Message-State: APuU4Z9iqBDec07Yj22ZCLt9JzujRd2UzJVSKqzCVclBFeyr3KYxoybJ
	W22aS6eNg+mrHL+ZX+OAiiK7norqGXh87UZabuApslU1jFiTCMvKnlV/bYz02deM+hYZZjVXqOt
	Pfgr+heAhYzH23mQg2RDtv4zxByp6qmE=
X-Received: by 2002:a17:907:960d:b0:c51:3b7a:f0b6 with SMTP id
 a640c23a62f3a-c5248f4985fmr75134766b.3.1796278469721; Wed, 02 Dec 2026
 22:14:29 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202012941.2332340-1-icb@fastmail.org> <20261202012941.2332340-3-icb@fastmail.org>
In-Reply-To: <20261202012941.2332340-3-icb@fastmail.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Thu, 3 Dec 2026 15:14:17 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9J-WCL2K33uL7HodgpDPfQ1oagy2potBfqK+3u3EWu5w@mail.gmail.com>
X-Gm-Features: Aa3M54rgw4pc55pC6f0SgIiBwHT6TbjYBaqUxX0WjwVNdIJa3PbeRlu9py0mNT8
Message-ID: <CAKYAXd9J-WCL2K33uL7HodgpDPfQ1oagy2potBfqK+3u3EWu5w@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] ksmbd: delete only the stream whose handle has delete-on-close
To: Ian Bridges <icb@fastmail.org>
Cc: senozhatsky@chromium.org, tom@talpey.com, chenxiaosong@chenxiaosong.com, 
	gael.blivet@gmail.com, linux-cifs@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> @@ -7537,8 +7553,10 @@ static int get_file_all_info(struct ksmbd_work *wo=
rk,
>                 file_info->AllocationSize =3D cpu_to_le64((u64)seof);
>                 file_info->EndOfFile =3D cpu_to_le64((u64)seof);
>         }
> +       /* For a stream handle, only its own delete pending lowers the co=
unt */
>         file_info->NumberOfLinks =3D
> -                       cpu_to_le32(get_nlink(&stat) - delete_pending);
> +                       cpu_to_le32(get_nlink(&stat) -
> +                                   ksmbd_inode_pending_delete(fp));
Different opens of the same stream can report different NumberOfLinks
values. For example, after handle B clears delete-pending, handle A=E2=80=
=99s
stream_del_pending remains set while stream->deleted is false. Query
on A decrements the link count, but a query on B does not. Could this
use the shared stream state?

>         file_info->DeletePending =3D delete_pending;
>         file_info->Directory =3D S_ISDIR(stat.mode) ? 1 : 0;
>         file_info->Pad2 =3D 0;

> @@ -444,6 +443,28 @@ int ksmbd_stream_get(struct ksmbd_file *fp, char *na=
me, ssize_t size)
>         return 0;
>  }
>
> +/* Called with m_lock held for writing. */
> +static void ksmbd_stream_set_deleted(struct ksmbd_file *fp, bool deleted=
)
> +{
> +       struct stream *st =3D fp->stream;
> +
> +       if (st->del_cred) {
> +               put_cred(st->del_cred);
Could we keep the credentials from the original delete mark? Final
FILE_DELETE_ON_CLOSE close can overwrite those saved by an earlier
FileDispositionInformation request. If the last handle lacks
permission to remove the xattr, deletion fails and the ADS remains
despite the earlier successful request.

> +               path_put(&st->del_path);
> +               st->del_cred =3D NULL;
> +       }
> +       st->deleted =3D deleted;
> +       /*
> +        * The deletion runs with the rights and through the mount of the
> +        * handle that asked for it.
> +        */
> +       if (deleted) {
> +               st->del_cred =3D get_cred(fp->filp->f_cred);
> +               st->del_path =3D fp->filp->f_path;
> +               path_get(&st->del_path);
> +       }
> +}
> +
