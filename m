Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798371208;
	b=OgQ4fLZZWq3sPkhX+o28mkQsAUM7OpoV6Pw8MKXpXTgAUzDG6hVB1eCbDHvGymPc0iE7
	 glRVQaBuOrG/Fml34FP9nYkfQzw+OoQknXMGH5lTym51WYl31reTow0UCQ74EL7BO8FGF
	 TcPXsOXBlTgsOkIPeSzq2QVtmgsAhzy4OfTptHXfpmaPrrBvgXuVRKQcoL1KwR69Tfnmk
	 aUaFq8lHTkS9PERNuVnatZcKWrgbbxAC8AFadt8DH6OgR87adHq0WATbMQLCM0eBhZNAc
	 O8SFxXIKB8XaTrvdFzhhyxo/GOheKrrTCKC/wGRakvL2Wcbpi/1zlMn6CM6Ndn23tWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798371208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Content-Type:Mime-Version:Subject:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=bQFo25PNaU1hJCi41np1C31OpXMf2WCp1IqPneVF9es=;
	b=T7wPp5mDvGHmKKz1DKpNgaqtO/Zic4ZRZmZaSZAOmF1ykeVaDVXC/lPylAVAjr3v1Lna
	 Sg+pJEdgkr4iKva9xlQL6wKe6vzELaEzGRPudA2acQXXYiNKKThO0owdYWmS0SkQxuH07
	 uEid/6HnnnchbtY/1Gc4bXQQ9T9WeepV1N0NmsL2uXPVfkd0SRo0RV0+ffeN0SQvZDkez
	 s9ETcGg4j4hV5PchvSV/SbpNIA2WWJkU2qn74xO7yldN2J4lD+8q4PpMPFKHFyB9TFXCm
	 r/4/cZZhhahntSIgZX7Cd0CqaInRtbk+epySVy9nUgDj2EU9orOOiGJ3wjWe6T9s37Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v7CYYsqH;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96BF0606A31A
	for <linux-cifs@vger.kernel.org>; Sun, 27 Dec 2026 11:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96BF0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v7CYYsqH
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f154008758so1577740f8f.0
        for <linux-cifs@vger.kernel.org>; Sun, 27 Dec 2026 03:33:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798371206; x=1798976006; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:subject:mime-version:content-type:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bQFo25PNaU1hJCi41np1C31OpXMf2WCp1IqPneVF9es=;
        b=v7CYYsqH66IDfcMYXuepBXqAKoqPg3Mxvo6poRu4/LRWkIvxHNojVUZQVYHpHA5k+w
         CRFLg90cqQjrag8Z1l3VA058llOGxjp9a/mlCtMxY5MbWsEHtp2D5N4WsbsQmBhgb9/o
         rm8Qa96+WcbMfZqwXR1MupvjOMGeC4hegyRYEK2GmayYCihQ8dZ6Ebbrex0keBYNzyUJ
         3bnNpGa9mc6LykO1b2VVXA7QOKOqJYx4N2HfgdN5/hBfvEf9q2TSQKNcj4NV7MydghOK
         6WFy1lPngeg4TC7v94Be/sLaR1NDI+OW19X//YAkks8wY7O8H22j+xUyPariXLHsH/Cb
         CWSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798371206; x=1798976006;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:subject:mime-version:content-type:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bQFo25PNaU1hJCi41np1C31OpXMf2WCp1IqPneVF9es=;
        b=ovgpTtU55wZ1MN0CayzAvSo0gZ7lfk8h36QwR8nzmNtfLsu/yxwC6m/IYe+6KP+Zd1
         8PJdGTaSrveug7mq6U9xrQXIZJkBFD/IC9GXD8qxp5MkXQ9vvFj5fHgN2f3wtDEH5s2A
         couhaVpOfvkcGU4sKpIDaDNs76sH6Z5hzeV4AFd5kxWr1eyAbQ0j37lyb3LflHkXxoIf
         +r+Yh3YhydJaFsyjdD91SpOq8LntgGp00GabwTk8bYXo2BMUGxrr/oK39fkqB4kqrXky
         rFQviuNvijGIpPm3qc0o9dau1byLiRnpEwAdJCk5OVMLWZQRzp8SqPjqQiMO+YJGd5PP
         nfAA==
