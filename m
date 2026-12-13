Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797129606;
	b=F6c+RpwaYKiIB5e+Hldra3pISrTOqVLh+U7c48uBauFpSVD159yVrlsiYot/Ngi4Xq7Q
	 R+NbQ/O8f6GiBnOhPo2Wu0PzVBSjJTlbhrXgNzTArbFppY8QH3lxTAPPX+o+ZTNXTzTzf
	 qCce9kG63j6xsXYLTSC7ERIdmd5sQIqxbUYn2WRy4RJUB2oGrSh8yuazgBhqEZNJGf163
	 eUW+Cs4SdlIdomtyCmm8uCfi5beVj8utXuTF+WssGw2Xe3XOgviCbf0ZV6LjbtCUviLR+
	 S7aL9VKy8xHSmLRcwd6EkWqdFAGcxdeSTvnJI0I9w8RbWagAyEJh5Ihbk9uR5Mgse+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797129606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ne4RkN76aJtmPms0su0feI421lYXVNYlU/v8/V3Wl4c=;
	b=vlnZMwI4juV0Tm+1YiQy08NpoLmG1pgLhPkt4EDRNxN/CLUmS1NR9g0H/mgduJZmu2h8
	 SB7KeX8yPjC71XXR5fAzYHMQ36LntDd+D7b33BME9mo20U7dsnDprNnPvfx+gQnkEvG4L
	 hJy9N8yGkAdgLeDi/SCpV7zjmkTVsgMrClAupNyep2fzQX/tO8iK+grQglHjSj/NvukEi
	 LxwPRS0mQ2J69kElT/oFlFIB3l4SFY7YgAJJiU9vtJqIAD54EDGFa7Y+xGz2DagSsnBEF
	 +cXTOLHt9hCnSNFRo+fk5lu8Fjq7bseRxAktyq+EPtIG7lhBOADhqo8Pe3txBBxkX4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gjQOulb8;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F752606A31D
	for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 02:40:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F752606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gjQOulb8
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-55e97f091c8so17336441cf.0
        for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 18:40:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797129605; x=1797734405; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ne4RkN76aJtmPms0su0feI421lYXVNYlU/v8/V3Wl4c=;
        b=gjQOulb8q74iMUy9Z0JVgTnDopSIs9R0mMd/6tfuETl5aRE5u2my6yOwp88AUfpEsS
         rRHcFgKiAQV3xZvVciuaxw1uACvtlMbO6fewEhg7DPfve7UYUN5+55I7VMbazcZLBWxY
         1qnZYG4n558/h0jUQOwi2/TxYffnb4c8bNCbL18TQV9AZVsJuXohQ+ugeXURzYCYA8eS
         L55z15rq+CptR0yZFwSmT9bIlb57gs5F5pcRC6dpgOylYpM1dVcDJU13oYvf2RRwsuee
         h5NqihfDFY3X1qfYT/Sob+BwncXtsTN0CdANxN4qnjGxjDbZnvd8KrpoEmXCHDwcvnkd
         Wtaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797129605; x=1797734405;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ne4RkN76aJtmPms0su0feI421lYXVNYlU/v8/V3Wl4c=;
        b=c/tle7Kj/Ep7yPTxepztQuHnfX7ayR2fJOwqgvGHI2iyeXT9FLCIgjIaLgzxjNV2nV
         c76yHyzHARqXzErMwTG0ex0nq8O5WQUtyZSWtdG7tlv/QWswHkpFDVI82FTKOHB5yosT
         SPCL51K8FrUv0GS3LLO6+e9pv7v78SWflgD0Y4bVIOWKcwtmI6+AOyEy4S7yT8wGYcZP
         m6y6OkOlMe/CqFanjtMC2BlarCq660kz6n5I3HD42kbdTXzRWKwfxT2GQbdt0955n8Tr
         vs9YSXd9dTM3/gSKcVUJ88c2BPpC6rBnHQXx6MRMo+DLrBpmtVymzi8oqlWzaVvRxvNn
         2euw==
X-Forwarded-Encrypted: i=1; AL+hErFTQguoCBvCuC9KZBWYri2M644eEHnEq1lxclL3AJ7v74l4VG7mpZppMpveI1T9EWeDSbs0pLYumXBw@vger.kernel.org
X-Gm-Message-State: APuU4Z8pBf2CvnVB6evn9iS7Wo4UhUy2cOLT5byqfjHZ+qmlbPuBbm8q
	83fGaH/co1eaS0IO0IHzE9mGhlP18rfv8oWKxtX+loek5Yztv1ACJp4P
