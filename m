Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196302;
	b=qblP9L37jCm4bHtNP00MWLtPTarbCF0JbdiiaURHswGVveFFYVKtIRaXP6lcrnrEe/2L
	 fIgI8mmanUvf3fzr6SXgpvm2/PoQeAn+EiJJwRznc3/iJf0PPpCnqe35m/CXmerLY7Sqr
	 XByDZj29Zo44uLfq6WKy6PDgRTt1C1PZ3RO5kInhLO9RQV18JNQeDa9kZPy0dxmMrrwf1
	 1UnLmMpEOHKikvyB+aQp0jhuYe6qVhL9/cv76NRbnRFk22b3eoRu+gvBzd7cg9M5W/9nP
	 g6f3i5BCIiNdrb6eHUVa0Y9jB7C+x0hJOtg0hMfjyignmvW8etvmdNmoykVBefeoTcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=hXdyUDOcu+IzLBu1NwuKSC0JU+7ij3KFVutRE9olPXM=;
	b=QzS8RatShRtHhRrpUjD+Hez356YyzcCBGpXffpraFeWECODgwe+SlGfSllRyoSB76uzI
	 zWVgEI0ALuI52g0nwsJhWLqUIVL4/aBP1UlBcgbGn2PpB0XZhmPngC0kiFBXyHxQ4EXMJ
	 ISAEH9koRhBe4DI8hN6VQxxUxC3Bw10NgSmKWhUXz933gzgybSP5c4OFGI97L8PkWXDqz
	 NMVjsJFgByQBQPFEVkYlH8d4hdcDGlM+9jvmQvX88idJryvfIVJVQQTwceypDXZfZN8TX
	 5I5B6SLLYFQ3GcWDbxsOeM+zYKwvzuijMr58J1M8VtOBogQ16l6E0s2kSGjjbKZtCVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FcMnywwX;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFB17606A69F
	for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 21:11:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFB17606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FcMnywwX
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-9497a167a6aso267273085a.1
        for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 13:11:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797196301; x=1797801101; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hXdyUDOcu+IzLBu1NwuKSC0JU+7ij3KFVutRE9olPXM=;
        b=FcMnywwX5vLLqvkxHoHUx1/5ixEfiXZ+71FmegeQvzMKzQ4ut0Dewpp5X8YSQ5GojR
         xASBI85QjJH59Gm1MZd3Ucms5feGQLrJ9g6rdJzjEdpzHkcjQDebMTdXOQmDE2eyMVrJ
         QEfMscJPtijY/hHWRMDlkubm5Tj7Nt8PLGV2Lb19bqGV1WQDy3Xxh/H86+8F8I2jLtbP
         YDxZQvuzmbM/Obstja+ZcyCGxhHGAXftqhH6LsoCBaUmziyjptMiMEWWrKZ97oL1or7L
         qY2TDFUeY59JtIOxkkujafOn+PCt4cwVzuDqOiVjP/ofg8sL3KmhB9tD6bORsUHDFM/q
         s7MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797196301; x=1797801101;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hXdyUDOcu+IzLBu1NwuKSC0JU+7ij3KFVutRE9olPXM=;
        b=HLTLqOGq+aiR20kbk/VN5p+vh1D38pbzstGGnBVgQHMiupgs1SlXAktKyyhas6FciS
         ficq2tQa8ayJC93leV/E1qZ1rmcGEMZOz2jZ9h+q1e7hz3yLE0UXXn+oBUG7PzLU/4Th
         IR7zXHOGke3+fw9RNAF0N6qY7C2OlSuP6Bk9fqczH+oL5xRfqI9htpYrtIbLNEIrOqKG
         Xve+irEGGELhx9tNZPQ8IeVIbToYUM+lsTXoQreh1VDq0L7mue4Y8g7G3rncr7UjBC6Z
         KOfBPouBlVLqLaptQ3V2yyYNhs7TGwsOq4XLRizpT5Xd9kzszOA9lQRINT1jEPlHwN7F
         i7fA==
X-Forwarded-Encrypted: i=1; AL+hErFfW7WNO1ilMyqWGOChnOaB+6MCi9N2OUHd78UvILMpF20CJBhmIcTPfeV4XurmGkJXeEhd/cL2G3gP@vger.kernel.org
X-Gm-Message-State: APuU4Z/NfHFNCLWuc10C6LiqzkNcq8sicC+2E+CF4XTwc5Nb4lyfIyoe
	lwVLyzT7MEt8g/5sG/ADDupsYj53YhcD/8gIOIpMVyuz8nSVUVogny+4
