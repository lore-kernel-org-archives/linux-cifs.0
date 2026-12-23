Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798036592;
	b=ZKYmgyw4o7ZGEaOhl9F5WBkSo4O0bmTxnhJbgPZBMwjELN/O/MiIQAutG0Dq9fcPSgra
	 VLJYPbBUJNejEu0NLj5DRHP3oTPFf24zriUYuO1egyuY8WqzgZeALaGNvlpAybTcxldoe
	 wkagmBaCXMvOnZtZpl7rjJCbpcDgC/scBMssAIWQCytTVXmfIseWbwBPwmOhKkufgCdFj
	 dnfcK1ZZKo83xR9jbkmDFKEwW/frh4azCWIl2S6LrI8HSU8XKTmf4KKg9ql48+89oEHto
	 G7V1NIviqUp9dfnyiV9AQSoOxoBjsd5ax+mN/ezkxIpZ6yd+CGIRwdFetkt8b5AAWfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iCKWtnou0Ig7qIKwWRKnmG15J7GZO+PFnd87CrA2C+Q=;
	b=B9FPMcnUmTUaSTgRaPcQRjK+ishME71l8Uu1Q45AphxvmFvrV26w6+IeW0szuwCFheo7
	 D3D5Fh8kJ+uMRzgcJyaVHUlUZim+GzLt3p44Kub7U1E3UaVRKBbOI7CLIbYYkgUxXdgh9
	 OO5POGhjkjxfTEW04ke3Ws9hrYekq1YwCIHMSVKUIt2ztYZ2qaJevYLK7MRkixr/oWXEy
	 dR5+6V8Ag18v7AiXawwklsACByVjNoYX1PHMfZoHdI4eMJjIeAfUlW4rs0Pzo8rmKDhE0
	 Dy++7zeStekkH6yx5q+atccPTMc3Fr6dOUboUtSTYSUn/njXSpK0GBsSBnpuefxl4hw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0oKOK/q1";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.53
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3085606A31A
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 14:36:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3085606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0oKOK/q1
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-46556b9e02cso1484933fac.1
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 06:36:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798036590; cv=none;
        d=google.com; s=arc-20260327;
        b=fnCqhbw6zMA62CGAFG7BT/KCQuKpUdEI93TOmB6UCjulB0K5j1m3cwNv9qi06ynEjG
         cvluJH2/p0NVJZkQaBaNzhzD6whSkXGzVrNjpsAoC4ZZvm3I6l8kU+e6x775gW+oIQnb
         PlePTJZehcvzoXr/n9og6Vl5GWMkLTazGmMsktgax8S6nh61+rGueyg7Z+6mI50Zk8+V
         em8RLcUmv+5WWa0PUIO931VedRS1W7KOuUdlzrUZKN+Bf/SMgCxCx3TE4T52yuLC5rD4
         oOQyYJvA06FR66ZQS8Ri9sR8uX+06xuIJwYsIzKGblpTQW6LpU1L150zNT4rCpGKI8Zx
         152A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iCKWtnou0Ig7qIKwWRKnmG15J7GZO+PFnd87CrA2C+Q=;
        fh=251xhdERLdGSRX06gHvNF7poanf/iP2WNjfFnGSHCq0=;
        b=nIvj34Fw7/uqZz86bPEvqIvgIfKGHcpJTSjrsQBEAQZwCMVm1p3TiTxBS7gWTqnkmo
         pWrWc6y8oE/PoBfbXh11gw+PsfYLuitUR6o+sCdtl/G5wIPKDRImTWmu69LWGVPl/nOK
         SmmN53LFj2misMcQm0Sf09e3BiK3kCiidZV48m+fPdRHklqbPnVneaB4Lb8mc7R97afj
         iANSyAGzXdNGC4G5v3LIE479rsLWCt80JOc6/IiTB5ay8wUIX+28MAqJ8GBqrqVeXfqd
         d4tisoZEUFDwMyW+uaa4idsyS+nqAC6pyX0u1he4p/ErOd1iGml5pugBK1auB5fFnKzY
         zfFw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798036590; x=1798641390; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iCKWtnou0Ig7qIKwWRKnmG15J7GZO+PFnd87CrA2C+Q=;
        b=0oKOK/q1H61pFS3PHmXJKezRKqXomFEdzodJtp+S5fni64fDG8dEpUwrvxsmSM02Jx
         VMeRtEU+Ck/1A4qSx/ye9v3N2O2PW4UhFWCMzBsgmw2oolcq25F9hW3o4knbnZH/LxG+
         Z5tVXyBKB0EosEmJsB3a9r8m6MnE6ZHMoy5Sc8y0yGZkmNMBojQRxWJDQgPrD09ZsFmB
         2ABCi7rgF5SI+a1YFURWzqLikqsXl8WpCOOt+kysxB3ospDFmPlb5ThsrKo1Ch8R1xJ+
         bmpeEblBBgJoKoR5lTM++BK7pYkfoiCejwQPwJndY6FQ13FGyAbnLAxB+7pJyphNx3s4
         vhDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798036590; x=1798641390;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iCKWtnou0Ig7qIKwWRKnmG15J7GZO+PFnd87CrA2C+Q=;
        b=Xl9FFfgpjgNHTPKbQ3Y3ocCCgBR5KJUUh541Ty2P3qARgT45FiUdS3IPXhhSSndPya
         Ae5fERkwyLf6w9C0Np+2kZwx8CTZm8Q4RF6JH2K/K/JlDB92lTLo0O2+5gfXZ9NNr4SB
         2W1OXs4IUlfhnxlyQ8J2hrA6xz/4dpPYn2E7y7uZ7gYtocoJZ6r7hr4J1baYZSuLNRLb
         BCtMJobbybeqyOXWndK3LnZojVl1WD9kyPxOATa+APalQgTuJ8Tj/QgSEyEwEADVJqFc
         FX6q7jbjIN386V2/rwQtBcySDcbL0iHgfx9Cy5lTWVsbsKEKgPylbOYfUM7jVkHJDTkY
         J2IQ==
