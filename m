Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796508777;
	b=lD+ekq/ywS0YfcgioTqndc7XD7GA3eoC7T3iMBfoB4uXN/Y3EhucS/94I4dhiuqPv6Dm
	 YFJzydnqwT/HSOUXzjC3BeWGGxINYWR/PFpjMrGpXjLJEeX+2BrKDnGsiqeJyu7Nq1cdP
	 6nUxJ3jjrGjOS4xGlSuNzkV585IGy+xi27xq0JvdD6ztNHiY7UZezbW9Aw0CxMPRhxBDH
	 pfQ33R2hDzxLuo41zFPlBU+CZo37B26PafQo1Hq/76ciiLuN9Pg+gbPO9wugdswDmeiq6
	 Z+AL5FHiMvU8OBjKcdDKrfAnUsFuzUhkZ5kaB2dqPL0vGoaYD/draDR3yO/YzWpdGGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796508777;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=M3tgH/6M6zLPrmrWQJFrjGlq6o3BfKjzyGsTM8a/0bg=;
	b=ETAck4oooR+VAWqnPwF9POIVI3LWBXOSqbqgHHDSXqnTgQmXy5+k5m0WYG4hx9x+e1U1
	 UH9yeroxWPBbhK/CqJhG5KHzvbAO0Xa+za8WEZJjSHGyilDAL3mlmmBhrateULtUKNzn6
	 0azq1uLNWGSJy/WfLMemnkUpz2qKj0SppMviHV2JYFBpZGSaaFGKGuGAnym91n/znX/Ei
	 pj+tvLzGB4Lz0oTLdcxrk07R5SgmZO2TceCSiUJ4ihGNa24JRu3pyUep1hqtZVabpK0c2
	 BwAmVUmEXhCtAFpr3/a0ktJk/Pw3opLDB6XDIWlo1htzRBgKYkNYbJD/7KDjhYes35w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDAEPGVF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87DF7606A322;
	Sat,  5 Dec 2026 22:12:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDAEPGVF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 643C41F0092B;
	Sat,  5 Dec 2026 22:12:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796508777;
	bh=M3tgH/6M6zLPrmrWQJFrjGlq6o3BfKjzyGsTM8a/0bg=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=gDAEPGVFV9r1KVC1R9EM5EKS8Ra7luHYo0hscl75XAJvvnT4Y5S+UIiwNXDOM5c8d
	 yLcqm1XC0br2UL3Gxqgn8/3UIxyzzC8EZycwpflmxvpQMaIQVWgmFP7Rrp5/9dGl2S
	 WGyGV/FXo/EhVRDvIU4d2vvrCPhWvawYoDcE4yE8WuXhlpvWbC7D+WYwNUI5COODk9
	 zLFCo1VEWcTZdYz6PceUDuiqsO+bSPXVcDTAtQMWac1aiE1X8qdhaa9QuY0oHF9Gjy
	 sjSuVKgs2e9ar3qZeCUImCUA5fWcP3kWEKyGCJrWTXEYJteXOZBj6egzlgZfQYKmh4
	 ZV5yo5kB5jENw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59CAB3808236;
	Sat,  5 Dec 2026 22:12:57 +0000 (UTC)
Subject: Re: [GIT PULL] smb client fixes for 7.4-rc6
From: pr-tracker-bot@kernel.org
In-Reply-To: <7ac8f1dc929e80e0f9bdfcd89f71559d@manguebit.org>
References: <7ac8f1dc929e80e0f9bdfcd89f71559d@manguebit.org>
X-PR-Tracked-List-Id: <linux-cifs.vger.kernel.org>
X-PR-Tracked-Message-Id: <7ac8f1dc929e80e0f9bdfcd89f71559d@manguebit.org>
X-PR-Tracked-Remote: https://git.manguebit.org/linux.git cifs-fixes-7.4-rc6
X-PR-Tracked-Commit-Id: 9b62aa64ed00237526f4ac67358d742e192c7a00
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 0fbf78feb38a18c9eb49f67ad3d3095d11c46295
Message-Id: <179650877601.2372425.13392988895270152690.pr-tracker-bot@kernel.org>
Date: Sat, 05 Dec 2026 22:12:56 +0000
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

The pull request you sent on Sat, 05 Dec 2026 15:56:46 -0300:

> https://git.manguebit.org/linux.git cifs-fixes-7.4-rc6

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/0fbf78feb38a18c9eb49f67ad3d3095d11c46295

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
