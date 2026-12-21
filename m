Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797880132;
	b=enB2kYTNNaI9X+ntUl1ZH9q5/vCYiRsi92Gg6f3OZIAX18UYZYfOsLyB2AybKE8GIdCm
	 NPqclQ1UgvtzXJ0IrJtYaC+RKKsicwEVSa6XcoZ4l3dBEVUr9v4J/5/UBUY3tnOrOnzKi
	 mqQ8/WNUTrr2MaX+oQGl48vx+a9i6KqYk4Wx8RMyF/4+xGPm7u2T1hRK/LBn3mLG2HRf7
	 kXVDcup1Q6tPyj1uxjcHLQyg592RxV5pG1zJ/GYAHyjEI5Qsuzz/6jju7SiQJNy3jpfvn
	 scFTfGS0YFSe4acQsq+ZzRFjWfXU7rS/Af6zjCgkKJ1imlrYre7/YVsLNBNBXPJRneA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797880132;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LWtzq9Smwlpz7glQM0zNas3iwFlIut0qZw8a4HYyTrM=;
	b=2mKELv/DpCrWwWPx0G3MCxVquBREKMLBQLQ+Ud7CjSruRx98qP0db1QdX4w5s28rBZER
	 LknqSxXSNz4OiHRzhhmTtWCcdvLBS0fccyYVTYCQ1sSvvoBdWYG57S+1CtKIggV3BktYD
	 pBpvixm8fS11v8yvqe7oM3iQfrGVlN8XD1sC6Of9oIkDfo29cftwo8DsT7JB+9lZ/TsG9
	 AQLBP5Gfu2FexFNf3wURrSV0d8yvmmoAmx45aohTfEMv03fw1K12UldSENpqNa6jzDWYW
	 64KPNvfEmqifUL8wJx1C5drkTE/K/rpAghkAf/ooKUnXwGUOEGSVtMl6JYIBNWTKcfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SbI5VvY7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 643AF606A682
	for <linux-cifs@vger.kernel.org>; Mon, 21 Dec 2026 19:08:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SbI5VvY7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD0FF1F000DB;
	Mon, 21 Dec 2026 19:08:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797880132;
	bh=LWtzq9Smwlpz7glQM0zNas3iwFlIut0qZw8a4HYyTrM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SbI5VvY7Z6BGtS0joLd0mHOVE55TpovFJn85nOQDL02m5cctiGM+I/y8EARE5joZp
	 fhNxuRI8D7Pm3e3ZqR2GvXEUIC6AtbB84Uqsum7PdTNoInyfk0tGKUxUMhuN/2/1Pc
	 ZWy3TnuWv8415P/HQJipCVSK7Q73Ka5PSl1fh5GZprEb4BG3DegX7WqltJ8BybV+IU
	 ESzST60H0Db3DXTgO3FJscnxf43/pnC8OXG8f4wFb/yn2dzR6obvYaPszAb8Dy3owo
	 pqYn//m636lx8S7nqksxclZZoyYwKm0A3gZbiWWzaMOb33pjuZifQIKSDe+TV44o5b
	 PTuNR4TfZbKUw==
Message-ID: <sashiko-outbox-282723@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.18] ksmbd: correct POSIX file metadata in
 responses
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261221171316.1184659-752-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-752-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 19:08:51 +0000

> From: Namjae Jeon <linkinjeon@kernel.org>
>=20
> [ Upstream commit f44f9f5e9e5a6536f63a6d19e92ffb8030c37930 ]
>=20
> POSIX responses omit special permission bits, and the create response
> reports a file identifier as its reparse tag without encoding the file
> type. Directory and file queries also report rdev as the filesystem
> device identifier.
>=20
> Report the POSIX mode and file type in create responses, include
> special permission bits in all three response paths, and use the
> special-file reparse tag consistently. Set the corresponding DOS
> attribute in directory and file queries, report the filesystem device
> identifier and initialize reserved fields.
>=20
> Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-752-sashal@kernel.org?part=3D1
