Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216322;
	b=5q9mSABP5S+nI3WsqF7e8jD2Ouf4a+5OHylbNKvvevI4TvHSILzQjsRGiQR82xrBUFQs
	 025DzklIFvRuh/uJUkyyMVoSNfiQqi9YjVNA7oXKPvoIEtagOcLluCF4BDlBlXEo0DqW5
	 9BxKbshxI2BLhfpFaXiRc2sdoei4miRc0wvxzMK1zjE5CiZZOfbWxIcPMjXzHiJhhqZMc
	 ilm4FnH86Odd5iIB3gwrjRws2ytURDmclliU/G7iceNBLDczXd6KUVeTQ1VYStAj7z9ds
	 FVvirseUVlna6vs1sDdMZlN1Jp/uMdZVE9p/zcnqR2Rvph3w+Dk+ElgRw48eFTb84Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216322;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:Content-Type:Mime-Version:Subject:In-Reply-To:
	 Date:Cc:Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=AsvK/8uO31EfADuJ11RdK6TI5sE8sq6fVhUgTuRnEa0=;
	b=oPUuaz+NmRHhxSl1JsiIGVW1pX+DQdVLWPdgmcDbuYpsUPF7U/owXcWJwUnMGsIEb/H6
	 1FDBF8qxuUTHzeHJWQ65FQ63Pj1mZfyCvGoLdSRnb6120uV2gPYWy8oRcMsgwQQMMnrLZ
	 kmXsas9l8sXnFiGZad2YZgT3TLEdRLnlk8utNGiPfGA6QiQC8mHOlbQruKbeLdnZi5t+X
	 A97xWQicvBAa64NkL93W3OgLQ8gATstulyMagckknhI9iiNpMqmiZgnoSh6zZN8XHCptU
	 KDa6q+CDCg/CuyrJRzuB0nLLaMgFg9KpH8aNw9mYa6YwOEanqMWGa8ySkBm7Vie5Rig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eon8vFmU;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 559C6606A329
	for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 16:32:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 559C6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eon8vFmU
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso2302314f8f.0
        for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 08:32:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798216321; x=1798821121; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:subject:mime-version:content-type:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AsvK/8uO31EfADuJ11RdK6TI5sE8sq6fVhUgTuRnEa0=;
        b=Eon8vFmUKs/NoojoOrscc6Sa/pg2dg3Okcc8eABj9OPFo+UaNAGcVpSWZIO+KUDrWB
         VvjjYkBAyMgeH1ks6Hj2g4HHYbpInJhCGibkn1JxrhJfY1eh+5lffMgGiLwGdFYNo1cg
         2cEZFDXRB6otrX3PajalPYdNMySRcJTY4GOR7i5y+HQHuzGat0nFot9N+slHDbUVVjfQ
         JlKXCK4SDVLAQcXHL6VxCFiiYQinIB3Y0Ff4RELWoBTh70CkXT3lPv1YJunzSuERg1uv
         /hGts6UvkQUn2NZVrb1rUANoTKAuaEXHyJUm11g2xIV0hn0loGZKbO9snTiEissbEVFB
         KmzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798216321; x=1798821121;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:subject:mime-version:content-type:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AsvK/8uO31EfADuJ11RdK6TI5sE8sq6fVhUgTuRnEa0=;
        b=yEBB+50tytqs6qnfs45PqfHNYguhi1y1WcESUKqZGqdFd55ZdgoPeG5ZVjb5+rnQm/
         0FNBy+fCaH2fBUTxB8zOGm9UOdsEBvGw9j7FM9calUGK86BWp5+SArCxRb6tAXoBqCi+
         +7424RyAgtc+gVzk50MUCXqDGnYO0t7kSbremRd932sFNn9/zGdjDLh8BiVoJrxh2O8U
         UyHzVA1qnqhgYrdkM9UcyrxcnvDaMlnKG7X/X5v7SsRaB4gPSp8MMVZU7/yxFXRuF6fi
         ogIHCnVYlIJVYdzsbiGZRSCljePj99l8Bwxp5vyhvCdoObZuSlWLOnCUC8Xb7yZuTIii
         hLqQ==
X-Gm-Message-State: AB4q+uGW3xXgiZsKEq5vIcGfa7uELhy5TzX2oax7oNOlowypwoErTzQn
	NbLFPkD6JwjC01cdkJg1jCfGa6VQNse1dlpriBCEqu+RxxqP7S3cfnm0
X-Gm-Gg: AZFdTZfcGi/URqawG/uWK92qVFqI4zfSQNCYoku0SJ8U1YikMZawZQ2t9Sxz7X4pnxW
	CTyLFsGTXTVr1Z9gUF/Ath6KnJr3apMz5CNWOY78xjF2GDfeKQlG3qGkOfqxdHcE3fGUAfUSs6R
	xABwUU908Q5QjJXGChL6yFqpnzRIQ9oEeBppQcqKVPktqdS+Xdh5ZJ0HbNoDJNnYsY02+GJKLq8
	F2Z+tbjs27pF30qPOipatg9T4pz4R5PcQ86F7RdWl02nuEjHMptjeA1ttWT8YHJnEob8PS7ymI9
	fNvNk4gWCKuu7M4wbum9Xmaz7sP474FQvLBp4PGkf7TKtPkOh+8FJkIyJP4S7lQ7ayDlnqDKPo3
	HFVME44ckWGsIKVF4WSt8IRPa71i4QUjq4+vVAOc8l3gMT7vyOboyDxml5k/UtfDeDzNJec3m1w
	DIDJgPqehZrOqHJ7rN4RYlG44HyO++nFTTXP+XB0WNaPL5+bLLk8tsY3XODHm6qaP+R0H8SAyb2
	5c4hWTU7bRd/C41E/J9ruEp3uOlxl0exPet+wbFlm0h/hY8VTofwhRXpY65AJHwoR+nShBjh84N
	XSNMei2W311A7Res4AV75LAPeOkMX7BSwhbkWnx8R3AdC62P17VLWX6EYtkSmKVTLLEeFaG2Gs9
	qMJCy/r7eoAC5/aq8+YmDRTEyMVlGuomw2niqlPcLlrJi/2V5CBiuHj4=
