Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455958;
	b=KqsLAWaA/2EKXzoNC6OfLruA7e0/iIM3yTIRck1U6Fkz74VU9MMNBtpSN6U5gLJDAvBg
	 YT5rTP9YElm4NNLfNK8Srmr71yEwCrDZNRquqe6/kIoI5f4YmRFtYrPTX3dwX5DTfefxc
	 RhtlCFV6ktkfcu8h/+XjSP7wwiQ0a6ztRMHS5BCR5bouL8kBsySVrZSrKtZ5mIoFxwt4D
	 /z90vWGnYyXoab+xdOHBRf05JyUgErJjphhHAM+K6fWfxkvNcTDzq0NYfeXaHwjxEcu7r
	 gzUT29GW6HDNm+6zOs+Iu2x7PTn18hZIu0Na1w3TfRrZRxFWxQNxzEdqHRA/oenA/7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455958;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5IbmOoWKU+IgUNA26K6qQM1sTGRQpA36wrZNjqun7jY=;
	b=qS2K5HtPU6rVabwXcdH6UN47piSHjYstLIIXiW1T/8XOJZpCUEMDCHr3nS1LEPoVzSSj
	 kXBBGBqB0VzK4HIfgw28z83iY1b/jh32fp88spg0YDzeE39F/S0HcbR5zMV7f/z83axgW
	 lKFFobPRcJUlk9tIQGBspqEWPoZFvXp4wpNLTs0Ji1Ybbp5Ia3n8/5erkOmQjH6zyMHJy
	 6R2W5J5B6Qmap34QesqxwMRLEyC/pxJwV6Qf0UPzNDkT2Ht68YA+U/+kXQyhRk+6b90Mn
	 MPFIXKP0nzgb+9ztjdWUkqqzbaMbv0EzhVfbKslfPIlvkDTG+FoWVfCbvKzxMRJZuBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KcRLVnpr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE62F606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 21:19:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KcRLVnpr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 420911F01565;
	Wed, 16 Dec 2026 21:19:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797455958;
	bh=5IbmOoWKU+IgUNA26K6qQM1sTGRQpA36wrZNjqun7jY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=KcRLVnpr0IypKNFQNMsowWSEyTaBvzCLqsGEN0BbHxFieAd1Vi431Bh3RxnaT1v7E
	 tvN5M+1GHwB2obr5URsJP8b6E3ajRpbmCBcibaRu4EE+IRLlabNxZgw8dwMaXxBYmm
	 YQ1IPHsoNRkupu6mLSmgjNqfIdI3o7mFmH3rk4NX98O/QHhkzm0esm5yKCE1Uq3bBK
	 ZJfAYXHcF3BXa+RkmLYa1HeM19kHpl8pF4cOhsq3X2/k68wzP6j75Uph20M1i1PpNF
	 Cfi+GD56oRLt7J8MkVN3Gq0omLj6mafm0iivj+FXr9rrBNYBkL030INsFBLO+1XjF+
	 dSI2f5iMPhLAA==
Message-ID: <sashiko-outbox-273932@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 19/24] smb: client: don't sleep between server close
 retries while reconnecting
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Metzmacher" <metze@samba.org>, linux-cifs@vger.kernel.org
In-Reply-To: <ccc8d33e6a61a60b40f74605b644f5a8d67624e6.1797453368.git.metze@samba.org>
References: <cover.1797453367.git.metze@samba.org>
 <ccc8d33e6a61a60b40f74605b644f5a8d67624e6.1797453368.git.metze@samba.org>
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
Date: Wed, 16 Dec 2026 21:19:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] smb: client: lockless torn read in cifs_tcon_opens_dropped()
  leaks handles
--

commit 52eda36a50c61febd19496a6f007b08d52955b90
Author: Stefan Metzmacher <metze@samba.org>

smb: client: don't sleep between server close retries while reconnecting

This commit adds cifs_tcon_opens_dropped() to skip or abort SMB close
attempts and retries once the tcon or all channels of a session need a
reconnect.  It also updates serverclose_work() to wait on
server->response_q instead of msleep() so a dying tcon wakes early.

> diff --git a/fs/smb/client/cifsglob.h b/fs/smb/client/cifsglob.h
> index cdc531e64d477..1860267cebe65 100644
> --- a/fs/smb/client/cifsglob.h
> +++ b/fs/smb/client/cifsglob.h
> @@ -2431,6 +2431,42 @@ static inline bool cifs_tcon_dying(struct cifs_tco=
n *tcon)
>  	       (!tcon->ipc && !tcon->dummy && !READ_ONCE(tcon->mnt_refs));
>  }
> =20
[ ... ]
> + * The result is only advisory, it may change right after the check, so
> + * it's read without locks, data_race() as the writers update
> + * need_reconnect, the bitmap and the channel count under their locks.
> + */
> +static inline bool cifs_tcon_opens_dropped(struct cifs_tcon *tcon)
> +{
> +	struct cifs_ses *ses =3D tcon->ses;
> +	unsigned long all;
> +
> +	/* advisory, written under other locks, see above */
> +	if (data_race(!!tcon->need_reconnect))
> +		return true;
> +
> +	/* advisory, written under chan_lock, see above */
> +	all =3D data_race(CIFS_ALL_CHANNELS_SET(ses));
> +	/* advisory, written under chan_lock, see above */
> +	return (data_race(ses->chans_need_reconnect) & all) =3D=3D all;
> +}

[Severity: Medium]
Can the unlocked reads of ses->chan_count and ses->chans_need_reconnect in
cifs_tcon_opens_dropped() produce a torn snapshot and leak an open file han=
dle
on the server?

A genuine true result that changes right afterward still reflects a session
that actually dropped, whereas reading chan_count and chans_need_reconnect
without ses->chan_lock can synthesize a dropped-session state that never
existed:

CPU0                              CPU1
_cifsFileInfo_put()
  cifs_tcon_opens_dropped()
    all =3D 0x1 (chan_count =3D 1)
                                  cifs_ses_add_channel()
                                    chan_count =3D 2
                                    channel 1 bound (bit 1 =3D 0)
                                  cifs_mark_tcp_ses_conns_for_reconnect()
                                    set bit 0 (mask =3D 0x1 !=3D 0x3)
                                    tcon stays alive on channel 1
    reads chans_need_reconnect =3D 0x1
    (0x1 & 0x1) =3D=3D 0x1
      returns true  <-- skips close, leaks handle

When _cifsFileInfo_put() gets true from this torn read, it skips sending
SMB2_CLOSE and frees cifsFileInfo while the session stays active on channel=
 1,
leaking the handle and any share-mode locks or leases on the server until
session teardown or unmount.

All callers of cifs_tcon_opens_dropped() hold either no locks or only
ses->session_mutex, so taking ses->chan_lock around the chan_count and
chans_need_reconnect reads would eliminate the torn snapshot.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797453367.gi=
t.metze@samba.org?part=3D19
