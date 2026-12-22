Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962405;
	b=ZuXAm0H8r8k3MTiYabzbs6N4Uc0xnikTNIEQct1E8jYfkg+C3BgjazW6hzwd5rjQh4AV
	 8KxNyHEY0mjMfOTu1+uzhlIuzrEgfSX9gES5WiUvN9GBp6ne+JeagIooQ8O57HcR084aa
	 iLpFbW3c7cXRH4FMwJToQtNdp1ES7xulXUQmvy+mCTrEzLfelF0wTFGx0M92UETNbLJai
	 MnOYZ4D/c8fFxrkrqsRrxfCxljC1dbuaG2fCN7KFikvstgqiHYl6u8GfNzmmMPrABOd/2
	 xC8fl0pRTIfvO+5AG+pnA2CYBkolbmY/mu5b8o9wrPYrlbzQVG0mW+hPuC6F40AbmwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962405;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=f/6M+nbPZEy87i3bBy375E/r8lssxdx6J+/O1SuZyP8=;
	b=ITN/JbrCQEC73JJ/00osySUOv+aZVEkpU5pTeZFN8hKyI05NXgqeA/Pg4T0RDX56NhEE
	 pog2iXgoLbmIVIScHf8P2BCmRZhPQCppcHGz+hhVceSQqPrV3CEY9rePGd/J9aNLGk2+T
	 hF3lD21tnHOUtD3DBi+aKGetPK2g9tUYQOSKLunp+sTPNVULp5mRQvDnlFpxpUz0T4rEA
	 +fr3xywdkBapGHnnwUvHekFYtHAhXQgby7aP9zNFaESgNk7YYTzrE0pV7P4hH/6SONrdS
	 vL/FQez8/SyRGfuSZJDqnAqOTMR8cfYq5DMiVSXFay6TUF+uPSxdN4YZOadLsgBFwAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ancIg6ni;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EF12606A33C;
	Tue, 22 Dec 2026 18:00:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ancIg6ni
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 085E81F000D9;
	Tue, 22 Dec 2026 18:00:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797962405;
	bh=f/6M+nbPZEy87i3bBy375E/r8lssxdx6J+/O1SuZyP8=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=ancIg6nimBV88VlR+9bh7FS8BFTnaZYnJwOmcwTn043Tnrv8X2J+7ig1UYd3ZfF8n
	 58o6L56bvxbNClfYgfbfv/YtHGA5+z+UxHEsiO7a85jOCA1CqoYYT8SooSuik2ewGN
	 4Itj37LGvKRfuH7HpnPKCKl61L1HTOmzJ6HNK4NS3XNJUuLLTcQR6g5EPQej6ycYHo
	 jyFnrpGylFCYjtIZt7EVm7OlEm/2ZHK1DbEeZ+jxnDK8Wf+FRaJmtr9eJ7FziZAShQ
	 m0YIJV9HXVVD01IAKfeSZK4UML3KdW5HGGJ80kcJ1zsBh+UCGLU9o8xn6zMMt2WCMu
	 fTfczCQU9ppMg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9FA63808236;
	Tue, 22 Dec 2026 18:00:04 +0000 (UTC)
Subject: Re: [GIT PULL] ksmbd server update for 7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <CAKYAXd_SxEL2Y095ffwni9q_ZNm6BoCub9V5TpbVU+rTte1aRg@mail.gmail.com>
References: <CAKYAXd_SxEL2Y095ffwni9q_ZNm6BoCub9V5TpbVU+rTte1aRg@mail.gmail.com>
X-PR-Tracked-List-Id: <linux-cifs.vger.kernel.org>
X-PR-Tracked-Message-Id: <CAKYAXd_SxEL2Y095ffwni9q_ZNm6BoCub9V5TpbVU+rTte1aRg@mail.gmail.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/linkinjeon/smb.git tags/ksmbd-for-7.5-rc1
X-PR-Tracked-Commit-Id: 63882ae693398cf44d7f347929777aca846ef9dc
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: c633aa0004498a7045c0380d013d793166b85ab3
Message-Id: <179796240364.1050280.11868397191773242967.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 18:00:03 +0000
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, CIFS <linux-cifs@vger.kernel.org>
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sun, 20 Dec 2026 20:44:25 +0900:

> git://git.kernel.org/pub/scm/linux/kernel/git/linkinjeon/smb.git tags/ksmbd-for-7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/c633aa0004498a7045c0380d013d793166b85ab3

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
