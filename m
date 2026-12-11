Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797033105;
	b=O+9pAKo3zdAX9ZiRc2AQjoWlTMpy622GTOcZSc0iyLYejzK9ctNAHBGkWGpjdX+FZVKG
	 Es68QSwm0MwF3l1isu7ORMCZsP+PVhgWQCMeYNU/KrbJRfpF1bR3oK4uhSvNRiVaR18Vc
	 +jfZVvhu47/b7DHhhOm3F9mjdzEGoSMWGwuawSkOWhbcbUtr6rUlAAU3b5zPT9rLuUDAV
	 wl+i44oMD9uO8J6PEfDNN7Ge2YHRBXXHp9eOMhDrJfo+8KK/GonKpBHAGvJb1Srw/a13D
	 6mfqqQNFOTWtGBehkKfHBP2mGEMUiWeIuMNB20mylKcHB+Y+XRp3ttzN/H1e7bzX0Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797033105;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=YZYdYHzCOX9oeUxIc1HC5G0nivV5szzm/+s3HjNLdyc=;
	b=wv86n8pjiBP1B2DHe7GdOV7Ii4+Xb/tq6rHelNmgq5lCIhgkMCEUajnvlb7umEq0cDKj
	 ZUs36fzQD92HxhlOgk3W+DSWFntSivZKkyXm57ehTU/DzMsjqJpyYifq0gcAMyz/2JQQo
	 7hQxXxhyCUkATSeyRWoYYy1RcjkEEYWIGUls7cD42p17BGfHRylhsVP4VDD39FpclYbev
	 sSG1LZT+InFTSaXR1lXpFcKgF8W0Fd5wzHELdqnePUC7MuIVhFzMqam+gDw0Mareq8ajP
	 v6ONI1zVbyDndJdhv1PV3Vv0BBKzEDHVE24uJz4QgFhbBjr7ZhyisPvnizAUVQhtkVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DVf85HBm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB9CC606A31A;
	Fri, 11 Dec 2026 23:51:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DVf85HBm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B72321F01562;
	Fri, 11 Dec 2026 23:51:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797033105;
	bh=YZYdYHzCOX9oeUxIc1HC5G0nivV5szzm/+s3HjNLdyc=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=DVf85HBm3YFFqKvUtDQmpHI/Ip2f5oDnucXP3uL5PwJOO0sGSGNYF5QWfieWMHMGj
	 dzDPGB39hCHi7R8/l+s2UJTdo9Rcnvjd1tIgn3St+c9hPUA/n3MsvNHZfxUqXDH66S
	 zPfIbXZKaW5r5e+l+0rVBOOxw8KnCIaDc00+/8S9u4AbsIKI53nj9Me7IyYYohgR1V
	 wS258SpMW2DNiL9hZjTuQScAhpo7EqZY1FEfh/5w8JumoIy7vA8R9dltZfSTbIbsa1
	 o/iRszNN1UTp5xV4t7anMi8YWcGgQXnyiNf+3/00H2df6XN1UvzgUMld8yJKCsU6VB
	 DMhniiBWkNXrw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96EB83808236;
	Fri, 11 Dec 2026 23:51:45 +0000 (UTC)
Subject: Re: [GIT PULL] ksmbd server fixes for 7.4-rc7
From: pr-tracker-bot@kernel.org
In-Reply-To: <CAKYAXd8SY9tO-ncFr+ESU_cf-Vre9qmUUNH==iQgc24gOcSJ3w@mail.gmail.com>
References: <CAKYAXd8SY9tO-ncFr+ESU_cf-Vre9qmUUNH==iQgc24gOcSJ3w@mail.gmail.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <CAKYAXd8SY9tO-ncFr+ESU_cf-Vre9qmUUNH==iQgc24gOcSJ3w@mail.gmail.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/linkinjeon/smb.git tags/ksmbd-for-7.4-rc7
X-PR-Tracked-Commit-Id: 0d62f9f0148dc449ca1ef41cfd48d47f7329f6c8
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: c7e6e95444f8ce006354c276220cbcf1948d086a
Message-Id: <179703310420.1027116.11818509480170679508.pr-tracker-bot@kernel.org>
Date: Fri, 11 Dec 2026 23:51:44 +0000
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, CIFS <linux-cifs@vger.kernel.org>, Stefan Metzmacher <metze@samba.org>
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sat, 12 Dec 2026 08:27:57 +0900:

> git://git.kernel.org/pub/scm/linux/kernel/git/linkinjeon/smb.git tags/ksmbd-for-7.4-rc7

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/c7e6e95444f8ce006354c276220cbcf1948d086a

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
