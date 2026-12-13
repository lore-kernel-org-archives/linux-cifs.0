Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171499;
	b=kbMcjONsTNssoQ+fiDRRGYyTAJX8NDHQoNiB0e8nlUtxHMvNXRhYOniiOCzgD34XK82W
	 mnRdVcn/4zAfYmzhQpBcy0ILNEtzcrbUUxH1xe5Obe7XFrKPYkvH3rU3E+rQamCvzaStq
	 NIygU3urgjsrV2cybgXyjmaSWUj4G0PxIIJHueA46M0BApcZxHHl6dIETwptY1iGItV5W
	 QbC+pCHuMxQ3Vjk90MVXDLmD/HqNqNQ32nw+pcXBjx4iy/NkISwWBrCj1/TvGmHAc4VUd
	 Gvcs8cK6GAQcBlGA+hvoRFJPnJ0dPrGnkYeeD5UzgEquvlNO5von7CacBOh/Tm0Y75A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171499;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=OGHAzqwYYODgigy7rSs0lN/CECTOFyKndzIKAM7XI2M=;
	b=rLrEOw6j+sJrhiSqt3eBGaI6N+iri4aTV14UPJVPrJemRuZgsSETL3JRw1Fe2QmB2WAp
	 cgZcEafXviPrDGv2XpOCs8gjeOLhaPfgMJZ27/hAWCtotU+Tkoh7nZjiphbsZl0bzMro+
	 KjrBI0O8rpID5Jl9AdEphpNSH78mRbFsbs7UO1OtFVMynKuzOYinVtVah5VcVULq3nlLa
	 eT46EGzM8iQU8u9uc7K7s+6anQRTpEjT7frLbg5VoTX8dTZc3QG3l92h7sAQrNVpYg6vN
	 9Y6JkqcJu8GqPXfTUWT37kR1psp9bW8OJTKFzKX6fKh9J6tzjaeT5KEajXX3DED4FNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jFskq+S+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA492606A31D
	for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 14:18:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jFskq+S+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50F231F01566
	for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 14:18:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797171499;
	bh=OGHAzqwYYODgigy7rSs0lN/CECTOFyKndzIKAM7XI2M=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=jFskq+S+SOORk/PEuI8pVDMwUXd6clSCo7iy2meAb31UUN2wBkAy4O5cWi0uJm8mZ
	 aZKExmjuqcbaB8qpdYjbsFJjFd71FQg/5THMMpceu603H3GuXX62dsGc17KIGT1Tsq
	 9a/ZpClRFzNrMnol8cYgYNCrnCYUm4jxvCfFiWCGVHalU58WJDGHJFi+lzVVF2vheq
	 MT7WijXaYdnkGY3YVounj5uNsfb6t8VAYXxbktJFQmhKj5LgOA0+yI7MxKVEgQp37D
	 3NbYSJECmtN1ZxNE6H+rxYEsJhwUY5W6zigkMLyuwSXMeRTQcyrFr9A0swgIsmxa8t
	 19XmiNx+OreUw==
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5578d07096so316350766b.1
        for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 06:18:19 -0800 (PST)
X-Gm-Message-State: APuU4Z/Jk/B4j2YoJNKXT5GtYmnzoWfCZWhicuoJerjoP2ZUMI0OKYzk
	H79Z5dYqRTbyg04BdZP8uAIR8IdqwRjafv01xFzBx5bVM2RqBMgWCSqkAEtB1e9mEXNgaoLbjYA
	Lb80MYXthaZXwdmIs2ORl0aqKZleucVg=
X-Received: by 2002:a17:906:1014:10b0:c51:5589:31dd with SMTP id
 a640c23a62f3a-c55e9746305mr173893466b.22.1797171497948; Sun, 13 Dec 2026
 06:18:17 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212132811.6004-1-linkinjeon@kernel.org> <20261212172824.4010135-1-icb@fastmail.org>
In-Reply-To: <20261212172824.4010135-1-icb@fastmail.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sun, 13 Dec 2026 23:18:04 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9UpqwHF2sFeKbmy5zGOSVN3LBL213a=aLCRdnFYhD6eA@mail.gmail.com>
X-Gm-Features: Aa3M54q6w7hb9Q4vNLuF_3-f7p0XXAOlShsfSw51tamp5YQGbIBl0VCKufkvJps
Message-ID: <CAKYAXd9UpqwHF2sFeKbmy5zGOSVN3LBL213a=aLCRdnFYhD6eA@mail.gmail.com>
Subject: Re: [PATCH v2] ksmbd: support SMB2 quotas through mountd
To: Ian Bridges <icb@fastmail.org>
Cc: linux-cifs@vger.kernel.org, senozhatsky@chromium.org, tom@talpey.com, 
	atteh.mailbox@gmail.com, chenxiaosong@chenxiaosong.com, 
	chenxiaosong@kylinos.cn, mike.michalo@gmail.com, wangzhaolong633@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 2:28=E2=80=AFAM Ian Bridges <icb@fastmail.org> wrot=
