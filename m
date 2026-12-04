Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373743;
	b=wM3uaNzeBv8eBpKsjJFEk0AhPhEoWDv4o1ZiZ1KCDn0P8JmXCPl/5+z3Yglq/dP9iPgA
	 ujgjz72h0l2ihe2vx1W3y/g4g+jasHfpTGHP99fZPO8IbhO5+aH+Fk8seoMBKpWWJVfNJ
	 Jpq5WywB8/6MSSJMqAZOFhi+rKzysxBc5KB/pTxSztoT4lzsSen6TcA8VUFhjxKs4a5Bp
	 GfKuFQbEgWys0aCcBuhuNh+Jo4/A6GzZ5bfzk8PIrekPSnAbdxEpviAxEkVKEBugPJso3
	 Wp7GRZi21S6HoSKZ09BdUp5kGhE1hv8+Y80AiHcT9XBJV0QvQT0cPxBF01h1ypfSkqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373743;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=iS/sm+pikgJ+xAfO1r+JJPiitcW+JL5jVyPqWcyS74Y=;
	b=Ip1cyd1VivKLyukSqJ4zx1ykL+euqTeZnNAugdsPcpFPaXwX3xIKZ/GdELex1D1u8Dg5
	 gFHHY/4ODsZp6Ux0qffN0QWkZ8Y6laML1xC9T0K5++/ki7VF4CTZfh0fwjIkGtxDAlwrb
	 EJQtX7sStUvzXe0Rs+hJpEPtHEBeEz7sIe6o/a7FfCanMnml70etv5CLx0wA3JTGtCfnv
	 LSPegUzEYXWCf20idfcjlsSqLuHVhOJeI5PSp8Jb6vYRO3W9e0Ct3KhKxGV84q8Sum8yu
	 05VQ/HRTpw0l78ouEuJ4/uuOhJxsb/0NnmAJ+/UKmc/bThgwd4GfLvXMoUmj8mCdFFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PXozollk;
	arc=none smtp.remote-ip=95.215.58.32
Received: from mta1.migadu.com (out-32.mta1.migadu.com [95.215.58.32])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E53A606A69E
	for <linux-cifs@vger.kernel.org>; Fri,  4 Dec 2026 08:42:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E53A606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PXozollk
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=jAtPOkY6VmDXHHmrUoOwRRVGTinSgKBP8cPJU6v2Yoc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796373738; v=1; x=1796978538;
 b=PXozollkqEGzmHZpNNib3f0qKsn4RN6Do9ON1MTTjWOvLqSaCCcr8/nzwyTCebLjRpCiSnYu
 JhGiJUHyNnVfedj2GszkxkLYsRMo+gZIS1NqKd/MTlpihIffa9+fkj6c2lQhsyGiEPsOBYrcSaV
 zpSStHwIwswgDiKny2FWEpLc=
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 32f0a2bce9802041;
	Fri, 04 Dec 2026 08:42:18 +0000
X-Mizu-Trace-ID: 32f0a2bce9802041
X-Migadu-Flow: FLOW_OUT
From: Youling Tang <youling.tang@linux.dev>
To: linkinjeon@kernel.org,
	pc@manguebit.org,
	ronniesahlberg@gmail.com,
	sprasad@microsoft.com,
	tom@talpey.com,
	bharathsm@microsoft.com,
	metze@samba.org,
	chenxiaosong@chenxiaosong.com
Cc: linux-cifs@vger.kernel.org,
	Youling Tang <tangyouling@kylinos.cn>
Subject: [PATCH 0/3] fix refcount leak in smb2_async_readv() and smb2_async_writev()
Date: Fri,  4 Dec 2026 16:41:08 +0800
Message-ID: <20261204084111.1483103-1-youling.tang@linux.dev>
X-Mailer: git-send-email 2.43.0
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

From: Youling Tang <tangyouling@kylinos.cn>

Youling Tang (3):
  smb/client: factor out smb2_release_io_mr()
  smb/client: fix refcount leak in smb2_async_readv() and
    smb2_async_writev()
  smb/client: remove redundant MR release from cifs_free_subrequest()

 fs/smb/client/file.c    |  9 ---------
 fs/smb/client/smb2pdu.c | 40 ++++++++++++++++------------------------
 2 files changed, 16 insertions(+), 33 deletions(-)

-- 
2.55.0

