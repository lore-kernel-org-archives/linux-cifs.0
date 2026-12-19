Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797643497;
	b=teBZIlsUspKAtOSiI6sLhxmNnG2r8F6OgQRvvBRIbEH2X2hAi+OLrQixXXHZ7OJbKOxu
	 Pogr0oTdoBiKh6ylix8Edrb7W862C5ZxnYdoDMRf7mUlFRWQnhsTSuv0CSMgG+L5u4MCY
	 aNGS+ix+sYPMSyhi3VCVFrZ1tYYR435DqK4DVNgdjoPCZZPUfhJ30fj7sNb3hzGNQOAZ0
	 70iWiyUWbURd2IRizZhaKWPzkBjpMzfKDD5oGdnD+AUegaIZg+U1kd/AVJsJDm4jhmI9r
	 O+qKNQnnXw8+Sva9SxOs3JNJoFOod3hDjBRlebmS+mI7PmjSWEvoLjuMbMSDp3/jLlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797643497;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:Date:MIME-Version:Content-Type;
	bh=CdNzzs/JDCz0bBj4ho0JVl3IMnr63oJyDPQis3aNZ/w=;
	b=Qcr34E7JIPt+sYxqbbDSvb+AR3/9R3PrE0MwHS3hc8JEt3alV79JCQTH183wOnODARNH
	 b14+OPTX7Rxaq3PLB78ulj2wu7217xdsZkJNdm5M3BJsWeRitgPoD/2iTQAy4BXEp2wTl
	 Oy3IjbF7gjMqRU5hZC/Wmw+aQ0rWkEo+rCdxIEumiaWqMRMY8J5PUTZnEo4fcau5lkv+p
	 pXaN7v7VETBj4tKVKVRbgUXOLYIqzOGGlHW4L9q4qBjw9UYKtzYLtnGyBjRs1EsUiuV+F
	 +CXuLxcjHvo1SO9QmpJW2BXRzdiDGjcYn6KTvWV7zS+CL0uf1b6lqMKPfBYNZzk1xfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=Pz4ZL5Bb;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24B33606A32D;
	Sat, 19 Dec 2026 01:24:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24B33606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=Pz4ZL5Bb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Type:MIME-Version:Date:References:
	In-Reply-To:Subject:Cc:To:From:Message-ID:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=CdNzzs/JDCz0bBj4ho0JVl3IMnr63oJyDPQis3aNZ/w=; b=Pz4ZL5BbGKR3h5XcfwUvLMmeXE
	bTXj7amxBd1eWrxlMN/UJT3d0ObEtop41+pAubwKM+l7xllEnvb+emFpPzKlQjdUQIl8usWkAGsuK
	gXP3oZqqv2xndnYIUlEQhNx8cI+vLtzpKA9bim1NiefrRMVsJo6rq/Qb5NXltfQT3nXuY6k3j74NM
	mgMWnF2E6QCGS47lh6+1M8A4TnTvfjv5IGZU5hBsGa6GwmxLYThX/MC5aAi5hOXP7f3gFwN8PJZDb
	pP9eyP3gaFmpll+2AhJNXwH1l5OaN+4hdw5fpx5T1+cYlqLEqf4mOoesrqvBRFZSPZOA+xGvvcNXR
	x/e7mIzw==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xejBv-00000000wsd-2ouD;
	Fri, 18 Dec 2026 22:24:55 -0300
Message-ID: <d2861b3a7e3cc7641ca8c5e6ee74f201@manguebit.org>
From: Paulo Alcantara <pc@manguebit.org>
To: petegeeg@gmail.com, Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>, Shyam Prasad N
 <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>, Bharath SM
 <bharathsm@microsoft.com>, linux-cifs@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH v5 0/2] smb: client: fix stale splice reads and dropped
 batch oplocks
In-Reply-To: <20261216174601.c6c1e20446e2757b@gmail.com>
References: <20261216174601.c6c1e20446e2757b@gmail.com>
Date: Fri, 18 Dec 2026 22:24:55 -0300
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

<petegeeg@gmail.com> writes:

> On SMB2.1+ mounts with forcemandatorylock, batch oplocks and NOCHANGE
> reopens are misclassified as read-only, so I/O goes uncached. Patch 1
> fixes this. On strict-cache mounts, splice(2) on a file with no read
> lease or oplock returns stale data or stops at a stale file size. With
> forcemandatorylock, it also ignores other owners' byte-range locks.
> Patch 2 adds a strict splice_read.
>
> This replaces v1-v4 [1][2][3][4]. Please do not apply them, especially
> v4 1/3. It flushed dirty MAP_SHARED pages when releasing a writable
> handle. Calling filemap_flush() in cifs_close() can stall
> delayed_fput_work and exiting tasks or hang disconnected SMB1 hard
> mounts.
>
> Dirty MAP_SHARED writes can still be lost on close. Later writeback
> finds no writable handle and fails with -EBADF. If a follow-up offloads
> close-time writeback, should a plain umount on a dead hard mount keep
> the strict hard-mount wait, as cifs_kill_sb() and NFS do, or abort
> after a bounded per-superblock window?
>
> Changes since v4 [4]:
> - Drop v4 1/3. Patch 1 (was 2/3) is unchanged.
> - Patch 2 (was 3/3): re-check CIFS_CACHE_READ() after taking
>   netfs_start_io_read() and cinode->lock_sem. Document the zero-copy
>   trade-off of copy_splice_read() and limit Cc: stable to 6.10+.
>
> This is based on cifs-next commit 46468e30a3c0 ("smb: client: apply
> traditional oplock breaks on SMB3 connections"). Patch 2 does not depend
> on the cifs-fixes patch "smb: client: compare lock owners in byte-range
> lock conflict checks". If that patch lands first, the new
> cifs_find_lock_conflict() call needs a NULL owner, matching
> cifs_strict_readv() in cifs-fixes.
>
> I build-tested each patch on arm64 allmodconfig with W=1 (no new
> warnings). Before dropping v4 1/3, I build-tested these patches on
> x86_64 and m68k and runtime-tested them on arm64 with lockdep enabled.
> Runtime tests used ksmbd only, not Samba or Windows. A reproducer is
> available on request.
>
> Found, written, and tested with AI assistance.
>
> [1] https://lore.kernel.org/linux-cifs/20261213022640.22ab5b4477977644@gmail.com/
> [2] https://lore.kernel.org/linux-cifs/20261213210826.8512c0d642c0a504@gmail.com/
> [3] https://lore.kernel.org/linux-cifs/20261214012955.5b695b3a296140d3@gmail.com/
> [4] https://lore.kernel.org/linux-cifs/20261216061041.be6eb077c79257af@gmail.com/
> ...

Applied.
