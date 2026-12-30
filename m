Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798650268;
	b=OQfH6Rl5E3JwiMvT7qSt9JmMEwUQTyOUq3CJ6M6a63iZIMOzBaxnCJt7H7vdWrSQeLUo
	 RWMO+xzoL5mhFsEKadFHN5RwFCnZ+O1DrxvURRss+SyCfmWF9nI3Eu0j1en0Ln0Ig/XWW
	 +thQljhblfMfY+E7IRDiYOh2JkcZsfjegd43foZICyZWe2GoSQ8aFLfu4ui/bHeW4NqMP
	 jNmOws+01oXItrGE4Lj/fQ8tKJn1kxz6O0LBF/S30Wum/ik6njV+zb3zz1OEjV3k9A8g3
	 Xu2q285T609DUf0LCmrcuZPA4S4eT/+sIOydWD0nqjUJm088+xstlRKThWPQPsb3UKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798650268;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zbxUNBJdX5pyxd2+AbaCNFSZuppC/t7woYTN2nHd55I=;
	b=k3Q5QQk3Cwn82dZv53aEMOIik9nt0XzFDM3hjUm93MVwZImeFwIIBIMgJXzR1nWttLgR
	 FLEidMptARDTvFCrXPrBoXrU2JYKSb1GE4lvmJddRBgdK/sKShVKPhKINqSy+LOWCHBkY
	 zHhNjLpocgGHT5ke4Z7cWeyZYlTwV16DAJJxQzCKTjY3S4tGEJkl7DV4iqvFKrZL40blX
	 eYDAkLoW4NwBf7eSkKUTc7qOoIP0IXFYcwylzzbNzACAw23RZkPqlaHSh/qvKqxtRXgde
	 ypE/oQwjiA9KGk0x7luFLlwKpTg2Vegl4ZMAne64ej7JlVwlwYruDP7hAs4osJNb9ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ipHrp8gq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5002A606A31F
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 17:04:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ipHrp8gq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 184621F000C2;
	Wed, 30 Dec 2026 17:04:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798650268;
	bh=zbxUNBJdX5pyxd2+AbaCNFSZuppC/t7woYTN2nHd55I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ipHrp8gq3iZ5GXZQTNDQZiJh32UCUv0aH0+vHyp7ie9dr3ZYa2DWjec3Ov//oQH4K
	 jhjbuzXUKhIdt7rEEdIxLmmOHi5OyRSuBeQx7dDsDle8EIlhsFG8G7k5pgmJpXAUsE
	 WVC3Z6ytiMQBO8Qbu9518s5WVzK/YXsVCI60yQz4OQOsUiXmhyLDY/aJrovGhvlL3n
	 w996uk2x17nil9hL7uShtOLmHpXk1EUQPwPNw3RkocoEH3mSC71Y9AmHha+eoAT420
	 5omZPh3wvEldMYz/DlPDxYMhV1jc3wAZxeWaVV3+U5Uvf360Zky9eWCcnYZyG/qn8/
	 MqK0gHOpCMjWw==
Message-ID: <sashiko-outbox-293124@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ksmbd: report whether a named stream was created
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Bridges" <icb@fastmail.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261230165212.784475-1-icb@fastmail.org>
References: <20261230165212.784475-1-icb@fastmail.org>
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
Date: Wed, 30 Dec 2026 17:04:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ksmbd: smb2_open() leaves FILE_CREATED set on named-stream
  creation race
--

commit 235d911d4470e319badfb330eb05485fa55fd418
Author: Ian Bridges <icb@fastmail.org>

ksmbd: report whether a named stream was created

This commit changes smb2_open() so that file_info is only set to FILE_CREAT=
ED
for a named stream when stream_created is true, instead of unconditionally.

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index e84b4374e96a3..03981d76336b3 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c
> @@ -5621,7 +5621,9 @@ int smb2_open(struct ksmbd_work *work)
>  		 * or creation cannot delete a stream when fp is closed.
>  		 */
>  		fp->stream =3D stream;
> -		file_info =3D FILE_CREATED;
> +		/* Report a new stream as created, even if the file existed */
> +		if (stream_created)
> +			file_info =3D FILE_CREATED;
>  	}
> =20
>  	fp->attrib_only =3D attrib_only;

[Severity: Medium]
Can file_info still stay FILE_CREATED when a concurrent open wins creation =
of
the named stream?

When an open with FILE_OPEN_IF creates a new base file for a named stream,
smb2_open() sets file_info =3D FILE_CREATED before calling
smb2_set_stream_name_xattr().  Because ksmbd_vfs_create() releases the pare=
nt
directory lock immediately, a second open can create the stream xattr first:

CPU0 (FILE_OPEN_IF foo:bar)       CPU1 (FILE_OPEN_IF foo:bar)
smb2_open()
  smb2_creat()
    ksmbd_vfs_create()
    end_creating_path()
  file_info =3D FILE_CREATED
                                  smb2_open()
                                    ksmbd_vfs_kern_path() -> exists
                                    smb2_set_stream_name_xattr()
                                      stream_created =3D true
                                    file_info =3D FILE_CREATED
  smb2_set_stream_name_xattr()
    xattr exists -> returns 0
    (stream_created stays false)
  if (stream_created) -> false
  CreateAction =3D FILE_CREATED  <-- both opens report FILE_CREATED

Both clients then receive CreateAction =3D FILE_CREATED, and CPU0 can get
FILE_CREATED even after CPU1 has already written data to the stream.

When stream_created is false, deriving file_info from req->CreateDisposition
(FILE_SUPERSEDED, FILE_OVERWRITTEN, or FILE_OPENED) would avoid inheriting
the base file's FILE_CREATED action.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230165212.7844=
75-1-icb@fastmail.org?part=3D1
