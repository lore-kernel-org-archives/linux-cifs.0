Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182773;
	b=sfpqdF1UvHz+rZp3ZaW2rxFCcGLut/b8AuuE27Xl0Q4+qyZIGqqLXZVcZ7U20bR1vcxA
	 OK3mG65BtWrdtJtmJEF1z4OlC7LjtldSm1aQsoPOaTab8NIL4Lyjc6BbY+VLydsDlot00
	 NGsaeUq4Vrry8cNeR4c5V/jdmJDfK1il82AJq4FynsVPmYMciLkytrhlFTmqvHt+zGZX7
	 0z2rKJiq5GhbPdLY/hHt9fBr56UQxbAx/mAL8sSDlw3bEgrljaL24o1RCoQ42kUFZvnW9
	 quLlt/lxOngy7UBHfStN+Wkfmmwt0sDb9VSd3FjBi52MJAPI7aOA46ACEIi+YyWtvJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182773;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/mP6evbRPctcEenRlcnnpaylEjRJrExkr7yGo5f/4Is=;
	b=To2p4kVTqKvA4xnXacSWYdOtDZV9oqk2znngoxnWsMGRPW4FvwmiW8aDvG25VaqGm7DT
	 yyCJL1VLYTTAio7YkdKNe9gXBF5jxelPFWVkMeuPdi/9+Bvr1Ktpz1KZ+piFFfZayB658
	 FNc59eCuY+tURotvdWFQyJo07zn7FAkDayIRpi6DJZ8fmjAsR0bRJyd2swKuKv2hI1NbY
	 FrAirwU00RG7Fb5YEFOp8QvUhX9xPChLpoZwoipV7cMCVBf/Apwk1Uf3yY7xwukEcbcfD
	 RqUWAEil4Fy4COaGw/qDG1yDurx/8X7M5MgZjc4wLW0BnpoyFJaHFyoFGbuT2C5L8Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Az071loh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B067D606A32C;
	Sun, 13 Dec 2026 17:26:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Az071loh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61D961F01562;
	Sun, 13 Dec 2026 17:26:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797182773;
	bh=/mP6evbRPctcEenRlcnnpaylEjRJrExkr7yGo5f/4Is=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Az071loha5plZEG7gRSy3MHMRfELNGvmhUBUtWJHffWBGiXXVT7V38J6IAPG1CNIx
	 ZVJmJmDx6B2eoEqQMXpEiXEuUM35cSpr9eHiDRHw42zQ6pLPCgxpCsN05Bdbj1FXXu
	 Cfa2ncxrTZDnd8OaQzH+d0WwEd3cjBzQSP1cGKsq9ne48K7wr5WlTXhCZoHROwwiP5
	 VtiGa42ZwnU9cLNbrdeou+gvs3x+ARbm5uuT3uyTthlfndHNjqb8dVZa8ajBl6qvP+
	 Na0GqZEWeXpsMr1lvqxCJTld/XOlojfFJD9XSj17iXMm1GyVdXA1fqoZvQo1yoEXOA
	 FSoWx7RQR0gpA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	pc@manguebit.org,
	sfrench@samba.org,
	linux-cifs@vger.kernel.org,
	sorenson@redhat.com,
	Namjae Jeon <linkinjeon@kernel.org>,
	Lee Seong Hyeon <ihopenre@gmail.com>
Subject: Re: [PATCH 6.6.y] smb: client: fix UAF and buffer leak in cifs_check_trans2() for malformed secondary T2
Date: Sun, 13 Dec 2026 12:25:50 -0500
Message-ID: <2026-12-13-1-daily-reply-0008@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212181723.59132-1-ihopenre@gmail.com>
References: <20261212181723.59132-1-ihopenre@gmail.com>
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

> commit 730d0bb19507b9e19c2fe5343109ac618e2fbce5 upstream.

Queued for 6.6 and 6.1, thanks.

-- 
Thanks,
Sasha
