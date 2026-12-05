Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796503152;
	b=Kfd6UcJThwwB4UAfx8UudvwB1jD+WHAC9hisYqWQUrS8miDT0squgftORLrknOVbRYSm
	 uKuiug9Yx5PvNmaQAg6PbXptLlU3nsMGN8BARbb60QLRgOFYBNnSdydpjTAWBIJvHx+M/
	 kFWDja7p6GFeNDNlZfzWEZStPl0OjVywvGGOa9vi9wMBWJ1Cly9gDUrE2Vb08T4JXQ4gy
	 IoqPGLD27kbwRont4wPwep8syEfp6BRha/SRVth6ojt8Kr94dk0TywKr/NTDdJen4dAI1
	 mVHzaTZ2M9BNbP/KZgDr8Z605cDED4HqYJ9UR2Q5BXjjMCRmJBNcSZZ5jHfv1F2DCzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796503152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=CCtlNdWWKmngOpvmokpCx9Y7THyIemiJu30xTLn7sSg=;
	b=QAWKs7PY9h+d3LBZhew2O35C5P1hkqaZj5aSFwc7nwsMsAQRPDvWtgSoItIANBhGLNeS
	 P3VlO0T69FpDjhRZx3D9MTEzY1+A3XqYCujayP09NFdvZySkg/ChLGd8uUtdvwjF5X+1s
	 nkN8e5UQSfe+w2YYR4tDaqdm7tdL9nUTLp2CB5Rr2FFkxeqS/vvcE4TSTC5Bp3dvTqExq
	 ww7VQd/QH6NspqsR/RFMezxQTWC60HK53EkYLDs2/OsNLwO3aUXvMYMlZqE/Qke4kHGhO
	 sb6d6y8M11DXwiZVSvzyolHlCmSq7zAX54zoJcMvDffFbe4za7xsR6plCNQgaNShyNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yDX37Jn5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9024A606A32F
	for <linux-cifs@vger.kernel.org>; Sat,  5 Dec 2026 20:39:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9024A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yDX37Jn5
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b51389f58cso20657247b3.3
        for <linux-cifs@vger.kernel.org>; Sat, 05 Dec 2026 12:39:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796503151; cv=none;
        d=google.com; s=arc-20260327;
        b=WvWT+T06Fd1mUFMjZOJk4cVlmFexACwRjOIxwqzaz9/l1m7aFdRDNitkHgquo/6Ija
         qIsgFKEjH9BFTNLoy2qJIsiAEi8TSJh4H2++9OCrpNr7hjJhB/82UxT0Iex7HCXq15Aw
         ecVYM0wZc/kyLkf9s15nsO+7QExDOb24YX9TTtfZiYjsvMJrtENpBZhugtA2yZuuHKMG
         JTrR6vVnXUACFQQoqX84MJcTyuZvVgPIjOOwVKzQQtU3k9HMIRGueuHTr7WM/gUh91+8
         J3GUBmOPAZiWbE5ZCMk8+QUO7fK7R8HH8TgB5sdvNn9rtcD1adeAFUz8wYJxQkTRy3wX
         ghrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=CCtlNdWWKmngOpvmokpCx9Y7THyIemiJu30xTLn7sSg=;
        fh=qhGzZKYupLQogtD4xEFjdRagNJ+UgdI3elrtEm0iEsw=;
        b=NKO0rmhDGp4Y8W3r0PTMhwWtkYtqjTw5bFLglWX4vz6Qwl7R8edbAdbJTUn5+Ud9DB
         kje2OZ5BtoR3Juuul4cqKYFXC9WcDSxVLYsswPNq8wn4ZJxWA52g1zQrNdOWMzU/yd9t
         OkStgGCElCfKhroZ4hhrP0BDeCsa+1X1Cpk/6dy92pluO+mdz/isXn5gQJaVjJQxzcVA
         bcgz9DzK96MpMf+SnkGGupVEse1Tar7GpQYWA1a1oIvmt1/LsW2eR1TmekxfwOgBTXaH
         6WueUewQ9oWMK4x0MB1wSaOszDo5pxV3M1isuIMn6Ql0XE4L1k6yk8Fp/UdEK3X2JRu7
         jxzA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796503151; x=1797107951; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CCtlNdWWKmngOpvmokpCx9Y7THyIemiJu30xTLn7sSg=;
        b=yDX37Jn5NS271dQsYRuhHiV02vPla3Mtu5BjX7SLK7vmKphTcvA1UlryAY+VIEARyr
         F4DJEitt3pqZ0duYTMuVgqYk1N0l6mL1UcRDq48+fHapqFIKxrYm65aBRH3b/QvEGzGV
         5aJXMxZ6fZ/nHQTNqlGcGBIOJzSObeWg1hORx55tt4b+UBX7nUrM8cSedXuLKnn3Vwi/
         qIzomoutOTlR85tACGa6oN8C0i7uxg9faCUPws5OWUJXjQs6aKa255wXaFJwUhM3rwxU
         +V59odJoQqQv2f1Bf7ClLMlHCuoo05v2TLcX4KGj2Hi2d8o54TwiorsJ6SlXVtgc/YMf
         gn7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796503151; x=1797107951;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CCtlNdWWKmngOpvmokpCx9Y7THyIemiJu30xTLn7sSg=;
        b=YiWxhrrPP/kumXCoEZBtrMgY7RXcmklg2d1v5NizdlR6dCdnLgmLE2XUSA9ePfePVe
         wxEErx4w9Zeztlt2V+7z5hhDBbzRoTOIZCZLIkPMUwIDU+dgW4ZQ9Y1ZEjqaQJkXmf8E
         vxGGzoCm0IAIcNICkyevKxcFoS1EKLl3Pujf/FUO9K1Ze5Zs2Lm7FY8VguTvASvd3imG
         3pbiawk5QkQtbTNSdFJHUcGg9JkR6xivuFFcXDXKfGEOmKQRxoNy5mkdau5uOLafFxbZ
         MumUnJf88Q/JTL1LP/dbsQqtWbmqXDIviy4DHLxgWG6lFtvghnj4M9lMrZGLhH8wc0PQ
         6ECw==
