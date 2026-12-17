Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797540408;
	b=5Issx8EVzoGFwA07jVHKVYwN+FVzT51SEtbxix4qQqrjElWxmoGEuZgX97aCSMxY0Cj0
	 v3RF3rPmDK30Yc5uO1nRkXZnz1zYh+F7Vp9A0FJMgEmFBf2oSmUyJJXxlnrW+OVvpjeKK
	 EhLEgLyfYm+3L3jOmjxL9jeqpQaXD3p0PjQHmWzbFS7ztdz56X5J0HN9eajVAr2hYBY2q
	 U6Xd7WdwjI0WgOhx5R9uQcaOlgQTvCLbC64VacLkSOfT9mIcU7I2N71P9ZIQvax5S/3J7
	 Umjl/vdce3kmuYKw6vJlMk3ZNRbbVZde49/NEfAcQmstmDpUdD4+aLKjIvXu1NJsV3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=km4xHyanmizBjUqII2zXcs9x5OiWb/rP1WMLrZElR10=;
	b=bJ3sykCy0SJqP46Dcw8QD3TMolqvXqmDm35CEiLsv7BcnLrL7uKBcEBgMHGg8dpt9KvH
	 pEU7jrAqyl3cU3eDGXzrWWDcdGABLXEdN9EB3j1BKEFAwBVklG/L6CbYQ/adAw+w0Pi2e
	 +OWhhU52k0kv53YZNpq47EhjR/hWygJKrwvaYbq9FIbBWDSplJ0mcMqPzd8IeNdnWzjf6
	 c+bzibG1n954rUN2+2jMuttul7j9N/7RFF8JhqlTNZS34qxPRUqJl2ktX3MzP5IFZ1Pey
	 JPO1ddHAkvYodQuLWKJLDKjxO7hcrnHmIrnS2I64eWqTiWleywRjzHcu6//gleoifuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rrcSO3IE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1F82606A31D
	for <linux-cifs@vger.kernel.org>; Thu, 17 Dec 2026 20:46:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1F82606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rrcSO3IE
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8dfd285e3b9so568974b3a.1
        for <linux-cifs@vger.kernel.org>; Thu, 17 Dec 2026 12:46:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797540407; cv=none;
        d=google.com; s=arc-20260327;
        b=odF2CrAY6f8JrU6Y2imTvJSTyFRM20O6PnJ0ceUGwCFm7JZ2UMKkjLbxjk8ebZzG+R
         aYzzSUX4G3ZLJtWkgmm35FOZ/WbZyFRovv1Gnk3yC/GgBQplshFe70MbWqxgEXU/r2m8
         ixNbgcuBsmF5uPT8KYFXJ62oQMf/LKO4uPGxo3d/2csoX7sGMXT5xS/3IVW5ZAbkHftp
         L/mxgATZv7BYthPs/t3vzaA72fz3o7vs6eUE8CCtwmwz7HnKzKww+Ele3kB4JnqAVoXV
         LHPKNU4pE/tVpF2t4oOXt+f3bcjOawdhFrQbVJoqrN0S1TFBzVL1FhH6T9+y6eB9rgOU
         6cOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=km4xHyanmizBjUqII2zXcs9x5OiWb/rP1WMLrZElR10=;
        fh=b1kCKtLIs0652pQMWcRy4uJLNCdEcqx+AKRzAn4dLmE=;
        b=JiIA1Kfbs7/pi/qnE93ZczdZmVzSCY1UNl2SNLZACxVTA1bdVuyb4xg97pRXzbf/OO
         T9ZZMN9BBytnzsTvu4OvXjfpBUB/+yr+pUZNQewH6mCz9svkR/HLJB/5qwbbeHTCUamb
         r3xTnjht7bTTeLaxStTftaOV2fCS0w6w7lC3apdQIBQV2K+4jM8Z2u3zlJgGhJCg9uGi
         b3Ur4dm+tMR7ukpyPL8t+qKkvJOpfylRbKVfJCNLSg3S1oOI0izGoqKqf8EJoEJ4TJXc
         evk/RbNhut6aUtTP1HR1KuXw0L2UluJpWmOoI7in04fgH/jLX0ljIO9oGa0rcx4q4Nbi
         mPvQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797540407; x=1798145207; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=km4xHyanmizBjUqII2zXcs9x5OiWb/rP1WMLrZElR10=;
        b=rrcSO3IEL2qKw0I7XS0g4ehvoaOh4pAEqkEB+iwLPtjJUrxC3oZz3ukYQoy1GTu9i4
         xEUI71wRUDDx3tlrr8tUixvG44+JCW55FiB+k7sM1E7BJcXjQW/mMbGaSq3iS7KLknVP
         qxN8+sW5s7NMu01/r54E8Y6U5El4eZfprkobAUCEhQLhlnAhdBv3FYMQIcLow8rV6QiA
         G66Zg6hqnBBPXGW857YrZkyZGMA8YTWXTeVvpRPi/RIz7h94yqs1SJqzpUUi9fiUg2SD
         98NHFNyfb5ry4hKbyVkxMZgbnRPeZbtPFgw7K/SZET5z0cwRGLajtXBuad9l+RQZTSVP
         Ql5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797540407; x=1798145207;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=km4xHyanmizBjUqII2zXcs9x5OiWb/rP1WMLrZElR10=;
        b=cuSW/GSLajIUZ2zIrarTqEiUvhrOgacLu1ambK0xcLVbd9yfPOMhpmAliy6QBKm26T
         KFEcnqv36hboHqVVz79hlV/NRqFjRkQSZbNi8rEP29fy8Eo6qe7AoyZ/CREk8cJFJ11f
         xjjOMh+5vVnD53RIjJmBvMLe+s97gLcnDgGQYfqbC97TWhO4BvkmjxZB9B6UbNAtIoFx
         bVinU0Y2gxWJhILWvEPqxjujDqyAqZNkqIIRvGdRi2oRuL6tKbTUSUPENO6iC/bJR1RN
         acK4C5SL035iMWVsquszBq7hiVRQTwrfV6MN92Zt3bfwfDRAXdGOx2wa9XzQukM73Sbd
         jf2Q==
