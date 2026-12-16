Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454649;
	b=M/G5f8kxlkatAzZJxBc0+pcNVf/sLtFCXCtlHX3aYWGF69Px1UG3sGnB6lNrIPxShX/C
	 gHxJtJDaDbGgb+zbu7MrPLu5FeRuNGWcGQovAOykLC9cFoiICkqCUDsmsLe6EBKZFVNoV
	 eaVb9UQIctHUiTnRnYvdLBBwM6xStLPLv6NJNIbwlLyWln1RQDZdo8lcCMKLqQfMGQRjL
	 DMSHE/+Ii6ppYV4MxvH/yHVdMUS7PfZpszUD2fCD7SHegH3jIQxSgKjeNYws7EYwhsY3x
	 V8tCdaPNacPsdkMVceE6/VCcgRWcHmRa56faCpT6XNVHnxpgC0U/H/Y9exnaM0PbVDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454649;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VS4ugBCa5AmapNuSwgm0I8N+hWdGgWcOpsxAEhrZNcA=;
	b=pl0KOOizGEyiHNr5EKQeGIW+0JcEBH74XEZlD7FCO1nHETSdA+yuepWP5k7XzvkTef2e
	 dkwI8CdrbffdGqo9vzj4rbhFYU4WQHq/h8BN1ey5jIwxuoun/VO5WZ6PE5Niquc2OGnkc
	 pKg8FJY4HsWSOCNCavECZGTPuBD6KbFkr0XwwOr5VWHJvhnBABSr4lajQ+RO7ILFtotIp
	 BjxWCwUWF5jMxWruuYIYLlbP16keQwnpB4SnyNQDNWIWCD8p8nA+9RxZl9jBrQUJ+NcFG
	 MpZQ/Zo8KevLOMgypm8lG6rEagagTXMXD46+BkYsay12zW6v+Lye5qVzcerfZGJHMYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=rxHYRWyp;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C2DE606A69D;
	Wed, 16 Dec 2026 20:57:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C2DE606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=rxHYRWyp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=VS4ugBCa5AmapNuSwgm0I8N+hWdGgWcOpsxAEhrZNcA=; b=rxHYRWypl0vLkpTjBCdRRqW/fG
	1rhSsmb97iPUa99B21ywGPkmkZyDf78kc+BOcF4/YvjVXH6/JNqM8Q6+lJIdfj5kMTUDgHYS4AXvY
	vGfPNIJg4hDXzPnoa9mSFSxnd/BTPOjtdZtAzueKU8RmnXpX59oW7uicilFVOVbmaebJ7HhInUwnI
	ys717o/vxjfr1t36bhY03Xq7xctdB70U0GiVmcRsLoEHZ8hAIUJkkGzCvzkV5gRwxm5SPEFtyXsSi
	D/T7eb2meTVZxs0m15CIn9j7dT2ENsJqjEEb2xutNG9XevnLtA/8N7gFsksqHutr9ROaFsGfj7Y+m
	nNrfP6XG6v2sam9hoZG5SHcqEmZ4pArBHB2HV4fmpqqja3olNXej2d/cqp9mkM4QQnEWwn3wmtbmF
	Wz+tp+yyF8GKSLtKAYSL+KhuF2dhUrNaQZgk+MFflO8x428vuCk4Q7D4Pwl97z13GNXZYEAGfJa6h
	IKjY4+f8SVvLfCMyrQZEIog4;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xdw3w-00000003pSO-0U3U;
	Wed, 16 Dec 2026 20:57:24 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Cc: metze@samba.org,
	Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	Jeff Layton <jlayton@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v9 24/24] smb: client: pass MSG_WAITALL in cifs_readv_from_socket()
Date: Wed, 16 Dec 2026 21:54:16 +0100
Message-ID: <fcd70600e60ef55f7f6292e305217d66a90e66f6.1797453368.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797453367.git.metze@samba.org>
References: <cover.1797453367.git.metze@samba.org>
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

The callers want the whole msg_data_left(), so let the socket wait
for it instead of looping over short reads, e.g. when a large
response arrives in many TCP segments.

The loop is still needed, as a short read is still possible on
timeout or signal, or if the peer closes or resets the connection,
which is when server_unresponsive() and the reconnect conditions are
checked.

Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>
Cc: Shyam Prasad N <sprasad@microsoft.com>
Cc: Tom Talpey <tom@talpey.com>
Cc: Bharath SM <bharathsm@microsoft.com>
Cc: Jeff Layton <jlayton@kernel.org>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Cc: linux-kernel@vger.kernel.org
Signed-off-by: Stefan Metzmacher <metze@samba.org>
---
 fs/smb/client/connect.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/fs/smb/client/connect.c b/fs/smb/client/connect.c
index 758a7feba4a7..f1b587ed4d3e 100644
--- a/fs/smb/client/connect.c
+++ b/fs/smb/client/connect.c
@@ -1068,10 +1068,17 @@ cifs_readv_from_socket(struct TCP_Server_Info *server, struct msghdr *smb_msg)
 			return -ECONNABORTED;
 		}
 
-		if (cifs_rdma_enabled(server))
+		if (cifs_rdma_enabled(server)) {
 			length = smbd_recv(server->smbd_conn, smb_msg);
-		else
-			length = sock_recvmsg(server->ssocket, smb_msg, 0);
+		} else {
+			/*
+			 * MSG_WAITALL avoids extra rounds of this loop, a
+			 * short read is still possible on timeout or signal,
+			 * or if the peer closes or resets the connection.
+			 */
+			length = sock_recvmsg(server->ssocket, smb_msg,
+					      MSG_WAITALL);
+		}
 
 		spin_lock(&server->srv_lock);
 		if (server->tcpStatus == CifsExiting) {
-- 
2.43.0

