Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795903607;
	b=VouVU1vDYzdNOdJKJi5Hnui30XT2e8yw+PNjXtHwe7YbeUQrVxSnPganm7nSj0vphozK
	 lZPGJcOUpEhnR/d+3wsrvw9rzrSb7zMC9YmcnFYgNh//jHR2ymGhgANZiaOXeH31mhLwz
	 gRSHkAuENWVGA5cs9TIdniQJ3M49cFBCf9aPfBErv4xW1l9otRGm6o+1MTloPNzt7nI3d
	 0gfOOjMfag/0SXUXvtDUAKduvKGi34AylF0cK7IDN8K1p0O0d9lGVKCoOzucs+4/P2Nhw
	 FEafQZgc/7PHnnO3YU4D+F9xanrm7846+O4VoyPZiQNyUkBYeetgHNx+2zA6CNFRL4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795903607;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=tvwW9dmCqyxXu1W0Wr5RtSNo4kMt8+uUCfHe38kSdZo=;
	b=kEX1YGEAcHUPcz9nJ8uyP3n3LwjTxUQnfHbQ3cEZFisCS/Xz8p96VB1QTXCQfNW9/SUg
	 fyz5cJi6ljugLk4ZcakrVd79LOmNXhWGOZGK9M4nZ/gEPUwqKVk4YaVMDMAk4iKnSVjM0
	 IacxKUY1w6Ze86kfk4OesK85RQpHxq0FvLFK/PasyD2JF3eZxgxp1yKx8uRcTo794QJlj
	 oDASent+XTFQ6YQCmN6wzTTBwbSo8DvTOGKCwzjTJ5TvghYMscwdpoFq0badbuVmWunu3
	 YBhVuq5yWFZ7JrrzkeF3zpN3KNNRk/auT9VRM8O5Al5jkZrbybSCOtdYhAZUViswhpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ELrHlN+6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 277CF606A31C;
	Sat, 28 Nov 2026 22:06:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ELrHlN+6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B817B1F000C1;
	Sat, 28 Nov 2026 22:06:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795903606;
	bh=tvwW9dmCqyxXu1W0Wr5RtSNo4kMt8+uUCfHe38kSdZo=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=ELrHlN+652ZzJO4ER94NWPecum7sh/3eqHM5GrN2ImijWxYUaVMxj/2WzGeGKf2aN
	 CXUOWLxzwXF4i5+hfzBBOGbnJa8A9+2IaYNg5ZTcA6qdagqUxpnUkkV10Qriz8rueK
	 HHhPq/aiiGMHQ9dBKJowDehRGueQnao/1Wo4GJKJhZRCOi0mtXE4DkbTWAoQGrhhED
	 27c4gZYT3VV2w90UQNleSEhHmod7zLCtkStZkqQ0vZoDDDjiyvYQ1pwLvQDVBCAFvB
	 yIJUL1YCHQERJ5Ttu4Tf2YWL7d72zNfjWPh04mpUxMGV2v+1wluoPddySXPfxQ3p4w
	 U3LxhIHtSazyw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AEA2B392B1C6;
	Sat, 28 Nov 2026 22:06:46 +0000 (UTC)
Subject: Re: [GIT PULL] smb client fixes for 7.4-rc5
From: pr-tracker-bot@kernel.org
In-Reply-To: <91bbcfd2e96d6129ac2b298165874370@manguebit.org>
References: <91bbcfd2e96d6129ac2b298165874370@manguebit.org>
X-PR-Tracked-List-Id: <linux-cifs.vger.kernel.org>
X-PR-Tracked-Message-Id: <91bbcfd2e96d6129ac2b298165874370@manguebit.org>
X-PR-Tracked-Remote: https://git.manguebit.org/linux.git tags/cifs-fixes-7.4-rc5
X-PR-Tracked-Commit-Id: 61c581ea62ee3dcf348b5ba30448b993cf1c1c74
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 088c27249716d8484acbd2fb2bc89f301e11cba4
Message-Id: <179590360512.2061507.4609762952649286757.pr-tracker-bot@kernel.org>
Date: Sat, 28 Nov 2026 22:06:45 +0000
To: Paulo Alcantara <pc@manguebit.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-cifs@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sat, 28 Nov 2026 17:11:39 -0300:

> https://git.manguebit.org/linux.git tags/cifs-fixes-7.4-rc5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/088c27249716d8484acbd2fb2bc89f301e11cba4

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
