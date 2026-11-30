Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796077889;
	b=W8343lR9kOWChlw5qPJWnsigsBdz9QkPIWpD8eBUGkZwJaNs+GViti3iXkbefM6zMVvq
	 rUdxWjobFSacmvBhkz+G9NNwPnz+yoKCK7H9nmNok8F7st7OKZAe1xV7/AqlfMTTMRYX9
	 IX4Ojf9d5tDMmY3ZkiAd46yYA/p3x4KCC5qzhcxjtXAhAmaEJ/EnOLtUR/JVJFZsVrknW
	 ALZjXqK5HavQizVmTK2ZiaCjAdEqhtBNvlDoU8mZ8Vggrhmd66SLT0w1NN7C2vLZJPAdj
	 veiYkofl2ZERPCWZuQbTtM+1vK4E3wtiNnYE8tG3v0waS+p4Q/6qiqsE5h1DJ61Ee9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796077889;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mnOh4EOD7Ldld33F2TQRJD2a+8CJ0ROVFQprFb21AeY=;
	b=xpLXYlKX7c7WtLGQq5kpjirOvjIHGr5ZCj+tGvGoCGj3JFku/6W4/iwA2BSsDTj3bVWi
	 URFG9MQyIndKQuQXCMMIveYtzKD9JocD1D9trLbx5du8kAWot7gV1wH68RF03FGCeSEtt
	 xFjR58ircGZqRMl1riZRLPFSC5K6fdoEngTd5PIUQXC1gTTZS/bGSURnJ4oYILBPaSZj/
	 if4Y8Gjs6dWVO8jyMG/PXtRJjKDsbINTre+85nSEWrLV6u9angmw50fnC/NZSM1S9q+K7
	 GRUlB/nz0o+48qTQ/eiKlEWkEYOakJm+7TrtrpqIg+2xyO8cX9nmq040y10KZMVwcJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=ctuMZnsb;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8D31606A31A;
	Mon, 30 Nov 2026 22:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8D31606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=ctuMZnsb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=mnOh4EOD7Ldld33F2TQRJD2a+8CJ0ROVFQprFb21AeY=; b=ctuMZnsbKfVROz+3UsSkCfyBwI
	c5abbXDQ9aV7kHUf5GOW+TdOumhfcK5OIXigZZvFpH1ac0TrnfZs4mGqM345djDEo3LO9z03oo5xx
	fwe55+Pu7OWq85yl8F0ouJooI3Ck7cNzQdntoN9t1QfnXPR9Z6KlGTg0ioOg23Ek5mGlEW00gZY2t
	lhlZpGWkCTDvhZVWxJUoiedwAN5coCEQ6Jer2DRJ6OSBTTQBEfitlR6MRpMwejFxgwAIMp+0KW296
	fi81Zis/+nawn4c0gwrVnRxY1DtBAKF581sIlQz/wI/vvN0q38pE6s1slQ8yxfnaXLpnThk2hueS9
	3h8YoOjlJ4DhlqAMOnQbqYItJXJQk0EZxmOAzIsVFhaBQ0y3Un3bcfjf4vjlIcZDcyTW4UQAty5l7
	HADT8TP8JgXonuJfCZiLQd2RIdjm6J1quccMWkYvaTTjJc1wu/LzhtHv+bwIGQD9hv1drAQ+azwQs
	Sfw43bw3i731+SNm7MigvX+8;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xY9u7-000000006Xz-1hGd;
	Mon, 30 Nov 2026 22:31:24 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Cc: metze@samba.org,
	stable@vger.kernel.org,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>
Subject: [PATCH v5 15/20] smb: smbdirect: use the socket argument in __SMBDIRECT_CHECK_STATUS_WARN()
Date: Mon, 30 Nov 2026 23:29:12 +0100
Message-ID: <317fc6742296d09b1f569c2197ed1abd7ad68982.1796077472.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796077472.git.metze@samba.org>
References: <cover.1796077472.git.metze@samba.org>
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

Fixes: 2de35d992ba1 ("smb: smbdirect: add some logging to SMBDIRECT_CHECK_STATUS_{WARN,DISCONNECT}()")
Cc: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Tom Talpey <tom@talpey.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Reviewed-by: Paulo Alcantara <pc@manguebit.org>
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

