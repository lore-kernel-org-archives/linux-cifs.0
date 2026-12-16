Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454598;
	b=zs9ebW+Xj3RGHne7giE8QOUUnFv55XVNdFLHsc5m4uzKRm8M++qcyfTMvawZC7Oui5Yq
	 2DSJ0oaeDmQhJGQww9Fqlp6PCs8WELiAMjstPr75JFkutPzqa4a4qqUzfEVCqV1C51MOz
	 l9SaYinSz1r7VvYBTvMVF4efwRgkfvnlE8HHY9fjUmgyq9P9WfxrsyiaxNn0YlOkyJDv3
	 eU2uXCGBwFaJ0lxjYOLo1rXr5nveBmWdV4IKvBlgUMPjAgTvLi5vXpd5UBFbQmZAnxltF
	 akGeE+q5Lxd+z8LoHsw2kTcQMVRnBKHKAFCIg0V5mH4zo2frtUcRqvrrbeA0IdxAHFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454598;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0CS+lJJDx4L6A6hLT3a6sndZ3bjT4sY9kTWJ6rNgPvk=;
	b=qACN4yhd7Gecbn6y+0zplAIsD5cwuHaCzgQM9AMJ6+Cb7ceoEw5PJ+HPIzzPK+r4XJIw
	 dvWZOoVUZlU8J3Hh9GSjVj0BBlthkK8BPKR2AcMO6tk2fLXs3ji9m/OVRtQAo7aE9V6Sv
	 GHLWHYkiX/VMKTH4tECQAP1bHj1GHuIDemjfA+GNl4Lr7YxfWrB4ruWo5YkJ1m8fWgia/
	 +Dv3jj0KgEF+cDjGVgdKorG7a1WvWmuVTIon6msUNloNb/uISImAl66vG0kfEgRdwoBFG
	 q6okR/14klUuftDD96f6fGYicFCvkP9chmjFgUubkRroDPFNyCt1ey653pSZb4EJ2ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=icxa5oG+;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FF99606A339;
	Wed, 16 Dec 2026 20:56:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FF99606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=icxa5oG+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=0CS+lJJDx4L6A6hLT3a6sndZ3bjT4sY9kTWJ6rNgPvk=; b=icxa5oG+WLWPKtMmGo/0reNZ6f
	lzlM3oe7HZ8yh8zTTzCuYs2eLUpwEdSrNcV4T3D7yshvjl24fjNdVKtDbSxogse/zxEKgc9nJSHMY
	cNJ2QqIoNqwKtUnqGX+l5rvaM26M+d7r6mXKiBl5Jm/jOBJgf6Wv0FydJeg7TPJOuspNgRn7G18WC
	GPhIEkJXjFkeCLPSg5akmqwm3oQgiPxh6vQLOkbXjrVyP2PYMtwKIeAosaYSh1A2lRkBkS7mDC96o
	bY/rw9LTuRIGacBBBf4zVD7mYUh2eii0Cv2diL9+T+YNlBCsmTxUuMuPntx4rejx/Q2zMj+ZMcfXw
	gQYEVbMD9QoYqoz7XMNwlTWC3333PvzEFOBKhOYOZIpWvxmcKUEd4UGdjIlKbdeq3L/art44sGbEw
	GKzuCB0Z14RCKySsIy6F9zXcFHovhQgErOKbkCfQ95Nr4PHWq5+g/cdZio9G6H2OtzhDe+tGjvQ9k
	219dA4z3tE4FLZvUPZC4zPnA;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xdw37-00000003pIl-0Rsv;
	Wed, 16 Dec 2026 20:56:33 +0000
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
Subject: [PATCH v9 16/24] smb: client: soft mounts only wait until a reconnect attempt failed locally
Date: Wed, 16 Dec 2026 21:54:08 +0100
Message-ID: <41a87170aed17b429b854e3dc651dc9aec31702c.1797453368.git.metze@samba.org>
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

On soft mounts cifs_wait_for_server_reconnect() waited up to 10
seconds (per target) for the reconnect, even if the reconnect attempts
failed right away, e.g. because the local address used for the
connection was removed. This delays e.g. the statfs() umount(8) does
before calling umount(2) by 10 seconds.

