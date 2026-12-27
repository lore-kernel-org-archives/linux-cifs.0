Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798369486;
	b=yEq5/s4zS3WD6EqkxH1udw1pdPBhLU4quwGhANGBWK4LjM4SQH1KiJWp44TnxqP2J+WY
	 bWdcxd4R2ynuJbWRv+E8XDSzvmc2Au3p6n5v5uAzr2iFEZMpvKHgFKSbTxpg4m6uhQ1IC
	 7gPMH2msA0tZVVlumH0AYrtSZpmeTdweGPSmv5GxoIf0fggFAsRNbhtfja3Wd/gQK5C9p
	 k0iiAyInRiugXXRCm05KbcAwxGA3eLyczdsYLkPLJ4sSYKb9TZ6NXOHO97GCcYCqSa3nH
	 +y/Ypfrn0Qed+hX33RJ/TV/ALbYNNZ1WZcc9NtDGFKJ6XQUx9A1waoIEPIHDE+ng9Cw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798369486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yGIwHyAZC5cbE8fpWaXsXOlEezG452jtNgoBieDE+hY=;
	b=LtwxRkxGoc2gziLV3P+p31aZ/bo1633sdZkvhgRMrKvivuAYA8ZT9rZnGFWt1KZufHGm
	 UTpyA2VQ/e91DC52aJvCma19H6TdP2jbBEJyzPGVu3BN3++2F+vbWjRznOwtQecCGQiLH
	 JFZmXH0yQ7Yk6LCxDySL8mwfKfwPQ3IAs0I90OeuC3xRgnXpdydfqNuI6hrdwwx9Sn53W
	 uj0S6eq0oCkKptUPk8fKOX0TWCwzdAq1B+p03MoZAjueqVPVz0Zg8BP0jj9xj4ZLWcDln
	 NiTU1x/8mimGV852wUNBujsolaQYCDwpsyu0vtmOAIl4gVLEG0v2T+IOy5Jyvo8IqjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=al4iUNSu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B9D0606A31F
	for <linux-cifs@vger.kernel.org>; Sun, 27 Dec 2026 11:04:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B9D0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=al4iUNSu
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c566b9e2899so724046166b.0
        for <linux-cifs@vger.kernel.org>; Sun, 27 Dec 2026 03:04:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798369484; cv=none;
        d=google.com; s=arc-20260327;
        b=KEEZ8fcReZPU3q/g9EmQ8kUDTHE4eEW13oB9AIGLT7BUAiRuBrt8FfNOsQViqDbxyp
         e4F6ujFiB/WSUYOV3x/4SFTXVZTfC6w7XXdIvrzDJ+jGSlWQ2AvQcaZ02yzhmIoGrNZk
         VmoyAjDbKa7DdQ6YqQQ/XvIHUSD2qEV3a5uv2jCtDDeoJmmJyJ0CeZe2W8pRXsrA1ndK
         MJ8w0mxjpufQTx4gucVNM5E6Po2yz+UK4w6a4oqeS1phvYkwXYxP/8Qf8Ok5BnanT95h
         /UqWbAaZvFHGGI0dTfvsoq048kBImGo+6blHiYirBZ22v67AMael1So22J8IpQG4SXJb
         hhhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yGIwHyAZC5cbE8fpWaXsXOlEezG452jtNgoBieDE+hY=;
        fh=a9psfRXhawqfl3Yh+/jJZK0yYyRHwR1Cfn5H0LtGRTk=;
        b=HoaDIcGFpp1Xjma8fFj2F1gxeOT70mhhNP7jO4/sXjg4WYm4pjMysiRxWJlikaWMQB
         +4CMKvj7wRNFSepR6Wntqk02deLHNxkUvTKYjjTcyqGEoDL54sE8YWPCtassTItj178n
         an5y3AkFfieGdfoTYIu8viltXM2DNu5B1VDiz7bgZTMWSOeyOk5K72Z/USlw5QaKapCY
         VFWUTVpx2Dsu+4LWlQtIo1M31e+8IjFIyFYThtdN6dozB7nOOSGMqyGJFvF59RE7aeRN
         yTY/7dyfv8M5wZD7fEpghym0Nyf6buB8nwtSvLn4e7d92oOpQK/YkwLTVGnPb70pbURc
         bjfg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798369484; x=1798974284; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yGIwHyAZC5cbE8fpWaXsXOlEezG452jtNgoBieDE+hY=;
        b=al4iUNSuM/b6HyU6zTc3d7IBeLeeQkKPKeboitDNiEc1NpCARiTvmK75rKU/x5gSKz
         rJZ3ezIKJPnVnxGqeX623JgjibGn/CQdiFyo5TRNGJIgcbz2CWZR4LX06Sm2j2uiC5uK
         CxTls0WDnYdKvCLZuFuPcbYKJ3mMJGcsOGM7SwUtWQpYqB7lZ3Vsv6dMgXsaHXCXukmu
         HzR1SjMcLiwjmCWdZ+GdCjGcQaLE6MNRMwOmQ1KePvxjVamVPNrfqxyvLn4oDZW3ibGM
         Mi02VH1moritXRvkV+KtFcW+xam1FJQDJqkzPzgHFdwtOfaWnGJAwYc1rUMzwYD/6l/g
         iCtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798369484; x=1798974284;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yGIwHyAZC5cbE8fpWaXsXOlEezG452jtNgoBieDE+hY=;
        b=mt+hqJgigced8pgYgwq01hBuPX36JgUR+L+etk3oSlQfJhfR7DTbmUOIQAETAQBOVS
         IHZlW2wwO/RQKhSTXSLemlGejDYRmGti9tFPir7SYog9dc/XZUJTQl1spLN6wlkM798S
         H+57ziCpGPl4NDGR4G8EjDXqVoty3Wfp8YWh6mTk1LQ0PaRI5hDThy3sX3LwYr9ogDNQ
         Akq2qPDSvhnBZANq2z2wjlG0bdk5jHIZJR+UJq8FWP45fwUkOof+XB3TfqhNUFQTGeJj
         v/gZuObqK6lBRHEeVob7eiEGjGMqips6i6BXgGtQUqe6IS2jeg4zcgE8CPNWXB2RXBNt
         +U0Q==