X-Forwarded-Encrypted: i=1; AL+hErEeevkfec9FV8hwix5BdGSik0cEC/sPnwEBVogvEN4e4RMYmAagO2nkaU/afKkTnMTNfi5RAmcLL6No@vger.kernel.org
X-Gm-Message-State: AB4q+uHgfi4XvJ/lNOEmT76cdJVaLW/j8fQCBxjf397V25tuZC/Nt8Ek
	Y1E+G6S2cooYQA8DTFy1t9Qvi9NFlfMoc8oNwQ+v5PtN1MKqQcs3aKoAIvzcpUk5vY14h/bNDO1
	Rm2xi1i4ZvzVhiaM527EUrRqYbNL1ov4=
X-Gm-Gg: AZFdTZdfRIpkmGaK+mH/J8CtMrXed899VkDXNvocUZELYjPjkq6C3RNOA+3c81pCSmi
	Kw3X7TbSUoUwg9Y4SNO6E/JSi7+HPy/uby6QOn0NTlG2tBW+PgaCrLneFOuT2w9lagpKAo4pTy8
	Sw1vIlWQc6N5HL0r06+KOOLFbs3y4yOWO5NzydxmQKF+whrun9E1CrSZnG0P9Wnf99KCaCv2Fo3
	NX4qWcXYr6f4u6LcgCF0LZtVD0eIZ5v2rHKird/WiTqAVptOw7/wO5Mi39TmEGA6c/21FVHtUGk
	D2emAsR88HhIPvajUdj2mC9sDjhJB2MhB8+V0L3fAmFGujkfmoQuObY0ehmxCgUWB8YhVu4+SYW
	hyT4SpRCm3V0eeaPk3ewQRaYF9aU4WDttfhTTr+08vVCJ3u40waMNK3rH0g==
X-Received: by 2002:a05:687c:409c:b0:508:60a8:504e with SMTP id
 586e51a60fabf-51983c31710mr5061262fac.40.1798036590546; Wed, 23 Dec 2026
 06:36:30 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223074658.1563-1-fleyah33x@gmail.com> <CAKYAXd8+jDKN9M+N-JxQEwE2nbWV3n0YMf+1J17B+6fDR9yu0w@mail.gmail.com>
In-Reply-To: <CAKYAXd8+jDKN9M+N-JxQEwE2nbWV3n0YMf+1J17B+6fDR9yu0w@mail.gmail.com>
From: Hasan <fleyah33x@gmail.com>
Date: Wed, 23 Dec 2026 17:36:18 +0300
X-Gm-Features: Aa3M54qUsM8DEAA50M_czSh-SOa7scd1SwbKJoXjrFjasxnhZ0WEAVZX5ECtQFA
Message-ID: <CAMaoWPcRZWAzB8Z0pMd-2Dz6N8yocRtm75fZD82-BME00PcA0A@mail.gmail.com>
Subject: Re: [PATCH v3] ksmbd: check the stored DACL for delete-on-close opens
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, Ian Bridges <icb@fastmail.org>, 
	linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Namjae,

Thanks for the review.

> This breaks delete-on-close opens with DELETE | MAXIMUM_ALLOWED when
> DELETE is granted only by a group ACE. smb_check_perm_dacl() skips
> group ACEs for MAXIMUM_ALLOWED. Can you fix this case?

Yes. Patch 1/2 of my other series ("ksmbd: count group ACEs in DACL
order for MAXIMUM_ALLOWED") makes smb_check_perm_dacl() count them. I
would like to base v4 of this patch on that series and test this case
there. Is that order fine with you?

> daccess may be a subset of the user's maximal access. Why not report
> the query failure through QueryStatus and let the open succeed?

You are right, that is better. I will do that here and in the series,
which has the same code.

I also reproduced both problems you found in v9 1/2. They will be fixed
in v10.

Thanks,
Hasan

On Wed, Dec 23, 2026 at 4:38=E2=80=AFPM Namjae Jeon <linkinjeon@kernel.org>=
 wrote:
>
> > @@ -5253,7 +5253,7 @@ resolve_path:
> >                 goto err_out;
> >         }
> >
> > -       if (file_present && !(req->CreateOptions & FILE_DELETE_ON_CLOSE=
_LE)) {
> > +       if (file_present) {
> This breaks delete-on-close opens with DELETE | MAXIMUM_ALLOWED when
> DELETE is granted only by a group ACE. smb_check_perm_dacl() skips
> group ACEs for MAXIMUM_ALLOWED. Can you fix this case?
>
> >                 rc =3D smb_check_perm_dacl(conn, &path, &daccess,
> >                                          req->DesiredAccess,
> >                                          sess->user->uid,
> > @@ -5267,6 +5267,15 @@ resolve_path:
> >                                                  0, sess->user->uid,
> >                                                  ksmbd_user_authenticat=
ed(sess->user),
> >                                                  false);
> > +                       if (rc =3D=3D -EACCES) {
> > +                               /*
> > +                                * The parent or a group ACE may have g=
ranted
> > +                                * this open's rights, which the query =
does not
> > +                                * count. Report them, do not fail the =
open.
> > +                                */
> > +                               maximal_access =3D daccess;
> > +                               rc =3D 0;
> daccess may be a subset of the user's maximal access. Why not report
> the query failure through QueryStatus and let the open succeed?
>
> > +                       }
> >                         if (rc)
> >                                 goto err_out;
> >