Count the reconnect attempts that failed with an error indicating a
local problem, -ENODEV if the network device used for the connection
is gone, -ENETDOWN if the local network is down, -EAFNOSUPPORT if the
address family isn't available, e.g. IPv6 is disabled and the server's
name resolves to an IPv6 address after a DNS change, and -EPERM if a
cgroup BPF program for connect or bind denied it (ICMP errors never
map to -EPERM), in server->reconnect_local_failures and wake up
server->response_q after each of them, so that requests on soft mounts
give up once the next such reconnect attempt failed. It's an atomic_t,
as SMB1 also reconnects in the context of a request, not only in
cifsd.

For SMB Direct the route check is only an approximation, as it uses
the inputs of the TCP connect, while iWARP connects to port 5445, and
an RDMA device removal is reported as -ENETDOWN. An RDMA device reset
also counts as local, as its -ENODEV can't be told apart from the one
of a removed device. The source address is the same since the previous
patch.

-EADDRNOTAVAIL, -ENETUNREACH, -EHOSTUNREACH, -EACCES and -EINVAL (e.g.
from the bind() of an IPv4-mapped srcaddr with net.ipv6.bindv6only) are
only counted if there is no usable route to the server, e.g. the local
address and its route were removed, or there is an unreachable or
prohibit route for the server. They also come from ICMP errors of a
router on the way, which abort the connect, as -EHOSTUNREACH if the
server doesn't answer ARP or neighbour discovery, e.g. while it
restarts, or as -EADDRNOTAVAIL if no local port is free, and then a
route lookup to the server still succeeds. The lookup uses the same
inputs as the TCP connect: the protocol and port for policy routing,
IPv4 routing for an IPv4-mapped address and the scope id only for a
link-local address, with a snapshot of the addresses taken under
srv_lock. As the IPv6 lookup doesn't check whether the source address is
still a local one, like the IPv4 lookup does, a removed IPv6 srcaddr is
checked explicitly, unless net.ipv6.ip_nonlocal_bind lets the bind()
succeed anyway, a link-local one on the device of its scope id, which is
also the output interface, like after the bind(), and is used strictly
by the lookup, as for a socket bound to a device. A srcaddr of the other
address family than the server address counts as missing route, as the
bind() always fails, as well as a native IPv6 srcaddr or
net.ipv6.bindv6only with an IPv4-mapped server address, as the socket is
IPv6 only then. So do the link-local cases in which the bind() or the
connect fails with -EINVAL: a link-local srcaddr without scope id, a
link-local server address without scope id and without a device bound by
the srcaddr, or with a scope id that doesn't match that device. A local
firewall that rejects the connection with an ICMP error looks the same
and keeps waiting, which only costs the waiting time as before.

Note that a short local outage, e.g. while the address or route is
removed or the interface is set down for a few seconds, now also
makes requests on soft mounts fail after about 3 seconds instead of
10. That's what soft mounts are for, hard mounts hide it as before.
Just losing the carrier, e.g. a cable replug, keeps the address and
route, so the requests keep waiting as before.

For a DFS mount the reconnect tries all targets in one attempt, so it
only counts as failed locally if every target failed locally, as the
error of the last target alone says nothing about the others, e.g. one
target may be restarting while another one is unreachable from here.

IPC tcons, e.g. the one of a session used for DFS referrals, have no
retry setting of their own, so they keep waiting as before, also on
soft mounts.

For other errors the requests wait up to 10 seconds as before, e.g.
while the server restarts the first attempt may fail with
-ECONNREFUSED and the next one succeeds, so the 10 second wait still
hides such a short outage from the applications. Hard mounts still
keep waiting.

For stable: the shorter wait of soft mounts after a local failure is
intended there as well, it lets e.g. umount(8) of a soft mount with a
removed address finish without the 10 second delay. Before v7.1
CONFIG_IPV6 can be a module, so a backport has
to use IS_REACHABLE(CONFIG_IPV6) for the IPv6 route lookup or
ipv6_stub, and the route lookup helpers changed their arguments over
time.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Fixes: aa24d1e96924 ("CIFS: Process reconnects for SMB2 shares")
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
 fs/smb/client/cifsglob.h |   5 +
 fs/smb/client/connect.c  | 279 ++++++++++++++++++++++++++++++++++++++-
 fs/smb/client/misc.c     |  31 ++++-
 3 files changed, 304 insertions(+), 11 deletions(-)

