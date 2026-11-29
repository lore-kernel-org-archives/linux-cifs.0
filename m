Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975013;
	b=Qq5oD0NWPZgcLP6l4QoVRYrZKKL3Qr+KBrkdLDby32jz3oj69mNBOBoGwjeEwI5QFUeZ
	 slsOzMD8CDBrbA+QG3KThxkZofkiE85L8WhR4PYLwf25CuJFyVG1TKEiv8i+1KOfUFMgQ
	 jnlwrQc/bdDCSqaFzdkTrXL86ikIZ6zmuooWuTbCDQW+B9yarYYS9opqAaNtl4UrIfZZ5
	 OlXTR68DXT5p75V4oAskhv5vdtMoU0wqqrdw1zgXxlQMrTcpiBWnajg4WB/CiiVqw3TSZ
	 My9yhvAMrXq0VdH6b5913K5sruUGmHuRIVvWaw7Zjw33jsySZc3SD07BBYdp7wvBqsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975013;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=thtYEkONFTer4oRLWe56XWXMV17wCSUtmzRCwy1djKc=;
	b=jNSNNFswvRrXLBWSBBuJBA7Yhseo/FXAOIqiMlzlVttyQwpGJhtoBZH1rqWd9qZBk98a
	 Z8xFBRePvpM8YfvzfxEtOE+BQ4/mm6RXJhydrDOsfh6FrWAp7T+qtpdnp0IxdQdM/9maJ
	 j92lPDDg8BAC1ZbyfeNFz1mKZfzdk8O44n6TNkZEVz5YHu4QoaX9iYLji4eoEYYclJpw4
	 JW0EnElbdYuZle6c7gChD9GGOds8pNaqp+pSNQqdl6dy8PwfOLNlyewn+eY40SpeT65dh
	 JSr6viZFzzoNQNAUsR31vBEXCLL/WQ5NQsGWSqP5y1eA0WhOB9OlW+cVp8rc7m7TZew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T6CFWkFK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E7E9606A6A0;
	Sun, 29 Nov 2026 17:56:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T6CFWkFK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 017521F0089C;
	Sun, 29 Nov 2026 17:56:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795975013;
	bh=thtYEkONFTer4oRLWe56XWXMV17wCSUtmzRCwy1djKc=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=T6CFWkFKpWUw90vZxIRsoHYHXkmsXF6Zdbxc2k5P30EzXHtHiu207jlDKGuE7yU1M
	 gUCo2Qew7HuBnQWy3+F8UR8pUaKplNI9GaWbbtoeX2UCYuDjfxA0WOMnR1qDDGeavq
	 xW5nEofoqioDxo1qQUdkT7HOdUEaN3FOXsrZmn01oljggmWTwNzn9iRaDHtI0I+5o7
	 UTshvo0e/7KkeXMKhhdZ+tFERNv42H1cT53f+VtbW8NYlXR7gHu35MaChV9lCdCJjS
	 EEsDSfSAMRTVhwzml3AuWGgdYdcBmp8Lpo4sMgMr5Ozl/WQMkdtp85AIpd6ta8J2kz
	 sMOo+Q3222ngg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EBA9B392E9E1;
	Sun, 29 Nov 2026 17:56:52 +0000 (UTC)
Subject: Re: [GIT PULL] ksmbd server fixes for 7.4-rc5
From: pr-tracker-bot@kernel.org
In-Reply-To: <CAKYAXd95mTAm3tjsuuJvuxiy_fVC__CbQhMj+WgowwSJ77oWBw@mail.gmail.com>
References: <CAKYAXd95mTAm3tjsuuJvuxiy_fVC__CbQhMj+WgowwSJ77oWBw@mail.gmail.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <CAKYAXd95mTAm3tjsuuJvuxiy_fVC__CbQhMj+WgowwSJ77oWBw@mail.gmail.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/linkinjeon/smb.git tags/ksmbd-for-7.4-rc5
X-PR-Tracked-Commit-Id: f2f961e0983c8f339f842e1a8c351e6963793868
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 96c2460c9ed4034f7ef18265a5a11844b0da849c
Message-Id: <179597501169.2379583.18261814572196095194.pr-tracker-bot@kernel.org>
Date: Sun, 29 Nov 2026 17:56:51 +0000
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

The pull request you sent on Sun, 29 Nov 2026 15:05:27 +0900:

> git://git.kernel.org/pub/scm/linux/kernel/git/linkinjeon/smb.git tags/ksmbd-for-7.4-rc5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/96c2460c9ed4034f7ef18265a5a11844b0da849c

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
