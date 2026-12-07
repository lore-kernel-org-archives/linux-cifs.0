Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796626933;
	b=lyDe6K/W4ozNtDUS4t4ZWoefDySWH8zIwZqsvRSmC+hxJf3Z5qORx6/0diQ+mNzIThqD
	 cZc0gwIOeqOFaST5rnFDebH4XY1WUeoSODl3lrZ+dGFnjA2ytVMtePMWmWRImLyNiv6S6
	 df8FxUZG+f11yb1E9SFDHKo+abxIXNv4du01ACsW/z6Z+CPjp1KGn14Wv9J/9xOiMMVf0
	 SOArBR5JkgX7p2InXqX5JAxqRAfDRFrgdOllz9942fpByhm55DUiFBeqBz/gUvSILgx8z
	 G1p9mkVXt+ehHEdCxsnVrAEn/kGl6cbvPoT3jp5Aen8qJkn+Yfew2Alj2gJzZd8hEww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626933;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tYLDcxJk0c1KCt/am0dNwo8R5Wx66BBFUy7lRz6A7ws=;
	b=Q2b8BFKU3qFu0orIAOFubxhfslDun4IU0N4DKI73mXH1GSNzQvM6SpyrjdfVnxf5Rrl7
	 YUqlxtWVQ+kOZa1t17PEIBCCq5JH6EgCTYrTIQQwl4U7ebgU8U0DFteI3Bb1yWRdVov/K
	 pu+nMoSmsPs9pASwmX18u2F++qlrUE71KCvSAzBdpKoSaJaf6g/ZnakQj8lgiguu4r7Z3
	 RV0e9fsWSysFu8KLujipq25j0vPRNqWQjtmKILy0V+0oANf/z2sn8ARI6T5IkrTtC6FuL
	 /s2ULYpjpNa3lN1q1mM80PEQQllmGq2RJ5vVC7/gcfDpuxVwXjG5KU9rY3MJdkWdLHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iUGNi4C1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 656AE606A31D;
	Mon,  7 Dec 2026 07:02:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iUGNi4C1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796626933;
	b=CqQPfo5HdlbIa/gvsKMd7zu2gV7kqdYbBMRicTbxmQ3t5ruJ0e2trJYkuLOoJZd/0aU6
	 foAcTMIQnAlu9tSznxm81eo5MEn3DYAcLrqzkT9JW1Gev1Tx6A8+z400z4qloq+S9ReFj
	 2+m8UsYAisJDidh+vUHEIz/5Ezm19O8PEYrLcBZj8K497CJBFwpdOe3ZwaG9dOuOuKuNK
	 ofDD4YUeEvEit55hd/+8pw2Z/pZCG/8Fj5WjM/AxH2DKezFh33QfwDsemkba7afSZ8lIm
	 Muny7TXNPGONoAyQXrt0n8PMsnw8Lti8Jhz1toDcCao8WT8jjACpg5zI0fo7oDqTEmA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796626933;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tYLDcxJk0c1KCt/am0dNwo8R5Wx66BBFUy7lRz6A7ws=;
	b=OyWRD9ebEf13yTyOxuzTc5zc8Zv9gHSkgNngT/pTSPpoqJ5aPItbl3J+c398POm6CaDm
	 2UM3jiEdZKcWWRlof5RePr7AEAfvrxCSarbo+PBPWsvC8BBwaiFBXCd2Eybz4yJpnY0+h
	 jYRy48PXOQFAK/ipqNxet72a0+8T73YoS0JKE4J+Fcu54HfGLkXjTL1PDfocHyQd7LczO
	 Dm6Cg6TmnoFiCeWmJUojbRNvBYvItwrrp58ePwEWY38aZFBh4xuZpqfz9QlIfCCFN5xqR
	 mLqiaDsxLZXA8kKyDWxmiqUUhopUf6MhSYDI6Fks6SBwtVjshgJqZIZJ3OAszizUqSw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7CC0C1F00936;
	Mon,  7 Dec 2026 07:02:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796626933;
	bh=tYLDcxJk0c1KCt/am0dNwo8R5Wx66BBFUy7lRz6A7ws=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=iUGNi4C1eph4nAmQ15PH5lWZwcDZFcq8vJQ3G6s15gNJEYnQDOqgshmJ4HvfkI8j8
	 mBWBCWhCKQ+ypVwqBwRUANqFvNIMpaXuqL+2azYR/KGFtTYjV3bkSXtrjjhIqNYbbo
	 ipcXl8CXikKBL5Vi1EyN7s9RD4MfemtpmT5n+3EuYkw/3Be4jOZiX/z3DxMKB/h/GG
	 0VkBm+VLF+FFGy9vAk2SwmW7XJqxeHGH1Pyoy3w6cFONOYlBWz1nE+A05RKjvuD/zo
	 +JU3O0m9/MaIOHrJybXUVYfv5i+s+ZDA5TAQPDUk8GeB4ZMFbxLufsFL+zM5DEI54I
	 3ZOWjj5YQeD3g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CAD8B50B48;
	Mon,  7 Dec 2026 07:02:11 +0000 (UTC)