diff --git a/fs/smb/client/cifsglob.h b/fs/smb/client/cifsglob.h
index 1aaba22be1ac..cdc531e64d47 100644
--- a/fs/smb/client/cifsglob.h
+++ b/fs/smb/client/cifsglob.h
@@ -748,6 +748,11 @@ struct TCP_Server_Info {
 	char workstation_RFC1001_name[RFC1001_NAME_LEN_WITH_NULL];
 	__u32 sequence_number; /* for signing, protected by srv_mutex */
 	__u32 reconnect_instance; /* incremented on each reconnect */
+	/*
+	 * incremented on each reconnect attempt that failed because
+	 * of a local problem
+	 */
+	atomic_t reconnect_local_failures;
 	__le32 session_key_id; /* retrieved from negotiate response and send in session setup request */
 	struct session_key session_key;
 	unsigned long lstrp; /* when we got last response from this server */
diff --git a/fs/smb/client/connect.c b/fs/smb/client/connect.c
index cd1248e1a3da..a51fcf56d955 100644
--- a/fs/smb/client/connect.c
+++ b/fs/smb/client/connect.c
@@ -30,6 +30,9 @@
 #include <linux/module.h>
 #include <keys/user-type.h>
 #include <net/ipv6.h>
+#include <net/ip6_route.h>
+#include <net/route.h>
+#include <net/l3mdev.h>
 #include <linux/parser.h>
 #include <linux/bvec.h>
 #include "cifsglob.h"
@@ -409,6 +412,251 @@ static void cifs_reconnect_wait_before_retry(struct TCP_Server_Info *server)
 			   3 * HZ);
 }
 
