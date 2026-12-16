Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418902;
	b=gPRkFpQiYpMejOKrV8SSwhOJcCDmqA7Q/NF9UrJsYnYyggqAFADgEbMBj4JidMfRKqWU
	 AzqR8Q3GTwSQUl6Zkv4QnZDDWie8UfaVsNXxIM+FtvLrmzS2dcYDIXvzFYmx5mG5OCNU5
	 qRXPP4dou+i6vS1mPdGkMzvMD1s7Z+C93jS/wMnn6xv6z8TGlLrBZTpugNSXrS3bMSSY3
	 ln+cdT0JWUxpxTvpv5FJf3/aOtMVhCVOJgL79nQ2Z7rfA2MJ6GvMKzVtoeNK28NjwgtiR
	 X3PrrM8WeHZC1zkpAeFXGQl7aM7DzC8kQ3PnPzAooqNLAIpWR6+xjyhFskZmh02EyMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418902;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sWVn5E90Tz7mFgxcmxo92WZXb9zXfE+9SzTFhdo0VKE=;
	b=eVcszbCYWc8tYf5JpTFxf02xUWg5PYbSiljdWifdLGfU8E86NBkYSd4EjlSEFkdfux1h
	 juKnL2E4se58TUpy8IZsueZviCZy9z03HvJplO7brE5M2X7OYv0107pvjhpX746v4CGuQ
	 fC8RPrEjHeHcs9XzlwSsllfR6fDM+x/ynz6u8ptKYfPGmOrkYwWQf3yZugmwmIdR82/Xh
	 +36O0YFzI9UCSD7VcQsMslu7XMM2dH5/wWseHYwL+dOgIWsijTwpkH7BzGM+PsmrxMsuC
	 pVwkF2zoIH4RCgAYQWLr1A8b8bpdf5LHUjAcJbARialu1m/4imVBYPxrku6/OSinTyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FmolfqbP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11BD6606A31F
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 11:01:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FmolfqbP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A42B1F0156D;
	Wed, 16 Dec 2026 11:01:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797418901;
	bh=sWVn5E90Tz7mFgxcmxo92WZXb9zXfE+9SzTFhdo0VKE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=FmolfqbPPT+vohJvmwD2MBlXe/WZa/qIn5dRuth98OsvoQ7DxEnwUkVbpn6jHQ64M
	 QAbBkmVqlaGtYYykYoOV1dXdG+F4z/BwUpjwqOzdHv48vpklz3dfcduw6Oz360HmuZ
	 iBG6WPVZsbPxdbuMPZRQH5724RlOpZCcXQU2k3WSAhubbbdWcrYnzR5vR4VUpdQE7k
	 XQajGuwbEVG3x4w11CpaX80H92PbIpEHwEIyzSqQLQrFSZm5Yl1AqggsYEnluDtnlH
	 kGQTmoWFFMAhChOHSx6loAuaGxO2zP6Pp3VSPwHZjcPqD0s4gjh37LAGIW+uD9zLhZ
	 wH1tdve1jZinQ==
Message-ID: <sashiko-outbox-272825@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 18/23] smb: client: don't sleep between server close
 retries while reconnecting
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Metzmacher" <metze@samba.org>, linux-cifs@vger.kernel.org
In-Reply-To: <88921f1e1aa8cb1faf50335f71d2e161857b6205.1797416283.git.metze@samba.org>
References: <cover.1797416283.git.metze@samba.org>
 <88921f1e1aa8cb1faf50335f71d2e161857b6205.1797416283.git.metze@samba.org>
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
Date: Wed, 16 Dec 2026 11:01:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] smb: client: lockless tcon->need_reconnect and double chan_count
  read
--

commit b2f9368a4613e895db26aa4b5ffd615741825a29
Author: Stefan Metzmacher <metze@samba.org>

smb: client: don't sleep between server close retries while reconnecting

This commit adds cifs_tcon_opens_dropped() and uses it in
_cifsFileInfo_put(), serverclose_work(), smb2_reconnect(), and
__SMB2_close() to stop retrying or replaying SMB close requests once the
tcon or all session channels need a reconnect.  It also replaces
msleep(250) in serverclose_work() with a wait_event_timeout() on
server->response_q that wakes early when the tcon is dying.

> diff --git a/fs/smb/client/cifsglob.h b/fs/smb/client/cifsglob.h
> index cdc531e64d477..2ad4f58aa5202 100644
> --- a/fs/smb/client/cifsglob.h
> +++ b/fs/smb/client/cifsglob.h
> @@ -2431,6 +2431,32 @@ static inline bool cifs_tcon_dying(struct cifs_tco=
n *tcon)

[ ... ]

> +static inline bool cifs_tcon_opens_dropped(struct cifs_tcon *tcon)
> +{
> +	struct cifs_ses *ses =3D tcon->ses;
> +
> +	return tcon->need_reconnect ||
> +	       /* advisory, written under chan_lock, see above */
> +	       data_race((ses->chans_need_reconnect & CIFS_ALL_CHANNELS_SET(ses=
)) =3D=3D
> +			 CIFS_ALL_CHANNELS_SET(ses));
> +}

[Severity: Low]
Can the lockless read of tcon->need_reconnect outside data_race() trigger
a KCSAN data race report?

tcon->need_reconnect is a 1-bit bitfield in struct cifs_tcon sharing a
byte with tcon->need_reopen_files and other flags that are updated
concurrently under different locks or locklessly during reconnect.

Also, CIFS_ALL_CHANNELS_SET(ses) reads ses->chan_count twice.  If
cifs_ses_add_channel() increments it between the two loads (e.g. from 1
to 2), the check returns false even when all channels need reconnect,
causing an extra close retry.

Wrapping tcon->need_reconnect in data_race() and caching the channel mask
in a local variable avoids both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797416283.gi=
t.metze@samba.org?part=3D18
