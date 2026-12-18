Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596554;
	b=4XPGrfvVWgIAR5qsPMWn6j5JfS4KCnAGzar6fTeyM/zy/HyUtCYSih5Eds9YTsJ5vKEa
	 bI6Ah1GPLXt5fnGhmXf7jageGmGp9F+NG2lalYtB5bCcnaqklW0KkuU7Mv5sc8rSTmjIQ
	 dKDUPbpM8QaEOkULOUEnr/bnNytVjzWCIJT5oPBV1BCJB+hyNZhOGIv3giyyxsAJlvxZl
	 9MdeCNIvW8gXIVfMOYvlf1YCbM5o2amHTyrLF/qFukPuLYE/RnlG7xjAWkbGDy4C8JFXa
	 OsF7w16RSE318avOgdTnssTwjqynUkbRMJxFtR60pSxLvL5AiibV/50+pg+rFwqhnHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596554;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=J3G9Yky4KFXmFPem00Wtp2ajCqVVScQ/+sH2RCn40n4=;
	b=MAUAM09gg9G3MNwXHm0r1ek3EfMsSBmdz0+yUovNlKRUmEBPDFA94qMI8M8PUcLg4AV4
	 C7zWtmrk3cKU+mFoIV+Y5voT+cL165vAGx0Ty7DXS3iXaoCgPZtAXjys5Amrql8Bbxfpa
	 G9Kp41sHtm/YuhPGSLZ2sOKW5g7cqQQOk2ONsZtx7BGlATCdw4ZRVQppCgemBcxU4tjMJ
	 Fw/QT6rp3mZjl0ymckUMf3iPht+/7tHrFklQAw/xxjvrzgTt6vnw5g/K+xaTn3E+D8fXU
	 nZ9c9UCZOhPkvZmVqANeWrqjhJMLxjFUM0uSpBk7BhqHqL3Z5jJEImNKPvS3yiWRJdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XYkSbIkT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EAE3606A32D
	for <linux-cifs@vger.kernel.org>; Fri, 18 Dec 2026 12:22:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XYkSbIkT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EC381F000D9;
	Fri, 18 Dec 2026 12:22:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797596553;
	bh=J3G9Yky4KFXmFPem00Wtp2ajCqVVScQ/+sH2RCn40n4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XYkSbIkTG1NOecon7PNS/DQckKWGEl0zAsHh+2IZ30Pm7q3F0Oj0QixNyFX1uSnom
	 0gb70Zluq76IACMiMlUlWkiR3fF8Kk8MK1utGVZpyDBY8sTFtDJN89ldECNSGkU3vt
	 1f3JdewUm8Y93nV1OK2nwtkzwSEdf/EfnIxHCXIt8VeFOux4I2dOsp5MrdWXtaOQeP
	 9UcRKEKlyFY6XyvCf90kX77Z5wC413h8z69Oa5MDjiEa8WPunlO5rhsJF1nsuKAa9E
	 3VnruEJhMRb11UoKU2LsqtLlVDzN3y+tjqX6gH5XeCBBeqULqVH+X9eUGt8vHHezN5
	 6OuJnEsas6DrA==
Message-ID: <sashiko-outbox-277590@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.6.y] smb: smbdirect: use separate cqes for MR
 registration and invalidation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261218121424.2720708-1-sashal@kernel.org>
References: <2026121648-quintuple-finance-d7a5@gregkh>
 <20261218121424.2720708-1-sashal@kernel.org>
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
Date: Fri, 18 Dec 2026 12:22:33 +0000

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
> [ sashal: Adapted the smbdirect_mr_io changes to the SMB client's older s=
mbd_mr structure and callbacks. ]
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218121424.2720=
708-1-sashal@kernel.org?part=3D1
