Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795943441;
	b=TEQtmg5bNrqPTuMjoslbjQfksBLFl9949Q/ETPH5jZj4OANR6OhGUObvZ8QRrwWiWIq7
	 jdjqA1waChXUHtZGvR73YwbyoF+hSEGlV3+hxw+hs5tNpVPqD/L27VvT4uJYPmyqPN66I
	 ldmdvzxanuNwPV3Ta58TLMzWbbSdjwm5/CdL92dYTd1E3g6yTOvp6KnOx9YLG7Ti9Cf+b
	 DZA1eJ6COudsH8INPSrogEIy4ea9zLU/YQgKoJgL1SeDSonQir9IuKDI0f9y1JB3as59i
	 Z+l1JprXxguTcLStarP6n8HB3QONxPMVWDqBUeKf8Z+j22DW8xnCCm3re6pIDuDsRzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795943441;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=s0ZgkfUsAWbmvbfXSt8dtwwCpHnzAyRwzEwl7A39qXE=;
	b=UQEM7kTRRlf07FQW/EcdmbUgPZrC8Nk+iKBrEANTUlX62JQwUZKbKgn+OmHZ9TV6gkmi
	 2cb39dt4ueOd8ehPTO6PXptZ8ifWhsqslwncF6B2XrbbGY+H0RXw089bgpPL2Z9t8GRZl
	 ZwmyFFpLAW3PY+TucFn+wcmp6GGPDIEMNLh4ginfq7A+tHxnLv7nXo9WZX+bPZ6HdM6YX
	 gb8jKjyKwvvA5WBLUarSkaxLHD8XYcUk+Zs6JHbSAhOFaL7IHicyk66Vx8Ml/W6uEPMBx
	 sUsHZMXq7VkV1rI3LWrsSymIaHD8mlqDqL9Im9mLJzx0mHcIEsoF1HhubCQHtoplEGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=cFaI9baL;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CC74606A31C;
	Sun, 29 Nov 2026 09:10:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CC74606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=cFaI9baL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=s0ZgkfUsAWbmvbfXSt8dtwwCpHnzAyRwzEwl7A39qXE=; b=cFaI9baLJ8PEmVc+GSy7A9t6dH
	MtQ/3NFEG6MnuO14+Y4m2kZL+0yDsjKqZeF61hW0urTe0HJSZ2NBbOybAQnZyYmcHcHFUpnskz2GD
	pSQd4A9iGNOrgpjEfgpUjIFnjiDajt6CNXPQZTEEKU0i8iUV+bei85BE6h3+jEw3gY/1HJAF88RCZ
	EH6JR2kS+ItYp4NsM4jtEfNldcEphBp0urXldG3T7at3cqG62PQdBmfWf0JVWe0KcOADpwTkZl558
	m/pEWT98k64zHpv5g7fL/a7E6o+sC6dJdiMNKAMJBJLvRWPMTI2bb6zFe6N2Oc2MpdSy19oaIHyyz
	+UCOhfffCIBcDBbkB0TilEmvPAkFcrXuKddl53bOeIiKcQpmHkdkaL7ay2wE/P+UbwPSnbp5mV0mj
	QD0MbnWNWSFuBtXkMJYtd9TfHSVhi0PO3KyYWlLvtg/MW3faTYW+RHvNoRDrHt0H2bMJB3/J7p4q4
	Q4Z8B2uM+PCTiX1tecvrWcS5;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xXars-00000001mke-09Ga;
	Sun, 29 Nov 2026 09:06:54 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Cc: metze@samba.org,
	stable@vger.kernel.org,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>
Subject: [PATCH v3 15/16] smb: smbdirect: use the socket argument in __SMBDIRECT_CHECK_STATUS_WARN()
Date: Sun, 29 Nov 2026 10:04:32 +0100
Message-ID: <7e3307b55332b1b1b04a4c7928bbddb193564d03.1795891083.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1795891083.git.metze@samba.org>
References: <cover.1795891083.git.metze@samba.org>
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

The log calls in __SMBDIRECT_CHECK_STATUS_WARN() used sc instead of the
macro argument __sc, so the macro only compiled for callers whose socket
variable is named sc, and with a different variable named sc in scope
it would log for the wrong socket. All callers so far use sc.

Fixes: 1adb2dab9727 ("smb: smbdirect: introduce SMBDIRECT_CHECK_STATUS_{WARN,DISCONNECT}()")
Cc: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Tom Talpey <tom@talpey.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Signed-off-by: Stefan Metzmacher <metze@samba.org>
---
 fs/smb/smbdirect/socket.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/smb/smbdirect/socket.h b/fs/smb/smbdirect/socket.h
index c669778fac4b..a0f8c6a2d57e 100644
--- a/fs/smb/smbdirect/socket.h
+++ b/fs/smb/smbdirect/socket.h
@@ -725,7 +725,7 @@ static __always_inline void smbdirect_socket_init(struct smbdirect_socket *sc)
 			__src = &(__sc)->rdma.cm_id->route.addr.src_addr; \
 			__dst = &(__sc)->rdma.cm_id->route.addr.dst_addr; \
 		} \
-		smbdirect_log_rdma_event(sc, SMBDIRECT_LOG_INFO, \
+		smbdirect_log_rdma_event(__sc, SMBDIRECT_LOG_INFO, \
 			"expected[%s] != %s first_error=%1pe local=%pISpsfc remote=%pISpsfc\n", \
 			smbdirect_socket_status_string(__expected_status), \
 			smbdirect_socket_status_string((__sc)->status), \
@@ -739,7 +739,7 @@ static __always_inline void smbdirect_socket_init(struct smbdirect_socket *sc)
 			__src = &(__sc)->rdma.cm_id->route.addr.src_addr; \
 			__dst = &(__sc)->rdma.cm_id->route.addr.dst_addr; \
 		} \
-		smbdirect_log_rdma_event(sc, SMBDIRECT_LOG_ERR, \
+		smbdirect_log_rdma_event(__sc, SMBDIRECT_LOG_ERR, \
 			"expected[%s] != %s first_error=%1pe local=%pISpsfc remote=%pISpsfc\n", \
 			smbdirect_socket_status_string(__expected_status), \
 			smbdirect_socket_status_string((__sc)->status), \
-- 
2.43.0

