Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798364171;
	b=fUyo1INh+0W077ugNZi24paaqmFFBo2hR/jfA9zioremf1qCZ4CMYgb19Zf8gNKvlWbR
	 IpufgypdKVyqMjqRpYqR4IZ3vnzPzwYOHzlJf1KL1IEQY0Ao6qlQQShMesP/YCAFsF9o0
	 30BHE1WXAHViuUBMuqAe7idXjfk+f+0TAsO41IH2GxKo9XkTacq6PjQ5BDg3a8WdxeFTr
	 tLoh16VgCLLaLaDugsaeX0XnuFl9Qp0n0irWmZBL9nC9tC6+raz1f67nIakUu/oMKYiF0
	 4RMnbkhMM3QiDIhKI5hKAdO3Fj/N1sl2Uhr3+p/yukN/8/MJ23EJli8mFhW4Vl2sYIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798364171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=R8reEh0Y/M2eyIZJmvEAGsrs3vyagy+USOdBAfRKaKM=;
	b=vOWtUPk5gLoqp0qzfk6eGkJYdjZb1Gp4LtkC0VM1ouqK2wNzo1t+hB/n/rPLL1jptIBY
	 IjBDsgSgxoeNGDGqE1Pv/utjFefEzWDtAw4Hr+2nS1im6AEtb6wkCJcE99EWdPDL9QgYY
	 T1VC25j/6SEKQpT8VARumiDIosjKkYtImH6dXkJ++dzIJlSyeUlsfiU0MCO+IaVgsRts4
	 XS+oacQ63YA+GvKMmE4nfYEb2fUc874lTf3FutBA3xzQin0doIrDslr/F3Ms6v5nVs2GJ
	 7I+qeleDt5lwVnK3vHaoPeHbd+uZ2B+YEMragcm/DiTQHCwsEwIKwLu3bjqE/oON6lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qzZgHUKP;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 137DF606A31A
	for <linux-cifs@vger.kernel.org>; Sun, 27 Dec 2026 09:36:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 137DF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qzZgHUKP
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a3a7cb097so8541803eec.0
        for <linux-cifs@vger.kernel.org>; Sun, 27 Dec 2026 01:36:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798364170; x=1798968970; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=R8reEh0Y/M2eyIZJmvEAGsrs3vyagy+USOdBAfRKaKM=;
        b=qzZgHUKP/K1GOYDV74nelUu2jCBIWv+Su4SLxD/h1di62t7iiPpMvNtU4DgwEo5F0j
         RIbtF/pknoyIgkTQV2+eYQ7Pi0MDfkHVh/br5QkPdX9mR67l5jg/cBM6yTImUt50i0wS
         oFGWPjSD+X0vBdSU6BVL0LDlDjXAZWHBR0eUp3GfnTmbEZSFjx6SQoivTKWs4xqjgC3Z
         8jvvNBXgnINekc6EM4P99vVRw9h6nuuNv8Hu2prENSF4+HHKPt3nCadMuMCOs0tWBkjW
         bFTn3DXLAgvaEhbqyVFIk+0UybmuJxokTek5zEwrQ05weBq57XEc8FqvwgujBSO8aWyK
         AeuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798364170; x=1798968970;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R8reEh0Y/M2eyIZJmvEAGsrs3vyagy+USOdBAfRKaKM=;
        b=qmvictoFKeUOMOd+3zcHx27mknB6aCPjHwt1R5rvq37aDXngMZtvDk5sKVYu7lKb91
         lWMWlvUKyEJ3AOMxRnX8sx+GPZUFdCETDnCiGuGDy8+jJmX0BGtd4Xk0YIcMClrXvzZq
         qxE4DRMc7Vq3yDICeEhIyntaGfLLC4XzwmJ2Vh7nSUpRYbe31sD5CmP4ideW7r8hLmEc
         D0px1ybMQIoj7D0fv+GcdruT7bp4JEhH1UBUHb3Y6xHj3cZ0/16i1OwVFSf7agVHQXa2
         iXE/vyJxSL54I6QOoICv/eiU0phLp7Te0t7UGSHvgKA4nARH7IgHWTaTbVU9bpvb8LIO
         qw7w==
