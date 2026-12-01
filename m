Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142458;
	b=SlwGL4hSMo6QJLIEX5d7KaYHPC6/WFAgfQXPORZTU20NPlUqgcV/r++A9JgWTDkGbO1Q
	 2Ij2lGr967n6qVU5Em2HG1y1B6x3bXQjMWvFjuWhHpxPUuMhar+/poYLdJXtOBmHPCl7K
	 oRoZrIEgSuB3PrrbjNdz7xnsNWbLpFn2dSKcZFJdcqdwMO5hpmCoysiPDrm2lb1ra31jm
	 KVXYacqRUrqu0VPbDOon+7zcEVa34cmY+yjOChtCaHhsbHRDRmhWHZOTkc7azgVTmAfjy
	 B80giYvDh/NyQ4AVv7L4GHuNACmWY5YV2GT+C2mzagl804pQBW7lCTy3K2hFW3lCc4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142458;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v+InnDzaiOrZKQsGtlhWSZg3VqzuOb0ux7B0z/v60hQ=;
	b=HcuVcWVEMfYiK1gRIwhMDEyuOMxTUwtCx4tFvy3cBJWDZhi2lh4WoD3LZTsrppr4AlWM
	 8/9ScO+R2R/M2jr44QQIMY21seLZ/jcbmSO9wX2RXDTJv/9Ah8MONlxP2U8Vbx9Gb3eNE
	 S9F2y/E7l0cSAuzt0zyb+RNhUEuzNO1xV80G2K3SPb+EJIvMVX/L0kLzwn3BLJx4hFDOa
	 X6cKTiukWvN8K9Jax+xr2Au/NucpaQW9PIZK2Z2ic/1/bNKm4YxyjmU545x3biFA6DaZw
	 RjUCygROFu/9ze6ObcFsePgvqmFUTu2a903KV/FDiJfPTwZbbbRb4tgMptLFEFRU4Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=in3ARIQ1;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD0C3606A68C;
	Tue,  1 Dec 2026 16:27:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD0C3606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key, unprotected) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=in3ARIQ1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=v+InnDzaiOrZKQsGtlhWSZg3VqzuOb0ux7B0z/v60hQ=; b=in3ARIQ1Kw89Z2i6Btd1ar7cT7
	2ENCNCIGBuEX6vyeVMCqk3qYaizpimqoSGpry+bVQsjsQJClbzpL8czyeZGE/29oA71z+5XZgqzQF
	QD2xNWvSJOrY8Bh6HGSXWdkEy8+yeXUa+s8ExT8J/JjqkoCVo6fe6g+9Oe94oeNaZZElTwpbdYugK
	oi5/l0B2L4xOo90lZ49U7zXF7JfRBVKP+jSSt27XSS/PFRVFe79DVAjtuAgkSZRilJSo/7myVNtp+
	PvIchwpwcMEUet2/oXCKOw5uQgiqLBdxIwEEr2AXvQMoa0wkr2HdgAeVRWwXxx8wj9m9DQ49eiBZS
	G5cKczR/GMDoMhqz94pr+ausr0P64rzWkSosaP7Q5tqQ9njTGGF2hIKz9KhkbiFfnZT7ZHm0gLrz+
	+Dpw3hxC+PSqozpwVc7S8Oyb1YI+OLVjJXEYTfSFlnZn2/owJzh1ojMsrZUae3Xv23Z+9Sfu8CnOa
	t62Us2iRNMY+l3gf8Dr6XQKB;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xYQhX-00000000Lre-35aB;
	Tue, 01 Dec 2026 16:27:31 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Cc: metze@samba.org,
	stable@vger.kernel.org,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] smb: smbdirect: don't use the iWarp port mapper
Date: Tue,  1 Dec 2026 17:27:12 +0100
Message-ID: <5f51312eb4dd9a7d3a3ea7d8aa7d77217cd767b4.1796142211.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796142211.git.metze@samba.org>
References: <cover.1796142211.git.metze@samba.org>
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

smbdirect uses the well known port 5445 for iWarp. If iwpmd is
running, the listener is mapped to another port and a client asks
the remote iwpmd for the mapped port of the remote listener, which
only works if the state of both sides matches. E.g. a listener
created before iwpmd was started is not mapped, but the remote
iwpmd still hands out a mapped port, so the connection goes to a
port nobody listens on.

Use rdma_set_iwpm(false), so iWarp devices always listen on and
connect to the requested ports.

Fixes: dce268ffcddc ("smb: smbdirect: introduce smbdirect_socket_init_{new,accepting}() and helpers")
Cc: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Tom Talpey <tom@talpey.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Leon Romanovsky <leon@kernel.org>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Cc: linux-rdma@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Signed-off-by: Stefan Metzmacher <metze@samba.org>
---
 fs/smb/smbdirect/socket.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/fs/smb/smbdirect/socket.c b/fs/smb/smbdirect/socket.c
index 13cf50b96bc9..837883192857 100644
--- a/fs/smb/smbdirect/socket.c
+++ b/fs/smb/smbdirect/socket.c
@@ -76,6 +76,18 @@ int smbdirect_socket_init_new(struct net *net, struct smbdirect_socket *sc)
 		return ret;
 	}
 
+	/*
+	 * Never use the iWarp port mapper (iwpmd), so an iWarp device
+	 * listens on and connects to the ports we ask for, e.g. 5445.
+	 */
+	ret = rdma_set_iwpm(id, false);
+	if (ret) {
+		rdma_destroy_id(id);
+		pr_err("%s: rdma_set_iwpm() failed %1pe\n",
+		       __func__, SMBDIRECT_DEBUG_ERR_PTR(ret));
+		return ret;
+	}
+
 	sc->rdma.cm_id = id;
 
 	INIT_WORK(&sc->disconnect_work, smbdirect_socket_cleanup_work);
-- 
2.43.0

