Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797174631;
	b=YBJBMz8eZenoqGgH2HulIahTE2ANu2RmYGuXrShVXiZt69ztyLzQNRPVogV44TyXyKfE
	 5/X3bmTukO7aPySBtCmdp/BSvi8eBk7eEW9V3o8S92txnXdiANs7QCSx+smD0ogQbwGky
	 BAgU+IjvHTUuRyx21zA+rgs6pV9YbyvUcv4SFugrbk3sntrTrP58nEUiAC5qD782WmoeV
	 njO4DIq2vGplrsX2kgUnkBJUMDyNsZf7ScJiVesP1dWJVmE54Jb+7tgic1y3C0WsyZX+A
	 NCzb7zHplRmb6S1cBPNEqylvxxGNxllCKE5flzpMXUxX0fF530I7YkzRM+O3f5AAblA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797174631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CJk7Z1FNOm9Vj8LVXUW7XQp3Z17I/WYx3ilUDbjujKw=;
	b=MTLkWIiQ8FlrayniJ+lXWQ3hvtpe+Xy2HXY8GfJlDTiu8G7ovNI25D9bvko7+A6Ltp95
	 IvhcWVs5P2HiA857J7Fj5xpu+L3/ZPbnAlk8rWACbFGO1YiJS0wYoeJtxzG8aqY0mmnYR
	 Ef8k9Vf5ICD8/a5iP/n1oYSSi6HZcZgIaFQOtsiPVYbm+D2LwlcUewmE5dHpJXq5bycbk
	 3j4DKoFyEi/QaLHOV19nGOoq0+s0a6az1/7Hw/hG9d6S4niqsetvlyutmR2XSUqfC8QAp
	 gWEFJTboPC+7VHVYD+ZiGA3GHCko33Yu+Re//hzDptkrP/VocyYnLViThbupLcBw0hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kNcIBYtl;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B5E8606A31D
	for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 15:10:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B5E8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kNcIBYtl
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-389abda70cbso3236108eec.0
        for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 07:10:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797174630; x=1797779430; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CJk7Z1FNOm9Vj8LVXUW7XQp3Z17I/WYx3ilUDbjujKw=;
        b=kNcIBYtlUB02ChcKWO3LvhHXfzfbC4Cx0xr/Ee6VPo5unIvRgcXzgE81duAcjbKSV/
         woQAu0W+2ytGN/m0AXaxopZqGL1tTHeRY/x2761FbAQ0KuF2aedQwJrpwdssdr/yHYKR
         9aTRhWDXX5L7Z5gflFKIi1ObRiIicFdh7pUDaJH16Ogrq/226LDyQZqqD7AV+DawHsNI
         V28Oix9ChpzezSbwA+UiqI1mz+XTMJxRZqX30zsjHASPll48eXqirmMhkmxYFRsFOecn
         DmSsuxbr98nnpVGg2da6Q64l/zE2cgpdHmu23DvQdDPVkHZ9D4mAm87dm1KnZfhGpRq8
         3C4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797174630; x=1797779430;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CJk7Z1FNOm9Vj8LVXUW7XQp3Z17I/WYx3ilUDbjujKw=;
        b=pobXo3XIYXKmFlW5teVsDO2ET8AVXMy1DO266d12KO4iXhPgzqbTv5pcVnwU22lqII
         DK5VGDy3cXU1Aq/szyYT3EgcshJM12TosmKvGp4J0Oc+D3uyfJOK8gsqrXr1PBGs1FLt
         rgxUc8HiZD+bJN3e1PLEIMc7WJpHMmSuPfYwAl1cXLszG46Xf1i/Lanig9D6mOaHeE58
         TpLc1y8Bnd0C7I0t/3HUB8A4cdvxRAxSoxVYCEccL1zsit0a78ZVxBdkRKC5Zq3gIY2D
         1a2r9ZQzIVzn09Vs0N4wseT8HG3bAh6dQUCP6MboGskJztSZeeEzDgWTHsMWttdrdTTa
         7YWg==
X-Forwarded-Encrypted: i=1; AL+hErGpUziZXIyG3eQrXi3RrJyW147uMSU9QoZXmhFenYNWs3IEnouh0TerL2frye9Gh6XLxP7HiboTV+37@vger.kernel.org
X-Gm-Message-State: AB4q+uFAIsG9tinZwgDCE/OyS+ULs/UJLLX9cOK7wHbKmupZdMskcDUJ
	jC48CkfBme8Ehj2RXxiuCg23D6Rm335iXqarVzDET4tlLVeX6c6bzmo=
X-Gm-Gg: AZFdTZdOY28Ur22pcMf6Nw/6E5PhlC1kMHB0mL8uYJG/QAxFPToQZ/avMAM5Gul05JM
	+gBhlTDrsJnTDh3LA1phVhYqS2HsxP86XDxjDa9fFomtHZGOwUGzlWMqfeR3boPEnSVrgYqwznV
	N9UADFF4eXEusez3eu7vPkEhWUntqOV8iiIC2yVBbc2iVBpsYQIDtJI19D6r9PVs6qZbtAnFErP
	qguQoP/Ai0oRlrJEoIMvHqXWKrf1+rZHPwVniyjzj8+v/yqVXJNPXmxKP1OR9JwhCi05ZwMpzey
	yNRqcwU8EO6M3qSi9mQkrzNq48iAZkemtBPcwSATS2z47S5jgKRSyDMhgyzk2D+XwkQAUu8D2gf
	LxwZ2RKbFCjSp7Q/7wpkcal8FYakNoaV5xPajAMFzyH65QJB+Mjg69lUJj5RNDBSLW/ZvdVUR8U
	tSfbOLXjgHYWjfICel6qFj0xAXSb71KpQfBuIVNB0s1JAx0GYx1ao/GXFjqCcicKSCh/A4J3hJ7
	N7Zr+q6ZXGk1TpeNbTV/qNxcH+xs5Jx3wfsE86qsq9Z1g1tg07Dlm03vdcBYd5HS62v01qystfH
	BCzn8z9bk3UhZCCHCjpQWcofPOQ2Xk7t0Lg3xAdFUQ37tOiUlCE=
