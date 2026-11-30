Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036332;
	b=SacxkYBZSKqbpAgspuvWdFAkD/0rteeI8ShOQSdpPEsIanZ4igdHL+PCyt/QEm9MhO0N
	 +dYAGwSzryaQHadFh0PwtBn4Oi1uK4MD+XsgWaU7dkl/N36NgWPcidxllCfSw1XkuKCV1
	 kEnSP5fdtNUzZwy0IGXExlDl7iqNBEr5v8mVgmRVD5I2NzTkFhaMxfeWV0MA31662798T
	 Pe2g4i3NBsX5JXHGspmAn4D7V1rgUXbbeArjJ6iJScCk9VNxGDMVvyacMPL35RQZX4d6x
	 rzEgF8qytXzvX6Gvp3mtj/yFw1UhQu1KaTCRwENwnM2B6Jrsnhmm3OgFXjnUptBJm4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036332;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mnOh4EOD7Ldld33F2TQRJD2a+8CJ0ROVFQprFb21AeY=;
	b=wnuNo8FPuzdHVRLoB9WgpAQANjn6TBpM8E1SscTGdPRvWxexFLrCOs8WjEgs4SdK3wn5
	 W6H0TeNdHL3hutQFCYnteHyuCE9i5y6jOkzVyeHAPGKIayKXPWEGjEGvNstmC5+9eFJCY
	 byXFcQICDL2vpWhDFXdBkVhyng9wmhotfaXL8Fx9DGQyh0nMq50XRivejJkwF55Kfa5Z+
	 3nBYRsb/vbADQSRPTiz+AyObFuQWtjQrvxdEY8r9BJDkzHYQ+gX9FKmLuCsHIIAQnvoA6
	 o2YQCCIO5bZle8FIYBILmsn132ILyvPSTw1V0SWBe9dU1ozIOVgbxQNpBwJttLRCFzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=B+w98xpB;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0592E606A327;
	Mon, 30 Nov 2026 10:58:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0592E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=B+w98xpB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=mnOh4EOD7Ldld33F2TQRJD2a+8CJ0ROVFQprFb21AeY=; b=B+w98xpBM2PLxVz+qbJseRVAnk
	7o7NNA8xVyhcAkwKcjKpXKmr43XfaN0twd/hy/Q+Ch1z9fvpRVDLTcTvJb8DT+RUDv3g8MxzCn+4j
	AiHbNS3uLai1St/2wRm3mKyHdJ0WkcDmly6tcCOLCUfkSEjP6QPmLwG0YwmNOSRC/LtzxSQBNarvF
	huCKhdDsazrGSnE9Qah1yA7pKUkcoP1BVj47DJXyDGQRFljG1fHNQuCpfnB7hMc31mH/3xqAOxhjb
	QM8bs8F2uvEWIcAQRFBpBimqn3qRfESENKcs1XHTIdvxobLd2oF56uzcCNgiv0Q2xWF6wZVuBf0SF
	UBvRe9jn/XxVEri13N6VdGPXB262quy+cbrT0FNOeC6YY+MF1oyqcy3XDiC1/CxbzSBYNEVXwDDUP
	xPyKbZP8Jyvxmi9DiRf5GDHxoGojSSION6y4oS4tfd6c/Gsv0mDPUVTQ8OGGfwBmN0zYS7Hl0glGb
	XetjyervLorH+tlPyYt18bC2;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xXz5o-000000026Ok-3Tzk;
	Mon, 30 Nov 2026 10:58:45 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Cc: metze@samba.org,
	stable@vger.kernel.org,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>
Subject: [PATCH v4 15/19] smb: smbdirect: use the socket argument in __SMBDIRECT_CHECK_STATUS_WARN()
Date: Mon, 30 Nov 2026 11:56:02 +0100
Message-ID: <2ccd173b6bc8331696325db1e88c81467263ac1c.1796036054.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796036054.git.metze@samba.org>
References: <cover.1796036054.git.metze@samba.org>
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