X-Received: by 2002:a5d:5f86:0:b0:4ab:1d39:92c3 with SMTP id ffacd0b85a97d-4eff7c2179fmr23233001f8f.20.1798216320662;
        Fri, 25 Dec 2026 08:32:00 -0800 (PST)
Received: from smtpclient.apple (athedsl-4450069.home.otenet.gr. [79.129.215.5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a372csm19011129f8f.16.2026.12.25.08.31.59
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 25 Dec 2026 08:32:00 -0800 (PST)
From: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
X-Google-Original-From: Michail Andreas Michalopoulos <Mike.michalo@gmail.com>
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.700.51.1.1\))
Subject: Re: [PATCH v9 1/3] ksmbd: use file credentials for writes and copy
 operations
In-Reply-To: <20261225141750.55994-1-linkinjeon@kernel.org>
Date: Fri, 25 Dec 2026 18:31:47 +0200
Cc: linux-cifs@vger.kernel.org,
 senozhatsky@chromium.org,
 tom@talpey.com,
 atteh.mailbox@gmail.com,
 chenxiaosong@chenxiaosong.com,
 chenxiaosong@kylinos.cn,
 icb@fastmail.org,
 wangzhaolong633@gmail.com
Content-Transfer-Encoding: quoted-printable
Message-Id: <C2983874-D55E-4F5A-B245-30C3A19AD72D@gmail.com>
References: <20261225141750.55994-1-linkinjeon@kernel.org>
To: Namjae Jeon <linkinjeon@kernel.org>
X-Mailer: Apple Mail (2.3864.700.51.1.1)

Hi Namjae!

I tested v9 1/3 with the rest of the series on 63882ae6933, on ext4 with
a KASAN and lockdep kernel, next to the same tree without the series.

These work as described, with a 10 MiB quota for the user:
- 50 MiB duplicate extents stop at 10 MiB with STATUS_QUOTA_EXCEEDED.
  Without the series, all 50 MiB were written.
- COPYCHUNK with four 1 MiB chunks and 2.5 MiB left reports 2 chunks and
  2621440 bytes in total. The copied data is right.
- A non-root write to a root-owned 4777 file clears the setuid bit, and =
a
  non-root user can no longer use the ext4 reserved blocks.
- CANCEL and a disconnect both stop a 180 MiB duplicate extents copy
  after about 1 MiB more. CANCEL gets STATUS_CANCELLED.

One problem, which Sashiko also pointed out: if a CREATE asks for more
allocation than the quota allows, it now fails, but it still has side
effects.
- With FILE_DELETE_ON_CLOSE on an existing file, the CREATE fails with
  STATUS_QUOTA_EXCEEDED and the file is deleted.
- With FILE_CREATE, the new empty file stays, so a retry gets
  STATUS_OBJECT_NAME_COLLISION.
- ext4 keeps the blocks it had already allocated. After a failed 50 MiB
  request, a 100-byte file held the user's whole 10 MiB quota.

The change below, on top of the series, fixes the first two. A new file =
is
removed again, which also frees its blocks. On an existing file, the
blocks still stay.

--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -5852,11 +5852,6 @@ int smb2_open(struct ksmbd_work *work)
 			goto err_out1;
 	}
=20
-	if (req->CreateOptions & FILE_DELETE_ON_CLOSE_LE) {
-		smb_break_all_levII_oplock_for_delete(work, fp);
-		ksmbd_fd_set_delete_on_close(fp, file_info);
-	}
-
 	if (need_truncate) {
 		rc =3D smb2_create_truncate(&fp->filp->f_path);
 		if (rc)
@@ -5887,6 +5882,9 @@ int smb2_open(struct ksmbd_work *work)
 			err =3D vfs_fallocate(fp->filp, =
FALLOC_FL_KEEP_SIZE, 0,
 					    alloc_size);
 			if (err =3D=3D -EDQUOT || err =3D=3D -ENOSPC) {
+				/* Do not leave a file behind that this =
open created. */
+				if (file_info =3D=3D FILE_CREATED)
+					ksmbd_fd_set_delete_on_close(fp, =
file_info);
 				rc =3D err;
 				goto err_out1;
 			}
@@ -5897,6 +5895,11 @@ int smb2_open(struct ksmbd_work *work)
 		}
 	}
=20
+	if (req->CreateOptions & FILE_DELETE_ON_CLOSE_LE) {
+		smb_break_all_levII_oplock_for_delete(work, fp);
+		ksmbd_fd_set_delete_on_close(fp, file_info);
+	}
+
 	if (ctx.aapl) {
 		if (test_share_config_flag(share, =
KSMBD_SHARE_FLAG_TIME_MACHINE)) {
 			struct aapl_server_query_req *aapl_req;

Sashiko's other points on 1/3 are smaller, and I have not tested them.
=46rom reading the code, a clone that fails with ENOSPC or EIO is still
followed by a copy, or by STATUS_NOT_SUPPORTED above the copy limit.

Best,
Michalis