X-Forwarded-Encrypted: i=1; AL+hErEvnBGZbizPqYHY9J+YI749odBOmgdJ0L69SkWWyTJuTiJT4XlvEUK0ZVJqRE9/iRu2q02PZApi86ht@vger.kernel.org
X-Gm-Message-State: AB4q+uE3ORODhCCAGq1syZbDh6wPAX6u3nJyg3Rr5FiJJOWWxrXRy2Dh
	XJxIgXAhZ5tg1OsjFc9MOdEMTtB3t6vkjJGkB+rsKBucA0IN1yrXylpvYwk8yGVX6rk8TDhTg10
	4XxxJ8NQzl1Wnas0J6eyNPkN3LupJFik1KY9o1DwOaw==
X-Gm-Gg: AZFdTZfMUM8t2L6Jw/uNRPcn0/9w279bnXAeqxmKe6xUs5k/GIAkFY+7G6WYfkuwH+J
	iLWgqPoDC5hRriEaRVAnHRA1Bvrqpjkx9fpvCSDfo93c4kSIY+Urbt2PWsgMRw/4OUc2mlcx6fj
	U7r9dQL+qNIlgjXkSLOSnprLt1jIYm3MqiyVnI5KWqgRoBorGPNu9UZBYaGPiO3Cyxn0PV+hxG4
	5hK5z2ShGjiDQxoPe2yQvjoVOh5kl3Cm1qmVFrjPlS6ZfXEgsFdSx4s6iIFpzkLRtF/1ifO+9+0
	/5HSU42JIVAzG4zCqxV6tXrsyqxbPuTbIJxCd9y/7qdXRBBoqCVIe1FC2tYq1X2rx9cEYqqPyr9
	iMIDkgpK8K3cK8IEK4WeUTTa8ehx+Y7GbcKXCxKXQP2hzpJDwVEpJay0ari9S2LuOgPvcluEzvp
	yLdVYzH65QMaKskGF2THMNL0Tj9Dq5qn0US1siEuwRfQ==