X-Forwarded-Encrypted: i=1; AL+hErGqE0UkPMHY3WadPts5VT/L1nAvscbWVroHBlLuP3c8n+KNCFqD1swBd62cO4jG/VonhDuUfKhloBvt@vger.kernel.org
X-Gm-Message-State: AB4q+uF+3jH7MVLihra9GOUr0nbNcHjj4jDZn4FBbXt/sz2MVWyOZElA
	h/mB/s5q/sGil34CYWiKZ9L83neGt3vZojnuGXwLliVFS64KlmGb/ILFHvHL0owz0ks=
X-Gm-Gg: AZFdTZdOyC/D8E+F7R5VaJEu+GHQziQVbUgICK1FZ3XmB4rYsdAgj8iTTzdqm6duNY5
	4iGbjPF0SnkN6LbDcKhZG+XWf9sl/eA1EalE+Tzfn1XrRQiB2q6VpMz/XiIbewnYq7vUjTMkJed
	Ho2nUUvRllwxOPS+6T97MIU5ndNvouuqCzhD20Pf3eP1Yef3unU5TKGR5zRUPn9RlDy8NMWD1b7
	wIlZXU7GfhM7rDLno90tI9sOMm8MbAuS+j0MUCcY+N63yRi9wDY+2RgpBmCBXyZdcnhNp5mF9lg
	OHOt924bwh4BcBOJ9S+Xmp2H/bP05aOQhMKHOOHGH7Eb6D9a6vqdLGFLlGts0Zwwn7ZYnfvrbzb
	57223TzHYaxeli/aHhc3iGov+1XrzaMaSqTClpgWhVtNl4W61Cmpo8Qpz9R8tc6x4KuhKKk4wJ/
	/E1SJEBHCjH3/NxlpeF4jLeudnNpgLtux7OmtLAxXU79JV+m8ctL0h2+o+HW2HX/emTjK/c4Kzk
	yOz0njamukvz8NJboew+1A6ujzHVMSaATYtq+UJXSXtmLgo6IK7qzL6ULokDKITBfB8dXalnQ5S
	oZPa7jpQcpElm78u3pHXPU7jRnQt5SeJaisCh/dtsftXTn+sH7+k9dy+N27QPPdpI+HSeh4udMN
	VAPibVUyCEUZOlqE7fwKgghWTmR5VOXm0jcmRdCmJ5QGC
X-Received: by 2002:a05:7300:e60d:b0:38d:9cb:e8a6 with SMTP id 5a478bee46e88-38d09cbf4admr19768086eec.16.1798364169909;
        Sun, 27 Dec 2026 01:36:09 -0800 (PST)
