Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796686809;
	b=b14j+lQB1DlISRolgHlvKCBDk4JTvKrB7bqYqABKW3cj9dxICzHjkNf5dImC/UI6qnIX
	 mewNz2kiuinxsIcGNMoq75pOYMMJq74n6vdSqcf6O6ZDgF7rulGgwxJd9ObH0ac1m1l/Y
	 6St2G1fQ9ZhJhVB5oxbmR0pycLnHrT9JgV9xslVu083LupAA844FP0Qvf66XAs/Iqe84g
	 qTN0DYXUjG/s9JDT0ZyJjgMq8EEnAOKekmnhVUYSHrxrzQcCI3uACRDNa+E6yN+ijyDUh
	 KmrEzmuESvOKNzJqBYQglIGtxGcv8KXx/yoBmGVQspZMIyDarADJqiT95p2wKYNoK0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796686809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=shR1WDWchNzLZ719UC6S/ElGBorFie4OjyRstJzoPaM=;
	b=AKH7432sWb9PhN8bdsaFDhkNHAQ/UiEjEpvL2QfC+zWi78CZMn23NVhSrRpPuKsQGHtO
	 bd/bAw7lUELxgeKX0RY/I8lGO+hLAqcNY+d5Uk/5zGysAZxK9MH5xYvUP3UTvFT8P1WvW
	 OVoAUbRw7FDboKDI+1ZxCP6heaI+yXPznZnOLrn23s/sZ+YrzEvefoKKNnasaaCfO8r0f
	 1djl3e8xFL8QzxE7K4zNQrZp0oSLcE+oRTzMEQ2qMrj0ur5huuUJveQSd5E4dZgxe6dZw
	 PrzhToB9sGo8cVZuT9+9CvEh3v+YBmVLfDWRPz/N9BiCMWyS31dZc5QWsroqAgTaPBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xdKEqHND;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DF08606A31D
	for <linux-cifs@vger.kernel.org>; Mon,  7 Dec 2026 23:40:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DF08606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xdKEqHND
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c50aaad19fbso476053766b.0
        for <linux-cifs@vger.kernel.org>; Mon, 07 Dec 2026 15:40:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796686807; x=1797291607; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=shR1WDWchNzLZ719UC6S/ElGBorFie4OjyRstJzoPaM=;
        b=xdKEqHNDMH+maFvZjyMXoRBcRdhifJYOHeaFSO+g18sKGR3h3kAyV7BR9HDScNRaCx
         XM2UQMoqyGnYkgZewI7Po90SAUAEaoiDdJeLkAQtfLEjBb3ktNvSaePrTztlU3/qmilS
         Ov380ia3pY3q+kz6iveVMVCCggXoNTQcqsJXngKH6D0KROgS9ykVhyH/9MOCmtQ0NOrc
         g8QvLUPLEfeTlDzYb+MsPoUye1gf1VdW3Wj9qgulUffGUcxcSCfO5AqNEl8B5w6nZUyK
         To04b9eGClqzOGOTO9GWdmnD7K83QJNu4weSZrbUE6mJgp2CkPLadBESJYJE0iNa4Yr0
         K1BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796686807; x=1797291607;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=shR1WDWchNzLZ719UC6S/ElGBorFie4OjyRstJzoPaM=;
        b=JsM/1ogkV9719/g3amWwhl8LMyx567iT7KGScgaPwzryqyYFgd7JlZVobm5uHZtBP5
         tLEm843dwdvMA2wmUaa3AGzFmJ2C6awLYj3O4rb8dgQFOQofE7rXBHTs43L+xsQ4ImLj
         NuTdbEswOT8C0m0eWfCZp+AlxgqeDzPR2+YV8817kDUfXn5bMn+1ENwCdwU6LPHnojD4
         5T/v/qnT0kpNMT/vavX4Jz3ItLRZqmPLE1npl2W0cpBI7/Y2gza1k+/lAslCLW0nd0VI
         JSk99C8Xwnm1ReJUA8d2iijkPe+2rxiDVgj5QCUoUvFehNSVbF2B8MR6yG3K0tC+JEWl
         lFYw==
X-Forwarded-Encrypted: i=1; AL+hErHXy9rr+/mccXeZi6ElRaJuLTDhoC/XwVAMnw9IWlA+LRvBFAaJ4MJVOqgVsKqpkcpKlYIUZPmIkw9C@vger.kernel.org
X-Gm-Message-State: APuU4Z+3mPowiog3ZOfqgBMcHHxF9EmSyyYeBb0Js5I4+rIF0Q+TenqP
	At6JPfRl2h/s8MbAcE96SE2nEhEeETRESIkNWk9fJksK/k4vJrrbYNFZ
