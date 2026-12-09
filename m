Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820874;
	b=uhLioBUPxrv56jAyv1Xq9XdL5kOh7FrQsSLzzUHMHuR7rRWG0/zitFTwRI+4JeBwp/Im
	 0iX6uNeJT7TjMrn9R5jTMF+zP3YHqV1bH4YxJ9lwHhrId2qcbUqGj5rVZQ7hAWHEvoLHb
	 C7Sk0ajloxpgCGCw1mWI5VhfXqeqisfk7gfpk3QsTSdogVHFnQzWYUaZp6O4dJyEuOorg
	 DY3UxryhVpMrunwUZO5kZFx+bEnd7xGxcfohEkMcZGlfXyOc2HIGU0+Vt9KyrAzEzt4jA
	 KobkGPLl3/XFxDWvjAwMSA3GTYzeuh/9rWzMbTlmHi+9pIHP2efESLhL8KCTQFvJi0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820874;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pfe7gqVlHzrQhbNcVlWO+e+l+1jylX58sIR9VBKSuww=;
	b=XRMXQhOV2Vdm+6HpGUZciJT5Ppio6ArxZG+RQd7PUcqnpDART+tPy3Kmhb9/xN9/lSYy
	 VkpNk6rfP9FcLwYwucI8lN8oFexGc3LXskWsTk02ZtX7isMP2SP/EhzNavWYUI8FKZfn/
	 xJCDPCC/LWdEI0LwA6VrRcFQpyHp3LJ4iHtAOWJ1bVr5LlaYwlukTIYpv/Me8q2mYP8HL
	 iGVNQ+4kitfhwxGWQ4v1PS45tpKE3h+E6v2CAVrghdHrh5Z830EFB869Gva9YQIlUpdvt
	 2FXR0w3ZkC9MomTNaHN5C1bC57jyC80M+M3D29oPpKCoogrW6pN7jQqGi/vdDPvOU7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b="bp6pJ/DC";
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51FDE606A31D;
	Wed,  9 Dec 2026 12:54:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51FDE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=bp6pJ/DC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=pfe7gqVlHzrQhbNcVlWO+e+l+1jylX58sIR9VBKSuww=; b=bp6pJ/DCTKpzTD7NktMXhAi2C/
	2yfyeZ0AiciFmgV4AhKFUS+zXhS8U7+ASyDPJPsVXNxLK6yUvhI59PLW7zB319PBSBYj2nheqEt0D
	ca0LeT5wcHUghchsA7fwpNGH8i9aT5EQLMMsUn/ndKZMfBKriK6TPNUT1p7zjiS0HuMkeYi9Iv6OD
	hiMelSTeYVBa4/kZODOJ9JlhaGFC9z1fg1JGTivM6056jA4ws23p2s0Lj/4CgGMioUQgzJXcbI/6K
	bHsvczKfHLrZqI5A/MmVkuYxkb+E2WJzHG5adbzNI9KuMu177ZIfXVi/QpUz8ZGRrsehoVfSENtxX
	jNay/el8/bOPuc6Q7eoPKrZORBcTYbAm5GWZd2pA7NKfuR0vuDP+tMvM2hQvtLxZXDdp72njGB+es
	xBa6kOXVBpC5rXS3fruWS9rm+O+1UWxyBvw3TX+8TaPDN83xWSCbQn0Fanin7Gr/nXwuP0VkQBLYS
	Ku4qOQbLVJ3ZGw+QVVUwc/ls;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xbHBk-00000001aLb-2Pfq;
	Wed, 09 Dec 2026 12:54:28 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Cc: metze@samba.org,
	stable@vger.kernel.org,
	Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 11/14] smb: client: let SMB Direct connections use the srcaddr= mount option
Date: Wed,  9 Dec 2026 13:53:11 +0100
Message-ID: <5060164be05a679d3a16ee10ba3d6e758d83bf6e.1796819475.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796819475.git.metze@samba.org>
References: <cover.1796819475.git.metze@samba.org>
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

The TCP connect binds the socket to the local address given with the
srcaddr= mount option in bind_socket(), but SMB Direct ignored it, so
rdma_resolve_addr() picked the source address and with it the RDMA
device from the routing table.

Bind the smbdirect socket to srcaddr before connecting, so that
rdma_resolve_addr() uses it. rdma_bind_addr() fails if it isn't a
local address (anymore), like the bind() of the TCP connect, or if
there is no RDMA device for it, and smbdirect_connect() fails with
-EAFNOSUPPORT if it has another family than the server address, since
the previous patch. As the bound cm_id is attached to an RDMA device
before the connect, it needs "smb: smbdirect: don't let the initial
rdma_cm handler free the cm_id" as well.

Note that this changes the behavior of existing mounts with rdma and
a srcaddr= that has no RDMA device, e.g. an address of another NIC:
they connected before, as srcaddr= was ignored, now they fail with
-ENODEV. As such a srcaddr= never had an effect, this should be rare.

This also lets the following patch, which checks whether there is a
usable route to the server with the source address after a reconnect
attempt failed, look at the address actually used for SMB Direct.

Fixes: 2f8946464b11 ("CIFS: SMBD: Upper layer connects to SMBDirect session")
Cc: stable@vger.kernel.org
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>
Cc: Shyam Prasad N <sprasad@microsoft.com>
Cc: Tom Talpey <tom@talpey.com>
Cc: Bharath SM <bharathsm@microsoft.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Cc: linux-kernel@vger.kernel.org
Signed-off-by: Stefan Metzmacher <metze@samba.org>
---
 fs/smb/client/smbdirect.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/fs/smb/client/smbdirect.c b/fs/smb/client/smbdirect.c
index 5ffbac935d88..df49788d5d65 100644
--- a/fs/smb/client/smbdirect.c
+++ b/fs/smb/client/smbdirect.c
@@ -343,6 +343,21 @@ static struct smbd_connection *_smbd_get_connection(
 
 	*sport = htons(port);
 
+	/*
+	 * Use the local address given with the srcaddr= mount option,
+	 * like the TCP connect in bind_socket(). rdma_bind_addr() fails
+	 * if it's not a local address (anymore).
+	 */
+	if (server->srcaddr.ss_family != AF_UNSPEC) {
+		ret = smbdirect_socket_bind(sc,
+					    (struct sockaddr *)&server->srcaddr);
+		if (ret) {
+			log_rdma_event(ERR, "bind to %pISpsfc failed: %1pe\n",
+				       &server->srcaddr, ERR_PTR(ret));
+			goto bind_failed;
+		}
+	}
+
 	ret = smbdirect_connect_sync(sc, dstaddr);
 	if (ret) {
 		log_rdma_event(ERR, "connect to %pISpsfc failed: %1pe\n",
@@ -354,6 +369,7 @@ static struct smbd_connection *_smbd_get_connection(
 	return info;
 
 connect_failed:
+bind_failed:
 set_settings_failed:
 set_params_failed:
 	smbdirect_socket_release(sc);
-- 
2.43.0

