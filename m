Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962407;
	b=dv1PZR7IV/gRz9e5Fvyw5XZVWf6n2XvypHcrSlw0RssNda8bA4r0Jv6nZOTmawdIXn05
	 poUWmp0pzt1i9JITXvZ3tqlgFv5f5K3id1m5CLmI7n7hYtxbRUa2eg0nJHYBoESGrOgyJ
	 fRXITEEMgmW4LQlOo/mGc56az/g1CBpAgfy1cwTSdNQrq5HZ5Q4LhKtXPCnW/CIAXmZvr
	 r85BTgAicILp4Ovr/R7xHauKoEykgbnD1UqsyLyusmBIl/7h5AM8HFsPA9n3+94Kf6l1o
	 Pg6BWe6EsRV0BCVbCghQMG05NDsE0gnUU0G/FZOgnfmYuwy0RLkKAEz3buLVbzxFJ9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962407;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=ui6KYlX6szK0dxbtRW6JLZH+BURc46Wf0JGGIrK2iQ4=;
	b=USe/JcFXjhGLk0pD0HscQdJQDaGwCzSL1ZXwYWZJi5CS1wVdCHFHVsLF6LMUb2UFwnLs
	 IyPnOlVawyxPyjdn9dnz8YMHoTqVM5BnjlFFT1gJZGMvu4gB+wLO2Hk35YhrMKYL1K9a8
	 idUuyM0NzSd7Hu+ZHiiF2NQ8vSV5rGpyFlSN+K1sNUM63IiSewxwdoRIJ6NrpLjUWbEaQ
	 GRV8bmv7idPkot67P1oj+D3aFpwpJpyQNs/ZcrfnmHVwVCnF3MDA7Cy0ocrCUX1kf4CD/
	 +hjX8Iq+xQ6ZP2RT//3ZMymMoACxVrqR2gQWOsJGKinAsaWHJPv5qOF4XoyvpzVrm2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="e/iKsDK8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FF70606A6B4;
	Tue, 22 Dec 2026 18:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e/iKsDK8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BDE31F000E4;
	Tue, 22 Dec 2026 18:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797962407;
	bh=ui6KYlX6szK0dxbtRW6JLZH+BURc46Wf0JGGIrK2iQ4=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=e/iKsDK8NJy+OlvvOnCyvwJII3RYD5ESBm0tVlmp94+KJSOPdyAxv/NPZd17oqSZm
	 aZEgJv7biiF2CsO2jtw/o9FkZLd173l2qfIdAGj2gjdNkOpTVzl/PTHZNjtTMgGrW6
	 8J/gJGbwtyk1vw4ac0vXMm91JgujRmTKJwlOhcwRk5123pi7kh1wQwiOoyc6Shnyri
	 PmH5gxfFi4oRwVjEJP7vfRqPSG/y4pzk/LR5LbM5L4xplyCOKKTlEQCIlOnPJ2V8ZQ
	 eqs1VxcLWzRPDc7HZ86Ao6rVsiqQUVPR0PuOvhQaRyF7KcjHOHoZ0exVmMtjRDyCUH
	 VSMEgOzjkWdzA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FB873808236;
	Tue, 22 Dec 2026 18:00:07 +0000 (UTC)
Subject: Re: [GIT PULL] smb client changes for 7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <c6d9084cf80fa3f504f50ef41b0ce2be@manguebit.org>
References: <c6d9084cf80fa3f504f50ef41b0ce2be@manguebit.org>
X-PR-Tracked-List-Id: <linux-cifs.vger.kernel.org>
X-PR-Tracked-Message-Id: <c6d9084cf80fa3f504f50ef41b0ce2be@manguebit.org>
X-PR-Tracked-Remote: https://git.manguebit.org/linux.git tags/cifs-for-7.5
X-PR-Tracked-Commit-Id: c1a388a3cbab277bd5751f6782b075611de59fc2
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 19a5241d15ae20c422520e241d77c6bf4ce1f675
Message-Id: <179796240629.1050280.4207539476876126085.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 18:00:06 +0000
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

The pull request you sent on Sun, 20 Dec 2026 20:43:32 -0300:

> https://git.manguebit.org/linux.git tags/cifs-for-7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/19a5241d15ae20c422520e241d77c6bf4ce1f675

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
