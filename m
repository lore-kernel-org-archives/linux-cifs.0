Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797990992;
	b=uB1XhlnkgXt+cxgcJBoPYjfOGRDq7etO5VZcyIe3d4bPesuSTbkkA7pHmJ/vdoUwlyLv
	 YFp9Svx0aQJgq0656VscK2CpUYha0+5Z9bG0cFgdZnA6hNmu7BFZlclTk2FVNI1by2Bsl
	 DG7k1a0k6bb1nxDIaU7TOLhDNQcjrhLpA1lbYSODTFvubOp1D4CMp5lYNlh7NUeMJ4W8x
	 6nfNPouUPYaLvaLEauYtR2P/rPw1oY0zArMgg1ZrSit6vmu/7RqjtPK2N6QQ3b4T1zQHQ
	 Le4li4XwE2pag3iHh/N/d4sMt4ux/JUgBFV6OrU1bYsB1HoODOWYKkYnpizy/OaT0gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797990992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ml3u0uGP6cLEEaeLR3RgzJ3id70C3t5k4XHhvIVWRBI=;
	b=qtABOx6cotYQsbX2ApB8FBRUGEkDXKoj5ZAMJ12YicRRHGpgbUHGh1BAksrk4N7KFzLU
	 ytjCGaA2Ysqu2iOk0UDJiTkjDZDZotxuenvwxnjL8Zca8GN4Ncomfku5/hEQFPC1+hl1p
	 MeocZdAaDel82T0myn/yzslIEIWO66wnsQf+Z8BDTec16NtEs2v4JdwtE+ELLqyDBaS5n
	 ijS8KTTRH1odnsNqw9QA/N+ksZAkF+ZADixc2MkJxgqW/Oa6HkXmMRhAPnwzuLzVjg6no
	 9aF4GLduV0lQjMCxHonMOE8nCdxs0vEuFRqQJGyXmc3DN/Cpi/P/fiOUSiYFMFP6JPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=78researchlab.com;
	spf=none smtp.mailfrom=78researchlab.com;
	dkim=pass header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mezYuH98;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14C0B606A31A
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 01:56:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14C0B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mezYuH98
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38d03109f4cso1034896eec.0
        for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 17:56:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=78researchlab-com.20260707.gappssmtp.com; s=20260707; t=1797990991; x=1798595791; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ml3u0uGP6cLEEaeLR3RgzJ3id70C3t5k4XHhvIVWRBI=;
        b=mezYuH98fXFm60OeC//sjktmTym7ZwIoNntEkk0NaXUqaCeFE9Wo/g3/jxim9fWS2j
         TIeqsSdxNOWFSoBqn9xlaOZTuBUt3foXuBlcRN9FFjjpteqekjheL7Do0td1ASkY8+IS
         Zw/rl17edhMcPRMyvfYZXjNvOj1chAtTbw0VY7YbKFWsJCPgz0W5XCk26fn8P/KHzeB5
         sBmnsG72IMauDzyyT+0TQe2gVZ7+8U27f/7Md7EArcUA6uqxMi9xr2zWnRisQV5iK/34
         pvj1h+G1oZ8cqk6BAP4+VMRQ3mtMukSZmCY603/Z6RgfKfSU+g/+l8Y6HyeDynOV70ik
         W1nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797990991; x=1798595791;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ml3u0uGP6cLEEaeLR3RgzJ3id70C3t5k4XHhvIVWRBI=;
        b=L04IGo4Y/KP+TfnEejH1Gx4SgYdP77XpVGkfUThBDFTl6at18NkhedZgryaVnsL4V1
         eCH4SQqUcwKM2OzD7MDoDd/rD1GaQFJ+r6XFJ5fVsLyRvZ7pduxk87WVIznF/DSLeQ3u
         /GqMPYKdk73br808r0ckpI8A2i8jJ8zKoXeW/5yjdB856MzJ4bFLGxn+JPKuwRjEmmE5
         BddqZeJAmPVvUOR3sY0wfgl5ZFEZDK/u9WNbYIwIVy1HGy6ebbfdQ6eQlXp41bEx8YhK
         22D4YbHNYM2F4GLEYOOwS9F8ugGYTg7aw142sbkjQsbgENbIGqs10BOxVTqj6J3IjEYJ
         iVeg==
X-Forwarded-Encrypted: i=1; AL+hErGIDVjs/YdcpSpF9QWEcZdEvLGWoMnOX4AqmHoCEUPXZRDHX+gIkYQxTPx7iNiWmoA7GwW0Go8k/Vfr@vger.kernel.org
X-Gm-Message-State: AB4q+uG6aJOPi2S2TytvegirNOBbfP5ObdcinwAWEAawVA36C1M6ONJW
	CRsjcOlt4co9O0JcUYbAMtQRatvFnONKw7kF+pFL4jwEdA9cvrWz1jqre8HdaxlhjqE=