X-Gm-Message-State: AB4q+uH4qrUhLMR2mC1s/I7VdS7+jZz+eff3egvn8YHWRUPpS32hBUx6
	WR6v+sS5smGuBsAeg2h1vn3ByX9n6sJLXD638Q55S3CtA4CY9ivbHgd8cKxthSj7GlNBtcewSGU
	RT+KeSZBAaaNrP1XmKYJ+HoOgiRW5BtB0croT
X-Gm-Gg: AZFdTZecy7pm5bfLZbYJL0IMZNjq81M836y8nLyPUmztAedTxdbQem/sjBUvpY9Y1BJ
	6svsU1waG0IREiiVO9JvEwtJK38dqouiyUiDwVpwpZ27DDRmWWG8MGKclgSCAobi2C7ccYWA8Gf
	fds6jUuihc1+hk+YlQSjeuDCsdrotf8UNAILT3zCIXHTudgdHaARtKrh1DVo/Z8O+ZcgYbOAiLG
	BYvyDZV0Z8gjm5rY+wPFxzA7zH/0AGa96RZzaXMcs1nXBA4ywhqx0quFWmnjyRLaXbqAaBD5lcR
	8tawu+KPqYM2unTOuu/uzqfBNU4Ia3UE/n5MXaeDqFe+oB+7kuzxstKtHWMIFKE8NtQH8QoFjR1
	RFwFoity3+2iGDrIGHQFP3JRqbOtMM0czdO9KOkLNpzsoySNsg3K5Gnvi2LMRprMEyEiSHxPUa0
	CX8iFXKEokltzvi2/LgqYjGICODG94ZaUkCLL4XSthjzh+8rzi/AxoOHs/X8m2KFOPGzqp1icD+
	YkSjeCx4BI8aYWXf6tcng==
X-Received: by 2002:a17:90b:39cb:b0:3b8:adae:ba7e with SMTP id
 98e67ed59e1d1-3b97013b27fmr2279639a91.13.1797540406912; Thu, 17 Dec 2026
 12:46:46 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?S292w6FjcyBSw7NiZXJ0?= <kovacs.robert08@gmail.com>