e:
>
> On Sat, Dec 12, 2026 at 10:28:11PM +0900, Namjae Jeon wrote:
> > +             quota_req =3D ksmbd_ipc_quota_alloc(work, &path);
> > +             if (IS_ERR(quota_req)) {
> > +                     rc =3D PTR_ERR(quota_req);
> > +             } else {
> > +                     quota_req->command =3D KSMBD_QUOTA_GET_STATE;
> > +                     rc =3D ksmbd_ipc_quota_request(work, quota_req, &=
quota_resp,
> > +                                                  jiffies + KSMBD_QUOT=
A_PROBE_TIMEOUT);
> > +                     kfree(quota_req);
> > +             }
> > +             if (rc) {
> > +                     path_put(&path);
> > +                     return rc;
> > +             }
>
> When the file system on the volume has no quota support, the daemon
> answers GET_STATE with ENOSYS, and the client gets
> STATUS_NOT_SUPPORTED for FileFsControlInformation. MS-FSCC lists
> STATUS_VOLUME_NOT_UPGRADED for a volume whose file system does not
> support quotas. Should that case return STATUS_VOLUME_NOT_UPGRADED?
Yes, I will fix it.

>
> The daemon also refuses GET_STATE on a guest tree, so a guest now gets
> STATUS_ACCESS_DENIED for this query. MS-FSCC asks for permission only
> when quota information is set. Should a guest still be able to read
> the volume quota state?
I prepared a separate ksmbd-tools patch so guests can read the volume
quota state. Per-user quota queries and updates remain blocked.
>
> > +     if (smb2_quota_sid_len(buf, len) !=3D len || !sid->num_subauth)
> > +             return -EINVAL;
>
> A SID without subauthorities, such as S-1-5, passes
> smb2_quota_check_list() but fails here. In a SID list query, this
> error fails the whole request with STATUS_INVALID_PARAMETER. MS-SMB2
> says a SID without a quota entry gets a FILE_QUOTA_INFORMATION with
> its time, usage, threshold, and limit set to zero. Could you try a
> query whose SID list holds S-1-5? I think it fails instead of
> returning an empty entry.
Okay.

>
> > +             if (!next)
> > +                     return len - pos - base - sid_len < align ? 0 : -=
EINVAL;
>
> This accepts up to three bytes after the last entry of a SID list.
> MS-FSA says a query must fail with STATUS_INVALID_PARAMETER when
> SidListLength is not a multiple of 4. Could you try a query whose
> SidListLength is one byte longer than its single entry? I think it
> succeeds.
Okay.
>
> > +     if (list_len) {
> > +             if (list_len > in_len - sizeof(*query) ||
> > +                 smb2_quota_check_list(query->SidBuffer, list_len, fal=
se)) {
>
> MS-SMB2 says a quota query must fail with STATUS_INVALID_PARAMETER
> when InputBufferLength is not equal to the size of the
> SMB2_QUERY_QUOTA_INFO it carries. These checks only require the input
> buffer to be large enough, so bytes after the SID list or the StartSid
> are accepted. A query with no SID list and no StartSid also passes
> with any InputBufferLength of 16 or more. Should InputBufferLength
> match the structure exactly?
Yes. Will update it.

>
> > +     if (!fp) {
> > +             rc =3D -ENOENT;
> > +             rsp->hdr.Status =3D STATUS_FILE_CLOSED;
> > +             goto out_status;
> > +     }
>
> The input buffer and OutputBufferLength checks run before this
> lookup. MS-SMB2 locates the open first and fails with
> STATUS_FILE_CLOSED when there is none, and only then checks the input
> buffer. Here a query on a closed handle with OutputBufferLength 0 gets
> STATUS_BUFFER_TOO_SMALL. Could the lookup move ahead of those checks?
Okay.

>
> > +     /* Validate the whole list before applying any of its entries. */
> > +     while (true) {
> > +             const struct smb2_file_quota_info *item =3D
> > +                     (const void *)(buf + pos);
> > +             s64 soft =3D (s64)le64_to_cpu(item->QuotaThreshold);
> > +             s64 hard =3D (s64)le64_to_cpu(item->QuotaLimit);
> > +
> > +             rc =3D smb2_quota_sid_to_uid(item->Sid,
> > +                                     le32_to_cpu(item->SidLength), &ui=
d);
> > +             if (rc)
> > +                     return rc =3D=3D -ENOENT ? -EOPNOTSUPP : rc;
> > +             /* Deleting a quota entry is not supported by these backe=
nds. */
> > +             if (soft < -1 || hard < -1)
> > +                     return -EOPNOTSUPP;
>
> A SID whose last subauthority is 4294967295, such as
> S-1-22-1-4294967295, passes smb2_quota_sid_to_uid() as uid
> 4294967295. The daemon then refuses that uid as invalid. The entries
> before it in the list are already applied by then. Could you send a
> SET_INFO with a valid entry followed by one for S-1-22-1-4294967295?
> I think the first limit changes even though the client gets an error.
> A query that names this SID in its SID list also fails as a whole,
> while other unknown SIDs get an empty entry. The StartSid path
> already rejects this uid.
Okay.
>
> Only a QuotaLimit of -2 asks for a deletion. MS-FSCC allows -1 or a
> value of 0 or more for QuotaThreshold, and -2, -1, or a value of 0 or
> more for QuotaLimit. A QuotaThreshold of -2 or a QuotaLimit of -3 is
> therefore an invalid request, but it gets STATUS_NOT_SUPPORTED here.
> Should those values get STATUS_INVALID_PARAMETER instead?
Yes. I will update it.
Thanks for the review.
