Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596939;
	b=j1QJdaN3D1XVcnFYScCxVb3nN7P5CorfnexW3U2LIW/MScy0egdm3mAjhKfSF4fR8PWg
	 S7wxwydWdhOZCXoynU/U2h39ZPaUmuUNm6GdaUgVt2oMeG13EWvoPKUpQkO8bQYGcsPH2
	 Ec/EpIjXJ39/lLW+AeaW6se9H4qriLRQQrwvZP/wT3jlngZ1R3QJ93ced2UXbpUt1/J98
	 Yo+1NC3tpefa73VV4eek9fw+0A893w5V/ahTKHqex36vmWH5LNWWuTO8Tk70caSmmsch3
	 2YDtXdGnxtNR8LEE7lZ36x605V4W7LQDVbR3Df71SBAx1REKS1BDKsbi+Gnufo9D0gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596939;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UaQwT93RR2wLpEjmGk2qRBLjManE55Q1WQmufSYPiDQ=;
	b=z4VitDB79QwHxw1bEmNQzyevE7OMtRfNUWmQo0j+eAocQh9Fj3oz+SjwrYJkvi1KD+72
	 PPMVYRCBi4JiXjj4NzRNux3xbTQnhaDIzc5lXo0rOuZDYE+NYTCuUS2x42Luh1tlQjk/8
	 ycuLFV0xi3ROXXRGeuByVc3BYfWkxGEND3NeZ1KBVMkQxf4v91Io0ChhwP5tPnEnzRpj4
	 Iy4xFN+Ei/hnf2IYjFndm2iYHUB0VuQpjqcK6pEYJFZdvNbTsRIYC4WPpKrdS3K7sxu05
	 Vc9uu9JUdIvVDwoTW+4uNkH/UM9msTIBiui1/NlStXtVgHy3ca1pd1gY2z2K+5algbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QfSnb8rb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37777606A681
	for <linux-cifs@vger.kernel.org>; Fri, 18 Dec 2026 12:28:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QfSnb8rb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A62401F000DA;
	Fri, 18 Dec 2026 12:28:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797596938;
	bh=UaQwT93RR2wLpEjmGk2qRBLjManE55Q1WQmufSYPiDQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QfSnb8rbULuVvP1+md1TVtBtP6jts/wY7a2YZY2vZ8zhoKVVh/Uo6FR/ChbCJ/CDz
	 bXPd64+KDvdo0kpVR7bFmAk3nJDtSOvqTXLMDM/ukYLBPK2iaWqd5JxTT1S7r3sHi+
	 eE6EeQLtFdhuIF6xb0hIF4BLhJt2rWVDq2p+uLe538r9rndbYnr4t2CbbKs3exRKxD
	 wzpSsDdfA++x/6EujFh4lZ5OvxeupdCz/VBYdX3odVc+7l8Mvt0tCN6FmOr7Yc33eG
	 163q3qgaub+TZ7UYEpfvXnQWADm577eivzQ5nvKL+gTDTGnTx0OMPQf3BoSbgGuQL2
	 z/05kvTMItQ6w==
Message-ID: <sashiko-outbox-277608@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.1.y] smb: smbdirect: use separate cqes for MR
 registration and invalidation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261218121753.2739663-1-sashal@kernel.org>
References: <2026121649-slouchy-dynamic-5298@gregkh>
 <20261218121753.2739663-1-sashal@kernel.org>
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
Date: Fri, 18 Dec 2026 12:28:58 +0000

> From: Stefan Metzmacher <metze@samba.org>
>=20
> [ Upstream commit 108fabae9ab2430f29bc0510b158c92506f6331f ]
>=20
> smbdirect_connection_register_mr_io() posts a signaled IB_WR_REG_MR
> with mr->cqe.done =3D smbdirect_connection_mr_io_register_done, and
> smbdirect_connection_deregister_mr_io() reused the same mr->cqe for
> IB_WR_LOCAL_INV, overwriting cqe.done with
> smbdirect_connection_mr_io_local_inv_done.
>=20
> If the deregistration happens before the REG_MR completion was
> polled, that completion already ran local_inv_done(): it set the mr
> to SMBDIRECT_MR_INVALIDATED and completed invalidate_done too early,
> so the mr went back to SMBDIRECT_MR_READY (and ready.count++) while
> the LOCAL_INV was still outstanding. Its real completion later set the
> [ ... ]
> Reviewed-by: Paulo Alcantara <pc@manguebit.org>
> Signed-off-by: Stefan Metzmacher <metze@samba.org>
> Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
> [ sashal: adapted the changes from struct smbdirect_mr_io to the SMB clie=
nt's older struct smbd_mr ]
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218121753.2739=
663-1-sashal@kernel.org?part=3D1
