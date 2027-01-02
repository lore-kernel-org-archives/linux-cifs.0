Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798888075;
	b=oiAFE8Ft6aGua/LnhT+tE4TTj94WDrdJJ/ozpnQ62jyVfV0thxg99stgkvBcua5ehSIC
	 1laahGjdXg7gxeerItmIp8uwklMnTi/KwKia8SoKflQunpcCjBULX4bHveqEFMwpE43d+
	 1SarKVS+d046jDFBC2KlP0XUSR2ARWLkA5UD1m07b6g+UGz5rPB3HD3okcrvSmvISVeAg
	 DbZSybl/hzIeeQ9ZYMk25odQQegq8A6mvKPEfKEP3eYMK4K+x/RPdhRes+NHJzjmkxxJ7
	 Me22Wc5TJk/Rfoa4kSkn70j/dAqVGVnODg3ysh3bpFE+94QUn1h+1EbGoHZ3q6naXbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798888075;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fy1T49Jrgss1wFMb9eSMSLYo6sO6tSUISvJctcdM9q8=;
	b=cbOedfpWbPJP7PPKQlJ+je/PFjCYxp9zMJVLnZYQ5l3PkeKysOTjm26NpB8SvmrNsEmL
	 lcjJg49Xz9v/v0lVK3YWwK7FFM52TLlFoX4Kv7R5O8EM22w+Do1wUOSscdKnhvXxIg/+3
	 qgKxMkDYEb3a7+1qwkiXgRWJmfweQiEZNCoC927LJHtHFx2yK3bgzuXNw38XxivirSgMT
	 bk0IQt6pUha27lryZDWFysVYgrPdfq0PTYOgHQSdiW5IX6t/+l3R8MRpfzUHZ4me/iLsX
	 llXHJfLVPTKdZlaHOnR+B/GW28HWUodIe3/MJXr/4SUvcUgJtvXHeCKGep8kHcZENKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LNIUj9DE;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4FF5606A696
	for <linux-cifs@vger.kernel.org>; Sat,  2 Jan 2027 11:07:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4FF5606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LNIUj9DE
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so83117425e9.2
        for <linux-cifs@vger.kernel.org>; Sat, 02 Jan 2027 03:07:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798888073; x=1799492873; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fy1T49Jrgss1wFMb9eSMSLYo6sO6tSUISvJctcdM9q8=;
        b=LNIUj9DEBWl+hMb8YuHEWrbBKfb2j9N6Gkg2Jon7WvkEcPuKTdh8+hFR741R+McdmR
         obXkYiPOTd5GFThw0rd6hIjDAkteEgu991Os2MsTqiM8b8gbGjfS1lERdoPtFq4O6FHk
         mPSEErAL9kTKAURarR+u1LIfZfgEduxScgjZi5VCb93VSZLs9YfwRgUuZ+5RP2x62ZDg
         COvWsSZa+iH/s2xDH+BsmOw+8WyFuF9zxfddJz7Rua4KWW6LPGzjrSp5+PaXk+gaHKOe
         N/3ZMhJBJqexhx/gnopgoYfvsek9U+yyhx+rWOgXf9RLEejaBATo5mIL+SJOiwXg71z6
         JUdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798888073; x=1799492873;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fy1T49Jrgss1wFMb9eSMSLYo6sO6tSUISvJctcdM9q8=;
        b=ne6QGQJ8hgpwlTZyZMd2nvNCe0kri7AvtAKf26CZm09ieTqXIDHf4Ut5yu7E02tTtT
         UnKMqSGRbZfsOHm7gJrgWfV73kePufwdEm27VnsdmEjUGN4d0fucO1EvNSr8L74wySyo
         OSKZiIMcaAAeQ6M0lJo1UljEHFiAJsReXFfOUQj966wcR+HqHdvifmM8RI4Ufp8AzY90
         LZ74aMHvMp+QBmfFj5uynapkHwzG2H76d4OcT+7aZlskVgBhfyOkchL+gK8JFu+JU0Fu
         M1aZz68IQKSgeICH6L4O1cGIFzGDDrzX5oBjJuVdC6e3v3W1RQUFls+NAfUqj1Qlrp13
         x1Hg==
X-Forwarded-Encrypted: i=1; AL+hErHNmbQ+2FCkTuAzdEklG6r9AXKk4zNS8JdX+7IKUO/c4Vs7IQOua0fb+GUmt7XM8a9+b+Ynwk9QGev3@vger.kernel.org
X-Gm-Message-State: AB4q+uF+5m/y8tOeFAwbMLO5GMp29PhOt3L9An01O+R3EIArWQ3GFGhv
	7khlTN+bt99bRZDu4ay8G4zVY8sy43VVx2iZCZ0RxBoDpzOHNDZbrzuX