Date: Thu, 17 Dec 2026 21:46:35 +0100
X-Gm-Features: Aa3M54qHuK2HdMVtNpl_RooMP4cN1BXUz9rX8DAkHcoasM7-C1GIxmKsdXZ7wSA
Message-ID: <CAHdi=2abaFKfHyvB0nQBhRdc4oXfKecxMn9-QT8OaavkvOAmWA@mail.gmail.com>
Subject: [BUG] cifs: smbdirect: WC error 6 (missing remote invalidate) and
 D-state deadlock on vers=3.1.1
To: sfrench@samba.org, tom@talpey.com
Cc: linux-cifs@vger.kernel.org
Content-Type: multipart/mixed; boundary="0000000000006cad6a0662da7da3"

--0000000000006cad6a0662da7da3
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Steve, Tom, and linux-cifs,

I am reporting two reproducible issues in fs/smb/client/smbdirect.c on
Debian 13 kernel 6.12.122+deb13-cloud-amd64 (cifs rebuilt out-of-tree via
DKMS from Debian's linux-source-6.12 package with CONFIG_CIFS_SMB_DIRECT=3D=
y).

Note: I am sending this as a plain-text report without git; a tested
proof-of-concept patch (01-smbdirect-deadlock-safe-inv.patch) is attached
for reference.


1. Summary of the two issues
----------------------------

(a) Missing remote MR invalidation check under SMB 3.1.1 (WC error: 6)
Under vers=3D3.1.1,rdma, smb2pdu.c sets need_invalidate=3Dfalse and sends
SMB2_CHANNEL_RDMA_V1_INVALIDATE (lines 4558/4567 for read, 5118/5130
for write). However, smbdirect.c never checks wc->wc_flags for
IB_WC_WITH_INVALIDATE, and smbd_deregister_mr() unconditionally marks
the MR as MR_INVALIDATED -> MR_READY.

When reading a file whose size is not 4 KiB-aligned from a Windows
Server 2022 (10.0.20348.6016) with O_DIRECT, one RDMA read completion
returns without IB_WC_WITH_INVALIDATE (wc_flags=3D0x40, data_len=3D72).
Because get_mr() returns the first MR_READY entry in mr_list, the
next IB_WR_REG_MR (UMR) reuses that still-valid MR and fails on mlx5
with WC error: 6 (IB_WC_MW_BIND_ERR, vendor_err_synd=3D0x78).

(b) D-state deadlock on send completion error and disconnect
On error, send_done() (smbdirect.c:301-307) returns early after
mempool_free() and smbd_disconnect_rdma_connection(), skipping the
send_pending decrement and wake_up() calls for wait_send_pending and
wait_post_send. In addition, smbd_disconnect_rdma_work() (179-182)
and smbd_conn_upcall() on DEVICE_REMOVAL / DISCONNECTED (231-244) do
not wake wait_send_pending, wait_post_send, or wait_mr.

After register_mr_done() reports status=3D6, the reader task remains
stuck in D-state in smbd_send() waiting on wait_send_pending while
cifsd blocks on a mutex in cifs_abort_connection().


2. Environment
--------------

Client OS / Kernel: Debian 13, 6.12.122+deb13-cloud-amd64
                    (#1 Debian 6.12.122-1, tainted O due to DKMS cifs modul=
e)
Hypervisor:         Microsoft Hyper-V UEFI Release v4.1 10/24/2025
RDMA NIC:           Mellanox ConnectX-4 Lx
                    (MCX4121A-ACAT, FW 14.32.1010, mr_type: 1 / SG_GAPS)
Host OS:            Windows Server 2022 (10.0.20348.6016)
Mount options:      -t cifs //<server>/<share> /mnt/smbdirect-test \
                      -o vers=3D3.1.1,rdma,username=3D<user>


3. Reproduction matrix (unpatched 6.12.122)
-------------------------------------------

Test files created on the share:
t_aligned.bin     16777216 bytes (4 * 4 MiB)
t_tail4k.bin      16781312 bytes (4 * 4 MiB + 4096 B)
t_tail2812.bin    16780028 bytes (4 * 4 MiB + 2812 B; %4096=3D2812, %512=3D=
252)
test.bin        2122177276 bytes (505 * 4 MiB + 4053756 B; %4096=3D2812, %5=
12=3D252)

Command (after echo 3 > /proc/sys/vm/drop_caches):
dd if=3D/mnt/smbdirect-test/<file> of=3D/dev/null bs=3D4M iflag=3Ddirect st=
atus=3Dnone