+static bool cifs_route4_missing(struct net *net, __be32 daddr, __be32 saddr,
+				__be16 dport)
+{
+	struct flowi4 fl4;
+	struct rtable *rt;
+
+	rt = ip_route_output_ports(net, &fl4, NULL, daddr, saddr, dport, 0,
+				   IPPROTO_TCP, 0, 0);
+	if (IS_ERR(rt))
+		return true;
+	ip_rt_put(rt);
+	return false;
+}
+
+/*
+ * Returns true if there is no usable route to the server, e.g. as the
+ * local address and its route were removed, or there is an unreachable
+ * or prohibit route for the server. The lookup uses the same inputs as
+ * the TCP connect: protocol and port for policy routing, IPv4 routing
+ * for an IPv4-mapped address and the scope id only for a link-local
+ * address.
+ */
+static bool cifs_server_route_missing(struct TCP_Server_Info *server)
+{
+	struct net *net = cifs_net_ns(server);
+	struct sockaddr_storage dst, src;
+	struct sockaddr_in *dst4 = (struct sockaddr_in *)&dst;
+	struct sockaddr_in *src4 = (struct sockaddr_in *)&src;
+
+	/* the interface query of a channel can change them */
+	spin_lock(&server->srv_lock);
+	memcpy(&dst, &server->dstaddr, sizeof(dst));
+	memcpy(&src, &server->srcaddr, sizeof(src));
+	spin_unlock(&server->srv_lock);
+
+	/*
+	 * The socket has the family of the server address, the bind()
+	 * to a srcaddr of the other family always fails.
+	 */
+	if (src.ss_family != AF_UNSPEC && src.ss_family != dst.ss_family)
+		return true;
+
+	switch (dst.ss_family) {
+	case AF_INET:
+		return cifs_route4_missing(net, dst4->sin_addr.s_addr,
+					   src.ss_family == AF_INET ?
+					   src4->sin_addr.s_addr : 0,
+					   dst4->sin_port);
+#if IS_ENABLED(CONFIG_IPV6)
+	case AF_INET6: {
+		struct sockaddr_in6 *dst6 = (struct sockaddr_in6 *)&dst;
+		struct sockaddr_in6 *src6 = (struct sockaddr_in6 *)&src;
+		struct flowi6 fl6 = {
+			.flowi6_proto = IPPROTO_TCP,
+			.daddr = dst6->sin6_addr,
+			.fl6_dport = dst6->sin6_port,
+		};
+		struct dst_entry *dst_entry;
+		bool bound_dev = false;
+
+		if (ipv6_addr_v4mapped(&dst6->sin6_addr)) {
+			__be32 saddr = 0;
+
+			/*
+			 * With net.ipv6.bindv6only the socket is created
+			 * with ipv6only, and the bind() to a native IPv6
+			 * srcaddr sets it, so the connect to an
+			 * IPv4-mapped address always fails.
+			 */
+			if (READ_ONCE(net->ipv6.sysctl.bindv6only))
+				return true;
+			if (src.ss_family == AF_INET6 &&
+			    !ipv6_addr_any(&src6->sin6_addr) &&
+			    !ipv6_addr_v4mapped(&src6->sin6_addr))
+				return true;
+
+			if (src.ss_family == AF_INET6)
+				saddr = src6->sin6_addr.s6_addr32[3];
+			return cifs_route4_missing(net,
+						   dst6->sin6_addr.s6_addr32[3],
+						   saddr, dst6->sin6_port);
+		}
+
+		/* connect failed with -EAFNOSUPPORT anyway */
+		if (!ipv6_mod_enabled())
+			return false;
+
+		if (src.ss_family == AF_INET6) {
+			struct net_device *dev = NULL;
+			bool missing;
+
+			/*
+			 * The bind() to a link-local srcaddr binds the
+			 * socket to the device of its scope id, which the
+			 * connect then uses as output interface. Without
+			 * a scope id the bind() fails with -EINVAL.
+			 */
+			if (ipv6_addr_type(&src6->sin6_addr) & IPV6_ADDR_LINKLOCAL) {
+				if (!src6->sin6_scope_id)
+					return true;
+				fl6.flowi6_oif = src6->sin6_scope_id;
+				bound_dev = true;
+			}
+
+			/*
+			 * Unlike the IPv4 lookup, the IPv6 one doesn't
+			 * check whether the source address is still a
+			 * local one, the bind() fails if it's gone, for
+			 * a link-local one on the device of its scope id,
+			 * unless net.ipv6.ip_nonlocal_bind allows it.
+			 */
+			if (!ipv6_addr_any(&src6->sin6_addr)) {
+				bool nonlocal =
+					READ_ONCE(net->ipv6.sysctl.ip_nonlocal_bind);
+
+				rcu_read_lock();
+				if (fl6.flowi6_oif)
+					dev = dev_get_by_index_rcu(net,
+								   fl6.flowi6_oif);
+				missing = (fl6.flowi6_oif && !dev) ||
+					  (!nonlocal &&
+					   !ipv6_chk_addr(net, &src6->sin6_addr,
+							  dev, 0));
+				rcu_read_unlock();
+				if (missing)
+					return true;
+			}
+			fl6.saddr = src6->sin6_addr;
+		}
+		/*
+		 * Like tcp_v6_connect(): the connect to a link-local
+		 * address needs a device, its scope id or the bound one,
+		 * a scope id that doesn't match the bound device (or its
+		 * l3mdev) fails with -EINVAL, a matching one is used.
+		 */
+		if (ipv6_addr_type(&dst6->sin6_addr) & IPV6_ADDR_LINKLOCAL) {
+			int bound_if = bound_dev ? fl6.flowi6_oif : 0;
+			int scope_id = dst6->sin6_scope_id;
+
+			if (!scope_id && !bound_if)
+				return true;
+			if (scope_id && bound_if && scope_id != bound_if &&
+			    l3mdev_master_ifindex_by_index(net, scope_id) != bound_if)
+				return true;
+			if (scope_id)
+				fl6.flowi6_oif = scope_id;
+		}
+
+		/*
+		 * Without a socket, only a socket bound to a device makes
+		 * the lookup use its output interface strictly, so ask for
+		 * that explicitly.
+		 */
+		if (bound_dev) {
+			bool missing;
+
+			dst_entry = ip6_route_output_flags(net, NULL, &fl6,
+							   RT6_LOOKUP_F_IFACE);
+			missing = dst_entry->error != 0;
+			dst_release(dst_entry);
+			return missing;
+		}
+
+		dst_entry = ip6_dst_lookup_flow(net, NULL, &fl6, NULL);
+		if (IS_ERR(dst_entry))
+			return true;
+		dst_release(dst_entry);
+		return false;
+	}
+#endif
+	}
+
+	return false;
+}
+
+/*
+ * Errors that indicate a local problem, which is not expected to go
+ * away within a few seconds, e.g. the local address or the network
+ * device used for the connection is gone. Other errors, e.g.
+ * -ECONNREFUSED while the server restarts, may be transient.
+ *
+ * The route check uses the inputs of the TCP connect, iWARP connects
+ * to port 5445 instead, and an RDMA device removal, e.g. during a
+ * device reset, is reported as -ENETDOWN, so for SMB Direct this is
+ * only an approximation. -ENODEV of an RDMA device that is reset
+ * counts as local, as it can't be told apart from a removed one.
+ */
+static bool cifs_reconnect_error_is_local(struct TCP_Server_Info *server,
+					  int rc)
+{
+	switch (rc) {
+	case -ENETDOWN:
+	case -ENODEV:
+		return true;
+	case -EAFNOSUPPORT:
+		/*
+		 * E.g. IPv6 is disabled and the server's name resolves to
+		 * an IPv6 address after a DNS change.
+		 */
+		return true;
+	case -EPERM:
+		/*
+		 * A cgroup BPF program for connect or bind denied it, ICMP
+		 * errors never map to -EPERM.
+		 */
+		return true;
+	case -EADDRNOTAVAIL:
+	case -ENETUNREACH:
+	case -EHOSTUNREACH:
+	case -EACCES:
+	case -EINVAL:
+		/*
+		 * These also come from ICMP errors of a router on the
+		 * way, or -EHOSTUNREACH if the server doesn't answer
+		 * ARP or neighbour discovery, e.g. while it restarts,
+		 * and -EADDRNOTAVAIL if no local port is free. They are
+		 * only local if there is no usable route to the server
+		 * here, e.g. as the source address is gone. -EINVAL
+		 * comes e.g. from the bind() of an IPv4-mapped srcaddr
+		 * with net.ipv6.bindv6only.
+		 */
+		return cifs_server_route_missing(server);
+	}
+
+	return false;
+}
+
+/*
+ * Let the requests waiting in cifs_wait_for_server_reconnect()
+ * on soft mounts know that a reconnect attempt failed because
+ * of a local problem.
+ */
+static void cifs_reconnect_failed(struct TCP_Server_Info *server, bool local)
+{
+	if (!local)
+		return;
+
+	/*
+	 * Not only cifsd, SMB1 also reconnects from cifs_check_receive()
+	 * in the context of a request.
+	 */
+	atomic_inc(&server->reconnect_local_failures);
+	wake_up_all(&server->response_q);
+}
+
 /*
  * cifs tcp session reconnection
  *
@@ -459,6 +707,8 @@ static int __cifs_reconnect(struct TCP_Server_Info *server,
 		if (rc) {
 			cifs_server_unlock(server);
 			cifs_dbg(FYI, "%s: reconnect error %d\n", __func__, rc);
+			cifs_reconnect_failed(server,
+					      cifs_reconnect_error_is_local(server, rc));
 			/* If was asked to reconnect only once, do not try it more times */
 			if (once)
 				break;