X-Received: by 2002:a05:7300:e82a:b0:387:312c:1d5f with SMTP id 5a478bee46e88-389f63d12bfmr5792029eec.21.1797174629882;
        Sun, 13 Dec 2026 07:10:29 -0800 (PST)
Received: from noppe-desktop-g.flets-east.jp ([2400:2411:be21:7a00:c53f:7df:49c0:e58e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d76efsm20880263eec.17.2026.12.13.07.10.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 07:10:29 -0800 (PST)
From: Taigo Nakajima <noppe18@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Ian Bridges <icb@fastmail.org>,
	linux-cifs@vger.kernel.org
Subject: [PATCH 1/2] ksmbd: disconnect on invalid negotiate info
Date: Mon, 14 Dec 2026 00:09:19 +0900
Message-ID: <20261213150920.4180971-2-noppe18@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213150920.4180971-1-noppe18@gmail.com>
References: <20261213150920.4180971-1-noppe18@gmail.com>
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

FSCTL_VALIDATE_NEGOTIATE_INFO lets a client find out that its NEGOTIATE
request was changed on the way to the server. MS-SMB2 3.3.5.15.12
requires the server to terminate the connection when the values in the
request do not match that NEGOTIATE, when MaxOutputResponse is too small
for the response, and when the connection uses SMB 3.1.1.

ksmbd detects a mismatch and a small MaxOutputResponse, but it answers
with a signed STATUS_INVALID_PARAMETER and keeps the connection. On an
SMB 3.1.1 connection it handles the request as on any other dialect.

Not every client gives up on that error. libsmb in Samba takes a signed
STATUS_INVALID_PARAMETER to mean that the server does not support the
request, so smbclient keeps using a connection that was downgraded from
SMB 3.1.1 to SMB 3.0.

Terminate the connection without a response in these cases. A request
that is too short for its dialect count is still answered with
STATUS_INVALID_PARAMETER.

MS-SMB2 also requires a server that implements SMB 3.1.1 to compare the
Dialects array with the one from the NEGOTIATE. ksmbd does not store that
one, and the check of the greatest common dialect already catches a
downgrade, so this is not added.

This has a side effect on cifs.ko. When two mounts share an SMB 3.0 or
3.0.2 connection and only one of them uses "sign", the second one sends a
SecurityMode that was not in the NEGOTIATE, and its mount fails. That is
not new, but the shared connection is now dropped as well, so the first
mount has to reconnect.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Link: https://lore.kernel.org/linux-cifs/CA+wkgVBwKfDNz1fC=wsX12f5aXqwsLO0h0OUuGEzFHhZeEwMmg@mail.gmail.com/
Suggested-by: Ian Bridges <icb@fastmail.org>
Signed-off-by: Taigo Nakajima <noppe18@gmail.com>
---
 fs/smb/server/smb2pdu.c | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 876b15ac99..b0d3bc2255 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -12020,22 +12020,22 @@ static int fsctl_validate_negotiate_info(struct ksmbd_conn *conn,
 	dialect = ksmbd_lookup_dialect_by_id(neg_req->Dialects,
 					     neg_req->DialectCount);
 	if (dialect == BAD_PROT_ID || dialect != conn->dialect) {
-		ret = -EINVAL;
+		ret = -ECONNABORTED;
 		goto err_out;
 	}
 
 	if (memcmp(neg_req->Guid, conn->ClientGUID, SMB2_CLIENT_GUID_SIZE)) {
-		ret = -EINVAL;
+		ret = -ECONNABORTED;
 		goto err_out;
 	}
 
 	if (le16_to_cpu(neg_req->SecurityMode) != conn->cli_sec_mode) {
-		ret = -EINVAL;
+		ret = -ECONNABORTED;
 		goto err_out;
 	}
 
 	if (le32_to_cpu(neg_req->Capabilities) != conn->cli_cap) {
-		ret = -EINVAL;
+		ret = -ECONNABORTED;
 		goto err_out;
 	}
 
@@ -12525,6 +12525,12 @@ int smb2_ioctl(struct ksmbd_work *work)
 			goto out;
 		}
 
+		/* MS-SMB2 3.3.5.15.12 ends the connection in these cases. */
+		if (conn->dialect == SMB311_PROT_ID ||
+		    le32_to_cpu(req->MaxOutputResponse) <
+		    sizeof(struct validate_negotiate_info_rsp))
+			goto abort_conn;
+
 		if (in_buf_len < offsetof(struct validate_negotiate_info_req,
 					  Dialects)) {
 			ret = -EINVAL;
@@ -12540,6 +12546,8 @@ int smb2_ioctl(struct ksmbd_work *work)
 			(struct validate_negotiate_info_req *)buffer,
 			(struct validate_negotiate_info_rsp *)&rsp->Buffer[0],
 			in_buf_len);
+		if (ret == -ECONNABORTED)
+			goto abort_conn;
 		if (ret < 0)
 			goto out;
 
@@ -12911,6 +12919,12 @@ int smb2_ioctl(struct ksmbd_work *work)
 out2:
 	smb2_set_err_rsp(work);
 	return ret;
+
+abort_conn:
+	pr_err_ratelimited("Invalid negotiate info from client, disconnecting\n");
+	work->send_no_response = 1;
+	ksmbd_conn_abort(conn);
+	return -ECONNABORTED;
 }
 
 /**
-- 
2.43.0

