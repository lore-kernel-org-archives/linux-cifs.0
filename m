Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182774;
	b=tDi1Hcqy7mvrKq1WXjqj5hognlZ078bunBX7HgSYWNBw+/D4chuMyVxhIUWVPw2MKeZY
	 sv8AAWsWY45HcUkgcJOudFaJzG9Shkx/GUUsSC0tvdTnmwbXYNzmY0XAM+oZSsF7HtmFh
	 toZlVzDUSTn5gdQvHjAaw2OXbW915/6eIqbObLi1Y44rIrj+/cEjUF3kzd+XGO8bp4PRY
	 eQar5SHWR5YS21GQrRMixCdfDs+Pt6cjU28kdzqKSTUK2QBm5zx79+0br3swAt6KMqTaV
	 /rxY2g8Q824Au1GxiIpbdfY9FHDn7i9A2pk+/Bh46rj6JJsJXHeT2KEXayj22I0BFTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182774;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5eBQ1F1BIX53dM1YGeZDMdj0+fJDEc/CbnThFT9HMV0=;
	b=JaoRLaFOZY4Q0tCTF2bm3SClsFPTwi3XuA3uxoyEzQWIXjFYLHPYcPowQVd+FT+PRHeS
	 xSDQ9QD28zsqP3zNca8XFCkyZDqvD4/zbVSNKdlQ5t7gvVtL/WSCxM9qzBGC2qBPEW00Q
	 xa2bINwA4ouIqty0iB5/WLzNL7B7G6qBDZV0rHWXUvTZiPcNibdViLfDpnRhUqw9Ita9+
	 CkDQ8nft4dnsJKfuo939psXOtLQQ1qIfHTIE3frHCmhXWWro9nzBDs4b60uWQUPfRrYHK
	 zgoh+tLd7D7zEyjKpqR1D6MoqrHBnq78siALkFWMz67+YWZ8UIP4KeJR/tHoybe1low==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TlH86STp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B500A606A336;
	Sun, 13 Dec 2026 17:26:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TlH86STp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 889A71F01563;
	Sun, 13 Dec 2026 17:26:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797182774;
	bh=5eBQ1F1BIX53dM1YGeZDMdj0+fJDEc/CbnThFT9HMV0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TlH86STpvJCF43aq/qz9ve+iX8MR/LD359aXCcIwJpZKpJVAg91k/36udf1xLUJZ+
	 zg+wIoTvBH2jFuYgV8+jBnKvdzzASwv1wlbu9/CaXkxJgZ7BWXRDVXUuQvzgEU0hCt
	 5uLpidGn4AXC43waiGtshxVcRRF/mCpl3XSCUflUq4GAQnujZV7oyo/1aWDkHb3n8g
	 JnIkk3P8vaBaqOZY2CqNy10zm4+VnyCEcXfSGPsgMyYwVdeSy/uLstBHIr4U9QUUZ2
	 I/6KtDoH1QcqxE31MnbmahoeBgi4lyAU1Q6O8hmBFD0C9VaszogfkS4TEdXYuJdP2w
	 YJUpZtxJRImwg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	nicholas@carlini.com,
	linkinjeon@kernel.org,
	smfrench@gmail.com,
	linux-cifs@vger.kernel.org,
	Steve French <stfrench@microsoft.com>,
	Lee Seong Hyeon <ihopenre@gmail.com>
Subject: Re: [PATCH 6.18.y] ksmbd: fix share_conf UAF in tree_conn disconnect
Date: Sun, 13 Dec 2026 12:25:51 -0500
Message-ID: <2026-12-13-1-daily-reply-0009@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212181809.59240-1-ihopenre@gmail.com>
References: <20261212181809.59240-1-ihopenre@gmail.com>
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

> commit 5258572aa5fd5a7ed01b123b28241e0281b6fb9b upstream.

Queued for 6.18, thanks.

-- 
Thanks,
Sasha