X-Gm-Gg: AZFdTZc9T3KhJDaDjtkfkq7dMQPtXRMSSxSxJFJ/gAWcezM3iR1f//KFJbmNflMHiu3
	4iFQUt0vZg6u6DlnE8TnrZYlKGAJXireqLt5lcR/O8Jb+fgFujKd+jjTTRp9C9gTGh3ty92JQ5r
	2uu845owfd55FR8cIzd1dBazM/c46nkmgd6bly/BrWN/K1GzFJNAnVzI1gaUrWS7eN0aS7uz130
	jRwjMQAWJF4xohkKqlBUwLr9HcrG50IlWJexYQR31s4fvBweWDBbYP42XDkSvQGB2lxJ6MatP+C
	3A/L00ejfP8N9csEzul49c2Dk8Ace2388JPiK8QjAE0njwshIx5KJcwLwfbyF5OPkLEV13FcxEv
	pD5xTFX6QYhqS9ki+QivUmNEcN5dUl6Ojy1KeEBsWXKwkIM3C96AI8U1wtO1G/AjkcHb+L4UCGa
	pu0Vdq3ub0nMbAnx4hFywD358I+65uxLKfCELPIssEA7T4ZoZIWdpYU00KrGWw8LQcLY8gZ2KYd
	LwMaltEo26SDRsfYqJnJ656yYU9dNrGyZ0WQPvEr0OyMtPic7ArS7WXF9DvzqL4LUjqw4NBw+AL
	bSup+ryZVUtpaI3LrVb4026hlH2n7nxsFBkQNPrsLIibNFQ82cmgDomIrSq8+S/++uI7yac1htR
	W6jHahw97lQS2puMQJk/QGw==
X-Received: by 2002:a05:7300:d0c:b0:38a:59bd:592d with SMTP id 5a478bee46e88-38b1429a18emr5780401eec.0.1797990991026;
        Tue, 22 Dec 2026 17:56:31 -0800 (PST)
Received: from Dellsktop.tail980dc7.ts.net (mail.purplehound.io. [59.15.227.117])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a338226sm37506622eec.14.2026.12.22.17.56.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 17:56:30 -0800 (PST)
From: Yonghun Shin <choam2426@78researchlab.com>
To: Dairui Zhang <zhangdairui@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Steve French <smfrench@gmail.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Sung Byeongchan <tjdqudcks0424@naver.com>,
	linux-cifs@vger.kernel.org,
	Yonghun Shin <choam2426@78researchlab.com>
Subject: Re: [BUG] ksmbd: OOB read in ksmbd_validate_name_reconnect() via cross-share durable reconnect
Date: Wed, 23 Dec 2026 10:56:07 +0900
Message-ID: <20261223015608.18258-1-choam2426@78researchlab.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260926081335.1671600-1-zhangdairui@gmail.com>
References: <20260926081335.1671600-1-zhangdairui@gmail.com>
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

On Sat, Sep 26, 2026 at 04:13:35PM +0800, Dairui Zhang wrote:
> The path can be shorter because the durable fp is not bound to its
> original share: session_fd_check() clears fp->conn/fp->tcon
> (vfs_cache.c:1647-1648), the reconnect looks the fp up globally by
> persistent id or CreateGuid, and smb2_check_durable_oplock()
> validates it against the *reconnecting* tree's share (smb2pdu.c:3773
> -> oplock.c:2407) - it checks owner, ClientGUID and lease key, but
> never the share.
[...]
> Suggested fix: check the prefix before indexing -
> strlen(ab_pathname) > share->path_sz && ab_pathname[share->path_sz]
> == '/' - and ideally bind the durable fp to its original share at
> reconnect.

Hi Dairui, Namjae,

The out-of-bounds read has been fixed (CVE-2026-99541), but a durable
fp with a batch oplock is still not bound to its original share, and
that also lets a user write where the share does not allow it.

ksmbd grants an open with write access on a "read only = yes" share
and refuses the WRITE requests later, based on the tree connect. If a
batch oplock durable handle that was opened this way is reconnected
through a writable share of the same user, its writes succeed and
change the file on the read-only share. On mainline (db76e4b3b62c) with
"durable handles = yes", this happened in 20 of 20 runs (DHnC and
DH2C, with "smb2 leases" on and off). A lease-backed handle is refused
by the name check.

When the read-only share has "force user", the file is opened with the
credentials of the forced user. In one test, a user overwrote a file
of the forced user in this way, although the user could not write
that file locally. That test was not re-run with the patch.

Sung reported the same rebinding for batch oplock reconnects and sent
a patch that routed them through the name check as well. It was not
taken because MS-SMB2 3.3.5.9.7 skips the name check for them:
https://lore.kernel.org/linux-cifs/20261007074444.84875-1-tjdqudcks0424@naver.com/

Namjae, your review of Dairui's v1 noted that a reconnect through
/srv/b could still accept a durable handle for /srv/a/file. With
783a7fc45499 that is fixed for lease handles, but a batch oplock
handle can still be reconnected that way, because it skips the name
check:
https://lore.kernel.org/linux-cifs/CAKYAXd8eaM2iANsAOTTHe5CLdFWBg4nws3w74e3pVbi6ioYXwQ@mail.gmail.com/

The patch that follows does not check the name. It compares the share
of the tree connect with the share of the open, before the oplock and
lease checks. A client reconnects through the share on which it opened
the file (MS-SMB2 3.2.4.4), and Samba also fails a durable reconnect
whose share path differs. Batch oplock reconnects through the same
share behave as before.

The reproducer and the test details go to Namjae separately, not to
the list.

I found and tested this with the help of an AI assistant.

Thanks,
Yonghun
