Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798664558;
	b=41E/AqgEB0L4BrPMU0FmGTXIbhRRcR7Q27SNmX3Wo8/OWFfk0kFNO3ohBkPsZVT6cjyI
	 grBbFlymIuj84U3+iqXLxAOpCQowvrYKkFYesAm7C3kSvQODwqSdwyzVFXf+cDvoA9Kre
	 r6wCRvreWrxMe93tARjxBK3TVO4QChS1jwiGxYFpHA8s+Qa5lYc79M9ZFBMDXWpyiJ+5M
	 Yj3kqgT3h3GlT20o+1gWwnipcUUfn26N1BzT7JTFiatvrU1OBLI8AUDP6Q6IkFQvSbQ9i
	 KzCYSMpBkRxPh92vIsHr5THv/bUVmn9a6Tq89Y3O3cmpQIiAVF0ba+81KbuAGH1Oj7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798664558;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vPPzRrMkXsCaL0Bp+22fe+QjZOM7AYUWJXugdMlsuEc=;
	b=BPfkuszmxkKvpsRyyJJ/xCyQPc04sOfAoms03hv1D52AiqJOVDSiIf/qKPRtT62nOFnE
	 dEvywBTPm0V1afzJ+9Ag/xH/F9vlILH1LGvdBYFGdMd75JPijZrFC6M7AlGnuY18jKU0K
	 D10TarvvRk5Wb5SejU3nS9sO6PeBUAvFL4OyLBeykBSV7spZjQ/sd7nlhL5urKQMAAi4u
	 iRP7Rxbb/2rPgYM40t6GKVrwVcZiC5fOV5IF6+pKz8vSmzOQNl+ijBxmUiB+cZ5ht89G8
	 oRuyB/J8joyKQBjQt4z318rf1KXrNVjSV8At5/HNNQJG3WqioNWUN8B2Mdy8EWAz4xQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DrfGzRtq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64829606A31F
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 21:02:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DrfGzRtq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798664558;
	b=DfdyHuFNHnd61/B5AJhOwZKkYh05xATEuCvb4Mq/FMLi2yOY4hr8miLOv3joliiZyhyD
	 yv1JG2rArEpFV/JLl9duA7WTlGSYTlEv27xD3jP5skV91v47EVgywFyahW08Bi293q3Xb
	 PfbCdIS43QjUaaRMUyqOiSgCNUiGXzI/c4cF26i7rFr7tsd+GACIkcPiPlKnG9H4MukaL
	 aj15sh1Qs/fm8djaSxOFk730qgXfy0fevlpE7xlI5EovtdPKqakWLNRd1geBCgU8Ltu0b
	 0JxlnrS0bfRGOJ/pzWRor9yLdpP7qzjgYQuusqS5A+QuDKkUBUo+KLdQflCp3X+STtQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798664558;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vPPzRrMkXsCaL0Bp+22fe+QjZOM7AYUWJXugdMlsuEc=;
	b=IZ4X7O1CF1VlTkzV8fOXVAMLZLiVmg10UeFjlUHA1UVEE1vSUzugn0pWtVecKcuXEyv/
	 MqSYqFm+PO+/9Ba2vbJvvEG/ka8SEM4N3RqJK976u0Nv8q/ymSll86japtiYLxfMrSPWT
	 X/l4hEO/5IbrWwHpyvmgLe+E7vmUzGPzmv80LR24PtgIEnuZ5TsV51zvElB2Od4dk3/H+
	 Ibl53qZMZrzrRB55NdIHGMfbFY7c5L7VS8OXizNsCsOEIVbQMdSPNSUXQxRGbMfpiPi1f
	 e+EEGUQ7o3zCW2NxPGVtvDxarjpDrFmxNoQX9OY3fH6dZQzrw1h1ZY0V+M/Ow8L6GFg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7FC5E1F000DA;
	Wed, 30 Dec 2026 21:02:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798664557;
	bh=vPPzRrMkXsCaL0Bp+22fe+QjZOM7AYUWJXugdMlsuEc=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=DrfGzRtqe3+aMGIMX16eac66WciyLSmv6lByp8XEqWVlz0kgS0a5YJszm5jdkNJ8/
	 SCkeZAcnNPRMRQG4r/7P9VJAKnOmeLkIDCV5jGFy51emesFjwccBJSN2t/0M/tFz3R
	 +LUUbcVhqunCPOtQZvOR95OsFpI8jQv7sggoXLRTvAXW27JESbjVWs6vsofAupo0qU
	 HjG+H2qi427Uqxrxc+tAzpOWgm/ZjqxOd+ocmLMp2G5Vm8jbubGD3oBiYVYP1Yd+KQ
	 h1/OmId03Md67Ckom7CAIhK0VYPE3BgLTsAR2yrIoKahhe3UFwvcu5/FmOoBuB/w7N
	 6alnnllPQU87g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1023F58C68;
	Wed, 30 Dec 2026 21:02:37 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Wed, 30 Dec 2026 15:02:37 -0600
Subject: [PATCH] smb: client: fix iface refcount leak in
 parse_server_interfaces()
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261230-kbug-l1419-v1-1-d8c1cbcc037a@illinois.edu>
X-B4-Tracking: v=1; b=H4sIAGxxNWsC/yXMQQ5AMBBA0avIrDXplDTlKmKhDAZBWkQi7q5Yv
 sX/F3hyTB7y6AJHB3te5gCMI6j7au5IcBMMSiqNKpFitHsnJkwxE0ZqS5Vq0RgNIVgdtXx+s6L
 87Xc7UL29B7jvB2c42kZuAAAA
X-Change-ID: 20261230-kbug-l1419-806bea2f1886
To: Paulo Alcantara <pc@manguebit.org>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>, 
 Shyam Prasad N <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>, 
 Bharath SM <bharathsm@microsoft.com>, Steve French <stfrench@microsoft.com>, 
 linux-cifs@vger.kernel.org, samba-technical@lists.samba.org, 
 Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798664556; l=1519;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=xGGw98GJsV3vG6IQJb78piok0W3QEopLewHC8xUe6gg=;
 b=wYS7ZWvsv6g7bqaJLv08TnkdrmPsDK15Q+vyFoM7f9PiWUBSDWTH+XFjZ+ZmYlC1PEmIZlt1L
 k6gW7C5hEU7Aw/Wa3OeCxU2WdzcpgY8h1ZJgg2BAV+Z+o+6yUgvTpVM
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

parse_server_interfaces() takes a reference on the first slower
interface to use it as the insertion point for a new entry, but when
allocating the new entry fails it jumps to out without dropping that
reference, leaking the interface. Drop it on the allocation failure
path as the success path does.

Found by a static analysis tool.

Fixes: aa45dadd34e4 ("cifs: change iface_list from array to sorted linked list")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
The fix and the changelog were drafted with AI assistance (Claude Code),
then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1): fs/smb/client/smb2ops.o;
  no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 fs/smb/client/smb2ops.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
index 54f6d5433653..4d0db0d29985 100644
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -772,6 +772,8 @@ parse_server_interfaces(struct network_interface_info_ioctl_rsp *buf,
 		/* no match. insert the entry in the list */
 		info = kmalloc_obj(struct cifs_server_iface);
 		if (!info) {
+			if (!list_entry_is_head(iface, &ses->iface_list, iface_head))
+				kref_put(&iface->refcount, release_iface);
 			rc = -ENOMEM;
 			goto out;
 		}

---
base-commit: 19a5241d15ae20c422520e241d77c6bf4ce1f675
change-id: 20261230-kbug-l1419-806bea2f1886

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


