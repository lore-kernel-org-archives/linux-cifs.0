Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797991048;
	b=PnF5zJ1rt8z4EegmwIp9AZ7FPXq723JCJTdG9tBFhHVtf5UkuBpZxAUX7rOylyDyLfOD
	 supp5nxNeshwyWiPxaGOFsPcFSqgyrcnItjg4tbH5OJtdg+AhQ6QfjZlV/apyZ427SuOS
	 beGOFp2qMOIsPvCnH8TuTBUm8kM5/Ua2EzYMRg2ydUt1Nm4I6lkMb50DfntHUajp9+QT/
	 g8Bq7l9Qy9q86UbH1JZbAiPAZq4hYySKlxvFS+NRMkAasYiJrKSytkYICX4+uaolY1kAc
	 uPeqdN/MePR53QumX1qUM93xvnsgmHcmfyZMnxAXqgqeESpEC3R1tN9Xs66BIoV97Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797991048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ml3u0uGP6cLEEaeLR3RgzJ3id70C3t5k4XHhvIVWRBI=;
	b=lJMhuHpEVKWsbJoOytPUySKi+/aLUHgF12EDzVw59JKG2n9YtttXV3WMmf5QtmCdPUsw
	 Fi/C07Jn0scUFGAoh05qwW0tcG++wpL4ZJsHstHUWB0rkJ+g3tR/sLQ55c8QyhNWHeda6
	 57oY2gLUAWu6OBzRu3REizg3oZiwJG7o+QxAN4KwxM5Xhq1pwKpazxKY91o1L3rID+cTO
	 E6KlclTPn7nFjEjze3QLPs7njO/esJ9yz7rfYsFvTp4E27fdDhxHYXG9wrAcQHKgtx4Qv
	 5YQGPeF+ih4lG9roLWs/8jonW2OAk9DdZPk7f8MFKVxALDL0r4xYswBKY3ed5G+G9Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=78researchlab.com;
	spf=none smtp.mailfrom=78researchlab.com;
	dkim=pass header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ELLGnBXh;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA09B606A31A
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 01:57:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA09B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ELLGnBXh
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a456f1491so812487eec.1
        for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 17:57:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=78researchlab-com.20260707.gappssmtp.com; s=20260707; t=1797991047; x=1798595847; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ml3u0uGP6cLEEaeLR3RgzJ3id70C3t5k4XHhvIVWRBI=;
        b=ELLGnBXhy0w2yxF76fZyIkzxaSQBnmY0ORCouFR5uAbQ/6T7HIgDDP9u+zSXijo1ed
         zdo7TP6mKB/szws44veYGecleE+AU2xmCv0RMtRCljn6jkPmoed1/ewA00kNhrVivta6
         J9M/Zcb+SPwBP5efe+FlruGVyJo0RM3Oj9ps7bHqdy9XvDDAukfZ7Q1wmWMilvTLqdJJ
         6aGCVZkQPlqKS5CmGexKFA8uuQo0F1dX1kzVmm8w0ehtowgRAf9qVOg1Tr2gwOzT+WGq
         s6E0dpHZolhAoTfWOtVzbzkv3lCRy1+Km6RlM/ytwVknvSdYocadWpqDIYYxeVYp+yBH
         dxKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797991047; x=1798595847;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ml3u0uGP6cLEEaeLR3RgzJ3id70C3t5k4XHhvIVWRBI=;
        b=BuJaDwr2T3y30wvgN5MPjAtSwwxxljgX2qMRXhPMW4TL3ALjX4pN2gdAiRGO6HPHev
         usnVEOyhcuom5TepiefH78kUDAhDta1bD7i6pBQQu3Pa71Y/8GWtV6v4NFTNh/RVawws
         PIcob50hnS8NJPVyEyFcd/rthydmAgE0Al58JaXE3LvXCfX8PiiEikea8YuFbRcIL/wC
         oL4Q+UYkf4IkhlPySe+7sEpk47ne1Tfp/os/gMFrp/MNVHa5+SGBc5+t1lEa+g+sL6SR
         FCHD97TeFTUDfut9oU/yG4ERuQ9U+t/Z56kSXr/jWCOVaY5hUCkTi/6EfO1H6tQELaXU
         OB7Q==
X-Forwarded-Encrypted: i=1; AL+hErGSgCP4t/G/rECWdwL9+93mXj723bSwhXM4F44sIY9OdjUGp3det3yVaq8B3zJVDZVOIoyMvhQhKCgX@vger.kernel.org
X-Gm-Message-State: AB4q+uHFgVjWxgneRlvYSsOkvNk3fRicTa6L4GqEK/TknyrMayxNQ/Oq
	whm+DZ+DTgP6LznwF89K1iyDjK/P4NSN804dGUPhxtd5pKZBjSH6TIyx/rzcbChyVcE=
X-Gm-Gg: AZFdTZeiKAf/xAamEoBnNhZAgxcEmc/8/VxjO3wLtKu4AxCXbc/PU2KB9sak3Gslxot
	2WVUfOhM5YxMd7X5KyJqmdP0CLYUwD3NtSM+wn9A32IM3r/XhRuKlAPv6i8b+mcSas8cx628Ytx
	QPi0xOTicT24bzk7WqiJKGxHEEjgulYw4CpbMZbQFcmsyod+p3etVIift0mdgitPwBLK5Knil4a
	f83eahDOVVpFNeQFBVX96cIkcDuoI0faingYqoF6waHN8Fpb1PjH2YsNlN1WXQrYOxM77TycWeB
	3uDpOv4lQYNVsecCkDgOigYFxY7HRARrx++G9+U4HQKtz3mjoLJg4sotEZQkuhBiSRUVH7X3Tgn
	ZvOvG9eFSkpwHN27LqYbznMA6ATnPFYJaIqdryHMbigfaH68+BR6+YnlYXO+xzLXpbFvEKrGpxI
	d360SYQrPsMFeoQ1dAOccpIufDfnWxbn6NbU6HWmJEOdtRC7kBc1JdI8d4MI3Pc86xqFzkHfYML
	itikH0YiVN4ZlV62PviYqekuxOEIuxOnq2RCggoFKGQo9+rb+pCqTq4gPrM6al44lhSzekk80AH
	DvxgmSOmfInnFCMBrH1ONl09B6vBJ0ZQH6NSC7Np1S3YDxkkh/U+SD+88bDcqw2JivrctrTUHvO
	iKQQndCpF3ue0TcQL/P0dhg==
X-Received: by 2002:a05:7301:4195:b0:38a:5951:97b7 with SMTP id 5a478bee46e88-38b148088d0mr6147656eec.2.1797991046763;
        Tue, 22 Dec 2026 17:57:26 -0800 (PST)
Received: from Dellsktop.tail980dc7.ts.net (mail.purplehound.io. [59.15.227.117])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm37525873eec.20.2026.12.22.17.57.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 17:57:26 -0800 (PST)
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
Date: Wed, 23 Dec 2026 10:57:14 +0900
Message-ID: <20261223015716.18278-1-choam2426@78researchlab.com>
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
