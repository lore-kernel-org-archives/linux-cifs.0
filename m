Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249394;
	b=GSyWMqTqx0utjQh6B7eJ2ktC3MuJACSgYIRh2qI+5+6vO9HqkmLLCNnm1rZ9SSN9swtp
	 kBNVBkfYZqIhGImHTbfbcxCDDlZD2xzTFPu0JoPKkGeO5FhoKSdaox3B1nCUu/wSSyQ+r
	 FB52GT/FguV4vkNtmOVyu6ebZNuvYuMDAS2/9abce1sHgxl/2SrIIvYPIJ8QKo3Iew6R0
	 w99XedpsCrPdnqEy0xQXkI39FKgtestpVj0DfZAHacmihyq/Pnv5DWMp9nZfDkfXcW2/v
	 LCLbpCuqEDvog/iKC2dTEU5Ir0h/arQIfc+NvwnMEUZnEx2XlSzLdyQnu/m3Sy60NNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249394;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=L4k+1lSK8mwPsP8lFQVo/yk7vNUqUGw719bYHfMFr4E=;
	b=GfR5+8Xk9/C0hD7UAL1qZ5FzWwcuB052Oy7c3KHqRV9R3drzkxocmnfPCjmmpOhYxMrj
	 x50bI2H18r1Ryxw1DkXjP8dQV+Q5+huo0cI5itxpk7eISKJtytZewG7XJXLJhyVNjIGTA
	 ky3iCSXX9hhCN5blYPu20vDGm/7fDlgY2a7DgXKArx21mVcQQ9VoY7Hd80GNARPOtLHXm
	 szExoHdSOamRj+Wez+J4KBYGLPa7TXTLZnEdt1KrGnhM+NDU36eYRoOhcHitMGuUt80mF
	 uruo3gZf/JNQMFhEIlLPGyvPOkvvzmY5S0WB9WmBykzfiLHLKdH+Nyl3Egi9gryk3Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=B0zQL2Yz;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E1C6606A31D
	for <linux-cifs@vger.kernel.org>; Mon, 14 Dec 2026 11:56:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E1C6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=B0zQL2Yz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=L4
	k+1lSK8mwPsP8lFQVo/yk7vNUqUGw719bYHfMFr4E=; b=B0zQL2YzQQfzQtywHm
	DbanlpBRK5samwR1bRAlnj9AATLAnabyHxOBR9UM7zVte4fBV7Yi65yItIWuZYtX
	hzcvanh0/na8c7BO2Quash5ufL8/9oDpdBq6v/QE39r9O/uud92GgqtW2pGi93oD
	L29NbgxrbZcXKYsiCCaM1jntM=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wDXH78w2R9rW0ciPw--.61926S2;
	Mon, 14 Dec 2026 19:55:29 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: linkinjeon@kernel.org,
	pc@manguebit.org
Cc: metze@samba.org,
	tom@talpey.com,
	linux-cifs@vger.kernel.org
Subject: [PATCH] smb: smbdirect: reject impossible RDMA credit requests
Date: Mon, 14 Dec 2026 11:55:28 +0000
Message-Id: <20261214115528.1001427-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wDXH78w2R9rW0ciPw--.61926S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cw48JFyxtrWDArWfCrWfXwb_yoW8Ary7pa
	909F4fKrn0vr45Wwn2vF40y3WkAFZ8Cr43Gr4UZr1jyw4rGwsIva18KF4qgay8Crn3Crya
	qr4DC3y7CrWUZaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UPWrZUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8RIlM2sf2TJZYQAA3S

smbdirect_connection_rdma_xmit() sums the credits required by the supplied
RDMA descriptors and waits until that many credits are available. If the
request exceeds rw_io.credits.max, the wait condition cannot be satisfied
while the connection remains connected.

Reject a request that exceeds the connection's entire credit pool before
entering the wait. This leaves waits for temporarily unavailable credits
unchanged.

Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested: QEMU/KVM end-to-end SMB Direct test over RXE on Linux 7.4-rc7
(0c2bc7e77f8a46125d6da37a048612fe7dd4be24). The baseline server remained
blocked on a 4,095-credit request for at least 10 seconds. The patched server
returned -EINVAL through the same SMB Direct READ path.
Related work: CVE-2026-99388 fixes a descriptor-length underflow in the same
RDMA transmit helper. This report concerns a summed credit request greater
than rw_io.credits.max, which leaves the wait condition unsatisfiable.
Reproduction material: https://gist.github.com/shaos26/6dc0e6c49116624393839c0c1f6592d2

 fs/smb/smbdirect/rw.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/smb/smbdirect/rw.c b/fs/smb/smbdirect/rw.c
index cb142c3c50b28..515c0437e0857 100644
--- a/fs/smb/smbdirect/rw.c
+++ b/fs/smb/smbdirect/rw.c
@@ -10,6 +10,10 @@
 static int smbdirect_connection_wait_for_rw_credits(struct smbdirect_socket *sc,
 						    int credits)
 {
+	/* A request larger than the entire credit pool can never progress. */
+	if (credits > sc->rw_io.credits.max)
+		return -EINVAL;
+
 	return smbdirect_socket_wait_for_credits(sc,
 						 SMBDIRECT_SOCKET_CONNECTED,
 						 -ENOTCONN,

-- 
2.34.1

