Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413816;
	b=O50imXeBt8FQQiOtrfOEFUak545QAvzGudIBEMLV03jW0WReeEaCb6WxaeMAFw3VD7J+
	 GDqPLTzVJKmHBeXFc90BfPcjxgpwgeVXn6K/WozRGL0hUEzRjPk+i8YkO0DLLlZNK0Yob
	 FNNNs8reAYSUBuKWTev2ubmQ3+W/eFYrEznkMZnCixLsDrj741Sm22uGJn+nkF1f0UxmR
	 xQMtRo+uGfZRpt9WAb9zyXeOb2Fd2pWy7GUU2nxnduVoz2jn/Fvxm++uSZpJA6gzaXvIV
	 slVXlCVVmbGYuq9TpcDsrjRrObWP+dt+JkFrKY8BqGurHBq9xICZFf0DmxQJcAO3jpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413816;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=YEw/rUF11hxrTyjlH2uaxANYU+46brgUDdMiOXDluCM=;
	b=zwIADXCcC8ydkYVpgwPaTHm3sUaS5D4d4MY6l0LD+MAAOjg8EYW0ZXmlIK/CFFJK/ym9
	 X/eJjbd2yzykmC0WyaJ9tZXyRqw3N0FpNnQ/yX07qV/PQhkOTGMqRaQk5Q+LBHhvFiDQ2
	 toHnTp1dJrTLhchV5GgbKy8ucS9J92mREBc0nId+ciHgBP4uuiY2X6fkm/XboYqh3VSAY
	 2giLO7JLRmCdb7wuHF8u5ov4Yb1K/urpsGo6nLc9ds+wf5JrHBXjL+t4JnN0LveARTgOg
	 x0bd6aXTDs0JCDB4TO9b5dB5yzFl8FbnlQNQQEP65CfDDZLXvTExGeqmclYKNzw2duA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QCLeXuo+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C37C3606A322;
	Fri,  4 Dec 2026 19:50:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QCLeXuo+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D1221F00A15;
	Fri,  4 Dec 2026 19:50:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796413816;
	bh=YEw/rUF11hxrTyjlH2uaxANYU+46brgUDdMiOXDluCM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QCLeXuo+Ks6hFYb5valJb0k43CLBrk1wweuKgfREAFYkZTTwUHXxuDGQO48Dv25Eb
	 iHcvr3v4RMw0Wun7nE0S9lsWn8deVYej1za615NmNMRn9AAfhdwh8Qw8UWllHJym2u
	 HUQyqSRZYNkAHAeEshg5pUpLnV+jdH93c8Vz5m9aTSv455xDihyi38qNr4B7/PwwAg
	 zZonsawoQ0R5+oPx6+lVtYQcg1e5neWhQeCAupp8piRzdupxHD89wYL+6JHt4JcusR
	 0A71gLUbkRp3H2wrfKlzRqHf4mSthqPQkfSxU8AVmRJS0eA9N1ooykM9yq8NdFsx2w
	 r7Ea5WufGPUXA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Mark Syms <mark.syms@citrix.com>,
	linux-cifs@vger.kernel.org,
	Steve French <sfrench@samba.org>,
	Paulo Alcantara <pc@manguebit.com>,
	David Howells <dhowells@redhat.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Re: [PATCH 6.6.y] smb: client: don't truncate the file when punching a hole
Date: Fri,  4 Dec 2026 14:49:53 -0500
Message-ID: <2026-12-04-1-daily-reply-0013@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204103838.830548-1-mark.syms@citrix.com>
References: <20261204103838.830548-1-mark.syms@citrix.com>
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

> This is a fix for 6.6.y only. Mainline is not affected: since the netfs
> write conversion, remote_i_size is maintained on every write, so the
> check in smb3_punch_hole() is correct there.

Since this is a stable-only change with no upstream commit, I'd like an
Acked-by or Reviewed-by from the smb client side before queueing it for 6.6.
Paulo, David, could one of you take a look?

-- 
Thanks,
Sasha