X-Gm-Gg: AZFdTZfNyHkTuaQhaSUiV9dCY/W3bfIIbsaGCoOd12+B1hEeuhOHvDP0wO/n/eBnTU1
	m6TKUsopq9mmQ4wyvIgph46RbDB43gbY8TyVTaXHmLLClNPRA0WTtvinlauKMUnZwbK4Cs6tHcS
	uNxZFPXp84XSAh8u8Rw8dLmjegxjXi79qlegwdNtfzlm4vNZvJMHnTipsejeLXqmipRjx/oDFzw
	1BmCLGKj7S5apRji9xOxuBId3ltu4oF49Nx5Dn8jqfFd7HyMPcbQFWg29eW9YiBjSMKPLnWhBDZ
	u2e3kdqvJROl3XAII/f8IS6NZa7MBhpiYFjv18CYVy/WFd0IedL/Rtk8eBSLbOSunTJvnEboyYk
	lbLwQrzRwvf0L3sGREIzKb5agBXtHdeuZ/EJ36VjyUm3/f7OMqjSJ93lSdIM1tEnI9Ke5RRdavc
	2Of3cIPglwe3UldZiTcWJJjbFyoLDmEdghWggpcJVvocckWzFBF5PV83h7QyAorqYQIuTsW7C44
	LWB2trn2qUiDGrbJ11XB4A7Uu2Hsov6sFLP6PeNDkVZaOUZrJuo5/zJH8Ob0KSf/FWvsHzHSJti
	J6JnqO3TpswhjRbC8rGHDrn97HECuqKHNhxUs+vujFlnQFnpGPuFqxq17tqtDA8Jzcpr/04AHKj
	jcZ+fb4RXd9mBBfg3eKtID5fv+8Y8SgU82ce+K/s1Xtn1OQLneCOcc3+EuQTs
X-Received: by 2002:a17:907:3cca:b0:c51:3cb6:5b11 with SMTP id a640c23a62f3a-c52625e3e32mr800272866b.49.1796686806702;
        Mon, 07 Dec 2026 15:40:06 -0800 (PST)
Received: from localhost.localdomain (ip-80-113-117-72.ip.prioritytelecom.net. [80.113.117.72])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b825csm467171666b.43.2026.12.07.15.40.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 15:40:05 -0800 (PST)
From: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
To: icb@fastmail.org
Cc: linkinjeon@kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	gael.blivet@gmail.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v4] ksmbd: delete only the stream whose handle has delete-on-close
Date: Tue,  8 Dec 2026 00:40:03 +0100
Message-ID: <20261207234003.5659-1-mike.michalo@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207170958.3058447-1-icb@fastmail.org>
References: <20261207170958.3058447-1-icb@fastmail.org>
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

Hi Ian,

I tested v4 on ksmbd-for-next 5144810f9d77, built with KASAN,
PROVE_LOCKING and DEBUG_LIST and run in a QEMU VM. The share was on
ext4 with streams_xattr, with two users.

A small reproducer covered three cases:
- a delete-on-close open of one stream, while a handle of another
  stream of the same file closes first
- FileDispositionInformation on a stream that has a second handle
  open
- a delete-on-close open of a stream by a user who cannot write the
  file, while the owner closes a handle of another stream

Without the patch, all three cases fail. With v4, only the marked
stream is removed, at its last close. The other handle reports
DeletePending, a new open gets STATUS_DELETE_PENDING, and the second
user gets STATUS_ACCESS_DENIED. NumberOfLinks stays 1 on both
handles.

smbtorture smb2.streams and smb2.delete-on-close-perms give the same
results with and without v4. KASAN and lockdep reported nothing.

Tested-by: Michail Andreas Michalopoulos <mike.michalo@gmail.com>

One issue not caused by this patch, but in the same area: the stream
branch of smb2_rename() writes the target xattr with flags 0, without
m_stream_lock and without looking at m_streams. So:
- a rename onto an existing stream succeeds without ReplaceIfExists,
  and also onto a non-empty stream with it. smbtorture expects
  STATUS_OBJECT_NAME_COLLISION and STATUS_INVALID_PARAMETER.
- the source stream is never removed, so the rename is a copy.
- it can overwrite a stream that is marked for deletion and still has
  handles. With v4, that rename still succeeds, and the renamed data
  is removed when the target's last handle closes. The data survives
  only because the source is not removed, so a fix that only removes
  the source would turn this into data loss.

smbtorture's checks for the first point only run with
torture:samba4=false, and against ksmbd the test stops before
reaching them, with and without v4. That may be why it went
unnoticed.

I can send a fix on top of v4 that does the rename under
m_stream_lock, or you can fold it into your series if you prefer.
Let me know which works better.

A minor point on v4: ksmbd_vfs_may_remove_stream() follows
xattr_permission() and may_write_xattr(), but not
security_inode_removexattr(). An LSM that denies the removal still
fails only at close. That may be fine to leave as is.

Thanks,

Michail
