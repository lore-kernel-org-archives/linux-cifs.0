Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182775;
	b=KUJa/fHnqQqvOcScURSc146PFCjIHTZjtPT7RfnaBa7/A8x3oDxMxxXtLmZ6LBe1X5dj
	 GdaJryM6fIrYj55xRNq4uxBC5Kvd5U87yRQF/PgZiBDwZf6sIibAzNOUnJZv2OA3eOWDA
	 +gzG+TxJTx+12jGxUEsTWdtA95wKGgNyYCytvvJa3CMzgDdnEd1i0ri7OJndQIX4bQ8aW
	 WPg6PvXI04JPkByYNDzIEcqa0yFyaw0dR+WufzBrjVX3shnOUavy3amT/erwUF+mOunXv
	 7P+vFr4ydvKq4PuUXtgLDW+plASR7QQuZhUz8y7Y5+JIhC77G50svi906tTlT4yQ3Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182775;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8strKMEv8JDUGQkS8Pbt5/oiXhxBxDxMt6X7GcZD8c4=;
	b=kvdfLKvVlHVlOw4dPyxe1ebYQxxj0dKWXdhMJkkP/MttYthrJJnqnZw0bh1P2EEgZb1D
	 7HaQgYHzB+1hF54VRdPJsugcKuJZ2BpEW02nLU7kOLc2UBaCvDZbHzZNcRnp+KBi1jHEw
	 7JkZc4BDfUgQWrD8gjxhPXcSBH0XI3PTt06BPwlaEy7pGq2v7IvRWVGBpeWMAgtW4jRK9
	 vy/4BHuBjRfugPUMvMJPgv0Rl0tnGs7dau+YvXXY7SJQ3SQBR/X4yR+FKpSWUD37QinOz
	 nNxdmABSCnW7sTF4j0JNnRRl4wBVOdww4An7YaCjfFpmz2wAEuHtxBNHW3h+ygDtHQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="l+0/tbHO";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDDB5606A32E;
	Sun, 13 Dec 2026 17:26:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l+0/tbHO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF5801F01562;
	Sun, 13 Dec 2026 17:26:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797182775;
	bh=8strKMEv8JDUGQkS8Pbt5/oiXhxBxDxMt6X7GcZD8c4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l+0/tbHOc3YDVDsThXrEm2KXgoBqraKhcBlazmXhsl8DBoNj5fE4TqrJgk5isUj1y
	 ABrrs6udaPS2AxELX5pMyYE3cTp3OIMtXWRf0NjuspNfFnBDOYW89gXDbwZgFpW9Zu
	 lAqU/Ldj3w/EYTsObLl98iLZMqurTZhxTaURwSK9+dYFEbpnxXOCcI/P14jQ6wT3jw
	 sWXcpP3Qpk4i2gF2aHQ0QGFhBsPLhOIIDo5twPAONK7dUe9nw+aZzR6XBvZT/7P8yd
	 uZ1SSdrS+XhIPUQ/LbXic/3hmuXxGSJXF0t6dgHl7jq7ORo1ZRdMGKqU34p7MJ5Ux9
	 53PcwpVPbPvjQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	nicholas@carlini.com,
	linkinjeon@kernel.org,
	smfrench@gmail.com,
	linux-cifs@vger.kernel.org,
	Steve French <stfrench@microsoft.com>,
	Lee Seong Hyeon <ihopenre@gmail.com>
Subject: Re: [PATCH 6.6.y] ksmbd: fix share_conf UAF in tree_conn disconnect
Date: Sun, 13 Dec 2026 12:25:52 -0500
Message-ID: <2026-12-13-1-daily-reply-0010@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212181736.59174-1-ihopenre@gmail.com>
References: <20261212181736.59174-1-ihopenre@gmail.com>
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

Queued for 6.6, thanks.

-- 
Thanks,
Sasha