From: Anh Nguyen Hoang via B4 Relay <devnull+anhnh.4work.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 01:02:12 -0600
Subject: [PATCH] smb: client: use the primary server's netns for secondary
 channels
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
Message-Id: <20261207-kbug-l1982-v1-1-146737074688@gmail.com>
X-B4-Tracking: v=1; b=H4sIAPNZFmsC/yXMyw5AMBBA0V+RWWuiI63Hr4iFx5RBkBaRiH9XL
 M/i3gscWSYHeXCBpYMdL7OHDANo+mruSHDrDRihlhhpMdZ7JyaZpShiLY0hVFplCfhgtWT4/GZ
 F+dvt9UDN9h7gvh8EGw4cbgAAAA==
X-Change-ID: 20261206-kbug-l1982-361ffe256597
To: Paulo Alcantara <pc@manguebit.org>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>, 
 Shyam Prasad N <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>, 
 Bharath SM <bharathsm@microsoft.com>, Steve French <stfrench@microsoft.com>, 
 Henrique Carvalho <henrique.carvalho@suse.com>, linux-cifs@vger.kernel.org, 
 samba-technical@lists.samba.org, stable@vger.kernel.org, 
 Anh Nguyen Hoang <anhnh.4work@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796626931; l=2648;
 i=anhnh.4work@gmail.com; s=20261127; h=from:subject:message-id;
 bh=oDc5reScJinHlXBiHTbye8bI3x0wd+GnD5r/eOE60ls=;
 b=1Zv6TXt/q9UWTFyD1bFa3Qlr9c9bTPJC/w/sF2IV62xab3TBuDAZI7YBOE85b2TmjHxTCf75x
 o4LMAty2mTxAavJE4GHsCMnJrhx2fFpi8+3rpIIYe+FpYHOpNGJdE3s
X-Developer-Key: i=anhnh.4work@gmail.com; a=ed25519;
 pk=9NJ/0SKqaFZmt1/I5XY11TZSNY2ys6RWB3gvqzrLHmI=
X-Endpoint-Received: by B4 Relay for anhnh.4work@gmail.com/20261127 with
 auth_id=1662
X-Original-From: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Reply-To: anhnh.4work@gmail.com
Content-Transfer-Encoding: 7bit

From: Anh Nguyen Hoang <anhnh.4work@gmail.com>

cifs_get_tcp_session() takes the network namespace of a new connection
from current, even when it adds a channel to an existing session.
Channels are added from a cifsiod_wq worker at mount time, from
smb2_reconnect() and from smb3_reconfigure(). So the extra channels of
a multichannel mount made in a non-init netns fail to open:

  CIFS: VFS: failed to open extra channel on iface:10.9.2.1 rc=-101

or connect from the initial netns when it can reach the address.

Use the namespace of the primary server when there is one.

Found by a static analysis tool.

Fixes: 705fc522fe9d ("cifs: handle when server starts supporting multichannel")
Fixes: 556bb341f9f2 ("smb: client: introduce multichannel async work during mount")
Cc: stable@vger.kernel.org
Signed-off-by: Anh Nguyen Hoang <anhnh.4work@gmail.com>
---
Tested in QEMU on cifs-next 0fbf78feb38a (x86_64 defconfig + CIFS +
VETH). Samba 4.19.5 runs in one netns with two interfaces. mount.cifs
with vers=3.1.1,multichannel,max_channels=2 runs from a second netns
linked by two veth pairs. The initial netns has no route to the server.

Before: one channel and "failed to open extra channel ... rc=-101" at
mount, after an smbd restart and after a remount from the initial
netns. With a route in the initial netns, the extra channel connects
from there.

After: two channels in all three cases, with both sockets in the
mount's netns. A mount from the initial netns still gets two channels.

Same result with rdma (rxe, ksmbd as server), and on v6.18 for a
channel added on reconnect.

This patch was drafted with AI assistance (Claude, claude-fable-5-2).

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1): fs/smb/client/connect.o;
  no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 fs/smb/client/connect.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/smb/client/connect.c b/fs/smb/client/connect.c
index 064b70bf1fdf..b56b9022d120 100644
--- a/fs/smb/client/connect.c
+++ b/fs/smb/client/connect.c
@@ -1820,7 +1820,9 @@ cifs_get_tcp_session(struct smb3_fs_context *ctx,
 
 	tcp_ses->ops = ctx->ops;
 	tcp_ses->vals = ctx->vals;
-	cifs_set_net_ns(tcp_ses, get_net(current->nsproxy->net_ns));
+	cifs_set_net_ns(tcp_ses, get_net(primary_server ?
+					 cifs_net_ns(primary_server) :
+					 current->nsproxy->net_ns));
 
 	tcp_ses->sign = ctx->sign;
 	tcp_ses->conn_id = atomic_inc_return(&tcpSesNextId);

---
base-commit: 0fbf78feb38a18c9eb49f67ad3d3095d11c46295
change-id: 20261206-kbug-l1982-361ffe256597

Best regards,
--  
Anh Nguyen Hoang <anhnh.4work@gmail.com>