@@ -520,35 +770,52 @@ static int __reconnect_target_locked(struct TCP_Server_Info *server,
 	return rc;
 }
 
+/*
+ * *all_local tells whether every target failed because of a local
+ * problem, see cifs_reconnect_error_is_local(), it has to be checked
+ * after each target, as server->dstaddr changes with the target.
+ */
 static int reconnect_target_locked(struct TCP_Server_Info *server,
 				   struct dfs_cache_tgt_list *tl,
-				   struct dfs_cache_tgt_iterator **target_hint)
+				   struct dfs_cache_tgt_iterator **target_hint,
+				   bool *all_local)
 {
 	struct dfs_cache_tgt_iterator *tit;
 	int rc;
 
 	*target_hint = NULL;
+	*all_local = false;
 
 	/* If dfs target list is empty, then reconnect to last server */
 	tit = dfs_cache_get_tgt_iterator(tl);
-	if (!tit)
-		return __reconnect_target_locked(server, server->hostname);
+	if (!tit) {
+		rc = __reconnect_target_locked(server, server->hostname);
+		if (rc)
+			*all_local = cifs_reconnect_error_is_local(server, rc);
+		return rc;
+	}
 
 	/* Otherwise, try every dfs target in @tl */
+	*all_local = true;
 	do {
 		const char *target = dfs_cache_get_tgt_name(tit);
 
 		spin_lock(&server->srv_lock);
 		if (server->tcpStatus != CifsNeedReconnect) {
 			spin_unlock(&server->srv_lock);
+			*all_local = false;
 			return -ECONNRESET;
 		}
 		spin_unlock(&server->srv_lock);
 		rc = __reconnect_target_locked(server, target);
 		if (!rc) {
 			*target_hint = tit;
+			*all_local = false;
 			break;
 		}
+		/* the route check isn't needed after a remote failure */
+		if (*all_local && !cifs_reconnect_error_is_local(server, rc))
+			*all_local = false;
 	} while ((tit = dfs_cache_get_next_tgt(tl, tit)));
 	return rc;
 }