X-Gm-Gg: AZFdTZeEGnscOHKGFlc4BKdiKmq7OcxP1LQLXLLpqpnbbtKzUHkKZESfzRur4KZYwRt
	C6LVOJtha+V6rblsRViMc3vMXsgCEBa3bWeayawwyrmD3TnqbzcErsBPCdleIdZIM39wUQy6YM8
	PTMSDlPP/kqMUzgiFmg8CW4AcPPTjEys9MW0Ff2AHLmoT8Xs4d07QRJC5R+sEaWw40tEULUYjy6
	sls3uRtoi5K7NLRwiTqjPuL9ddlsOffD1chk87dXgEEO3p9hMdMHl4mdmwgdqMlUXC6EqKRvGQ/
	4WjQwnrOxll/q1R0jtZM28PXFJwloRj5RsKK0sj+uFu32fGK6tw0OHZi25E9NfL51BCc43XRYDf
	V7eA/7DzEnY+PFRKePUFvaXTp2lUCRoiE17fGRAZuBvCq2JOK3UWHEn5dgavwNHWFCLFeouGsKw
	nBqYjZy6vqygSB9MpRAxErxkRXVa/YyRH9s8dZp5Iptul1S7yGq9jkybi5YpaF72pWgCv9wCaUU
	q0fUDoZ3TUDBw2GpVxfBemP+zt2FmUJSJI2xb7xPf9Z4ee9DvyB1MnwvzGbsVmEZcbbe4ClpFeI
	9ltEuG3W3N+DrjDYcEv82Szi7NSmibDEBqdBQLeROm8anbMrziIYOyjCamlKMqlztcpFr6EY9pf
	5dHJVSL6FspTt/3KpKLs1KoH2zPZ+YPnhAFB7lkfohGgTqfRR0R9CIombIzXUeba2mcGqI7+o2t
	SqvaSgT6IYNKx1qzuEv8vkmGUqu8DTbuAVf89xzr0V+A==
X-Received: by 2002:a05:600d:82c5:b0:4bd:d328:8371 with SMTP id 5b1f17b1804b1-4bdd328864fmr472908375e9.9.1798888072921;
        Sat, 02 Jan 2027 03:07:52 -0800 (PST)
Received: from localhost ([2a0d:6fc2:4f8b:e900:7a8c:2814:6712:6d48])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bdb5d788e9sm782617425e9.5.2027.01.02.03.07.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 02 Jan 2027 03:07:52 -0800 (PST)
From: Rani Hod <rani.hod@gmail.com>
To: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Steve French <smfrench@gmail.com>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	linux-cifs@vger.kernel.org,
	Rani Hod <rani.hod@gmail.com>
Subject: [PATCH 6.6.y 6.12.y 6.18.y] ksmbd: close the connection after an incomplete send
Date: Sat,  2 Jan 2027 13:07:14 +0200
Message-ID: <20270102110713.303-2-rani.hod@gmail.com>
X-Mailer: git-send-email 2.47.3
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

If a client doesn't take data for more than 5 seconds
(KSMBD_TCP_SEND_TIMEOUT), for example because the network cable is
unplugged, ksmbd gives up sending. A part of the response can already be in
the socket buffer then, but the connection stays in use. When the client
reads again, it takes the next response for the rest of the incomplete one.
A READ then returns wrong data, and the client doesn't get an error.

kernel_sendmsg() only reports the timeout if nothing at all could be sent.
Otherwise it returns the number of bytes sent, and ksmbd doesn't compare it
with the size of the response.

Treat an incomplete send as an error, and close the connection after any
failed one before another response can be sent. The client reconnects and
repeats its requests.

This is not a backport. Mainline fixed the problem in v7.4 with commit
c0632d2010ff ("ksmbd: track delivery of queued TCP writes"), which adds a
send queue of its own to the TCP transport (about 300 lines) and depends on
other changes that are not in these trees. It is already in 7.3.y. This
patch only does what is needed to keep the stream intact.

Tested in QEMU (x86-64, KASAN and lockdep enabled) with 6.6.167, 6.12.124
and 6.18.71: a client sends 16 READs of 1 MB and then stops reading for 8
seconds. Without the patch it gets one wrong 1 MB block in a response with
STATUS_SUCCESS on each of them. With the patch, all data it gets is correct
and the connection is closed. Plain, signed and encrypted copies work as
before.

This patch was written with the help of an AI coding assistant (Claude
Opus 5.6).

Fixes: 0626e6641f6b ("cifsd: add server handler for central processing and tranport layers")
Cc: <stable@vger.kernel.org> # 6.6.x, 6.12.x, 6.18.x
Signed-off-by: Rani Hod <rani.hod@gmail.com>
---
 fs/smb/server/connection.c    | 6 ++++++
 fs/smb/server/transport_tcp.c | 6 +++++-
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/fs/smb/server/connection.c b/fs/smb/server/connection.c
index e8739b4..d25ce38 100644
--- a/fs/smb/server/connection.c
+++ b/fs/smb/server/connection.c
@@ -372,6 +372,12 @@ int ksmbd_conn_write(struct ksmbd_work *work)
 			get_rfc1002_len(work->iov[0].iov_base) + 4,
 			work->need_invalidate_rkey,
 			work->remote_key);
+	/*
+	 * A part of the message may already be in the socket. The client would
+	 * take anything sent after it for the rest of that message.
+	 */
+	if (sent < 0)
+		ksmbd_conn_abort(conn);
 	ksmbd_conn_unlock(conn);
 
 	if (sent < 0) {
diff --git a/fs/smb/server/transport_tcp.c b/fs/smb/server/transport_tcp.c
index 83ccf92..2f60900 100644
--- a/fs/smb/server/transport_tcp.c
+++ b/fs/smb/server/transport_tcp.c
@@ -437,8 +437,12 @@ static int ksmbd_tcp_writev(struct ksmbd_transport *t, struct kvec *iov,
 
 {
 	struct msghdr smb_msg = {.msg_flags = MSG_NOSIGNAL};
+	int ret;
+
+	ret = kernel_sendmsg(TCP_TRANS(t)->sock, &smb_msg, iov, nvecs, size);
 
-	return kernel_sendmsg(TCP_TRANS(t)->sock, &smb_msg, iov, nvecs, size);
+	/* A timeout in the middle of the message is only seen from its length */
+	return ret >= 0 && ret != size ? -EAGAIN : ret;
 }
 
 static void ksmbd_tcp_disconnect(struct ksmbd_transport *t)
-- 
2.43.0