Results:
vers=3D3.0 (need_invalidate=3Dtrue)     test.bin (EOF)      13/13 OK
vers=3D3.1.1 (need_invalidate=3Dfalse)  test.bin count=3D100  5/5 OK
vers=3D3.1.1 (need_invalidate=3Dfalse)  test.bin count=3D505  2/2 OK
vers=3D3.1.1 (need_invalidate=3Dfalse)  t_aligned.bin       3/3 OK
vers=3D3.1.1 (need_invalidate=3Dfalse)  t_tail4k.bin        3/3 OK
vers=3D3.1.1 (need_invalidate=3Dfalse)  test.bin (EOF)      RUN 1 OK, RUN 2=
 FAIL
vers=3D3.1.1 (need_invalidate=3Dfalse)  t_tail2812.bin      RUN 1 OK, RUN 2=
 FAIL

With t_tail2812.bin under vers=3D3.1.1, the failure happens reliably ~10 ms
into RUN 2 and hangs the VM tasks in D-state until reset.


4. Netconsole logs (unpatched 6.12.122, t_tail2812.bin)
-------------------------------------------------------

[ 93.495674] VERS311 TAIL t_tail2812.bin RUN 1 - 2026-12-17T14:57:11+01:00
[ 93.540142] VERS311 TAIL t_tail2812.bin RUN 2 - 2026-12-17T14:57:11+01:00
[ 93.550433] infiniband mlx5_0: dump_cqe:277:(pid 0): WC error: 6,
Message: memory bind operation error
[ 93.550498] cqe_dump: 00000000: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 =
00 00
[ 93.550530] cqe_dump: 00000010: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 =
00 00
[ 93.550559] cqe_dump: 00000020: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 =
00 00
[ 93.550587] cqe_dump: 00000030: 00 00 00 00 08 00 78 06 25 00 00 c9 01 48 =
34 d2
[ 93.550616] CIFS: VFS: register_mr_done:2016 status=3D6
[ 93.550650] CIFS: VFS: send_done:302 wc->status=3D5 wc->opcode=3D0
[ 93.552089] CIFS: VFS: smbd_recv:1914 disconnected

[ 152.635232] INFO: task cifsd:1000 blocked for more than 30 seconds.
[ 152.635293] Tainted: G O 6.12.122+deb13-cloud-amd64 #1 Debian 6.12.122-1
[ 152.635362] task:cifsd state:D stack:0 pid:1000 tgid:1000 ppid:2
flags:0x00004000
[ 152.635403] Call Trace:
[ 152.635528] __mutex_lock.constprop.0+0x41f/0x730
[ 152.635564] cifs_abort_connection+0x91/0x4f0 [cifs]
[ 152.637093] __cifs_reconnect+0x55/0x2d0 [cifs]
[ 152.637848] cifs_readv_from_socket+0x275/0x2f0 [cifs]
[ 152.638580] cifs_read_from_socket+0x5f/0x80 [cifs]
[ 152.639380] cifs_demultiplex_thread+0x104/0xab0 [cifs]

[ 152.647792] INFO: task dd:1047 blocked for more than 30 seconds.
[ 152.649486] task:dd state:D stack:0 pid:1047 tgid:1047 ppid:1 flags:0x000=
00006
[ 152.650075] Call Trace:
[ 152.652368] smbd_send+0x29a/0x3e0 [cifs]
[ 152.653645] __smb_send_rqst+0x3d1/0x690 [cifs]
[ 152.654862] smb_send_rqst+0x12f/0x180 [cifs]
[ 152.655634] cifs_call_async+0x18c/0x350 [cifs]
[ 152.657009] smb2_async_readv+0x204/0x360 [cifs]
[ 152.657696] cifs_issue_read+0x97/0x1e0 [cifs]
[ 152.658351] netfs_unbuffered_read_iter_locked+0x1a9/0x6c0 [netfs]
[ 152.658904] netfs_unbuffered_read_iter+0x53/0x70 [netfs]


5. Diagnostic evidence for missing remote invalidation
------------------------------------------------------

With a temporary diagnostic patch logging IB_WC_WITH_INVALIDATE in
recv_done() plus MR registration/deregistration (and the deadlock fix
already applied, so RUN 2 exited cleanly with EAGAIN instead of hanging),
t_tail2812.bin showed:

[ 584.365009] INV_DBG t_tail2812 RUN 1 - 2026-12-17T15:09:16+01:00
[ 584.382246] CIFS: VFS: smbd_register_mr:2327 INV_DBG REG
mr=3D000000004db51780 rkey=3D0x40000007 iova=3D0x1a4d5a000 len=3D4194304
nents=3D1024 writing=3D1 need_inv=3D0
[ 584.387604] CIFS: VFS: recv_done:523 INV_DBG WITH_INV wc_flags=3D0x44
inv_rkey=3D0x40000007 data_len=3D80 rem=3D0 byte_len=3D104
[ 584.387706] CIFS: VFS: smbd_deregister_mr:2415 INV_DBG DEREG
mr=3D000000004db51780 rkey=3D0x40000007 len=3D4194304 state=3D2 need_inv=3D=
0
(rkey=3D0x40000008 .. 0x4000000b all returned WITH_INV, wc_flags=3D0x44,
data_len=3D80, byte_len=3D104)
[ 584.413248] CIFS: VFS: smbd_register_mr:2327 INV_DBG REG
mr=3D000000004db51780 rkey=3D0x4000000c iova=3D0x1a4d5a000 len=3D4194304
nents=3D1024 writing=3D1 need_inv=3D0
[ 584.415625] CIFS: VFS: recv_done:528 INV_DBG NO_INV wc_flags=3D0x40
data_len=3D72 rem=3D0 byte_len=3D96
[ 584.416827] CIFS: VFS: smbd_deregister_mr:2415 INV_DBG DEREG
mr=3D000000004db51780 rkey=3D0x4000000c len=3D4194304 state=3D2 need_inv=3D=
0
[ 584.423643] INV_DBG t_tail2812 RUN 2 - 2026-12-17T15:09:16+01:00
[ 584.429611] CIFS: VFS: smbd_register_mr:2327 INV_DBG REG
mr=3D000000004db51780 rkey=3D0x4000000d iova=3D0x1515c4000 len=3D4194304
nents=3D1024 writing=3D1 need_inv=3D0
[ 584.437093] infiniband mlx5_0: dump_cqe:277:(pid 0): WC error: 6,
Message: memory bind operation error
[ 584.437749] CIFS: VFS: smbd_deregister_mr:2415 INV_DBG DEREG
mr=3D000000004db51780 rkey=3D0x4000000d len=3D4194304 state=3D2 need_inv=3D=
0
[ 584.448500] cqe_dump: 00000030: 00 00 00 00 08 00 78 06 25 00 00 c7
00 3d af d2
[ 584.449657] CIFS: VFS: register_mr_done:2037 INV_DBG REG_ERR
status=3D6 vendor_err=3D0x78 mr=3D000000004db51780 rkey=3D0x4000000d
iova=3D0x1515c4000 len=3D4194304 nents=3D1024 need_inv=3D0
[ 584.454512] CIFS: VFS: send_done:308 wc->status=3D5 wc->opcode=3D0
[ 584.457337] CIFS: VFS: smbd_recv:1933 disconnected

For the 16 MiB + 2812 B file, the first five reads (rkey 0x40000007..0x4000=
000b)
all completed with IB_WC_WITH_INVALIDATE (data_len=3D80, byte_len=3D104).
The sixth read (at EOF, rkey=3D0x4000000c) completed without
IB_WC_WITH_INVALIDATE (wc_flags=3D0x40, data_len=3D72, byte_len=3D96).
Immediately after smbd_deregister_mr() put the same MR back into MR_READY,
RUN 2 reused it (rkey=3D0x4000000d) and failed with status=3D6 / vendor_err=
=3D0x78.

A follow-up TCP capture of the same command (vers=3D3.1.1 over TCP,
dd ... bs=3D4M skip=3D4 iflag=3Ddirect on t_tail2812.bin) confirms the 6th
response is not RDMA- or patch-specific:
- Create Request (data handle): Create Options 0x00000048
  (FILE_NON_DIRECTORY_FILE | FILE_NO_INTERMEDIATE_BUFFERING from O_DIRECT).
- Read 5: offset 16777216, length 4194304 -> STATUS_SUCCESS (0x00000000),
  returning the last 2812 bytes.
