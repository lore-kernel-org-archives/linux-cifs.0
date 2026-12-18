Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598395;
	b=Lvup+n9B73ErBYWXuqX83ql77kRq7mjU4Esd2BDjK0LwKe0kLSYSEMqWhrACqfVnVzT8
	 6n7JKyzxFJ4BV9oZbX98inBywBFZNzSI+M1rmcEXuGeaUO8TTjxVKX761IIWeYYnTZZy8
	 +NOpuehaNZ6QXk6F7w7Kc69J/01szC75haHNgPxcxJ0wSHEBWfbZTmOlNrJkzlBgSy30X
	 XXoPYnk+GyxZDWlQ3HsyZKBTt9jO8+5A9Hgd0ttgFyqiBWtLuiRxCt+FZ+bm1PsVd7V27
	 0lpsQP09FMPlCeQhPWU4hrYZJ1uwsz6fiGNhz3mmuyMB1xPjAUkGLqEQK7bf5pUy/UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598395;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Yv+5c3Heg3Wi24gbK2c14rFH4lpFJUdw7e/N87QPBhs=;
	b=o/E3Ylj0FXbZuQ3hk4itIR9gqjmeU8Id46RmqbgDjJKaXTtQsKHgp6E8Ww3wf2ZW5OwS
	 mOybrzL7zVmmK9R3vizeTKFy99HYu29iOEvukGbyxTCpddCdLyQQHauzwf2Y3aEqpeRKR
	 mkkH/pQbwPmLR7qBzrpvAy3rS95My/pExWcB6XG8xn4H7TQ6q1xNNb5V6LjXbpPX2Lf8e
	 xvJYMyiXRMXOHlF4VDdhMw58diSowftf1RYbDQykXti+RNsE+81XSV6fl/A+lEE42+qmv
	 aqxKisWUh6phjB9NN4tXiB8YxkbqSuTme3xHVCaP0jfE3d023SVljDm03O4SKkDc4pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F6M+Yy5/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E9B8606A6A3;
	Fri, 18 Dec 2026 12:53:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F6M+Yy5/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08E921F000E4;
	Fri, 18 Dec 2026 12:53:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598395;
	bh=Yv+5c3Heg3Wi24gbK2c14rFH4lpFJUdw7e/N87QPBhs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F6M+Yy5/yP1eixvdrrDtMVtYYKYZZ7KgSNCJFR6zyjGKpy8ySRYsZhhfe68hM2V8S
	 Cni+X/kKX4305JZF5IfrqQ8WJihV0hI95FWNvdv8TR8DR1kspexItsz+2Eu6XgcblC
	 ltD00QE8BMek6YnPawSVltBfDl4AxMi4HC3DQA2z8EbE0JjVaayGWiVe9lIo2eHc87
	 3ayumMoWxlDPSszoNIc8iKMA3rUE7syGIImZ1tl1m3RyXQ9EHBNfNXwN+rqZjhtIG5
	 llJ8t99yqJi286IwW9YV/bZXMf6waP7yRaSgxTojfmCVFTWbnSfPUNfMF21QvOcQzD
	 TA8zxHAehZWXQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	linux-cifs@vger.kernel.org,
	pc@manguebit.org,
	dhowells@redhat.com,
	sfrench@samba.org,
	sprasad@microsoft.com,
	bharathsm@microsoft.com,
	gregkh@linuxfoundation.org,
	Rajasi Mandal <rajasimandal@microsoft.com>,
	rajasimandalos@gmail.com
Subject: Re: [PATCH 6.6.y] smb: client: pick channel before taking credits when resending direct writes
Date: Fri, 18 Dec 2026 07:52:29 -0500
Message-ID: <2026-12-17-1-daily-reply-0011@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217072404.3874406-1-rajasimandalos@gmail.com>
References: <20261217072404.3874406-1-rajasimandalos@gmail.com>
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

> [PATCH 6.6.y] smb: client: pick channel before taking credits when resending direct writes

Queued for 6.6 under the upstream subject, thanks.

-- 
Thanks,
Sasha