X-Forwarded-Encrypted: i=1; AL+hErEO3ytJ1Mtkik5mUJkLRR254U0+wBEaSxJkGSIsKzu9XQOfZi96E49q8i1KBQvB9iiE5+9XlO8z6aYQ@vger.kernel.org
X-Gm-Message-State: AB4q+uEUQB26dwqJ8PnuS17+UoRdBNYexlJ1Zqf2lXDXefV72RAbCK2x
	hUHxOPH8GFn8XOSuO6Vb8Kd1Dq8dXkCsiruttmmns6XEAvYtzya9ttW8Ixo7Kan1
X-Gm-Gg: AZFdTZdToIW6Vx3Qq33dNAfg50ZIeWxGBLCVURA4Zh96klZi439O/i+6/t9noYS1PQ2
	DnJTDxIFmBcb2lZZT18/Gk6BHdlA1sg8EhqQZgdOqqE3iQi+5RMCFzoCwgj4FY2HHdjX7IO8aMy
	8NHGiXstEI3nSiT5JW4UGMwR/xX/C6E2QR914x0eiIwpNVBgJLObHHbRz4sY9yx2e35NULpoCJI
	HeoWSxwWzEy1NxqF/z1s8DYSnvckUf5NB+eKR1qQn7ZwyD638ImdKpFZhdLRko8A7rYE5KicQIA
	ivfUmXjGtNoNae+zJge2RTjUlMNiElZNPBZLgugDaLI8mfb6qdx09QuNdniWAs7luqBvDryeejN
	lnuvpoBotWXwWm+46E5TgkkX6LMNXBsqFuD4tp1VcAxF/eJG92cQw7cUQGwZXlAI1dXHYEl3qFH
	GGUSTLTUluqbI9iStsc6VnjPGQMf3mFxRoHQQhe+TGXL/yVjYapBYWpkf7GE4ayrEFu2sdicqZ5
	1mTEsEluIviq0mqoSb3ZBKQqjMIUKNfAbcBXUg5k1TGUM3jMbxmHtA/8UR4XW4mleKmb1FkXgB1
	M/pOhJkQjHO1eRlagPJKO6rd+tBoehIXv9KpajTqoN8wjZaTeCrpI/Xjxu6wW8hSKW5eo8zh1KC
	uaeun6+qG/yTIzpCKQGAf48mysVyqb/NyR18g
X-Received: by 2002:a05:6000:1862:b0:4f1:53ab:1c66 with SMTP id ffacd0b85a97d-4f1670aeed5mr3752424f8f.1.1798371205975;
        Sun, 27 Dec 2026 03:33:25 -0800 (PST)
Received: from smtpclient.apple ([2a02:587:9814:0:e5cc:6901:e77a:a1a7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a5c3sm22051209f8f.3.2026.12.27.03.33.25
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 27 Dec 2026 03:33:25 -0800 (PST)
From: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
X-Google-Original-From: Michail Andreas Michalopoulos <Mike.michalo@gmail.com>
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.700.51.1.1\))
Subject: Re: [PATCH v5 1/2] ksmbd: do not turn the ACL mask into group
 permissions
In-Reply-To: <20261227110742.78810-1-mike.michalo@gmail.com>
Date: Sun, 27 Dec 2026 13:33:14 +0200
Cc: senozhatsky@chromium.org,
 tom@talpey.com,
 chenxiaosong@chenxiaosong.com,
 linux-cifs@vger.kernel.org,
 stable@vger.kernel.org
Content-Transfer-Encoding: 7bit
Message-Id: <75D781B0-6A52-44DC-BC02-7988748F6725@gmail.com>
References: <20261227110742.78810-1-mike.michalo@gmail.com>
To: linkinjeon@kernel.org
X-Mailer: Apple Mail (2.3864.700.51.1.1)

Hi Namjae!

Sashiko has a point on 1/2 that my commit message does not cover. It says
which checks of vfs_remove_acl() are skipped for SELinux and Smack, but
not for EVM and IMA.

For EVM there is one difference. If a file has an immutable EVM signature,
vfs_remove_acl() refuses to remove its ACL. With this patch, the ACL can
be removed if the owner, group and mode stay the same. If any of them
changes, notify_change() still refuses it.

I think this is minor. The old code already set the new ACL with
set_posix_acl(), without these hooks, and nfsd does the same. The EVM
checksum does not go stale either, as it does not cover POSIX ACLs.

This is from reading the code, I have not tested it with EVM.

On 2/2, Sashiko is right that there is a small race. For a SID with only
deny ACEs, the current mode is read before set_info_sec() takes the inode
lock, so a chmod at the same time can be lost. I can fix that in a v6, or
in a patch on top.

For EVM, I would leave the code as it is and only mention it in the commit
message if there is a v6. Please tell me which you prefer.

Best,
Michalis