- Read 6: offset 16780028 (EOF, unaligned: %4096=3D2812, %512=3D252),
  length 4194304, Flags 0x00 -> STATUS_INVALID_PARAMETER (0xc000000d,
  mapping to -EINVAL / rc=3D-22) in 244 us, instead of STATUS_END_OF_FILE
  (0xc0000011).

Because the handle has FILE_NO_INTERMEDIATE_BUFFERING set, Windows Server
rejects the unaligned EOF byte offset before checking for EOF, even with
SMB2 READ Flags=3D0x00. On SMBDirect, this error response completes without
IB_WC_WITH_INVALIDATE, which triggers the MR reuse bug above.

Note: line numbers in the diagnostic log lines above reflect the temporary
diagnostic patch applied to 6.12.122 smbdirect.c.


6. Attached proof-of-concept patch and test results
---------------------------------------------------

The attached 01-smbdirect-deadlock-safe-inv.patch combines:
1. Waking wait_send_pending, wait_post_send, and wait_mr in
   smbd_disconnect_rdma_work() and smbd_conn_upcall(), and always
   decrementing send_pending / waking / freeing at the end of
   send_done() using the cached info pointer.
2. Adding a per-MR 'remote_invalidated' flag in struct smbd_mr:
   cleared in smbd_register_mr(), set in recv_done() when
   IB_WC_WITH_INVALIDATE matches an MR_REGISTERED rkey under
   mr_list_lock, and checked in smbd_deregister_mr() to issue
   IB_WR_LOCAL_INV when (need_invalidate || !remote_invalidated).

With this patch loaded on 6.12.122+deb13-cloud-amd64 (vers=3D3.1.1,rdma):
  t_tail2812.bin (16 MiB + 2812 B, bs=3D4M iflag=3Ddirect):  10/10 PASS
  test.bin (2122177276 B, bs=3D4M iflag=3Ddirect):          3/3 PASS (759-7=
80 MB/s)
  256 MiB write (bs=3D4M count=3D64 conv=3Dfsync):             PASS (579 MB=
/s)
  256 MiB readback (bs=3D4M iflag=3Ddirect):                 PASS (751 MB/s=
)

/proc/fs/cifs/DebugData:
  SMBDirect (in hex) protocol version: 100 transport status: 2
  MR mr_ready_count: 20 mr_used_count: 0

Zero new dump_cqe / WC error: 6 / register_mr_done / send_done errors.

Known items for a proper upstream submission (I am happy to adjust and
split into two patches against cifs-2.6.git if this direction makes sense):
- Split disconnect/send_done wakeups and per-MR invalidation tracking
  into separate commits.
- Review mr_list_lock IRQ/softirq safety (spin_lock vs
  spin_lock_irqsave) across recv_done() and get_mr().
- Review synchronization / READ_ONCE / WRITE_ONCE for
  mr->remote_invalidated between recv_done() and smbd_deregister_mr().

(Verified that the local invalidation fallback cannot hang in
smbd_deregister_mr(): local_inv_done() always calls
complete(&smbdirect_mr->invalidate_done) even when
wc->status !=3D IB_WC_SUCCESS, after setting MR_ERROR for recovery.)

Please let me know if you would like any additional traces (e.g. the
TCP pcap or testing on a newer kernel).

Best regards,
R=C3=B3bert Kov=C3=A1cs

--0000000000006cad6a0662da7da3
Content-Type: application/x-patch; 
	name="01-smbdirect-deadlock-safe-inv.patch"
Content-Disposition: attachment; 
	filename="01-smbdirect-deadlock-safe-inv.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_mxrzisun0>
X-Attachment-Id: f_mxrzisun0