@@ -559,6 +826,7 @@ static int reconnect_dfs_server(struct TCP_Server_Info *server)
 	const char *ref_path = server->leaf_fullpath + 1;
 	DFS_CACHE_TGT_LIST(tl);
 	int num_targets = 0;
+	bool all_local;
 	int rc = 0;
 
 	/*
@@ -590,11 +858,14 @@ static int reconnect_dfs_server(struct TCP_Server_Info *server)
 		try_to_freeze();
 		cifs_server_lock(server);
 
-		rc = reconnect_target_locked(server, &tl, &target_hint);
+		rc = reconnect_target_locked(server, &tl, &target_hint,
+					     &all_local);
 		if (rc) {
 			/* Failed to reconnect socket */
 			cifs_server_unlock(server);
 			cifs_dbg(FYI, "%s: reconnect error %d\n", __func__, rc);
+			/* only if all targets failed locally */
+			cifs_reconnect_failed(server, all_local);
 			cifs_reconnect_wait_before_retry(server);
 			continue;
 		}
diff --git a/fs/smb/client/misc.c b/fs/smb/client/misc.c
index 197f39c23119..229fb8ad091b 100644
--- a/fs/smb/client/misc.c
+++ b/fs/smb/client/misc.c
@@ -1096,17 +1096,29 @@ bool cifs_server_wait_for_exit_ms(struct TCP_Server_Info *server,
 }
 
 static bool reco_wait_done(struct TCP_Server_Info *server,
-			   struct cifs_tcon *tcon, int aborts)
+			   struct cifs_tcon *tcon, int aborts,
+			   int failures)
 {
-	return server->tcpStatus != CifsNeedReconnect ||
-		atomic_read(&tcon->umount_aborts) != aborts ||
-		cifs_tcon_dying(tcon);
+	if (READ_ONCE(server->tcpStatus) != CifsNeedReconnect ||
+	    atomic_read(&tcon->umount_aborts) != aborts ||
+	    cifs_tcon_dying(tcon))
+		return true;
+
+	/*
+	 * soft mounts only wait until the next reconnect attempt failed
+	 * because of a local problem, not IPC tcons, e.g. the one of a
+	 * session used for DFS referrals, they have no retry setting of
+	 * their own and wait as before
+	 */
+	return !tcon->retry && !tcon->ipc &&
+	       atomic_read(&server->reconnect_local_failures) != failures;
 }
 
 int cifs_wait_for_server_reconnect(struct TCP_Server_Info *server,
 				   struct cifs_tcon *tcon, int aborts,
 				   bool nowait)
 {
+	int failures;
 	int timeout = 10;
 	int rc;
 
@@ -1120,6 +1132,7 @@ int cifs_wait_for_server_reconnect(struct TCP_Server_Info *server,
 		return -EAGAIN;
 	}
 	timeout *= server->nr_targets;
+	failures = atomic_read(&server->reconnect_local_failures);
 	spin_unlock(&server->srv_lock);
 
 	/*
@@ -1127,14 +1140,18 @@ int cifs_wait_for_server_reconnect(struct TCP_Server_Info *server,
 	 * reconnect -- should be greater than cifs socket timeout which is 7
 	 * seconds.
 	 *
-	 * On "soft" mounts we wait once. Hard mounts keep retrying until
-	 * process is killed or server comes back on-line.
+	 * On "soft" mounts we wait once, but only until the next reconnect
+	 * attempt failed because of a local problem, e.g. it can't succeed
+	 * if the local address is gone.
+	 * Hard mounts keep retrying until process is killed or server comes
+	 * back on-line.
 	 */
 	do {
 		rc = wait_event_interruptible_timeout(server->response_q,
 						      reco_wait_done(server,
 								     tcon,
-								     aborts),
+								     aborts,
+								     failures),
 						      timeout * HZ);
 		if (rc < 0) {
 			cifs_dbg(FYI, "%s: aborting reconnect due to received signal\n",
-- 
2.43.0