Received: from DESKTOP-TQQQPP3 ([211.226.111.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm16608380eec.18.2026.12.27.01.36.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 01:36:09 -0800 (PST)
From: GeunSoo Son <soovwv@gmail.com>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Subject: [PATCH] smb: client: use the parent mount's netns for automounts
Date: Sun, 27 Dec 2026 18:35:56 +0900
Message-ID: <20261227093556.962476-1-soovwv@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.2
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

With the default mount options, an unprivileged local user can make other
users of an SMB mount read files from a server that this user controls.
The share must have a DFS link or an NTFS junction. Mounting with "sign" or
"seal" stopped those reads in my tests, but neither is set by default.

The link is mounted when somebody first walks into it, and everybody who
shares the mount namespace then uses that submount. But
cifs_do_automount() connects from the network namespace of the task that
came first. In that user's own network namespace, the server's address can
belong to a different server. Then:

- Other users who open the link get the files of that server. The client
  accepts a guest session there, even if the real server requires signing.
- The client tries to log in to that server with the credentials of the
  parent mount. "sign" and "seal" do not stop this attempt.
- When that server goes away, the link fails with EHOSTDOWN for the other
  users too.

It also breaks a normal setup: a first visit from a namespace without a
route to the server fails with ENETUNREACH, although the parent mount
works.

Give the fs_context of the submount the network namespace of the parent.
Documentation/filesystems/mount_api.rst mentions this case, and
nfs_d_automount() does the same. Use fc->net_ns for new connections, for
matching existing ones and for name resolution. Commit c19d87097b42 ("smb:
client: use the primary server's netns for secondary channels") fixed a
similar problem for extra channels.

A link target that only the visiting namespace can reach no longer works.
Mounting the share from that namespace works.

Reading from the other server was reproduced with Samba 4.22 and Windows
Server 2025 on Debian's 6.12.122 and on mainline, ENETUNREACH with Samba on
mainline. With this patch neither happens. On mainline with Samba, mounts
used inside one namespace, multichannel, multiuser, remount and a server
restart behave as before.

I led this work and used an AI coding assistant as a tool for research,
code, tests and text.

Fixes: f1d0c998653f ("Make CIFS mount work in a container.")
Cc: stable@vger.kernel.org
Signed-off-by: GeunSoo Son <soovwv@gmail.com>
---
Not tested: Kerberos, DFS failover, SMB1 and SMB Direct. I can send a
reproducer to the maintainers privately.

 fs/smb/client/cifsfs.c      |  3 +++
 fs/smb/client/connect.c     |  6 +++---
 fs/smb/client/dfs.c         |  4 ++--
 fs/smb/client/dfs_cache.c   |  2 +-
 fs/smb/client/dns_resolve.c | 11 ++++++-----
 fs/smb/client/dns_resolve.h |  6 +++---
 fs/smb/client/fs_context.h  |  1 +
 fs/smb/client/misc.c        |  2 +-
 fs/smb/client/namespace.c   |  9 +++++++++
 9 files changed, 29 insertions(+), 15 deletions(-)

diff --git a/fs/smb/client/cifsfs.c b/fs/smb/client/cifsfs.c
index d1c12ea..2caea9c 100644
--- a/fs/smb/client/cifsfs.c
+++ b/fs/smb/client/cifsfs.c
@@ -1124,6 +1124,8 @@ cifs_smb3_do_mount(struct fs_context *fc, struct smb3_fs_context *old_ctx)
 		goto out;
 	}
 
+	cifs_sb->ctx->net = fc->net_ns;
+
 	rc = cifs_setup_cifs_sb(cifs_sb);
 	if (rc) {
 		root = ERR_PTR(rc);
@@ -1159,6 +1161,7 @@ cifs_smb3_do_mount(struct fs_context *fc, struct smb3_fs_context *old_ctx)
 	fc->s_fs_info = cifs_sb;
 	fc->sget_key = &mnt_data;
 	sb = sget_fc(fc, cifs_match_super, set_anon_super_fc);
+	cifs_sb->ctx->net = NULL;
 	fc->sget_key = NULL;
 	fc->s_fs_info = NULL;
 	fc->sb_flags = saved_sb_flags;
diff --git a/fs/smb/client/connect.c b/fs/smb/client/connect.c
index 3b8cffc..25326c2 100644
--- a/fs/smb/client/connect.c
+++ b/fs/smb/client/connect.c
@@ -89,7 +89,7 @@ static int reconn_set_ipaddr_from_hostname(struct TCP_Server_Info *server)
 	ss = server->dstaddr;
 	spin_unlock(&server->srv_lock);
 
-	rc = dns_resolve_name(server->dns_dom, server->hostname,
+	rc = dns_resolve_name(cifs_net_ns(server), server->dns_dom, server->hostname,
 			      strlen(server->hostname),
 			      (struct sockaddr *)&ss);
 	if (!rc) {
@@ -1671,7 +1671,7 @@ static int match_server(struct TCP_Server_Info *server,
 	} else if ((server->vals != ctx->vals) || (server->ops != ctx->ops))
 		return 0;
 
-	if (!net_eq(cifs_net_ns(server), current->nsproxy->net_ns))
+	if (!net_eq(cifs_net_ns(server), ctx->net))
 		return 0;
 
 	if (!cifs_match_ipaddr((struct sockaddr *)&ctx->srcaddr,
@@ -1822,7 +1822,7 @@ cifs_get_tcp_session(struct smb3_fs_context *ctx,
 	tcp_ses->vals = ctx->vals;
 	cifs_set_net_ns(tcp_ses, get_net(primary_server ?
 					 cifs_net_ns(primary_server) :
-					 current->nsproxy->net_ns));
+					 ctx->net));
 
 	tcp_ses->sign = ctx->sign;
 	tcp_ses->conn_id = atomic_inc_return(&tcpSesNextId);
diff --git a/fs/smb/client/dfs.c b/fs/smb/client/dfs.c
index f5d867a..acaa0ec 100644
--- a/fs/smb/client/dfs.c
+++ b/fs/smb/client/dfs.c
@@ -54,7 +54,7 @@ int dfs_parse_target_referral(const char *full_path, const struct dfs_info3_para
 	if (rc)
 		goto out;
 
-	rc = dns_resolve_unc(DFS_DOM(ctx), path,
+	rc = dns_resolve_unc(ctx->net, DFS_DOM(ctx), path,
 			     (struct sockaddr *)&ctx->dstaddr);
 out:
 	kfree(path);
@@ -331,7 +331,7 @@ static int update_fs_context_dstaddr(struct smb3_fs_context *ctx)
 	int rc = 0;
 
 	if (!ctx->nodfs && ctx->dfs_automount) {
-		rc = dns_resolve_unc(NULL, ctx->source, addr);
+		rc = dns_resolve_unc(ctx->net, NULL, ctx->source, addr);
 		if (!rc)
 			cifs_set_port(addr, ctx->port);
 		ctx->dfs_automount = false;
diff --git a/fs/smb/client/dfs_cache.c b/fs/smb/client/dfs_cache.c
index 0276a9d..86e8638 100644
--- a/fs/smb/client/dfs_cache.c
+++ b/fs/smb/client/dfs_cache.c
@@ -1143,7 +1143,7 @@ static bool target_share_equal(struct cifs_tcon *tcon, const char *s1)
 	 * Resolve share's hostname and check if server address matches.  Otherwise just ignore it
 	 * as we could not have upcall to resolve hostname or failed to convert ip address.
 	 */
-	rc = dns_resolve_unc(server->dns_dom, s1, (struct sockaddr *)&ss);
+	rc = dns_resolve_unc(cifs_net_ns(server), server->dns_dom, s1, (struct sockaddr *)&ss);
 	if (rc < 0)
 		return true;
 
diff --git a/fs/smb/client/dns_resolve.c b/fs/smb/client/dns_resolve.c
index de7f4b3..be66435 100644
--- a/fs/smb/client/dns_resolve.c
+++ b/fs/smb/client/dns_resolve.c
@@ -20,12 +20,12 @@
 #include "cifsproto.h"
 #include "cifs_debug.h"
 
-static int resolve_name(const char *name, size_t namelen, struct sockaddr *addr)
+static int resolve_name(struct net *net, const char *name, size_t namelen, struct sockaddr *addr)
 {
 	char *ip;
 	int rc;
 
-	rc = dns_query(current->nsproxy->net_ns, NULL, name,
+	rc = dns_query(net, NULL, name,
 		       namelen, NULL, &ip, NULL, false);
 	if (rc < 0) {
 		cifs_dbg(FYI, "%s: unable to resolve: %*.*s\n",
@@ -49,6 +49,7 @@ static int resolve_name(const char *name, size_t namelen, struct sockaddr *addr)
 
 /**
  * dns_resolve_name - Perform an upcall to resolve hostname to an ip address.
+ * @net: Network namespace to look the name up in
  * @dom: DNS domain name (or NULL)
  * @name: Name to look up
  * @namelen: Length of name
@@ -56,7 +57,7 @@ static int resolve_name(const char *name, size_t namelen, struct sockaddr *addr)
  *
  * Returns zero on success, -ve code otherwise.
  */
-int dns_resolve_name(const char *dom, const char *name,
+int dns_resolve_name(struct net *net, const char *dom, const char *name,
 		     size_t namelen, struct sockaddr *ip_addr)
 {
 	size_t len;
@@ -87,10 +88,10 @@ int dns_resolve_name(const char *dom, const char *name,
 			return -ENOMEM;
 
 		scnprintf(s, len, "%.*s.%s", (int)namelen, name, dom);
-		rc = resolve_name(s, len - 1, ip_addr);
+		rc = resolve_name(net, s, len - 1, ip_addr);
 		kfree(s);
 		if (!rc)
 			return 0;
 	}
-	return resolve_name(name, namelen, ip_addr);
+	return resolve_name(net, name, namelen, ip_addr);
 }
diff --git a/fs/smb/client/dns_resolve.h b/fs/smb/client/dns_resolve.h
index 951fbab..ef5ad8e 100644
--- a/fs/smb/client/dns_resolve.h
+++ b/fs/smb/client/dns_resolve.h
@@ -15,10 +15,10 @@
 #include "cifsglob.h"
 #include "cifsproto.h"
 
-int dns_resolve_name(const char *dom, const char *name, size_t namelen,
+int dns_resolve_name(struct net *net, const char *dom, const char *name, size_t namelen,
 		     struct sockaddr *ip_addr);
 
-static inline int dns_resolve_unc(const char *dom, const char *unc,
+static inline int dns_resolve_unc(struct net *net, const char *dom, const char *unc,
 				  struct sockaddr *ip_addr)
 {
 	const char *name;
@@ -31,7 +31,7 @@ static inline int dns_resolve_unc(const char *dom, const char *unc,
 	if (!namelen)
 		return -EINVAL;
 
-	return dns_resolve_name(dom, name, namelen, ip_addr);
+	return dns_resolve_name(net, dom, name, namelen, ip_addr);
 }
 
 #endif /* _DNS_RESOLVE_H */
diff --git a/fs/smb/client/fs_context.h b/fs/smb/client/fs_context.h
index a80a5ca..0d4dded 100644
--- a/fs/smb/client/fs_context.h
+++ b/fs/smb/client/fs_context.h
@@ -332,6 +332,7 @@ struct smb3_fs_context {
 	int unicode;
 	char *leaf_fullpath;
 	struct cifs_ses *dfs_root_ses;
+	struct net *net; /* borrowed from fc->net_ns, set during cifs_smb3_do_mount() only */
 	bool dfs_automount:1; /* set for dfs automount only */
 	enum cifs_reparse_type reparse_type;
 	enum cifs_symlink_type symlink_type;
diff --git a/fs/smb/client/misc.c b/fs/smb/client/misc.c
index e0110f2..4c6b8a4 100644
--- a/fs/smb/client/misc.c
+++ b/fs/smb/client/misc.c
@@ -994,7 +994,7 @@ int match_target_ip(struct TCP_Server_Info *server,
 
 	*result = false;
 
-	rc = dns_resolve_name(server->dns_dom, host, hostlen,
+	rc = dns_resolve_name(cifs_net_ns(server), server->dns_dom, host, hostlen,
 			      (struct sockaddr *)&ss);
 	if (rc < 0)
 		return rc;
diff --git a/fs/smb/client/namespace.c b/fs/smb/client/namespace.c
index 52a51b0..3b56dc7 100644
--- a/fs/smb/client/namespace.c
+++ b/fs/smb/client/namespace.c
@@ -226,6 +226,15 @@ static struct vfsmount *cifs_do_automount(struct path *path)
 	if (IS_ERR(fc))
 		return ERR_CAST(fc);
 
+	/*
+	 * Connect from the network namespace of the parent mount, not from that
+	 * of the task that happens to walk into the mountpoint.
+	 */
+	if (fc->net_ns != cifs_net_ns(ses->server)) {
+		put_net(fc->net_ns);
+		fc->net_ns = get_net(cifs_net_ns(ses->server));
+	}
+
 	ctx = smb3_fc2context(fc);
 
 	page = alloc_dentry_path();

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
