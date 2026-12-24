Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798076525;
	b=chGvpan0EH3LqlO1CpBNf15FIMRE6yVNz/PuWQOlZDRY9oBhcRtMM2CtNMkztWj+gWFV
	 Ugn5luoqlmz9T9CJfcb7exKRfx7DowRaG004iD2FxpOefbotfxHlURta3UhAs5BXOjEht
	 ILb/+0HhDdMh5s/iTvSsKQpsdhPRUieB4bMCPHRhBRMCna1HdKgupLoGot+DMLF1KsL38
	 mzmZd3SFwOTOGF4RWUU61ExodfYqsOKgENetF71o5LIB1tBNfXDzICaDNewESV9ygKGAN
	 fHewj68bdiqN0o9XZKlXZtrt2oXT5lBLjXFeTOLwi5ntAT3lmmgeYrqD4JmLTc0oZUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798076525;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cojkTN9wPr+RHoLOPDCvIENHPGNieSdNwL3Z6fodzB8=;
	b=LPyrUlFqrFTAJFcnJLWcNdQawTnmR20VDbiRhfjGX6101aIkqf3Mgt32HsZHujoxawLh
	 TAx7FTXOLPoImsoF/IHn2RMRpI6nptDQ44tXxrEc01/oTZ+McXBxI5JAj8CghnIi44EHL
	 KZZV8heCv15vOF6/P/ZvGfE3oB5UpnJbcCUFf2UeHvDV4YaX++kgWc3n7Umr+2uLw0Tya
	 e53YSIW7yBUPpuCxNlromYDUdMOwXe/oaeLBOvEJ3fyPvtlK6FTcXzqh60U8NMicwSdwo
	 Hzo8HbSXxt5QNSBmLsW3DSDyYP+CVediml9nEhyqckc8OGel7/JZI3iIGLomfSeUoZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TCYGE0N7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0524606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 01:42:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TCYGE0N7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CFFC1F000DE
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 01:42:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798076525;
	bh=cojkTN9wPr+RHoLOPDCvIENHPGNieSdNwL3Z6fodzB8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=TCYGE0N7YPO6WtrZhZ+0YieOwyRtagsN0gG2HwOOvHM0fXwsnbrBsYstcB9kQjDNa
	 gilQvSMRQPE+wZ89VUSa3/tth0/XEfDaXVnc2jecQ/ZUxXHz51Qj0XTIW0L+cFfpgq
	 z02ZCavnJUOyoSRvl1Ph2IeQJggBWIeyenZ63oeRjxH/R7Y8YLsC8e3HRPiCRbEtcS
	 BnXdQm2gPZaIFmSAAD3wl3/OzlxWYT+9FSsUgNlPvlLxVMVrvxb1IzDQv/CDVNz+DN
	 ZrwMQCyauJHikCd1SgYl2yWuGQ9QkimTPNeInSqmVN0zOGKOSbP8Y3pu/pP30oBPFx
	 WibAMBm8t1fHQ==
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso2738049a12.1
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 17:42:05 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFh5+WptFTF0ALPdFqh5IMW42v3o9fWBDqaNs7hR9dzq4B89cbbUsYm/wIU8+Yo0ME2QQKSx142Ve/r@vger.kernel.org
X-Gm-Message-State: AB4q+uEWf0WYdB65ppky37xkIiTSaIuGDftYahSPytSs0HyJ5axZ/jOt
	jW80GxMkFmY2gIP1dUqS4dh/DcPGOB3trG8NfTwCl6TrHxb3K+WWGAfdmcyWEZXH0UKQPBA7iwQ
	/mcCa0fCCXxwhfjh8/Dm+nFa0KIDxvhA=
X-Received: by 2002:a05:6402:2b85:b0:6d2:303d:6dad with SMTP id
 4fb4d7f45d1cf-6d2ff301feemr4859854a12.21.1798076523952; Wed, 23 Dec 2026
 17:42:03 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223161450.2826810-1-zong.carry@gmail.com>
In-Reply-To: <20261223161450.2826810-1-zong.carry@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Thu, 24 Dec 2026 10:41:51 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-2P0E+usMGDqwUjJKcFpSDjEpPnmsK+dKL5BH0x6_56w@mail.gmail.com>
X-Gm-Features: Aa3M54qv5YAFKVZAshY84AemDm25ynQpRD3WcoAndZVhSFAYWQDOaMIIz960DQ8
Message-ID: <CAKYAXd-2P0E+usMGDqwUjJKcFpSDjEpPnmsK+dKL5BH0x6_56w@mail.gmail.com>
Subject: Re: [PATCH] smb: client: do not add duplicate cached byte-range locks
To: Zong Cao <zong.carry@gmail.com>
Cc: Paulo Alcantara <pc@manguebit.org>, Ronnie Sahlberg <ronniesahlberg@gmail.com>, 
	Shyam Prasad N <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>, 
	Bharath SM <bharathsm@microsoft.com>, linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 1:14=E2=80=AFAM Zong Cao <zong.carry@gmail.com> wro=
te:
>
> When cinode->can_cache_brlcks is set, cifs_lock_add_if() appends a new
> cifsLockInfo entry to cfile->llist->locks whenever
> cifs_find_lock_conflict() returns false, without checking whether the
> same owner already holds an identical lock on that handle.
>
> Repeating the same lock request on the same range, such as taking the
> same F_RDLCK range twice, or the same F_OFD_SETLK F_WRLCK range twice
> on one open file description, therefore accumulates duplicate
> cifsLockInfo entries in cfile->llist->locks, even though the VFS lock
> table coalesces them into a single lock.  When a lease break later
> flushes cached locks via smb2_push_mand_fdlocks(), all duplicate
> entries are packed into a single SMB2_LOCK request:
>
> - For duplicate exclusive OFD locks, a server that follows the MS-FSA
>   lock rules refuses the second exclusive element and fails the
>   request as a whole, so the lock is lost on the server;
>   cifs_oplock_break() only logs the push error.
> - For duplicate shared locks, ksmbd currently rejects the request with
>   -EINVAL ("conflict two locks in one request"), likewise dropping all
>   locks in the batch on the server while the local VFS still reports
>   them held.
>
> Reproduced on v7.4-rc5+ (d14d00a5fea1, SMB3 against ksmbd, vers=3D3.1.1
> and otherwise default mount options, no out-of-tree modules loaded,
> with local coverage instrumentation enabled) by locking [0, 4095] with
> F_RDLCK twice on a leased file and having a second client read the
> file to trigger a lease break; the lock push fails and no lock remains
> on the server.
>
> Check cfile->llist->locks for an existing cached lock with the same
> range, type, owner, and lock class (FL_POSIX / FL_FLOCK / FL_OFDLCK)
> before appending; if one is already present, free the redundant
> cifsLockInfo and return 0.  Distinct owners sharing the same open file
> continue to keep separate entries so unlocking by one owner does not
> drop another owner's lock.
>
> Fixes: 85160e03a79e ("CIFS: Implement caching mechanism for mandatory brl=
ocks")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zong Cao <zong.carry@gmail.com>
Reviewed-by: Namjae Jeon <linkinjeon@kernel.org>
Thanks.
