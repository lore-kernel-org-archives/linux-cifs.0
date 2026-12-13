Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182771;
	b=JNQcCpb5/e9O69aS6RiXP5xf+NgePdnCrSyktzN3kOwSNxFC3ovehNiRANUzK9ENY4r4
	 XCpwwmYuRRmdtjS2xI80wVfaKmWxsWdeXCyVdGAQTo6yDfvOhV0mmfjdAp1eUSs+nbNay
	 F892IEaRzpL6UkNnn8TYF9kIMWHXwZA5STnmxZCCv9s5qXshdEhUoeXoOE1nZraBSayIa
	 l5nLm2XQF1+oo7Yp6+iMFfHi443Zx0pkb8mnqPdB7OVCKyQ3B9M/g/0f4ReqqEcwCdWqS
	 7TK/mxpf8vl7sOHw9fw6a9f16c24rIk/Bn/5X++vycZLeo7VspFEeQyCsSN7SFLufSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182771;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7cgjvzCFoRxsLUHY3YDaqM4p9FKHCZk8BfD1j+UXT+I=;
	b=JteORBVMv0eY39lq6njTBK2QsccVUdp+WGawLwM1/yQG1m2WkkxgW//QGN503jgbqlK7
	 mDj/NwiB1olJp6ZT9wrD/Vx8JCOuJeZLIu3Zq5xRcI1qAeW6VOdZ4f7ZHksrt/9Qu1UnD
	 rK6u+GyaI/ZXtTadCC8k9TlCiCoJAII3EYB8WSfGiD1xJ//NRsRi9wdP2s8dILee8ellU
	 U4+huA3fhUG6fC5BCKnJpcgaq+nrNV634O1X8STcXd1764SsVdc6Lu4pj4/nwg7DijJy7
	 LxlC07uF+y5CyzsPa8rpEHkKfIOwfqTDepE/YndicrlB5V0SWDB637C4S3i5BbNcXSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G13p3GrS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C871606A31D;
	Sun, 13 Dec 2026 17:26:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G13p3GrS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17A491F01565;
	Sun, 13 Dec 2026 17:26:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797182771;
	bh=7cgjvzCFoRxsLUHY3YDaqM4p9FKHCZk8BfD1j+UXT+I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G13p3GrSgti/sTQjfFUU1DKKBJ3fM5SAs6PC3Vb0mV4nvasrvK/xhF2UMy2nUYe8x
	 Dz2VmM7EK9ljGS/u8QqM9NFIieLuEuTS4mOdnxBTsEIGETsJXhx/1BhxO6P695b8Mn
	 PzSDsgC1RE0aNbsXEk4kbHn/RcbjhV1HHmh4brBqnGos3N4Iqb2vwCEY0/Hncyr6jm
	 FBn9KXukDV1DKMi/63EZ/l0CR+usKeRKa7AOzqQLvyMpxJSegXK0KIncHkI7pQV58v
	 yhB+7xUEEHGeNzmzOAbdPB526dLSOp+pLcLr4W5WDty5KglNiojBNhzKGgkThYxhu7
	 yjdCiOoAx3JAg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	pc@manguebit.org,
	sfrench@samba.org,
	linux-cifs@vger.kernel.org,
	Jeremy.Jean@oss.cyber.gouv.fr,
	Namjae Jeon <linkinjeon@kernel.org>,
	Lee Seong Hyeon <ihopenre@gmail.com>
Subject: Re: [PATCH 6.18.y] smb: client: validate absolute native symlink targets before NT fixups
Date: Sun, 13 Dec 2026 12:25:48 -0500
Message-ID: <2026-12-13-1-daily-reply-0006@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212175922.34092-1-ihopenre@gmail.com>
References: <20261212175922.34092-1-ihopenre@gmail.com>
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> commit 23c240d9509e15f72e4112fc95f0160ab32ec430 upstream.

Queued for 6.18, thanks.

-- 
Thanks,
Sasha