LS0tIGEvZnMvc21iL2NsaWVudC9zbWJkaXJlY3QuaAorKysgYi9mcy9zbWIvY2xpZW50L3NtYmRp
cmVjdC5oCkBAIC0yNDAsNiArMjQwLDcgQEAKIAl9OwogCXN0cnVjdCBpYl9jcWUJCWNxZTsKIAli
b29sCQkJbmVlZF9pbnZhbGlkYXRlOworCWJvb2wJCQlyZW1vdGVfaW52YWxpZGF0ZWQ7CiAJc3Ry
dWN0IGNvbXBsZXRpb24JaW52YWxpZGF0ZV9kb25lOwogfTsKIAotLS0gYS9mcy9zbWIvY2xpZW50
L3NtYmRpcmVjdC5jCisrKyBiL2ZzL3NtYi9jbGllbnQvc21iZGlyZWN0LmMKQEAgLTE3OCw2ICsx
NzgsOSBAQAogCiAJaWYgKHNjLT5zdGF0dXMgPT0gU01CRElSRUNUX1NPQ0tFVF9DT05ORUNURUQp
IHsKIAkJc2MtPnN0YXR1cyA9IFNNQkRJUkVDVF9TT0NLRVRfRElTQ09OTkVDVElORzsKKwkJd2Fr
ZV91cF9hbGwoJmluZm8tPndhaXRfc2VuZF9wZW5kaW5nKTsKKwkJd2FrZV91cF9hbGwoJmluZm8t
PndhaXRfcG9zdF9zZW5kKTsKKwkJd2FrZV91cF9pbnRlcnJ1cHRpYmxlX2FsbCgmaW5mby0+d2Fp
dF9tcik7CiAJCXJkbWFfZGlzY29ubmVjdChzYy0+cmRtYS5jbV9pZCk7CiAJfQogfQpAQCAtMjQx
LDYgKzI0NCw5IEBACiAJCXdha2VfdXBfaW50ZXJydXB0aWJsZSgmaW5mby0+ZGlzY29ubl93YWl0
KTsKIAkJd2FrZV91cF9pbnRlcnJ1cHRpYmxlKCZpbmZvLT53YWl0X3JlYXNzZW1ibHlfcXVldWUp
OwogCQl3YWtlX3VwX2ludGVycnVwdGlibGVfYWxsKCZpbmZvLT53YWl0X3NlbmRfcXVldWUpOwor
CQl3YWtlX3VwX2FsbCgmaW5mby0+d2FpdF9zZW5kX3BlbmRpbmcpOworCQl3YWtlX3VwX2FsbCgm
aW5mby0+d2FpdF9wb3N0X3NlbmQpOworCQl3YWtlX3VwX2ludGVycnVwdGlibGVfYWxsKCZpbmZv
LT53YWl0X21yKTsKIAkJYnJlYWs7CiAKIAlkZWZhdWx0OgpAQCAtMzAxLDE3ICszMDcsMTUgQEAK
IAlpZiAod2MtPnN0YXR1cyAhPSBJQl9XQ19TVUNDRVNTIHx8IHdjLT5vcGNvZGUgIT0gSUJfV0Nf
U0VORCkgewogCQlsb2dfcmRtYV9zZW5kKEVSUiwgIndjLT5zdGF0dXM9JWQgd2MtPm9wY29kZT0l
ZFxuIiwKIAkJCXdjLT5zdGF0dXMsIHdjLT5vcGNvZGUpOwotCQltZW1wb29sX2ZyZWUocmVxdWVz
dCwgaW5mby0+cmVxdWVzdF9tZW1wb29sKTsKIAkJc21iZF9kaXNjb25uZWN0X3JkbWFfY29ubmVj
dGlvbihpbmZvKTsKLQkJcmV0dXJuOwogCX0KIAotCWlmIChhdG9taWNfZGVjX2FuZF90ZXN0KCZy
ZXF1ZXN0LT5pbmZvLT5zZW5kX3BlbmRpbmcpKQotCQl3YWtlX3VwKCZyZXF1ZXN0LT5pbmZvLT53
YWl0X3NlbmRfcGVuZGluZyk7CisJaWYgKGF0b21pY19kZWNfYW5kX3Rlc3QoJmluZm8tPnNlbmRf
cGVuZGluZykpCisJCXdha2VfdXAoJmluZm8tPndhaXRfc2VuZF9wZW5kaW5nKTsKIAotCXdha2Vf
dXAoJnJlcXVlc3QtPmluZm8tPndhaXRfcG9zdF9zZW5kKTsKKwl3YWtlX3VwKCZpbmZvLT53YWl0
X3Bvc3Rfc2VuZCk7CiAKLQltZW1wb29sX2ZyZWUocmVxdWVzdCwgcmVxdWVzdC0+aW5mby0+cmVx
dWVzdF9tZW1wb29sKTsKKwltZW1wb29sX2ZyZWUocmVxdWVzdCwgaW5mby0+cmVxdWVzdF9tZW1w
b29sKTsKIH0KIAogc3RhdGljIHZvaWQgZHVtcF9zbWJkaXJlY3RfbmVnb3RpYXRlX3Jlc3Aoc3Ry
dWN0IHNtYmRpcmVjdF9uZWdvdGlhdGVfcmVzcCAqcmVzcCkKQEAgLTUxMiw2ICs1MTYsMjAgQEAK
IAkJICAgICh1NjQpcmVtYWluaW5nX2RhdGFfbGVuZ3RoICsgKHU2NClkYXRhX2xlbmd0aCA+ICh1
NjQpc3AtPm1heF9mcmFnbWVudGVkX3JlY3Zfc2l6ZSkKIAkJCWdvdG8gZXJyb3I7CiAKKwkJaWYg
KHdjLT53Y19mbGFncyAmIElCX1dDX1dJVEhfSU5WQUxJREFURSkgeworCQkJc3RydWN0IHNtYmRf
bXIgKm1yOworCisJCQlzcGluX2xvY2soJmluZm8tPm1yX2xpc3RfbG9jayk7CisJCQlsaXN0X2Zv
cl9lYWNoX2VudHJ5KG1yLCAmaW5mby0+bXJfbGlzdCwgbGlzdCkgeworCQkJCWlmIChtci0+c3Rh
dGUgPT0gTVJfUkVHSVNURVJFRCAmJiBtci0+bXIgJiYKKwkJCQkgICAgbXItPm1yLT5ya2V5ID09
IHdjLT5leC5pbnZhbGlkYXRlX3JrZXkpIHsKKwkJCQkJbXItPnJlbW90ZV9pbnZhbGlkYXRlZCA9
IHRydWU7CisJCQkJCWJyZWFrOworCQkJCX0KKwkJCX0KKwkJCXNwaW5fdW5sb2NrKCZpbmZvLT5t
cl9saXN0X2xvY2spOworCQl9CisKIAkJaWYgKGRhdGFfbGVuZ3RoKSB7CiAJCQlpZiAoaW5mby0+
ZnVsbF9wYWNrZXRfcmVjZWl2ZWQpCiAJCQkJcmVzcG9uc2UtPmZpcnN0X3NlZ21lbnQgPSB0cnVl
OwpAQCAtMjI1Myw2ICsyMjcxLDcgQEAKIAlkaXIgPSB3cml0aW5nID8gRE1BX0ZST01fREVWSUNF
IDogRE1BX1RPX0RFVklDRTsKIAlzbWJkaXJlY3RfbXItPmRpciA9IGRpcjsKIAlzbWJkaXJlY3Rf
bXItPm5lZWRfaW52YWxpZGF0ZSA9IG5lZWRfaW52YWxpZGF0ZTsKKwlzbWJkaXJlY3RfbXItPnJl
bW90ZV9pbnZhbGlkYXRlZCA9IGZhbHNlOwogCXNtYmRpcmVjdF9tci0+c2d0Lm5lbnRzID0gMDsK
IAlzbWJkaXJlY3RfbXItPnNndC5vcmlnX25lbnRzID0gMDsKIApAQCAtMjM0Niw3ICsyMzY1LDcg
QEAKIAlzdHJ1Y3Qgc21iZGlyZWN0X3NvY2tldCAqc2MgPSAmaW5mby0+c29ja2V0OwogCWludCBy
YyA9IDA7CiAKLQlpZiAoc21iZGlyZWN0X21yLT5uZWVkX2ludmFsaWRhdGUpIHsKKwlpZiAoc21i
ZGlyZWN0X21yLT5uZWVkX2ludmFsaWRhdGUgfHwgIXNtYmRpcmVjdF9tci0+cmVtb3RlX2ludmFs
aWRhdGVkKSB7CiAJCS8qIE5lZWQgdG8gZmluaXNoIGxvY2FsIGludmFsaWRhdGlvbiBiZWZvcmUg
cmV0dXJuaW5nICovCiAJCXdyID0gJnNtYmRpcmVjdF9tci0+aW52X3dyOwogCQl3ci0+b3Bjb2Rl
ID0gSUJfV1JfTE9DQUxfSU5WOwo=
--0000000000006cad6a0662da7da3--