X-Gm-Gg: AZFdTZeXAy9RfPt+5j8haC96Y/VLQk9eo3DMOrNkvSnf6KWqvMcP5ndfEYB20WcyBm+
	lhVB+z8z+Si/rLQYipO0EaBiZV3x3LQo2krUCdPh+xqH6VD/aLHoBv2vV+j8zZaQE25I9oSkR+8
	CjTHdC5QJ0atIZVoVEyLA3Mk7iQB1miGUOQXhYZDuoolFtxHE4iV0xW47sMx3u3hs6Iy3a9eN+Q
	s051fojusRP52bUeu8Jk5GN/xOvNmAveuqR2cgRkQgGXBtiRAxs6paDzF2XVOFFkfbVOAn8HBr5
	agDWXe5dlz7PsRQ0VJEam0wSb33lbHBBk7alziK3OZlrbB/Kcd3dZ7mLfatvX8U+VwZ5IHVc+yq
	wUQuX/9f4MdxpTKPwEvpjirE0DzHHvj0LFKJoMda6J2ktX4SKUEF28ilNZ6M0BYnA8uaiIowXsH
	lhgOUrhfeVHGdRMLqfkRlK//2D/Gwxu1WGzNp4CnrU3by/pgd0bk4ZzlLGnlWAExAoK5Cjh0dVB
	Oll7Zg4P95ZBhQ6or8I2RxnQ0wcByvN+PicI2/ujQk+wj0WuLKtfBZhvd9A4fya7/aFMMqXxEOP
	fD+9OdCrC/Aa13yMGNPd+ONWmkZMDA1PkL0=
X-Received: by 2002:a05:620a:46a1:b0:949:6c43:5381 with SMTP id af79cd13be357-94af86ad442mr1040330385a.1.1797196300710;
        Sun, 13 Dec 2026 13:11:40 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id af79cd13be357-94c2e4c0922sm232158785a.29.2026.12.13.13.11.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 13:11:40 -0800 (PST)
From: "Peter Graham" <petegeeg@gmail.com>
To: "Paulo Alcantara" <pc@manguebit.org>,
 "Namjae Jeon" <linkinjeon@kernel.org>
Cc: "Ronnie Sahlberg" <ronniesahlberg@gmail.com>,
 "Shyam Prasad N" <sprasad@microsoft.com>, "Tom Talpey" <tom@talpey.com>,
 "Bharath SM" <bharathsm@microsoft.com>, <linux-cifs@vger.kernel.org>,
 <stable@vger.kernel.org>
Subject: [PATCH v2 0/3] smb: client: fix lost mmap writes on close and stale splice reads
Date: Sun, 13 Dec 2026 16:08:26 -0500
Message-ID: <20261213210826.8512c0d642c0a504@gmail.com>
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dirty MAP_SHARED pages on a cifs mount can be lost when the writable
file is closed before they are written back: later writeback finds no
writable handle and fails with -EBADF. On strict-cache mounts, splice(2)
without a read lease or oplock returns stale data or stops at a stale
size, and under forcemandatorylock it ignores other owners' byte-range
locks; on SMB2.1+ forcemandatorylock also drops a granted batch oplock
to no caching. Patch 1 flushes on close, patch 2 fixes the oplock
check, and patch 3 adds a strict splice_read.

This replaces v1 [1], which should not be applied. Three known problems
remain unfixed: the page cache can still go stale when another client
changes a file and this client then opens it, reconnects or loses its
lease; the pending invalidation is not ordered by a memory barrier
against publishing a new oplock level; and byte-range locks are not
handled correctly across a disconnect. 51 cases in our tests still fail
from these.

Tested on arm64 against ksmbd, with and without leases, with lockdep
enabled. A minimal reproducer is available privately to maintainers on
request.

Found, written, and tested with AI assistance.

[1] https://lore.kernel.org/linux-cifs/20261213022640.22ab5b4477977644@gmail.com/

Peter Graham (3):
  smb: client: flush dirty pages on writable handle release
  smb: client: do not treat batch oplock or NOCHANGE as read-only
  smb: client: check read caching and mandatory locks in strict
    splice_read

 fs/smb/client/cifsfs.c  |  4 ++--
 fs/smb/client/cifsfs.h  |  3 +++
 fs/smb/client/file.c    | 50 +++++++++++++++++++++++++++++++++++++++++
 fs/smb/client/smb2ops.c |  5 +++++
 4 files changed, 60 insertions(+), 2 deletions(-)

-- 
2.53.0