X-Gm-Gg: AZFdTZcnjP3VVWlyrTtdQtO+yYxx9/dCFDGLfqHpBwkQ9zuo2xi82XdK0Hm+TXVCpZ6
	2Q2h+yP5x6lXjUUYUBZtD0455JO8z2AGqh1f2EVn/UdiKxt/ST6ihxU+aCGZHyILA193ZqSUDww
	q+7zEqkXNryWRGjkolMTJD6GIRfbN+IXJ9i2xY3cSz30baH9iK4dz+4i/+SOK2WdDVsxZzJYVlp
	Yw4Ermg2Z4HqyCTZDAHWolsfdP3E7ukM+EbQts91bgbcN6BFdojxwHt7Z4V2YUs0eFUNPNVl6Rz
	LdpdD1Hr9voUjHSktkb+oEjulhqKAu22VmgJ0dud57ufh2ifWT5Kv2LFMj3OctFs1nwGTyg/fdc
	QprvF6PIZeF18d2TYBmwr7lDXRHxVVBwxv5yuD5pbtN+ZyBS30dzEexUT7pYxuc2ePFde7BDNa1
	gNM6izDXzvXOn5xhUSluHxve1VgOHq0u1y9dAH/3KjUsIpI1rin6gUQJhx8yuk+KTspid1T2clU
	h+ievcv29b2m/3hfUHeLRxXSw6ZUZwTX/c0ynPixAGhzXZIUu+7zFMMitEgPd9RMyoImb9GnGfw
	YJZlQUx7iKcQ71doP4mNpB9wmyMlX5dlj9g=
X-Received: by 2002:ac8:1098:0:b0:55f:92e1:1920 with SMTP id d75a77b69052e-55f92e11baamr1078651cf.11.1797129605311;
        Sat, 12 Dec 2026 18:40:05 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id d75a77b69052e-55f2fd49a91sm4662781cf.13.2026.12.12.18.40.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 18:40:05 -0800 (PST)
From: "Peter Graham" <petegeeg@gmail.com>
To: "Paulo Alcantara" <pc@manguebit.org>,
 "Namjae Jeon" <linkinjeon@kernel.org>
Cc: "Ronnie Sahlberg" <ronniesahlberg@gmail.com>,
 "Shyam Prasad N" <sprasad@microsoft.com>, "Tom Talpey" <tom@talpey.com>,
 "Bharath SM" <bharathsm@microsoft.com>, <linux-cifs@vger.kernel.org>,
 <stable@vger.kernel.org>
Subject: [PATCH] smb: client: act on a pending mapping invalidation before caching on open
Date: Sat, 12 Dec 2026 21:26:40 -0500
Message-ID: <20261213022640.22ab5b4477977644@gmail.com>
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When an open or reconnect refreshes attributes while the client holds no
read caching, cifs_revalidate_cache() only sets CIFS_INO_INVALID_MAPPING.
Nothing acts on it before read caching is granted: a reopen within
actimeo ran cifs_revalidate_mapping() in d_revalidate before the refresh,
cifs_atomic_open() of an uncached hard link skips d_revalidate even with
actimeo=0, and cifs_reopen_file() refreshes attributes before set_fid().
Reads then trust the stale page cache and netfs's old zero_point,
returning zeros for peer-appended data and writing them back on write.
Act on any pending invalidation in cifs_new_fileinfo() before granting
caching, and decline caching if that fails or is pending on reconnect.

Fixes: 3ee1a1fc3981 ("cifs: Cut over to using netfslib")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Assisted-by: Gemini:gemini-4-neon
Signed-off-by: Peter Graham <petegeeg@gmail.com>
---
Tested in arm64 QEMU VMs on cifs-next (a1cf2d52a8ec) against ksmbd with
two mounts (leases on/off, actimeo 0/1, reopen, hard-link atomic_open,
reconnect, and LOCKDEP): zero reads and data loss no longer reproduce.
A minimal reproducer is available privately to maintainers on request.

 fs/smb/client/file.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index 2cc54cc15..36b12faf4 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -1175,6 +1175,10 @@ struct cifsFileInfo *cifs_new_fileinfo(struct cifs_fid *fid, struct file *file,
 		oplock = 0;
 	}
 
+	/* Invalidate a stale mapping before read caching is granted. */
+	if (cifs_revalidate_mapping(inode))
+		oplock = 0;
+
 	cifs_down_write(&cinode->lock_sem);
 	list_add(&fdlocks->llist, &cinode->llist);
 	up_write(&cinode->lock_sem);
@@ -1945,6 +1949,10 @@ cifs_reopen_file(struct cifsFileInfo *cfile, bool can_flush, unsigned int flags)
 		oplock = 0;
 	}
 
+	/* Do not grant read caching while a mapping invalidation is pending. */
+	if (test_bit(CIFS_INO_INVALID_MAPPING, &cinode->flags))
+		oplock = 0;
+
 	scoped_guard(spinlock, &cinode->open_file_lock)
 		server->ops->set_fid(cfile, &cfile->fid, oplock);
 	if (oparms.reconnect)
-- 
2.53.0