X-Gm-Message-State: AB4q+uH1QB5aqDwwPVztShstXXjGXYp73F9EZoMOtU4Z6PLqk5WaNCln
	O1KbIbvG9FfW34T5Adsa8mXJWhzYNmppQSuXpA8cVk1u5JWIaAlqBCJU+uE2ILdbNc1ir+JXwfn
	KC6LJab/dN9VneSv4HaEjV7+PhahI2+ARdU8nZME=
X-Gm-Gg: AZFdTZcaUfEdsqPmcPGBBt0mIfAGk5aB3kg6kgUR/3LYRXAesLTeXirlybv4Ewi0ONS
	fT510K7iZodPWFKFHWRzSDSpRaIgykrT56ExxKDHCGMhQOzB8RVCuuFOim7s2DbW+xejdirKr4Z
	Z1gg/FoB4+A+KZgbDVBjtzwVkcBlOuWT5fUDn5DDGz1CqW0ljuwRclQKqzyAWu4inSfQEGEi/wc
	Cm6sYnXW5EuIWPyCU0YPMTKEPZ1zlGRFDNVLWGGzkC5uxaHk92gOy/Kl5Jb1PzBJeDC4K7NVmSQ
	uDIkqC3epjXam+LBwPEFRokFQXELIDgEXE4wGEv1uSac1Qg+hVWrYEhCy6GCylf6AxBXR52KY5b
	+KsJBEkCNbGEiPvAJ6omGkTX7BrSzWd2Defo=