X-Received: by 2002:a17:907:d25:b0:c55:8953:a755 with SMTP id
 a640c23a62f3a-c59ea94962amr1051902266b.44.1798369484239; Sun, 27 Dec 2026
 03:04:44 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261225222027.74138-1-mike.michalo@gmail.com>
 <sashiko-outbox-288497@kernel.org> <CAO+rqLgxNuVaxspuvexHpqmr-u-nn=HRtXCUD6TZKU9j3bb2hg@mail.gmail.com>
 <CAKYAXd-LjDQD9JJK2NyEXP3tynjuBSE6kf=K940nLf0R8huS4A@mail.gmail.com>
In-Reply-To: <CAKYAXd-LjDQD9JJK2NyEXP3tynjuBSE6kf=K940nLf0R8huS4A@mail.gmail.com>
From: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
Date: Sun, 27 Dec 2026 13:04:31 +0200
X-Gm-Features: Aa3M54ojaTslfTdjASQ55N0HwflC5mx5GP82LVPHRy8MxHfU2nMYdzUx_DxCiSc
Message-ID: <CAO+rqLjepg3in-EOPmzT0m-u2Z0E9Lumt=uvRZ4h53OEygxyVQ@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] ksmbd: do not turn the ACL mask into group permissions
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Namjae!

You are right, thanks. I tested this case, and a member of the group really
loses read and write with v4.

v5 also counts an ACL_GROUP entry for the group of the file, limited by the
mask. In your example, the group now keeps rw-. If the SD changes the group=
,
the entry for the new group counts. Patch 2/2 uses the same bits for a deny
ACE on the group, so that is fixed too.

I will send v5 now. It also has the fixes from my last mail.

Best,
Michalis

On Sun, Dec 27, 2026 at 5:30=E2=80=AFAM Namjae Jeon <linkinjeon@kernel.org>=
 wrote:
>
> On Sat, Dec 26, 2026 at 8:24=E2=80=AFAM Michail Andreas Michalopoulos
> <mike.michalo@gmail.com> wrote:
> >
> > Hi Namjae!
> >
> > I checked the Sashiko comments on v4 against the old code, on tmpfs.
> >
> > - An allow ACE followed by a deny ACE for the same user: this is real. =
On a
> >   0640 file, "allow bob: Delete, deny bob: Read" still gives bob read. =
The
> >   old code does the same. I will fix it in v5.
> >
> > - The owner and group bits of i_mode, and the ACL mask, are not updated=
 from
> >   the DACL: also real, but the old code does the same. On a 0606 file,
> >   "deny bob: Write" has no effect, because the mask stays empty. The pa=
tch
> >   does not grant anything new here. Changing this also changes what all=
ow
> >   ACEs do, so I would prefer a separate patch.
> >
> > - set_posix_acl() skips the hooks of vfs_remove_acl(): this is new in v=
4.
> >   From reading the code, SELinux and Smack make the same check in
> >   notify_change(), which now runs just before it. nfsd also calls
> >   set_posix_acl() directly. I can add a line about it to the commit mes=
sage.
> >
> > - A chmod at the same time as the SD is set can be overwritten. The win=
dow
> >   is small and the old code has it too.
> >
> > There are also two regressions in v4. Please do not apply v4:
> >
> > - Setting an SD fails with STATUS_FILE_LOCK_CONFLICT if the file has a =
POSIX
> >   ACL and an NFS client holds a delegation. The old code waited for it.
> > - On a directory, a DACL with an ACE for the group but none for the own=
er,
> >   sent without a group SID, gives a default ACL with "user::---". The o=
wner
> >   then cannot open new files in it.
> >
> > I have a v5 that fixes both, and the first point above. Shall I send it=
, or
> > do you have other comments first?
> Thanks for checking these. I found one more case in patch 1/2.
>
> > + if (pa->e_tag =3D=3D ACL_GROUP_OBJ)
> > + *mode &=3D pa->e_perm << 3;
> What if an ACL_GROUP entry has the same gid as the file? If the file's
> gid is 1000, an ACL with group::---, group:1000:rw-, and mask::rw-
> still lets other members of group 1000 read and write. Here,
> get_group_mode() returns 000. If no new POSIX ACL is added, those
> members lose access when the old ACL is removed.
> >
> > Best,
> > Michalis
