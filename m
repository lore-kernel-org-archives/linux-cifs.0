Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099193;
	b=OYBA+dUZ7j18wSXR9KtH8oY8CPSrBMogrIFJJlUQNHZnU4xCjQWzDPcHA8bK0V7Nxk0b
	 6c2ck+GAek6h5DRrg2YlmLwJkWbaH188WW/oXjhdnryi1jdnhb9qa7xe4W3sUGxxjDoQ8
	 Tc4W3f7MxFzNKbccofmdk9iIJ4+ILB65n5kWa5S8Nrzdc5Mph4WMZ5xSqd85MwBUBzHzc
	 cutcSH4xIIbEKr6yWqjdVr/CGaozrvIeJRROMDijRPpM8BdLCUaWp8oD5CxOYLSpWq1nT
	 8wr+wIXn7DFinRKy9j1Y0wRm1rZ9IpgVkDWy1782VuN21aElXf7TZnnIwf5y2sGZVew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099193;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=K+HtIDFrQ31mqbK7lDNZgWb3qraRzPtkdNMuoUzufuc=;
	b=0wwFZDnMRur7sphmtUOMeT6GKRgVOH1d7qM+3ptmimqfm67g0cj8lQyhubqiuure2JYv
	 FIpqC9fVcAHm4YTFHS3HEUncmgjJJr149qTuBjRr8wFqxhSYyyAoALh3eyz+lXf3LqePE
	 GnHYxmimfmDUAfEhSkmDHrnHbIT3IDzUePBoBd+H/ttCVMFP+A2fIl/Ijv74Llx1ZFhXj
	 d8RMb2yXDjNm9yagYw8Z0vBtdNQxldwY+eLmANa9B5alerYNaVhswbKMc3c/vtYAZD0Gc
	 CJs1sXCEW96tTXokHU6/36q6jbSmZMX6ij6D72g+5KzIyZ9JXSEtPAe/yc9NQAXN+TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EjM2Lngg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA73F606A327
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 18:13:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EjM2Lngg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EAFE1F00936;
	Sat, 12 Dec 2026 18:13:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797099192;
	bh=K+HtIDFrQ31mqbK7lDNZgWb3qraRzPtkdNMuoUzufuc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EjM2LnggC+9t7z/pDBqZqUVQqnc7zLRwYgWv0DYMIfk0Iqoe37H5raPLxB0Vd0u4n
	 Ta/D7bEswHqjdtZ7KNeLJUVAooUp5IhCSIh/q6iYLlrojhTQ1CXzaqm9RLCL5bKdcX
	 16DREAvwpLBPdlwpT025lFmW/LvNxOv+tbZ4m6rzEdxuTbvBMfACvEEoDcwl9dA+us
	 Orw4DAdnuM277V7QSj59yIb6eJKsQfHHtmv+kLvSN5nGCkNKpqNjDmJDNSBzX7IRpN
	 pEapfklbg0aGwiaZuy0Wg1xtHkIHIlQm6vR0iR9i6U8Pa0lQni7wlwbtvlaqz5vTb+
	 /zdEYXsQ6FOow==
Message-ID: <sashiko-outbox-265860@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.12.y] smb: client: fix UAF and buffer leak in
 cifs_check_trans2() for malformed secondary T2
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Seong Hyeon" <ihopenre@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261212180501.42439-1-ihopenre@gmail.com>
References: <20261212180501.42439-1-ihopenre@gmail.com>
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
Date: Sat, 12 Dec 2026 18:13:12 +0000

> From: Frank Sorenson <sorenson@redhat.com>
>=20
> commit 730d0bb19507b9e19c2fe5343109ac618e2fbce5 upstream.
>=20
> When a valid primary TRANSACT2 response has been received (mid->resp_buf
> set, mid->multiRsp true) and a subsequent secondary response causes
> cifs_check_trans2() to return false -- either because the SMB header is
> invalid (malformed !=3D 0) or because check2ndT2() rejects the PDU --
> handle_mid() overwrites mid->resp_buf with the new buffer (leaking the
> primary buffer) and, because mid->multiRsp is set, skips the
> server->smallbuf/bigbuf NULL-out.  When the user thread frees
> mid->resp_buf, server->smallbuf or server->bigbuf is left dangling; the
> demux thread reuses it for the next packet, resulting in a use-after-free.
>=20
> Combine both early-exit conditions and, when mid->multiRsp is already
> set, abort the pending transaction inline: set multiEnd, call
> dequeue_mid() with malformed=3Dtrue, and return true so handle_mid() exits
> without touching mid->resp_buf or the server buffer pointers.
>=20
> Fixes: 316cf94a910f ("CIFS: Move trans2 processing to ops struct")
> Cc: stable@vger.kernel.org # cifs_check_trans2() is in smb1ops.c on kerne=
ls < 7.0
> Signed-off-by: Frank Sorenson <sorenson@redhat.com>
> Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
> Signed-off-by: Paulo Alcantara <pc@manguebit.org>
> [ Backport: cifs_check_trans2() lives in smb1ops.c before the SMB1 split,=
 and dequeue_mid() takes (mid, malformed). ]
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212180501.4243=
9-1-ihopenre@gmail.com?part=3D1