X-Received: by 2002:a05:690c:60c1:b0:8b4:d516:f855 with SMTP id
 00721157ae682-8b66064f1camr24718607b3.26.1796503151571; Sat, 05 Dec 2026
 12:39:11 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Roman Rus <rus.roman@gmail.com>
Date: Sat, 5 Dec 2026 15:39:00 -0500
X-Gm-Features: Aa3M54o3qELVCzGVJbVFwiBDAevXyHHujgwBXSDtA2R_-kSQtKJjOzD7mT30Kgw
Message-ID: <CABJonzZYerAPD02qvdDUh+RJBYeL7ps9M6p+cBRcC_F671auYw@mail.gmail.com>
Subject: [REGRESSION] CIFS buffered write returns EFAULT under memcg pressure:
 6.9 works, 6.10 fails
To: linux-cifs@vger.kernel.org
Cc: netfs@lists.linux.dev, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hello,

CIFS buffered writes return EFAULT under memory-cgroup pressure. An
isolated two-VM reproducer passes on 6.9 and fails on 6.10. It also fails
on 7.4-rc5, the latest published mainline as of 2026-12-05. Is this known,
or would a bisect or further tracing be most useful?

Client results (Ubuntu mainline packaged builds):

  6.9.0-060900-generic:    PASS, 10 GiB, fsync and SHA-256 verified
  6.10.0-061000-generic:   EFAULT after 4,505,731,072 bytes; repeated
  7.4.0-070400rc5-generic: EFAULT after 4,598,005,760 bytes

The separate Samba server stays on 6.1.0-54-cloud-amd64; its boot ID,
Samba PID and configuration stayed unchanged during each comparison.
Failing clients had kernel taint zero and no OOM events/kills. A return
probe captured this on both 6.10 and 7.4-rc5:

  netfs_buffered_write_iter_locked <- netfs_perform_write: ret=-14

Reproducer:

* Debian 12 client VM: 16 GiB RAM, 4 GiB swap; copying service has
  MemoryMax=4G, MemorySwapMax=4G. Dirty ratios: 80/10.
* Separate Debian 12 server VM: 4 GiB RAM, Samba 4.17.12, XFS target
  throttled to 40 MB/s; dirty_bytes=134217728,
  dirty_background_bytes=33554432. No Samba memory cap.
* SMB mount: vers=3.0,cache=strict,rsize=4194304,wsize=4194304.
  Samba: aio read size=0, aio write size=0, smb2 max credits=256.
* Copy an actual 10 GiB ext4 source file using Python 3.11 and a 1 MiB
  anonymous mmap buffer. Source reads use O_DIRECT; destination writes
  are buffered. Handle short writes, then fsync and verify SHA-256.

  systemd-run --unit=cifs-repro --wait --pipe --collect \
    -p MemoryMax=4G -p MemorySwapMax=4G \
    python3 -u /root/cifs-repro/copy-repro-validate.py direct

After failure and close/drain, the still-mapped user buffer was readable
and matched its source chunk. This does not establish its residency at
the failing write. The 7.4-rc5 run took 110.2 seconds including drain and
validation, used about 5 MiB of swap, and left the server healthy.

Originally observed in LXC copying to a slow SMB disk: 6.8.12-43-pve
passed; 6.14.11-9-pve and 7.0.14-24/-25-pve failed. The isolated test
requires neither LXC nor that disk. cache=none and locking the application
buffer allowed full copies in the original setup.

The version boundary aligns with 3ee1a1fc3981 ("cifs: Cut over to using
netfslib"), but this is not a same-config source bisect and the commit
is not a confirmed culprit. Relevant CIFS/netfs, swap, memcg and LRU
config options match between the 6.9 and 6.10 builds.

Reproducer/setup scripts, full kernel configs, result logs and traces are
available on request. The reproducer reports failure in its RESULT JSON;
its process exits zero even when the copy fails.

Please feel free to contact me for any additional test data or details on how
to reproduce it.


Regards,
Roman
