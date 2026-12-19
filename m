Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797724620;
	b=P6u4gzVngPfLbX42iPndYL8BD3NgbDD5weKtHqelg/9g+7edeMR5nW+wHck2GpWjUwMr
	 85wXCYtXjsiS/5PEX53RRAjGiw/G/L4xgr6Qqk20CjDa93GLhPeuOlROYeBZmexKlHg/J
	 qGiYdXAP2eOnA5Q6PrfiFSJ3mBLhVsVG62icx819e78IPRzvYEMO2LoFvZ8pHrv9JDaQV
	 BaPasJtDzO98WqHVYzyjMn+CP7LIA80HsorAldSBL1pCzJ6rvc4g/g+eHPJwdE/DOPl6D
	 uvuRKZyOZsQdwbsm1aySUgzRiatfd0/oWhIGmgIEuqC0LxzIqJqp86kkYEXEt4MT8Tw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797724620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=lms73vvleZWEHmEzpiM+gI8xWcGUkcWr5/EGvhVLbYg=;
	b=z6YTJcgk7x9nrQDfwMsqrhwSHkfUea2VHlFbZY9eFE7nGkatss9m4VonvPogR5meb0K4
	 f+StlPEnqJ7tKbqk6hNiGczFBZmuRyG28Sghbn3tnhxhXit1rhdADe4Nlq+HvtvyIN2qC
	 rFhp4ibv9hPgcCtYKE5aENjSDTn/SlFDc37MBxll3LooSBJTuPELjSGiV/TdUV8AIRCxJ
	 dI89m5C3rNV45oahNBTmduseNx3JBq/8blpCkdU3QNPsxTzLlJeeBhxvajQNB1OUMC0M8
	 LWxduOMaJbnW2+iwGkvPT5GWcHhMacUiLW6j/1Dsw1zwUDVvIcdytSFhoC5Ni7/AGTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HmewpNGc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.46
Received: from mail-vs1-f46.google.com (mail-vs1-f46.google.com [209.85.217.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA6A2606A32F
	for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 23:56:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA6A2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HmewpNGc
Received: by mail-vs1-f46.google.com with SMTP id ada2fe7eead31-7dbbe2c9569so949032137.2
        for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 15:56:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797724618; cv=none;
        d=google.com; s=arc-20260327;
        b=F51fk3Ugf16WyrbIRG/F2TW5IWcjNa/HK0udnsR7zncJX3UewyOmRFpO7QEs3cMN7Q
         yr37SJ3NVe9MXFvCWmT6obqrjnpwTQjHeytJPOt3rovsqy04eL2tNI5WrcWMEmLTdnWe
         pvexTJ3wgMSg6fkQEhqt+HE9Yf1YKBHkHb8hIO17w3OQ1DMl+RgToOssh/AIzYd3+FZF
         wbH4U+sLwrDNU1XP4HqIadnyv39MCy3xpHWrHM67Z9jLYDDKaZb/PsfnRwbJx/eCTWfi
         i3MOOIJv8seHae8OxrRUgWY1uiqqvJP2agkrrW2X4Q6IWtaJR3mwrp+twqsOkOt4H3fe
         LzpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lms73vvleZWEHmEzpiM+gI8xWcGUkcWr5/EGvhVLbYg=;
        fh=XYi8ZUvkpmIv/9/jwMdrk/WLWuyNHZ2Q/nLvuZtWlMo=;
        b=mfcMKox/mlx4/eiuHotL8WNgeMutW31dQE82D0ZO3aq3Q8N4TuTBCiD4s5aKWP1oXs
         utZrS+YVo1xcrmwpbTM9TYtkfzahJmxIf0RFCSj9St1Pt/dHR/D4jp7EPZABz9+xfyK+
         uuQXEwVQ3L61/I02lLGOQW7H7HXWD29W2DUEKZt9B2wr1/YMWkGwTeyX1blaoJNCypVQ
         jlG+cw5gtnkN6bvaqhZyTQAEyYKV6iQyW7YbMxDSwqRuLVrCUeskDmco7M5hSFKun30Q
         b2JPjXyOH83P665rRKQjbD/wOxeKX8/VW1mwVeD7xZEgnuyqrfOtHm1OoSQG3iITSkJ7
         zsCg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797724618; x=1798329418; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lms73vvleZWEHmEzpiM+gI8xWcGUkcWr5/EGvhVLbYg=;
        b=HmewpNGc/Twj2e2sJxfwRIihuetTJ5FFVOFiiuBD/PkPzNdgdZ1keA0P/1OdMmFzD+
         9k523/h9FycvCdvBy4rbmK7PD+FedyWxm0JyEjNGQhRW24l5FNa1fOyb13hwfKQW+6GG
         ZLiagEyyiE77yLCEdserGsz+NOiwHSlNXcpr9KUNcDjwDlc5ed0hVu3BbM6CCR74qGsW
         H2SBjGnUOEegK1TEjSrDWe0NQ2bxBduHutQkpjyxa+oW7Q90aOmh6Ad3aUcNf4Z/vpGT
         gA8MIjrDNhYve7yp4igFwJyVAold+9/6q80T8ihVf9Y87bGAloOquTsYBIKUMRripaj3
         sKbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797724618; x=1798329418;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lms73vvleZWEHmEzpiM+gI8xWcGUkcWr5/EGvhVLbYg=;
        b=h+DYBJApaHdCUo9ndSCaWaN3/vkBG3Z6uM16X2q474+1ZpEO7c0cvIdXeXbf08bu2v
         lnXjsZ4RLKWictrKE0bu6HdpNENUaXpS6xDkg+//iKBB4KNNpdi6gwI5LC31wQVBEuvc
         xVnspW22WTG7/viTyheq4OWFk1y0KvQtWAXfWP0iH7TshX5rpSdInN/gHvXi215eQHwD
         slpvr7xeDZQ8PoVP0SJgaCNw8r9RcYBRLTJm42oAt0Un5LLz71BcymdekJeKaTBVyvVZ
         RY8H4oVPGqFMV9Bm3Seu30eHry9UTArlZ8ZmyZIzprxnjqSHJLAt7+8byEN7/gxIdNsa
         CP/w==
X-Gm-Message-State: AB4q+uFO02pCWb3Dau42h2Wkbn/MEXOpbTa4OvJhRRBLlC7BP/UbXn4k
	s+vMwRDGkx/VUQcr5n3fW0rQDw5lytqUh6g6+zJ/V67GWD/uPa2Sa4E7PUE0I6gNtQ5mAj4R4p8
	dkItFz/l9rYM2mVo+oTFrXHa24Y6A2ss=
X-Gm-Gg: AZFdTZebWubuycBN6Fvnsp7GKHQGF+HzuxtSvTmfKzJ/PFPmuxbtWDgB+9fYaoWOxTe
	XSCuv/XBOa8fIlBS1c5crPDeB+XsFIMvOjQ9BWMX1aqYjFutXNkIM+0p9escGSoYNgxNe61c3is
	/MaHH4uv/uZpDYES8uX2Vm6qNfB8+OkgSdLASEkXAXzFtVJmgQ+cpLpKd29aF3NL4GXSoUHz527
	Rs7012R5N4phT+aB64syrMUpvZMhH6cxI28nsxqfjG2SSKDlqNmoXpSQb+9flX1tD8Dfo8zBNFY
	qmxEXAiXmmC5JfOMXU4UtvXvmenBV9AAJ0E2T/n2MNbRfytFZGUIelooBvqyAwranzBxvMF/sPs
	Ycsx69rzUl1T9Xosy16yLAUeZVamI/tPGByDBz5M/b0x2Q0YQssDODIRSzGvsYj0rei0Tx18c9A
	RNzjwHlfaCUB/2I3afGHe3HUFJ+3pIGQyhNtKGuBwr8USLhl8=
X-Received: by 2002:a67:e702:0:b0:7dd:8b4f:4c4 with SMTP id
 ada2fe7eead31-7dd90845657mr661182137.13.1797724616807; Sat, 19 Dec 2026
 15:56:56 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218085542.105328-1-linkinjeon@kernel.org> <20261218085542.105328-3-linkinjeon@kernel.org>
In-Reply-To: <20261218085542.105328-3-linkinjeon@kernel.org>
From: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
Date: Sun, 20 Dec 2026 01:56:41 +0200
X-Gm-Features: Aa3M54pS-Jod9PrMxuZZ2FuneMhYIQ1xXx2eChmiQvt3aSaIX0fbHoZcL6yFYjo
Message-ID: <CAO+rqLhMBNFvnt4UgWMHQwkST_manYbjZ1Xq1eJ-NX_mOFeiDQ@mail.gmail.com>
Subject: Re: [PATCH v8 3/3] ksmbd: support SMB2 quotas through mountd
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: linux-cifs@vger.kernel.org, senozhatsky@chromium.org, tom@talpey.com, 
	atteh.mailbox@gmail.com, chenxiaosong@chenxiaosong.com, 
	chenxiaosong@kylinos.cn, icb@fastmail.org, wangzhaolong633@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Namjae,

I tested v8 3/3 on top of 1/3 and 2/3, on ksmbd-for-next (63882ae6933), wit=
h
ksmbd-tools master (a216101). That daemon advertises QUOTA and QUOTA_STATE =
but
not QUOTA_BATCH, so this covers the per-UID fallback and not the batch path=
.
Setup: ext4 with usrquota, a KASAN+lockdep kernel, and smbcquotas 4.19.5 as=
 the
client.

Everything behaved as documented:
- alice can query her own record. Querying bob's record, listing (-L) and
  setting her own limit all return ACCESS_DENIED.
- root can list, query and set. -S changes the ext4 limit (checked with
  repquota), and -1/-1 clears it.
- Setting a limit through a read-only share returns ACCESS_DENIED.
- -F reports quotas enabled and enforced, for both alice and root.
- An unmapped SID reads as zeros; setting a limit on one returns NOT_SUPPOR=
TED.
- The share attributes now include FILE_VOLUME_QUOTAS (cifs.ko sees 0x80100=
7f,
  0x801005f without the patch).
- With a daemon that advertises no quota features, smbcquotas reports quota=
s
  as unsupported, the attribute is not set, and normal I/O still works.
- smb2.getinfo, smb2.lease and smb2.durable-open give the same results as
  without 3/3. smb2.create is the same except for mkdir-dup, which is flaky
  here both with and without the patch (it failed 1 of 5 runs with it and 2=
 of
  5 without).
- W=3D1 is clean, and there were no KASAN or lockdep reports.

Not tested: CANCEL, disconnect or timeout while waiting on mountd, and the
batch commands.

One suggestion: smb2.create.quota-fake-file now gets further (the open used=
 to
fail with OBJECT_NAME_NOT_FOUND), but it fails on the attributes. It gets 0=
x80
and expects HIDDEN|SYSTEM|DIRECTORY|ARCHIVE (0x36), which is what Windows
returns for this file. With the change below, the test passes for both alic=
e
and root, and the smbcquotas results above don't change:

--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -5635,7 +5635,8 @@ int smb2_open(struct ksmbd_work *work)
  /* The virtual quota file has no oplock, timestamps or size. */
  memset_after(rsp, 0, hdr);
  file_info =3D FILE_OPENED;
- fp->f_ci->m_fattr =3D FILE_ATTRIBUTE_NORMAL_LE;
+ fp->f_ci->m_fattr =3D FILE_ATTRIBUTE_HIDDEN_LE | FILE_ATTRIBUTE_SYSTEM_LE=
 |
+    FILE_ATTRIBUTE_DIRECTORY_LE | FILE_ATTRIBUTE_ARCHIVE_LE;
  /* MS-FSCC 2.1.9: the virtual quota file has no unique disk ID. */
  stat.ino =3D SMB2_NO_FID;
  read_lock(&sess->file_table.lock);

On Sashiko's points (from reading the code):

1. smb2_set_info() error mapping: agreed. If mountd returns -EBUSY, -EAGAIN=
,
   -EEXIST or -EBADF for a SET, the generic branches catch it first (e.g.
   STATUS_DIRECTORY_NOT_EMPTY) before the quota branch is reached. I couldn=
't
   trigger it with a real daemon error, so the impact depends on what mount=
d
   forwards. Moving the quota branch above the generic ones would avoid it.

2. Probe caching: success, -EOPNOTSUPP, -ENOSYS, -ESRCH and a first-prober
   timeout are cached. Other daemon errors (e.g. -EIO from an invalid reply=
,
   -ENOENT, -ENOMEM) are not, so every FS_ATTRIBUTE_INFORMATION query on th=
at
   share does a probe round trip, one at a time. Would it make sense to cac=
he
   everything except the request's own errors (-ECANCELED, -ESHUTDOWN, -ETI=
ME,
   -ETIMEDOUT after waiting) for the short retry timeout? I haven't measure=
d
   this.

3. smb2_cancel() waking ipc_wait_q under request_lock: I don't think this i=
s a
   problem. ksmbd_conn_set_exiting() and ksmbd_conn_set_releasing() already
   wake it with request_lock held in connection.c, and the waiters never ta=
ke
   request_lock.

4. -EINVAL from ipc_msg_send(): agreed, but it can only happen in the windo=
w
   between ipc_has_features() and the send.

5. ipc_daemon_lock / quota_cookie: I don't think this matters next to the
   netlink round trip.

Tested-by: Michail Andreas Michalopoulos <mike.michalo@gmail.com>

Best,
MichalisHi Namjae,

I tested v8 3/3 on top of 1/3 and 2/3, on ksmbd-for-next (63882ae6933), wit=
h
ksmbd-tools master (a216101). That daemon advertises QUOTA and QUOTA_STATE =
but
not QUOTA_BATCH, so this covers the per-UID fallback and not the batch path=
.
Setup: ext4 with usrquota, a KASAN+lockdep kernel, and smbcquotas 4.19.5 as=
 the
client.

Everything behaved as documented:
- alice can query her own record. Querying bob's record, listing (-L) and
  setting her own limit all return ACCESS_DENIED.
- root can list, query and set. -S changes the ext4 limit (checked with
  repquota), and -1/-1 clears it.
- Setting a limit through a read-only share returns ACCESS_DENIED.
- -F reports quotas enabled and enforced, for both alice and root.
- An unmapped SID reads as zeros; setting a limit on one returns NOT_SUPPOR=
TED.
- The share attributes now include FILE_VOLUME_QUOTAS (cifs.ko sees 0x80100=
7f,
  0x801005f without the patch).
- With a daemon that advertises no quota features, smbcquotas reports quota=
s
  as unsupported, the attribute is not set, and normal I/O still works.
- smb2.getinfo, smb2.lease and smb2.durable-open give the same results as
  without 3/3. smb2.create is the same except for mkdir-dup, which is flaky
  here both with and without the patch (it failed 1 of 5 runs with it and 2=
 of
  5 without).
- W=3D1 is clean, and there were no KASAN or lockdep reports.

Not tested: CANCEL, disconnect or timeout while waiting on mountd, and the
batch commands.

One suggestion: smb2.create.quota-fake-file now gets further (the open used=
 to
fail with OBJECT_NAME_NOT_FOUND), but it fails on the attributes. It gets 0=
x80
and expects HIDDEN|SYSTEM|DIRECTORY|ARCHIVE (0x36), which is what Windows
returns for this file. With the change below, the test passes for both alic=
e
and root, and the smbcquotas results above don't change:

--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -5635,7 +5635,8 @@ int smb2_open(struct ksmbd_work *work)
  /* The virtual quota file has no oplock, timestamps or size. */
  memset_after(rsp, 0, hdr);
  file_info =3D FILE_OPENED;
- fp->f_ci->m_fattr =3D FILE_ATTRIBUTE_NORMAL_LE;
+ fp->f_ci->m_fattr =3D FILE_ATTRIBUTE_HIDDEN_LE | FILE_ATTRIBUTE_SYSTEM_LE=
 |
+    FILE_ATTRIBUTE_DIRECTORY_LE | FILE_ATTRIBUTE_ARCHIVE_LE;
  /* MS-FSCC 2.1.9: the virtual quota file has no unique disk ID. */
  stat.ino =3D SMB2_NO_FID;
  read_lock(&sess->file_table.lock);

On Sashiko's points (from reading the code):

1. smb2_set_info() error mapping: agreed. If mountd returns -EBUSY, -EAGAIN=
,
   -EEXIST or -EBADF for a SET, the generic branches catch it first (e.g.
   STATUS_DIRECTORY_NOT_EMPTY) before the quota branch is reached. I couldn=
't
   trigger it with a real daemon error, so the impact depends on what mount=
d
   forwards. Moving the quota branch above the generic ones would avoid it.

2. Probe caching: success, -EOPNOTSUPP, -ENOSYS, -ESRCH and a first-prober
   timeout are cached. Other daemon errors (e.g. -EIO from an invalid reply=
,
   -ENOENT, -ENOMEM) are not, so every FS_ATTRIBUTE_INFORMATION query on th=
at
   share does a probe round trip, one at a time. Would it make sense to cac=
he
   everything except the request's own errors (-ECANCELED, -ESHUTDOWN, -ETI=
ME,
   -ETIMEDOUT after waiting) for the short retry timeout? I haven't measure=
d
   this.

3. smb2_cancel() waking ipc_wait_q under request_lock: I don't think this i=
s a
   problem. ksmbd_conn_set_exiting() and ksmbd_conn_set_releasing() already
   wake it with request_lock held in connection.c, and the waiters never ta=
ke
   request_lock.

4. -EINVAL from ipc_msg_send(): agreed, but it can only happen in the windo=
w
   between ipc_has_features() and the send.

5. ipc_daemon_lock / quota_cookie: I don't think this matters next to the
   netlink round trip.

Tested-by: Michail Andreas Michalopoulos <mike.michalo@gmail.com>

Best,
Michalis

On Fri, Dec 18, 2026 at 10:56=E2=80=AFAM Namjae Jeon <linkinjeon@kernel.org=
> wrote:
>
> Add support for SMB2 user quota queries, enumeration and limit updates
> through ksmbd.mountd. Restrict quota updates to sessions mapped to UID 0.
>
> Serialize scans on each quota handle so only one request advances
> the cursor at a time. Let a waiting request exit on cancellation,
> disconnect or timeout. Share probe results across requests to avoid
> repeated IPC when the daemon is unavailable.
>
> Negotiate quota support, volume quota state and batching separately
> to maintain compatibility with older versions of ksmbd.mountd.
>
> Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
> ---
> v8:
> - Allow CANCEL and disconnect to wake quota scans waiting for the
>   same handle, including requests on another channel. Keep the
>   original request deadline while waiting for the cursor.
> - Cache ECONNREFUSED, EAGAIN and ENOBUFS from quota probes for one
>   second per share. Keep permission and cancellation errors local
>   to the caller.
> - Drop the unused FILE_SYNCHRONOUS_IO definitions.
> - Document why a nonzero SidListLength must match the entire
>   SidBuffer even when the server ignores the StartSid fields.
>
> v7:
> - Validate quota open options without changing CreateOptions.
>   Ignore unknown CREATE contexts and accept backup intent and valid
>   file attributes. Check the lease context size and dialect, and open
>   the quota file without an oplock.
> - Cache ENOSYS from quota probes for five seconds. Use is_idmapped_mnt()
>   for quota requests and skip probes on idmapped mounts before taking
>   the share lock. Keep wake_up_all() because waiters are non-exclusive.
>
> v6:
> - Reuse the contexts collected by patch 2. Save the first quota error
>   during the walk and apply it only when opening the quota file.
> - Check quota handles in QUERY_INFO and SET_INFO after lookup. Keep
>   quota handles out of ordinary file operations and use the common
>   lookup helper to resolve compound file IDs.
> - Return STATUS_UNEXPECTED_IO_ERROR for unexpected quota open failures.
>   Reserve STATUS_NOT_SUPPORTED for EOPNOTSUPP, ENOSYS and ESRCH.
> - Keep caller-specific probe errors out of the share cache. Check the
>   deadline before taking over a probe and avoid caching timeouts after
>   waiting for another probe.
> - Check batched enumeration UIDs in the entries. The daemon can leave the
>   response header UID unset.
> - Wake synchronous IPC waits on CANCEL and disconnect instead of
>   polling every 100 ms.
> - Initialize __free() variables at allocation and keep goto-based cleanup
>   in smb2_get_info_quota().
>
> v5:
> - Move write and copy credentials and EDQUOT handling to patch 1.
> - Handle MxAc and QFid on quota opens. Return the same file ID for QFid
>   and FileInternalInformation.
> - Cache probe timeouts for five seconds. Keep the two-second IPC deadline
>   and retry other transient errors after one second.
> - Batch quota queries, enumeration and updates for up to 128 entries when
>   mountd advertises KSMBD_IPC_FEATURE_QUOTA_BATCH. Use single-entry reque=
sts
>   with older daemons.
> - Give the quota IPC feature byte a named field at the existing ABI offse=
t.
> - Bound quota QUERY_INFO buffers by the 128-entry maximum and requested o=
utput
>   length.
> - Check search permission on the share root before opening a quota handle=
.
> - Apply the idmapped-mount check to volume state requests.
> - Distinguish backend ENOENT from a missing open handle.
> - Use one jiffies snapshot for probe waits and mark the sequence update f=
or
>   lockless readers.
> - Check inode hash membership with the lockless helper.
> - Clarify mountd UID checks and SID-list precedence in code comments.
>
> v4:
> - Keep quota handles out of durable GUID lookups and avoid the inode hash=
 lock
>   when closing them.
> - Disable quota handles and quota advertising on idmapped shares until mo=
untd
>   can translate quota UIDs safely.
> - Update the enumeration cursor after the response is pinned.
> - Allow concurrent daemon IPC reads, and let callers cancel while another
>   worker probes quota support.
> - Drop raced IPC replies when a request fails before it is sent.
> - Resolve quota IPC paths under userspace_init_fs.
> - Return quota handle attributes on CLOSE without reading share-root meta=
data.
>
> v3:
> - Map ENOSYS from volume quota state queries to STATUS_VOLUME_NOT_UPGRADE=
D.
> - Return zero-filled results for unmapped SIDs, including zero-subauthori=
ty
>   SIDs and the invalid UID sentinel.
> - Check exact quota query input lengths and SID-list alignment, and locat=
e
>   the open handle before checking the query buffers.
> - Return STATUS_INVALID_PARAMETER for invalid quota threshold and limit
>   values before applying updates.
> - Allow guest volume-state queries with the accompanying ksmbd-tools patc=
h.
> - Map MAXIMUM_ALLOWED to specific read and write access bits.
> - Read filesystem attributes from the share root.
> - Cache quota probes per share for five seconds and invalidate the cache
>   after daemon reconnect or reset. Retry transient errors after one secon=
d.
> - Limit quota lists and enumeration responses to 128 entries. Check the
>   entire update list before sending quota changes to mountd.
> - Pass EDQUOT from EOF updates to the SET_INFO status mapping.
> - Check init_net as well as the daemon port ID for quota replies.
>
> v2:
> - Check quota handles and granted access, deny guest and anonymous
>   contexts, and check force user credentials before quota updates.
> - Protect quota file ID reads and match the file pointer when closing a
>   failed CREATE.
> - Limit each quota query or update to one 30-second IPC deadline, use
>   2-second probes, and check cancellation and disconnects during waits.
> - Set the daemon PID and feature flags together before starting the serve=
r,
>   serialize feature checks with delivery, and decode the feature byte as =
u8.
> - Save the cursor for empty StartSid scans and send the zero buffer byte
>   in quota enumeration completion responses.
> - Apply destination credentials to COPYCHUNK and extent duplication, map
>   EDQUOT in CREATE, SET_INFO and copy IOCTLs, and omit quota handles from
>   rename conflict checks.
> - Use the same quota IPC message layout and command numbers as v1.
>
>  Documentation/filesystems/smb/ksmbd.rst |  26 +
>  fs/smb/server/connection.c              |   9 +-
>  fs/smb/server/connection.h              |   5 +
>  fs/smb/server/ksmbd_netlink.h           |  93 ++-
>  fs/smb/server/mgmt/share_config.c       |   2 +
>  fs/smb/server/mgmt/share_config.h       |  11 +
>  fs/smb/server/smb2pdu.c                 | 857 +++++++++++++++++++++---
>  fs/smb/server/smb2pdu.h                 |  26 +
>  fs/smb/server/transport_ipc.c           | 573 +++++++++++++++-
>  fs/smb/server/transport_ipc.h           |  22 +
>  fs/smb/server/vfs_cache.c               |  96 ++-
>  fs/smb/server/vfs_cache.h               |  14 +-
>  12 files changed, 1600 insertions(+), 134 deletions(-)
>
> diff --git a/Documentation/filesystems/smb/ksmbd.rst b/Documentation/file=
systems/smb/ksmbd.rst
> index 728cfca13205..82bdee374ca4 100644
> --- a/Documentation/filesystems/smb/ksmbd.rst
> +++ b/Documentation/filesystems/smb/ksmbd.rst
> @@ -104,6 +104,7 @@ Persistent handle              Under development.
>  Resilient handle               Planned for future.
>  SMB2 notify                    Under development.
>  Sparse file support            Supported.
> +SMB2 user quotas               Supported through ksmbd.mountd.
>  DCE/RPC support                Partially Supported. a few calls(NetShare=
EnumAll,
>                                 NetServerGetInfo, SAMR, LSARPC) that are =
needed
>                                 for file server handled via netlink inter=
face
> @@ -164,6 +165,31 @@ How to run
>
>  6. Access share from Windows or Linux using SMB3 client (cifs.ko or smbc=
lient of samba)
>
> +SMB2 user quotas
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +SMB2 quota queries and updates are handled by ksmbd.mountd through netli=
nk.
> +Quota support is optional, so older ksmbd-tools versions can still start=
 the
> +server and serve ordinary SMB requests. If the daemon does not advertise
> +quota IPC support at startup, the kernel sends no quota requests, does n=
ot
> +advertise volume quota support, and returns STATUS_NOT_SUPPORTED for quo=
ta
> +operations.
> +
> +Guests can query volume quota support and state. Per-user quota queries
> +require an authenticated session and quota handle with read access.
> +Limit updates additionally require a writable share, Quota handle with
> +write access, and a session mapped to UID 0. Non-root force user on the
> +share also prevents quota updates.
> +
> +Volume quota state queries also require the quota state IPC feature. The=
y
> +report whether quotas are tracked or enforced, and whether Btrfs account=
ing
> +is incomplete or being rebuilt. If the daemon does not advertise this fe=
ature,
> +these queries return STATUS_NOT_SUPPORTED instead of reporting quotas as=
 off.
> +
> +See the `ksmbd-tools quota usage guide
> +<https://github.com/cifsd-team/ksmbd-tools/blob/master/README.md#smb-use=
r-quotas>`_
> +for filesystem preparation and smbcquotas examples.
> +
>  Shutdown KSMBD
>  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> diff --git a/fs/smb/server/connection.c b/fs/smb/server/connection.c
> index 9c54acf5e6b9..6667418e7ef3 100644
> --- a/fs/smb/server/connection.c
> +++ b/fs/smb/server/connection.c
> @@ -320,6 +320,7 @@ struct ksmbd_conn *ksmbd_conn_alloc(void)
>
>         init_waitqueue_head(&conn->req_running_q);
>         init_waitqueue_head(&conn->r_count_q);
> +       init_waitqueue_head(&conn->ipc_wait_q);
>         INIT_LIST_HEAD(&conn->requests);
>         INIT_LIST_HEAD(&conn->async_requests);
>         INIT_LIST_HEAD(&conn->preauth_sess_table);
> @@ -478,8 +479,12 @@ void ksmbd_all_conn_set_status(struct ksmbd_session =
*sess, u32 status)
>                 if (ksmbd_session_is_bound_to_conn(sess, conn)) {
>                         spin_lock(&conn->request_lock);
>                         if (!ksmbd_conn_exiting(conn) &&
> -                           !ksmbd_conn_releasing(conn))
> -                               WRITE_ONCE(conn->status, status);
> +                           !ksmbd_conn_releasing(conn)) {
> +                               if (status =3D=3D KSMBD_SESS_NEED_RECONNE=
CT)
> +                                       ksmbd_conn_set_need_reconnect(con=
n);
> +                               else
> +                                       WRITE_ONCE(conn->status, status);
> +                       }
>                         spin_unlock(&conn->request_lock);
>                 }
>         }
> diff --git a/fs/smb/server/connection.h b/fs/smb/server/connection.h
> index 891612382d0f..dce0afd965c0 100644
> --- a/fs/smb/server/connection.h
> +++ b/fs/smb/server/connection.h
> @@ -103,6 +103,8 @@ struct ksmbd_conn {
>         DECLARE_BITMAP(seq_bitmap, KSMBD_CMD_SEQ_WINDOW);
>         wait_queue_head_t               req_running_q;
>         wait_queue_head_t               r_count_q;
> +       /* Wake synchronous IPC waits on CANCEL or a connection state cha=
nge. */
> +       wait_queue_head_t               ipc_wait_q;
>         /* Lock to protect requests list*/
>         spinlock_t                      request_lock;
>         /* Set under request_lock at teardown start and kept set thereaft=
er. */
> @@ -331,17 +333,20 @@ static inline void ksmbd_conn_set_need_setup(struct=
 ksmbd_conn *conn)
>  static inline void ksmbd_conn_set_need_reconnect(struct ksmbd_conn *conn=
)
>  {
>         WRITE_ONCE(conn->status, KSMBD_SESS_NEED_RECONNECT);
> +       wake_up_interruptible_all(&conn->ipc_wait_q);
>  }
>
>  static inline void ksmbd_conn_set_exiting(struct ksmbd_conn *conn)
>  {
>         WRITE_ONCE(conn->status, KSMBD_SESS_EXITING);
> +       wake_up_interruptible_all(&conn->ipc_wait_q);
>  }
>
>  static inline void ksmbd_conn_set_releasing(struct ksmbd_conn *conn)
>  {
>         WRITE_ONCE(conn->releasing, true);
>         WRITE_ONCE(conn->status, KSMBD_SESS_RELEASING);
> +       wake_up_interruptible_all(&conn->ipc_wait_q);
>  }
>
>  void ksmbd_all_conn_set_status(struct ksmbd_session *sess, u32 status);
> diff --git a/fs/smb/server/ksmbd_netlink.h b/fs/smb/server/ksmbd_netlink.=
h
> index d47ac9237bdc..b6736c888e5c 100644
> --- a/fs/smb/server/ksmbd_netlink.h
> +++ b/fs/smb/server/ksmbd_netlink.h
> @@ -59,6 +59,23 @@
>  #define KSMBD_GENL_NAME                "SMBD_GENL"
>  #define KSMBD_GENL_VERSION             0x01
>
> +/* Features advertised in ksmbd_startup_request.ipc_features. */
> +#define KSMBD_IPC_FEATURE_QUOTA                0x01
> +#define KSMBD_IPC_FEATURE_QUOTA_STATE  0x02
> +#define KSMBD_IPC_FEATURE_QUOTA_BATCH  0x04
> +#define KSMBD_QUOTA_MAX_PATH           4096
> +#define KSMBD_QUOTA_MAX_ENTRIES                128
> +
> +/* FILE_FS_CONTROL_INFORMATION quota state flags. */
> +#define KSMBD_QUOTA_STATE_TRACK                0x00000001
> +#define KSMBD_QUOTA_STATE_ENFORCE              0x00000002
> +#define KSMBD_QUOTA_STATE_INCOMPLETE   0x00000100
> +#define KSMBD_QUOTA_STATE_REBUILDING   0x00000200
> +#define KSMBD_QUOTA_STATE_MASK         (KSMBD_QUOTA_STATE_TRACK | \
> +                                        KSMBD_QUOTA_STATE_ENFORCE | \
> +                                        KSMBD_QUOTA_STATE_INCOMPLETE | \
> +                                        KSMBD_QUOTA_STATE_REBUILDING)
> +
>  #define KSMBD_REQ_MAX_ACCOUNT_NAME_SZ  48
>  #define KSMBD_REQ_MAX_HASH_SZ          18
>  #define KSMBD_REQ_MAX_SHARE_NAME       64
> @@ -120,7 +137,8 @@ struct ksmbd_startup_request {
>         __u32   max_ip_connections;     /* Number of maximum connection p=
er ip address */
>         __s8    aapl_model[32];         /* AAPL model string for Finder i=
con, e.g. "Xserve" */
>         __u32   max_sessions_per_connection; /* Maximum sessions per conn=
ection */
> -       __s8    reserved[462];          /* Reserved room */
> +       __u8    ipc_features;           /* KSMBD_IPC_FEATURE_* */
> +       __s8    reserved[461];          /* Reserved room */
>         __u8    request_wq_mode;        /* enum ksmbd_wq_mode */
>         __u32   ifc_list_sz;            /* interfaces list size */
>         __s8    ____payload[];
> @@ -298,6 +316,76 @@ struct ksmbd_spnego_authen_response {
>         __u8    payload[]; /* session key + AP_REP */
>  };
>
> +enum ksmbd_quota_command {
> +       KSMBD_QUOTA_GET =3D 1,
> +       KSMBD_QUOTA_GET_NEXT,
> +       KSMBD_QUOTA_SET,
> +       KSMBD_QUOTA_PROBE,
> +       KSMBD_QUOTA_GET_STATE,
> +       KSMBD_QUOTA_GET_BATCH,
> +       KSMBD_QUOTA_GET_NEXT_BATCH,
> +       KSMBD_QUOTA_SET_BATCH,
> +};
> +
> +/*
> + * With KSMBD_IPC_FEATURE_QUOTA_BATCH, GET_BATCH and SET_BATCH append
> + * count entries after path_len bytes rounded up to an 8-byte boundary.
> + * GET_NEXT_BATCH sends only the path, with uid as the inclusive start
> + * and count as the maximum number of entries to return.
> + *
> + * GET_BATCH returns one entry per UID in request order, with -ENOENT
> + * for a missing quota. GET_NEXT_BATCH returns increasing UIDs in entrie=
s[]
> + * and an empty list at EOF. The response header uid is unused for this
> + * command. SET_BATCH and failed requests return only the response heade=
r.
> + * Single-entry commands ignore count.
> + */
> +struct ksmbd_quota_entry {
> +       __u32   uid;
> +       __s32   status;
> +       __u64   used;
> +       __s64   threshold;
> +       __s64   limit;
> +};
> +
> +/*
> + * Limits are in bytes. Use -1 to denote an unlimited threshold or limit=
.
> + * Senders zero unused reserved fields. Receivers ignore them. Use those=
 fields
> + * for extensions without changing the structure sizes or the path offse=
t.
> + * Extensions that change behavior require capability negotiation.
> + */
> +struct ksmbd_quota_request {
> +       __u32   handle;
> +       __u32   command;
> +       __u64   cookie;
> +       __u64   session_id;
> +       __u64   connect_id;
> +       __u64   ino;
> +       __s64   threshold;
> +       __s64   limit;
> +       __u32   uid;
> +       __u32   dev_major;
> +       __u32   dev_minor;
> +       __s32   fsid[2];
> +       __u32   count;
> +       __u32   reserved[15];
> +       __u32   path_len;
> +       __s8    path[];
> +};
> +
> +struct ksmbd_quota_response {
> +       __u32   handle;
> +       __s32   status;
> +       __u64   cookie;
> +       __u64   used;
> +       __s64   threshold;
> +       __s64   limit;
> +       __u32   uid;
> +       __u32   flags;          /* Flags are used only with GET_STATE (KS=
MBD_QUOTA_STATE_*). */
> +       __u32   count;
> +       __u32   reserved[15];
> +       struct ksmbd_quota_entry entries[];
> +};
> +
>  /*
>   * This also used as NETLINK attribute type value.
>   *
> @@ -334,6 +422,9 @@ enum ksmbd_event {
>         KSMBD_EVENT_LOGIN_REQUEST_EXT,
>         KSMBD_EVENT_LOGIN_RESPONSE_EXT,
>
> +       KSMBD_EVENT_QUOTA_REQUEST,
> +       KSMBD_EVENT_QUOTA_RESPONSE,
> +
>         __KSMBD_EVENT_MAX,
>         KSMBD_EVENT_MAX =3D __KSMBD_EVENT_MAX - 1
>  };
> diff --git a/fs/smb/server/mgmt/share_config.c b/fs/smb/server/mgmt/share=
_config.c
> index 33714cbdc228..eb7f851fa0b5 100644
> --- a/fs/smb/server/mgmt/share_config.c
> +++ b/fs/smb/server/mgmt/share_config.c
> @@ -255,6 +255,8 @@ static struct ksmbd_share_config *share_config_reques=
t(struct ksmbd_work *work,
>                 goto out;
>
>         share->flags =3D resp->flags;
> +       mutex_init(&share->quota_probe_lock);
> +       init_waitqueue_head(&share->quota_probe_wait);
>         atomic_set(&share->refcount, 1);
>         ksmbd_share_tree_conn_init(share);
>         INIT_LIST_HEAD(&share->veto_list);
> diff --git a/fs/smb/server/mgmt/share_config.h b/fs/smb/server/mgmt/share=
_config.h
> index 3ed034a6725b..919e01fc3088 100644
> --- a/fs/smb/server/mgmt/share_config.h
> +++ b/fs/smb/server/mgmt/share_config.h
> @@ -8,8 +8,10 @@
>
>  #include <linux/workqueue.h>
>  #include <linux/hashtable.h>
> +#include <linux/mutex.h>
>  #include <linux/path.h>
>  #include <linux/unicode.h>
> +#include <linux/wait.h>
>
>  struct ksmbd_work;
>
> @@ -25,6 +27,15 @@ struct ksmbd_share_config {
>
>         struct path             vfs_path;
>
> +       struct mutex            quota_probe_lock;
> +       wait_queue_head_t       quota_probe_wait;
> +       unsigned long           quota_probe_expires;
> +       unsigned long           quota_probe_seq;
> +       u64                     quota_probe_generation;
> +       int                     quota_probe_status;
> +       bool                    quota_probe_cached;
> +       bool                    quota_probe_inflight;
> +
>         atomic_t                refcount;
>  #ifdef CONFIG_PROC_FS
>         atomic_t                tree_connections;
> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index 0128f394d5e1..908f93cb921a 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c
> @@ -72,6 +72,7 @@ static void __wbuf(struct ksmbd_work *work, void **req,=
 void **rsp)
>
>  /* MAXFILESIZE in [MS-FSA] 2.1.5.3 Server Requests a Write. */
>  #define SMB2_MAX_FILE_SIZE             0xfffffff0000ULL
> +#define SMB2_QUOTA_FILE_NAME           "$Extend/$Quota:$Q:$INDEX_ALLOCAT=
ION"
>
>  struct channel *lookup_chann_list(struct ksmbd_session *sess, struct ksm=
bd_conn *conn)
>  {
> @@ -1009,6 +1010,13 @@ static size_t smb2_query_info_rsp_bound(u8 info_ty=
pe, u8 file_info_class)
>  {
>         size_t fixed_size;
>
> +       /* The largest allowed quota list with maximum-length SIDs. */
> +       if (info_type =3D=3D SMB2_O_INFO_QUOTA)
> +               return offsetof(struct smb2_query_info_rsp, Buffer) +
> +                      KSMBD_QUOTA_MAX_ENTRIES *
> +                      ALIGN(sizeof(struct smb2_file_quota_info) +
> +                            CIFS_SID_BASE_SIZE +
> +                            SID_MAX_SUB_AUTHORITIES * sizeof(__le32), 8)=
;
>         if (info_type !=3D SMB2_O_INFO_FILE)
>                 return 0;
>
> @@ -1028,6 +1036,20 @@ static size_t smb2_query_info_rsp_bound(u8 info_ty=
pe, u8 file_info_class)
>                fixed_size + PATH_MAX * sizeof(__le16);
>  }
>
> +static size_t smb2_query_info_req_bound(const struct smb2_query_info_req=
 *req)
> +{
> +       size_t bound =3D smb2_query_info_rsp_bound(req->InfoType,
> +                                                req->FileInfoClass);
> +       size_t hdr_len =3D offsetof(struct smb2_query_info_rsp, Buffer);
> +
> +       if (bound && (req->InfoType =3D=3D SMB2_O_INFO_QUOTA ||
> +                     (req->InfoType =3D=3D SMB2_O_INFO_FILE &&
> +                      req->FileInfoClass =3D=3D SMB_FIND_FILE_POSIX_INFO=
)))
> +               bound =3D hdr_len + min_t(size_t, bound - hdr_len,
> +                                       le32_to_cpu(req->OutputBufferLeng=
th));
> +       return bound;
> +}
> +
>  /*
>   * Return the reply bound without the RFC1002 prefix, or 0 to fall back.
>   * On success, *req_size is the minimum request size. The reply bound
> @@ -1056,16 +1078,9 @@ static size_t smb2_chained_rsp_bound(const struct =
smb_version_values *vals,
>                 *req_size =3D sizeof(*req);
>                 if (len < *req_size)
>                         return 0;
> -               bound =3D smb2_query_info_rsp_bound(req->InfoType, req->F=
ileInfoClass);
> +               bound =3D smb2_query_info_req_bound(req);
>                 if (!bound)
>                         return 0;
> -               if (req->FileInfoClass =3D=3D SMB_FIND_FILE_POSIX_INFO) {
> -                       size_t hdr_len =3D offsetof(struct smb2_query_inf=
o_rsp, Buffer);
> -
> -                       /* POSIX info checks the output limit before copy=
ing the name. */
> -                       bound =3D hdr_len + min_t(size_t, bound - hdr_len=
,
> -                                               le32_to_cpu(req->OutputBu=
fferLength));
> -               }
>                 return max(min_payload, bound);
>         }
>         default:
> @@ -1132,14 +1147,15 @@ int smb2_allocate_rsp_buf(struct ksmbd_work *work=
)
>                 struct smb2_query_info_req *req;
>
>                 if (get_rfc1002_len(work->request_buf) <
> -                   offsetof(struct smb2_query_info_req, OutputBufferLeng=
th))
> +                   offsetofend(struct smb2_query_info_req, OutputBufferL=
ength))
>                         return -EINVAL;
>
>                 req =3D smb_get_msg(work->request_buf);
> -               if (req->InfoType =3D=3D SMB2_O_INFO_FILE &&
> -                   req->FileInfoClass =3D=3D FILE_ALL_INFORMATION)
> -                       sz =3D min(large_sz, sizeof(__be32) +
> -                                smb2_query_info_rsp_bound(req->InfoType,=
 req->FileInfoClass));
> +               if ((req->InfoType =3D=3D SMB2_O_INFO_FILE &&
> +                    req->FileInfoClass =3D=3D FILE_ALL_INFORMATION) ||
> +                   req->InfoType =3D=3D SMB2_O_INFO_QUOTA)
> +                       sz =3D max(sz, min(large_sz, sizeof(__be32) +
> +                                         smb2_query_info_req_bound(req))=
);
>                 else if ((req->InfoType =3D=3D SMB2_O_INFO_FILE &&
>                           (req->FileInfoClass =3D=3D FILE_FULL_EA_INFORMA=
TION ||
>                            req->FileInfoClass =3D=3D FILE_NORMALIZED_NAME=
_INFORMATION ||
> @@ -4202,6 +4218,7 @@ struct smb2_open_contexts {
>         struct create_context *app_instance_id;
>         struct create_context *app_instance_version;
>         struct create_context *durable[DURABLE_REQ];
> +       int quota_err;
>  };
>
>  static struct create_context **smb2_create_context_slot(struct smb2_open=
_contexts *ctx,
> @@ -4246,6 +4263,26 @@ static struct create_context **smb2_create_context=
_slot(struct smb2_open_context
>         return NULL;
>  }
>
> +static int smb2_quota_context_error(struct smb2_open_contexts *ctx,
> +                                   struct create_context **slot, u32 len=
)
> +{
> +       if (!slot)
> +               return 0;
> +
> +       /* Only MxAc accepts an optional timestamp. */
> +       if (slot =3D=3D &ctx->mxac)
> +               return ctx->mxac || (len && len !=3D sizeof(__le64)) ? -E=
INVAL : 0;
> +       if (slot =3D=3D &ctx->qfid)
> +               return ctx->qfid || len ? -EINVAL : 0;
> +       if (slot =3D=3D &ctx->lease)
> +               return ctx->lease ? -EINVAL : 0;
> +
> +       /* FILE_OPEN ignores initial attributes on the quota file. */
> +       if (slot =3D=3D &ctx->ea || slot =3D=3D &ctx->sd || slot =3D=3D &=
ctx->alloc)
> +               return 0;
> +       return -EOPNOTSUPP;
> +}
> +
>  /*
>   * Validate the whole chain and keep the first instance of each known ta=
g.
>   * The individual handlers check the payload when they use the context.
> @@ -4285,6 +4322,9 @@ static int smb2_parse_open_contexts(struct smb2_cre=
ate_req *req,
>                 slot =3D smb2_create_context_slot(ctx, cc->Buffer, name_l=
en);
>                 if (slot =3D=3D &ctx->posix && ctx->posix)
>                         return -EINVAL;
> +               /* Defer the first quota error until the file name is kno=
wn. */
> +               if (!ctx->quota_err)
> +                       ctx->quota_err =3D smb2_quota_context_error(ctx, =
slot, value_len);
>                 if (slot && !*slot)
>                         *slot =3D cc;
>
> @@ -4764,6 +4804,85 @@ static int smb2_handle_app_instance_id(struct ksmb=
d_work *work,
>         return ksmbd_close_fd_app_instance_id(work, old_fp, closed);
>  }
>
> +static struct file *smb2_open_quota(struct ksmbd_work *work,
> +                                   const struct smb2_create_req *req,
> +                                   const struct smb2_open_contexts *ctx)
> +{
> +       const struct path *path =3D &work->tcon->share_conf->vfs_path;
> +       u32 off =3D le32_to_cpu(req->CreateContextsOffset);
> +       struct file *filp;
> +       int rc;
> +
> +       if (!ksmbd_user_authenticated(work->sess->user) ||
> +           test_tree_conn_flag(work->tcon, KSMBD_TREE_CONN_FLAG_GUEST_AC=
COUNT))
> +               return ERR_PTR(-EACCES);
> +       if (le32_to_cpu(req->ImpersonationLevel) > le32_to_cpu(IL_DELEGAT=
E) ||
> +           !req->DesiredAccess || (req->DesiredAccess & ~DESIRED_ACCESS_=
MASK) ||
> +           (req->CreateOptions & ~CREATE_OPTIONS_MASK_LE) ||
> +           (req->FileAttributes & ~FILE_ATTRIBUTE_MASK_LE) ||
> +           (req->ShareAccess & ~(FILE_SHARE_READ_LE | FILE_SHARE_WRITE_L=
E |
> +                                FILE_SHARE_DELETE_LE)))
> +               return ERR_PTR(-EINVAL);
> +       if (req->CreateDisposition !=3D FILE_OPEN_LE ||
> +           (req->CreateOptions & (FILE_DIRECTORY_FILE_LE | FILE_DELETE_O=
N_CLOSE_LE |
> +                                  FILE_OPEN_BY_FILE_ID_LE | CREATE_TREE_=
CONNECTION |
> +                                  FILE_RESERVE_OPFILTER_LE)))
> +               return ERR_PTR(-EOPNOTSUPP);
> +
> +       if (req->CreateContextsLength) {
> +               if (!IS_ALIGNED(off, 8) ||
> +                   off < offsetof(struct smb2_create_req, Buffer) ||
> +                   off < le16_to_cpu(req->NameOffset) + le16_to_cpu(req-=
>NameLength))
> +                       return ERR_PTR(-EINVAL);
> +               if (ctx->quota_err)
> +                       return ERR_PTR(ctx->quota_err);
> +               if (ctx->ea && (req->CreateOptions & FILE_NO_EA_KNOWLEDGE=
_LE))
> +                       return ERR_PTR(-EACCES);
> +       } else if (off) {
> +               return ERR_PTR(-EINVAL);
> +       }
> +
> +       /* Validate the request, but grant no oplock on the virtual file.=
 */
> +       switch (req->RequestedOplockLevel) {
> +       case SMB2_OPLOCK_LEVEL_NONE:
> +       case SMB2_OPLOCK_LEVEL_II:
> +       case SMB2_OPLOCK_LEVEL_EXCLUSIVE:
> +       case SMB2_OPLOCK_LEVEL_BATCH:
> +               break;
> +       case SMB2_OPLOCK_LEVEL_LEASE:
> +               if (work->conn->dialect < SMB21_PROT_ID)
> +                       return ERR_PTR(-EINVAL);
> +               if (ctx->lease) {
> +                       u32 len =3D le32_to_cpu(ctx->lease->DataLength);
> +
> +                       if (len !=3D sizeof(struct lease_context) &&
> +                           (work->conn->dialect < SMB30_PROT_ID ||
> +                            len !=3D sizeof(struct lease_context_v2)))
> +                               return ERR_PTR(-EINVAL);
> +               }
> +               break;
> +       default:
> +               return ERR_PTR(-EOPNOTSUPP);
> +       }
> +
> +       /* Use the directory only to identify the quota filesystem. */
> +       rc =3D ksmbd_override_fsids(work);
> +       if (rc)
> +               return ERR_PTR(rc);
> +       rc =3D inode_permission(mnt_idmap(path->mnt), d_inode(path->dentr=
y), MAY_EXEC);
> +       filp =3D rc ? ERR_PTR(rc) : dentry_open(path, O_PATH, current_cre=
d());
> +       ksmbd_revert_fsids(work);
> +       if (IS_ERR(filp))
> +               return filp;
> +
> +       rc =3D ksmbd_ipc_quota_probe(work);
> +       if (rc) {
> +               fput(filp);
> +               return ERR_PTR(rc);
> +       }
> +       return filp;
> +}
> +
>  /**
>   * smb2_open() - handler for smb file open request
>   * @work:      smb work containing request buffer
> @@ -4785,13 +4904,13 @@ int smb2_open(struct ksmbd_work *work)
>         struct kstat stat;
>         struct smb2_open_contexts ctx =3D {};
>         struct lease_ctx_info *lc =3D NULL;
> -       struct oplock_info *opinfo;
> +       struct oplock_info *opinfo =3D NULL;
>         struct durable_info dh_info =3D {0};
>         __le32 *next_ptr =3D NULL;
>         int req_op_level =3D 0, open_flags =3D 0, may_flags =3D 0, file_i=
nfo =3D 0;
>         int rc =3D 0;
>         int contxt_cnt =3D 0;
> -       bool posix_ctxt =3D false;
> +       bool quota =3D false, posix_ctxt =3D false;
>         bool aapl_ctxt =3D false;
>         bool durable_enabled;
>         bool durable_rsp =3D true;
> @@ -4873,6 +4992,27 @@ int smb2_open(struct ksmbd_work *work)
>
>                 ksmbd_debug(SMB, "converted name =3D %s\n", name);
>
> +               if (!posix_ctxt && !strcasecmp(name, SMB2_QUOTA_FILE_NAME=
)) {
> +                       quota =3D true;
> +                       filp =3D smb2_open_quota(work, req, &ctx);
> +                       if (IS_ERR(filp)) {
> +                               rc =3D PTR_ERR(filp);
> +                               goto err_out2;
> +                       }
> +
> +                       maximal_access =3D cpu_to_le32(GENERIC_READ_FLAGS=
);
> +                       if (!user_uid(sess->user) &&
> +                           uid_eq(filp->f_cred->fsuid, GLOBAL_ROOT_UID) =
&&
> +                           test_tree_conn_flag(tcon, KSMBD_TREE_CONN_FLA=
G_WRITABLE))
> +                               maximal_access |=3D cpu_to_le32(GENERIC_W=
RITE_FLAGS);
> +                       daccess =3D smb_map_generic_desired_access(req->D=
esiredAccess);
> +                       if (daccess & FILE_MAXIMAL_ACCESS_LE) {
> +                               daccess &=3D ~FILE_MAXIMAL_ACCESS_LE;
> +                               daccess |=3D maximal_access;
> +                       }
> +                       goto open_fd;
> +               }
> +
>                 if (posix_ctxt =3D=3D false) {
>                         if (strchr(name, ':')) {
>                                 if (!test_share_config_flag(work->tcon->s=
hare_conf,
> @@ -5467,8 +5607,9 @@ int smb2_open(struct ksmbd_work *work)
>
>         ksmbd_vfs_set_fadvise(filp, req->CreateOptions);
>
> +open_fd:
>         /* Obtain Volatile-ID */
> -       fp =3D ksmbd_open_fd(work, filp);
> +       fp =3D ksmbd_open_fd(work, filp, quota);
>         if (IS_ERR(fp)) {
>                 fput(filp);
>                 rc =3D PTR_ERR(fp);
> @@ -5485,6 +5626,24 @@ int smb2_open(struct ksmbd_work *work)
>                 goto err_out;
>         }
>
> +       fp->cdoption =3D req->CreateDisposition;
> +       fp->daccess =3D daccess;
> +       fp->saccess =3D req->ShareAccess;
> +       fp->coption =3D req->CreateOptions;
> +
> +       if (quota) {
> +               /* The virtual quota file has no oplock, timestamps or si=
ze. */
> +               memset_after(rsp, 0, hdr);
> +               file_info =3D FILE_OPENED;
> +               fp->f_ci->m_fattr =3D FILE_ATTRIBUTE_NORMAL_LE;
> +               /* MS-FSCC 2.1.9: the virtual quota file has no unique di=
sk ID. */
> +               stat.ino =3D SMB2_NO_FID;
> +               read_lock(&sess->file_table.lock);
> +               rsp->VolatileFileId =3D fp->volatile_id;
> +               read_unlock(&sess->file_table.lock);
> +               goto create_rsp;
> +       }
> +
>         /*
>          * Publish the client and create GUID before an oplock/lease brea=
k can
>          * make this CREATE pending.  A replay of that in-flight CREATE m=
ust find
> @@ -5511,11 +5670,7 @@ int smb2_open(struct ksmbd_work *work)
>                         goto err_out;
>         }
>
> -       fp->cdoption =3D req->CreateDisposition;
>         fp->create_file_attributes =3D req->FileAttributes;
> -       fp->daccess =3D daccess;
> -       fp->saccess =3D req->ShareAccess;
> -       fp->coption =3D req->CreateOptions;
>
>         /* Set default windows and posix acls if creating new file */
>         if (created) {
> @@ -5841,7 +5996,6 @@ int smb2_open(struct ksmbd_work *work)
>         reconnected_fp:
>         if (dh_info.replay)
>                 file_info =3D le32_to_cpu(fp->create_action);
> -       rsp->StructureSize =3D cpu_to_le16(89);
>         opinfo =3D opinfo_get(fp);
>         rsp->OplockLevel =3D opinfo !=3D NULL ? opinfo->level : 0;
>         /*
> @@ -5854,8 +6008,6 @@ int smb2_open(struct ksmbd_work *work)
>                 rsp->OplockLevel =3D SMB2_OPLOCK_LEVEL_NONE;
>                 durable_rsp =3D false;
>         }
> -       rsp->Flags =3D 0;
> -       rsp->CreateAction =3D cpu_to_le32(file_info);
>         rsp->CreationTime =3D cpu_to_le64(fp->create_time);
>         time =3D ksmbd_UnixTimeToNT(stat.atime);
>         rsp->LastAccessTime =3D cpu_to_le64(time);
> @@ -5884,12 +6036,15 @@ int smb2_open(struct ksmbd_work *work)
>                 rsp->AllocationSize =3D cpu_to_le64(fp->allocation_size);
>                 rsp->EndofFile =3D S_ISDIR(stat.mode) ? 0 : cpu_to_le64(s=
tat.size);
>         }
> -       rsp->FileAttributes =3D fp->f_ci->m_fattr;
> +       rsp->VolatileFileId =3D fp->volatile_id;
>
> +create_rsp:
> +       rsp->StructureSize =3D cpu_to_le16(89);
> +       rsp->Flags =3D 0;
> +       rsp->CreateAction =3D cpu_to_le32(file_info);
> +       rsp->FileAttributes =3D fp->f_ci->m_fattr;
>         rsp->Reserved2 =3D 0;
> -
>         rsp->PersistentFileId =3D fp->persistent_id;
> -       rsp->VolatileFileId =3D fp->volatile_id;
>
>         rsp->CreateContextsOffset =3D 0;
>         rsp->CreateContextsLength =3D 0;
> @@ -5915,24 +6070,26 @@ int smb2_open(struct ksmbd_work *work)
>         opinfo_put(opinfo);
>
>         if (ctx.mxac) {
> -               struct create_context *mxac_ccontext;
> +               struct create_mxac_rsp *mxac;
>
> -               if (maximal_access =3D=3D 0)
> -                       ksmbd_vfs_query_maximal_access(idmap,
> -                                                      path.dentry,
> +               if (!quota && !maximal_access)
> +                       ksmbd_vfs_query_maximal_access(idmap, path.dentry=
,
>                                                        &maximal_access);
> -               mxac_ccontext =3D (struct create_context *)(rsp->Buffer +
> -                               le32_to_cpu(rsp->CreateContextsLength));
> +               mxac =3D (void *)(rsp->Buffer + le32_to_cpu(rsp->CreateCo=
ntextsLength));
>                 contxt_cnt++;
> -               create_mxac_rsp_buf(rsp->Buffer +
> -                               le32_to_cpu(rsp->CreateContextsLength),
> -                               le32_to_cpu(maximal_access));
> +               create_mxac_rsp_buf((char *)mxac, le32_to_cpu(maximal_acc=
ess));
> +               if (quota && ctx.mxac->DataLength &&
> +                   get_unaligned_le64(smb2_context_data(ctx.mxac)) =3D=
=3D
> +                   le64_to_cpu(rsp->ChangeTime)) {
> +                       mxac->QueryStatus =3D STATUS_NONE_MAPPED;
> +                       mxac->MaximalAccess =3D 0;
> +               }
>                 le32_add_cpu(&rsp->CreateContextsLength,
>                              conn->vals->create_mxac_size);
>                 iov_len +=3D conn->vals->create_mxac_size;
>                 if (next_ptr)
>                         *next_ptr =3D cpu_to_le32(next_off);
> -               next_ptr =3D &mxac_ccontext->Next;
> +               next_ptr =3D &mxac->ccontext.Next;
>                 next_off =3D conn->vals->create_mxac_size;
>         }
>
> @@ -6044,7 +6201,8 @@ int smb2_open(struct ksmbd_work *work)
>                 path_put(&path);
>
>  err_out1:
> -       ksmbd_revert_fsids(work);
> +       if (!quota)
> +               ksmbd_revert_fsids(work);
>
>  err_out2:
>         if (!rc) {
> @@ -6068,7 +6226,25 @@ int smb2_open(struct ksmbd_work *work)
>         if (rc) {
>                 if (rc =3D=3D -EINVAL)
>                         rsp->hdr.Status =3D STATUS_INVALID_PARAMETER;
> -               else if (rc =3D=3D -EBADMSG)
> +               else if (rc =3D=3D -EMFILE || (quota && rc =3D=3D -ENOMEM=
))
> +                       rsp->hdr.Status =3D STATUS_INSUFFICIENT_RESOURCES=
;
> +               else if (quota) {
> +                       if (rc =3D=3D -ENOTCONN)
> +                               rsp->hdr.Status =3D STATUS_NETWORK_NAME_D=
ELETED;
> +                       else if (!rsp->hdr.Status) {
> +                               if (rc =3D=3D -EACCES || rc =3D=3D -EPERM=
)
> +                                       rsp->hdr.Status =3D STATUS_ACCESS=
_DENIED;
> +                               else if (rc =3D=3D -EOPNOTSUPP || rc =3D=
=3D -ENOSYS ||
> +                                        rc =3D=3D -ESRCH)
> +                                       rsp->hdr.Status =3D STATUS_NOT_SU=
PPORTED;
> +                               else if (rc =3D=3D -ETIME || rc =3D=3D -E=
TIMEDOUT)
> +                                       rsp->hdr.Status =3D STATUS_IO_TIM=
EOUT;
> +                               else if (rc =3D=3D -ECANCELED)
> +                                       rsp->hdr.Status =3D STATUS_CANCEL=
LED;
> +                               else if (rc =3D=3D -ESHUTDOWN)
> +                                       rsp->hdr.Status =3D STATUS_CONNEC=
TION_DISCONNECTED;
> +                       }
> +               } else if (rc =3D=3D -EBADMSG)
>                         rsp->hdr.Status =3D STATUS_EA_LIST_INCONSISTENT;
>                 else if (rc =3D=3D -EOPNOTSUPP)
>                         rsp->hdr.Status =3D STATUS_NOT_SUPPORTED;
> @@ -6092,8 +6268,6 @@ int smb2_open(struct ksmbd_work *work)
>                         rsp->hdr.Status =3D STATUS_NO_SUCH_DEVICE;
>                 else if (rc =3D=3D -EEXIST)
>                         rsp->hdr.Status =3D STATUS_OBJECT_NAME_COLLISION;
> -               else if (rc =3D=3D -EMFILE)
> -                       rsp->hdr.Status =3D STATUS_INSUFFICIENT_RESOURCES=
;
>                 else if (rc =3D=3D -EDQUOT)
>                         rsp->hdr.Status =3D STATUS_QUOTA_EXCEEDED;
>                 else if (rc =3D=3D -EINPROGRESS)
> @@ -6105,7 +6279,7 @@ int smb2_open(struct ksmbd_work *work)
>
>                 if (fp && !dh_info.replay) {
>                         if (work->request_open =3D=3D fp) {
> -                               ksmbd_close_fd(work, fp->volatile_id);
> +                               ksmbd_close_fd_by_fp(work, fp);
>                                 smb2_complete_request_open(work);
>                         } else {
>                                 if (dh_info.reconnected && fp =3D=3D dh_i=
nfo.fp)
> @@ -8006,10 +8180,15 @@ static int get_file_internal_info(struct smb2_que=
ry_info_rsp *rsp,
>         struct kstat stat;
>         int ret;
>
> -       ret =3D vfs_getattr(&fp->filp->f_path, &stat, STATX_BASIC_STATS,
> -                         AT_STATX_SYNC_AS_STAT);
> -       if (ret)
> -               return ret;
> +       if (fp->is_quota) {
> +               /* Match QFid without exposing the share root's inode num=
ber. */
> +               stat.ino =3D SMB2_NO_FID;
> +       } else {
> +               ret =3D vfs_getattr(&fp->filp->f_path, &stat, STATX_BASIC=
_STATS,
> +                                 AT_STATX_SYNC_AS_STAT);
> +               if (ret)
> +                       return ret;
> +       }
>
>         file_info =3D (struct smb2_file_internal_info *)rsp->Buffer;
>         file_info->IndexNumber =3D cpu_to_le64(stat.ino);
> @@ -8314,11 +8493,15 @@ static int smb2_get_info_file(struct ksmbd_work *=
work,
>                 pid =3D req->PersistentFileId;
>         }
>
> -       fp =3D ksmbd_lookup_fd_slow(work, id, pid);
> +       fp =3D ksmbd_lookup_handle_slow(work, id, pid);
>         if (!fp)
>                 return -ENOENT;
>
>         fileinfoclass =3D req->FileInfoClass;
> +       if (fp->is_quota && fileinfoclass !=3D FILE_INTERNAL_INFORMATION)=
 {
> +               ksmbd_fd_put(work, fp);
> +               return -ENOENT;
> +       }
>
>         switch (fileinfoclass) {
>         case FILE_ACCESS_INFORMATION:
> @@ -8442,16 +8625,22 @@ static int smb2_get_info_filesystem(struct ksmbd_=
work *work,
>         struct ksmbd_conn *conn =3D work->conn;
>         struct ksmbd_share_config *share =3D work->tcon->share_conf;
>         struct ksmbd_file *fp;
> -       int fsinfoclass =3D 0;
> +       int fsinfoclass =3D req->FileInfoClass;
> +       bool posix =3D fsinfoclass =3D=3D FS_POSIX_INFORMATION;
>         struct kstatfs stfs;
>         struct path path;
>         int rc =3D 0, len;
>         unsigned int fixed_len =3D 0;
>         u64 id, pid;
>
> -       if (req->FileInfoClass =3D=3D FS_POSIX_INFORMATION) {
> -               if (conn->dialect !=3D SMB311_PROT_ID ||
> -                   !work->tcon->posix_extensions) {
> +       if (fsinfoclass =3D=3D FS_ATTRIBUTE_INFORMATION) {
> +               if (!share->path)
> +                       return -EIO;
> +               path =3D share->vfs_path;
> +               path_get(&path);
> +       } else if (posix || fsinfoclass =3D=3D FS_CONTROL_INFORMATION) {
> +               if (posix && (conn->dialect !=3D SMB311_PROT_ID ||
> +                             !work->tcon->posix_extensions)) {
>                         rsp->hdr.Status =3D STATUS_INVALID_INFO_CLASS;
>                         return -EOPNOTSUPP;
>                 }
> @@ -8461,10 +8650,12 @@ static int smb2_get_info_filesystem(struct ksmbd_=
work *work,
>                         id =3D work->compound_fid;
>                         pid =3D work->compound_pfid;
>                 }
> -               fp =3D ksmbd_lookup_fd_slow(work, id, pid);
> -               if (!fp)
> +               fp =3D ksmbd_lookup_handle_slow(work, id, pid);
> +               if (!fp) {
> +                       rsp->hdr.Status =3D STATUS_FILE_CLOSED;
>                         return -ENOENT;
> -               if (!fp->is_posix_ctxt) {
> +               }
> +               if (posix && !fp->is_posix_ctxt) {
>                         ksmbd_fd_put(work, fp);
>                         rsp->hdr.Status =3D STATUS_INVALID_INFO_CLASS;
>                         return -EOPNOTSUPP;
> @@ -8491,8 +8682,6 @@ static int smb2_get_info_filesystem(struct ksmbd_wo=
rk *work,
>                 return -EIO;
>         }
>
> -       fsinfoclass =3D req->FileInfoClass;
> -
>         switch (fsinfoclass) {
>         case FS_DEVICE_INFORMATION:
>         {
> @@ -8542,6 +8731,8 @@ static int smb2_get_info_filesystem(struct ksmbd_wo=
rk *work,
>                 if (!(fa.fsx_xflags & FS_XFLAG_CASENONPRESERVING))
>                         attrs |=3D FILE_CASE_PRESERVED_NAMES;
>
> +               if (!ksmbd_ipc_quota_probe(work))
> +                       attrs |=3D FILE_VOLUME_QUOTAS;
>                 info->Attributes =3D cpu_to_le32(attrs);
>                 info->Attributes |=3D cpu_to_le32(server_conf.share_fake_=
fscaps);
>
> @@ -8670,13 +8861,25 @@ static int smb2_get_info_filesystem(struct ksmbd_=
work *work,
>         }
>         case FS_CONTROL_INFORMATION:
>         {
> -               /*
> -                * TODO : The current implementation is based on
> -                * test result with win7(NTFS) server. It's need to
> -                * modify this to get valid Quota values
> -                * from Linux kernel
> -                */
>                 struct smb2_fs_control_info *info;
> +               struct ksmbd_quota_request *quota_req;
> +               struct ksmbd_quota_response quota_resp;
> +
> +               quota_req =3D ksmbd_ipc_quota_alloc(work, &path);
> +               if (IS_ERR(quota_req)) {
> +                       rc =3D PTR_ERR(quota_req);
> +               } else {
> +                       quota_req->command =3D KSMBD_QUOTA_GET_STATE;
> +                       rc =3D ksmbd_ipc_quota_request(work, quota_req, &=
quota_resp,
> +                                                    jiffies + KSMBD_QUOT=
A_PROBE_TIMEOUT);
> +                       kfree(quota_req);
> +                       if (rc =3D=3D -ENOSYS)
> +                               rsp->hdr.Status =3D STATUS_VOLUME_NOT_UPG=
RADED;
> +               }
> +               if (rc) {
> +                       path_put(&path);
> +                       return rc;
> +               }
>
>                 info =3D (struct smb2_fs_control_info *)(rsp->Buffer);
>                 info->FreeSpaceStartFiltering =3D 0;
> @@ -8684,7 +8887,7 @@ static int smb2_get_info_filesystem(struct ksmbd_wo=
rk *work,
>                 info->FreeSpaceStopFiltering =3D 0;
>                 info->DefaultQuotaThreshold =3D cpu_to_le64(SMB2_NO_FID);
>                 info->DefaultQuotaLimit =3D cpu_to_le64(SMB2_NO_FID);
> -               info->FileSystemControlFlags =3D 0;
> +               info->FileSystemControlFlags =3D cpu_to_le32(quota_resp.f=
lags);
>                 info->Padding =3D 0;
>                 rsp->OutputBufferLength =3D cpu_to_le32(48);
>                 fixed_len =3D 48;
> @@ -8857,6 +9060,391 @@ static int smb2_get_info_sec(struct ksmbd_work *w=
ork,
>         return rc;
>  }
>
> +static int smb2_quota_sid_len(const u8 *buf, u32 len)
> +{
> +       const struct smb_sid *sid =3D (const struct smb_sid *)buf;
> +       u32 size;
> +
> +       if (len < CIFS_SID_BASE_SIZE || sid->revision !=3D 1 ||
> +           sid->num_subauth > SID_MAX_SUB_AUTHORITIES)
> +               return -EINVAL;
> +       size =3D CIFS_SID_BASE_SIZE + sid->num_subauth * sizeof(__le32);
> +       return size <=3D len ? size : -EINVAL;
> +}
> +
> +/* Linux user quotas can name local users through the server or Unix SID=
. */
> +static int smb2_quota_sid_to_uid(const u8 *buf, u32 len, u32 *uid)
> +{
> +       const struct smb_sid *sid =3D (const struct smb_sid *)buf;
> +       struct smb_sid expected;
> +       u32 id;
> +
> +       if (smb2_quota_sid_len(buf, len) !=3D len)
> +               return -EINVAL;
> +       if (!sid->num_subauth)
> +               return -ENOENT;
> +       id =3D le32_to_cpu(sid->sub_auth[sid->num_subauth - 1]);
> +       if (id =3D=3D U32_MAX)
> +               return -ENOENT;
> +       if (server_conf.domain_sid.num_subauth < SID_MAX_SUB_AUTHORITIES)=
 {
> +               id_to_sid(id, SIDOWNER, &expected);
> +               if (expected.num_subauth =3D=3D sid->num_subauth &&
> +                   !memcmp(&expected, sid, len)) {
> +                       *uid =3D id;
> +                       return 0;
> +               }
> +       }
> +       id_to_sid(id, SIDUNIX_USER, &expected);
> +       if (expected.num_subauth =3D=3D sid->num_subauth &&
> +           !memcmp(&expected, sid, len)) {
> +               *uid =3D id;
> +               return 0;
> +       }
> +       return -ENOENT;
> +}
> +
> +static int smb2_quota_list_count(const u8 *buf, u32 len, bool set)
> +{
> +       u32 pos =3D 0, base =3D set ? sizeof(struct smb2_file_quota_info)=
 :
> +                                 sizeof(struct smb2_get_quota_info);
> +       u32 align =3D set ? 8 : 4;
> +       int count =3D 0;
> +
> +       if (!len || (!set && !IS_ALIGNED(len, 4)))
> +               return -EINVAL;
> +       while (pos < len) {
> +               u32 next;
> +               u32 sid_len;
> +
> +               if (++count > KSMBD_QUOTA_MAX_ENTRIES || len - pos < base=
)
> +                       return -EINVAL;
> +               next =3D get_unaligned_le32(buf + pos);
> +               sid_len =3D get_unaligned_le32(buf + pos + sizeof(__le32)=
);
> +               if (sid_len > len - pos - base ||
> +                   smb2_quota_sid_len(buf + pos + base, sid_len) !=3D si=
d_len)
> +                       return -EINVAL;
> +               if (!next)
> +                       return len - pos - base - sid_len < align ? count=
 : -EINVAL;
> +               if (next < ALIGN(base + sid_len, align) || next > len - p=
os ||
> +                   !IS_ALIGNED(next, align))
> +                       return -EINVAL;
> +               pos +=3D next;
> +       }
> +       return -EINVAL;
> +}
> +
> +static int smb2_quota_append(struct smb2_query_info_rsp *rsp, u32 max_le=
n,
> +                            u32 *used, struct smb2_file_quota_info **las=
t,
> +                            const u8 *sid, u32 sid_len)
> +{
> +       struct smb2_file_quota_info *entry;
> +       u32 pos =3D *used;
> +
> +       if (*last)
> +               pos =3D ALIGN(pos, 8);
> +       if (pos > max_len || sid_len > max_len - pos ||
> +           sizeof(*entry) > max_len - pos - sid_len)
> +               return -ENOSPC;
> +       if (*last) {
> +               (*last)->NextEntryOffset =3D cpu_to_le32(pos -
> +                       ((u8 *)*last - rsp->Buffer));
> +               memset(rsp->Buffer + *used, 0, pos - *used);
> +       }
> +       entry =3D (struct smb2_file_quota_info *)(rsp->Buffer + pos);
> +       memset(entry, 0, sizeof(*entry));
> +       entry->SidLength =3D cpu_to_le32(sid_len);
> +       memcpy(entry->Sid, sid, sid_len);
> +       *used =3D pos + sizeof(*entry) + sid_len;
> +       *last =3D entry;
> +       return 0;
> +}
> +
> +static void smb2_quota_fill(struct smb2_file_quota_info *entry,
> +                           const struct ksmbd_quota_entry *dq)
> +{
> +       entry->QuotaUsed =3D cpu_to_le64(dq->used);
> +       entry->QuotaThreshold =3D cpu_to_le64(dq->threshold);
> +       entry->QuotaLimit =3D cpu_to_le64(dq->limit);
> +}
> +
> +static int smb2_check_quota_access(struct ksmbd_work *work,
> +                                  struct ksmbd_file *fp, bool write)
> +{
> +       if (!fp->is_quota)
> +               return -EBADF;
> +       if (!ksmbd_user_authenticated(work->sess->user) ||
> +           test_tree_conn_flag(work->tcon, KSMBD_TREE_CONN_FLAG_GUEST_AC=
COUNT) ||
> +           !(fp->daccess & (write ? FILE_WRITE_DATA_LE : FILE_READ_DATA_=
LE)))
> +               return -EACCES;
> +       /*
> +        * The daemon verifies the session and UID on each request. Non-r=
oot
> +        * sessions can GET only their own quota and cannot GET_NEXT or S=
ET.
> +        */
> +       if (write && (user_uid(work->sess->user) ||
> +                     !uid_eq(fp->filp->f_cred->fsuid, GLOBAL_ROOT_UID)))
> +               return -EACCES;
> +       return 0;
> +}
> +
> +static int smb2_quota_query_list(struct ksmbd_work *work, struct ksmbd_q=
uota_request *req,
> +                                const struct smb2_query_quota_info *quer=
y, int count,
> +                                struct smb2_query_info_rsp *rsp, u32 max=
_len,
> +                                u32 *used, unsigned long deadline)
> +{
> +       struct smb2_file_quota_info *last =3D NULL;
> +       u32 offsets[KSMBD_QUOTA_MAX_ENTRIES];
> +       u32 pos =3D 0;
> +       int i, nr =3D 0, rc;
> +
> +       if (query->ReturnSingle)
> +               count =3D 1;
> +
> +       struct ksmbd_quota_entry *entries __free(kfree) =3D
> +               kzalloc_objs(*entries, count, KSMBD_DEFAULT_GFP);
> +
> +       if (!entries)
> +               return -ENOMEM;
> +
> +       /* Unmapped SIDs keep their zeroed result and need no IPC slot. *=
/
> +       for (i =3D 0; i < count; i++) {
> +               const struct smb2_get_quota_info *item =3D (const void *)=
(query->SidBuffer + pos);
> +               u32 sid_len =3D le32_to_cpu(item->SidLength);
> +
> +               rc =3D smb2_quota_append(rsp, max_len, used, &last, item-=
>Sid, sid_len);
> +               if (rc =3D=3D -ENOSPC && *used)
> +                       break;
> +               if (rc)
> +                       return rc;
> +               rc =3D smb2_quota_sid_to_uid(item->Sid, sid_len, &entries=
[nr].uid);
> +               if (!rc)
> +                       offsets[nr++] =3D (u8 *)last - rsp->Buffer;
> +               else if (rc !=3D -ENOENT)
> +                       return rc;
> +               pos +=3D le32_to_cpu(item->NextEntryOffset);
> +       }
> +       if (!nr)
> +               return 0;
> +       req->command =3D KSMBD_QUOTA_GET;
> +       rc =3D ksmbd_ipc_quota_batch(work, req, entries, nr, deadline);
> +       if (rc < 0)
> +               return rc;
> +       for (i =3D 0; i < nr; i++) {
> +               if (!entries[i].status)
> +                       smb2_quota_fill((void *)(rsp->Buffer + offsets[i]=
), &entries[i]);
> +       }
> +       return 0;
> +}
> +
> +static int smb2_quota_begin_scan(struct ksmbd_work *work, struct ksmbd_f=
ile *fp,
> +                                unsigned long deadline)
> +{
> +       DECLARE_WAITQUEUE(wait, current);
> +       unsigned long now;
> +       long ret;
> +       int status;
> +
> +       /*
> +        * Only one scan can advance the cursor. Wait on the connection f=
or
> +        * CANCEL and disconnect even if another channel owns the cursor.
> +        */
> +       add_wait_queue_exclusive(&fp->quota_wait, &wait);
> +       now =3D jiffies;
> +       ret =3D wait_event_interruptible_timeout(work->conn->ipc_wait_q,
> +                       (status =3D ksmbd_ipc_request_status(work)) ||
> +                       (time_before(jiffies, deadline) &&
> +                        !atomic_cmpxchg_acquire(&fp->quota_busy, 0, 1)),
> +                       time_before(now, deadline) ? deadline - now : 0);
> +       remove_wait_queue(&fp->quota_wait, &wait);
> +       if (!status && ret > 0)
> +               return 0;
> +
> +       /* Pass on a wakeup that raced with cancellation. */
> +       wake_up_interruptible(&fp->quota_wait);
> +       return status ?: (ret < 0 ? ret : -ETIMEDOUT);
> +}
> +
> +static int smb2_get_info_quota(struct ksmbd_work *work,
> +                              struct smb2_query_info_req *req,
> +                              struct smb2_query_info_rsp *rsp)
> +{
> +       struct ksmbd_file *fp;
> +       struct smb2_query_quota_info *query;
> +       struct ksmbd_quota_request *ipc_req =3D NULL;
> +       struct ksmbd_quota_entry *entries =3D NULL;
> +       unsigned long deadline =3D jiffies + KSMBD_QUOTA_TIMEOUT;
> +       u32 in_len =3D le32_to_cpu(req->InputBufferLength);
> +       u32 list_len, start_len, start_off, used =3D 0, next_id =3D 0;
> +       int count =3D 0, max_len, rc;
> +
> +       fp =3D ksmbd_lookup_handle_slow(work, req->VolatileFileId,
> +                                     req->PersistentFileId);
> +       if (!fp) {
> +               rsp->hdr.Status =3D STATUS_FILE_CLOSED;
> +               return -ENOENT;
> +       }
> +
> +       if (in_len < sizeof(*query) ||
> +           le16_to_cpu(req->InputBufferOffset) < offsetof(typeof(*req), =
Buffer) ||
> +           le16_to_cpu(req->InputBufferOffset) >
> +                       smb2_current_req_len(work, &req->hdr) ||
> +           in_len > smb2_current_req_len(work, &req->hdr) -
> +                       le16_to_cpu(req->InputBufferOffset)) {
> +               rc =3D -EINVAL;
> +               goto out_fd;
> +       }
> +       query =3D (void *)req + le16_to_cpu(req->InputBufferOffset);
> +       list_len =3D le32_to_cpu(query->SidListLength);
> +       start_len =3D le32_to_cpu(query->StartSidLength);
> +       start_off =3D le32_to_cpu(query->StartSidOffset);
> +       if (list_len) {
> +               /*
> +                * A nonzero SidListLength covers the entire SidBuffer
> +                * ([MS-SMB2] 2.2.37.1). Ignore StartSidOffset and
> +                * StartSidLength (3.3.5.20.4). Extra bytes after the
> +                * list make InputBufferLength invalid (3.3.5.20).
> +                */
> +               if (list_len !=3D in_len - sizeof(*query)) {
> +                       rc =3D -EINVAL;
> +                       goto out_fd;
> +               }
> +               count =3D smb2_quota_list_count(query->SidBuffer, list_le=
n, false);
> +               if (count < 0) {
> +                       rc =3D count;
> +                       goto out_fd;
> +               }
> +       } else if (start_len || start_off) {
> +               if (!start_len || start_off > in_len - sizeof(*query) ||
> +                   start_len !=3D in_len - sizeof(*query) - start_off ||
> +                   smb2_quota_sid_len(query->SidBuffer + start_off,
> +                                  start_len) !=3D start_len) {
> +                       rc =3D -EINVAL;
> +                       goto out_fd;
> +               }
> +       } else if (in_len !=3D sizeof(*query)) {
> +               rc =3D -EINVAL;
> +               goto out_fd;
> +       }
> +
> +       max_len =3D smb2_calc_max_out_buf_len(work,
> +                       offsetof(struct smb2_query_info_rsp, Buffer),
> +                       le32_to_cpu(req->OutputBufferLength));
> +       if (max_len < 0) {
> +               rc =3D -EINVAL;
> +               goto out_fd;
> +       }
> +       if (!max_len) {
> +               rc =3D -ENOSPC;
> +               goto out_fd;
> +       }
> +       rc =3D smb2_check_quota_access(work, fp, false);
> +       if (rc)
> +               goto out_fd;
> +       ipc_req =3D ksmbd_ipc_quota_alloc(work, &fp->filp->f_path);
> +       if (IS_ERR(ipc_req)) {
> +               rc =3D PTR_ERR(ipc_req);
> +               ipc_req =3D NULL;
> +               goto out_fd;
> +       }
> +       if (list_len) {
> +               rc =3D smb2_quota_query_list(work, ipc_req, query, count,=
 rsp,
> +                                          max_len, &used, deadline);
> +               if (rc)
> +                       goto out_fd;
> +       } else {
> +               struct smb2_file_quota_info *last =3D NULL;
> +               struct smb_sid sid;
> +               u32 sid_type, sid_len, entry_len;
> +               int i, nr;
> +
> +               sid_type =3D server_conf.domain_sid.num_subauth <
> +                       SID_MAX_SUB_AUTHORITIES ? SIDOWNER : SIDUNIX_USER=
;
> +               id_to_sid(0, sid_type, &sid);
> +               sid_len =3D CIFS_SID_BASE_SIZE + sid.num_subauth * sizeof=
(__le32);
> +               entry_len =3D sizeof(*last) + sid_len;
> +               if (max_len < entry_len) {
> +                       rc =3D -ENOSPC;
> +                       goto out_fd;
> +               }
> +               /* Only the last result can omit its alignment padding. *=
/
> +               count =3D query->ReturnSingle ? 1 :
> +                       min_t(u32, KSMBD_QUOTA_MAX_ENTRIES,
> +                             1 + (max_len - entry_len) / ALIGN(entry_len=
, 8));
> +               entries =3D kzalloc_objs(*entries, count, KSMBD_DEFAULT_G=
FP);
> +               if (!entries) {
> +                       rc =3D -ENOMEM;
> +                       goto out_fd;
> +               }
> +               rc =3D smb2_quota_begin_scan(work, fp, deadline);
> +               if (rc)
> +                       goto out_fd;
> +               if (start_len) {
> +                       struct ksmbd_quota_response dq;
> +                       u32 uid;
> +
> +                       rc =3D smb2_quota_sid_to_uid(query->SidBuffer + s=
tart_off,
> +                                                start_len, &uid);
> +                       if (rc) {
> +                               rc =3D -EINVAL;
> +                               goto out_scan_done;
> +                       }
> +                       /* StartSid must identify an existing quota entry=
. */
> +                       ipc_req->command =3D KSMBD_QUOTA_GET;
> +                       ipc_req->uid =3D uid;
> +                       rc =3D ksmbd_ipc_quota_request(work, ipc_req, &dq=
, deadline);
> +                       if (rc =3D=3D -ENOENT)
> +                               rc =3D -EINVAL;
> +                       if (rc)
> +                               goto out_scan_done;
> +                       next_id =3D uid + 1;
> +               } else {
> +                       next_id =3D query->RestartScan ? 0 : fp->current_=
quota_id;
> +               }
> +
> +               nr =3D 0;
> +               if (next_id !=3D U32_MAX) {
> +                       ipc_req->command =3D KSMBD_QUOTA_GET_NEXT;
> +                       ipc_req->uid =3D next_id;
> +                       nr =3D ksmbd_ipc_quota_batch(work, ipc_req, entri=
es, count, deadline);
> +                       if (nr < 0) {
> +                               rc =3D nr;
> +                               goto out_scan_done;
> +                       }
> +               }
> +               for (i =3D 0; i < nr; i++) {
> +                       id_to_sid(entries[i].uid, sid_type, &sid);
> +                       rc =3D smb2_quota_append(rsp, max_len, &used, &la=
st,
> +                                              (const u8 *)&sid, sid_len)=
;
> +                       if (rc)
> +                               goto out_scan_done;
> +                       smb2_quota_fill(last, &entries[i]);
> +                       next_id =3D entries[i].uid + 1;
> +               }
> +       }
> +       if (!used) {
> +               rsp->hdr.Status =3D STATUS_NO_MORE_ENTRIES;
> +               rsp->OutputBufferOffset =3D 0;
> +               rsp->OutputBufferLength =3D 0;
> +               rsp->Buffer[0] =3D 0;
> +       } else {
> +               rsp->OutputBufferLength =3D cpu_to_le32(used);
> +       }
> +       rc =3D ksmbd_iov_pin_rsp(work, rsp,
> +                          offsetof(struct smb2_query_info_rsp, Buffer) +
> +                          max_t(u32, used, 1));
> +out_scan_done:
> +       if (!list_len) {
> +               if (!rc)
> +                       fp->current_quota_id =3D next_id;
> +               atomic_set_release(&fp->quota_busy, 0);
> +               wake_up_interruptible(&fp->quota_wait);
> +       }
> +out_fd:
> +       kfree(entries);
> +       kfree(ipc_req);
> +       ksmbd_fd_put(work, fp);
> +       return rc;
> +}
> +
>  /**
>   * smb2_query_info() - handler for smb2 query info command
>   * @work:      smb work containing query info request buffer
> @@ -8897,6 +9485,9 @@ int smb2_query_info(struct ksmbd_work *work)
>                 ksmbd_debug(SMB, "GOT SMB2_O_INFO_SECURITY\n");
>                 rc =3D smb2_get_info_sec(work, req, rsp);
>                 break;
> +       case SMB2_O_INFO_QUOTA:
> +               rc =3D smb2_get_info_quota(work, req, rsp);
> +               break;
>         default:
>                 ksmbd_debug(SMB, "InfoType %d not supported yet\n",
>                             req->InfoType);
> @@ -8908,15 +9499,41 @@ int smb2_query_info(struct ksmbd_work *work)
>         if (rc < 0) {
>                 if (rc =3D=3D -EACCES)
>                         rsp->hdr.Status =3D STATUS_ACCESS_DENIED;
> -               else if (rc =3D=3D -ENOENT)
> -                       rsp->hdr.Status =3D STATUS_FILE_CLOSED;
> +               else if (rc =3D=3D -ENOENT && !rsp->hdr.Status) {
> +                       if (req->InfoType =3D=3D SMB2_O_INFO_QUOTA ||
> +                           (req->InfoType =3D=3D SMB2_O_INFO_FILESYSTEM =
&&
> +                            req->FileInfoClass =3D=3D FS_CONTROL_INFORMA=
TION))
> +                               rsp->hdr.Status =3D STATUS_UNEXPECTED_IO_=
ERROR;
> +                       else
> +                               rsp->hdr.Status =3D STATUS_FILE_CLOSED;
> +               } else if (rc =3D=3D -EBADF)
> +                       rsp->hdr.Status =3D STATUS_INVALID_HANDLE;
>                 else if (rc =3D=3D -EIO)
>                         rsp->hdr.Status =3D STATUS_UNEXPECTED_IO_ERROR;
>                 else if (rc =3D=3D -ENOMEM)
>                         rsp->hdr.Status =3D STATUS_INSUFFICIENT_RESOURCES=
;
>                 else if (rc =3D=3D -EINVAL && rsp->hdr.Status =3D=3D 0)
>                         rsp->hdr.Status =3D STATUS_INVALID_PARAMETER;
> -               else if (rsp->hdr.Status =3D=3D 0)
> +               else if (rsp->hdr.Status =3D=3D 0 &&
> +                        (req->InfoType =3D=3D SMB2_O_INFO_QUOTA ||
> +                         (req->InfoType =3D=3D SMB2_O_INFO_FILESYSTEM &&
> +                          req->FileInfoClass =3D=3D FS_CONTROL_INFORMATI=
ON))) {
> +                       if (rc =3D=3D -EPERM)
> +                               rsp->hdr.Status =3D STATUS_ACCESS_DENIED;
> +                       else if (rc =3D=3D -EOPNOTSUPP || rc =3D=3D -ENOS=
YS ||
> +                                rc =3D=3D -ESRCH)
> +                               rsp->hdr.Status =3D STATUS_NOT_SUPPORTED;
> +                       else if (req->InfoType =3D=3D SMB2_O_INFO_QUOTA &=
& rc =3D=3D -ENOSPC)
> +                               rsp->hdr.Status =3D STATUS_BUFFER_TOO_SMA=
LL;
> +                       else if (rc =3D=3D -ETIME || rc =3D=3D -ETIMEDOUT=
)
> +                               rsp->hdr.Status =3D STATUS_IO_TIMEOUT;
> +                       else if (rc =3D=3D -ECANCELED)
> +                               rsp->hdr.Status =3D STATUS_CANCELLED;
> +                       else if (rc =3D=3D -ESHUTDOWN)
> +                               rsp->hdr.Status =3D STATUS_CONNECTION_DIS=
CONNECTED;
> +                       else
> +                               rsp->hdr.Status =3D STATUS_UNEXPECTED_IO_=
ERROR;
> +               } else if (rsp->hdr.Status =3D=3D 0)
>                         rsp->hdr.Status =3D STATUS_INVALID_INFO_CLASS;
>                 smb2_set_err_rsp(work);
>
> @@ -9029,16 +9646,30 @@ int smb2_close(struct ksmbd_work *work)
>
>         rsp->StructureSize =3D cpu_to_le16(60);
>         rsp->Reserved =3D 0;
> +       rsp->Flags =3D 0;
> +       rsp->AllocationSize =3D 0;
> +       rsp->EndOfFile =3D 0;
> +       rsp->Attributes =3D 0;
> +       rsp->CreationTime =3D 0;
> +       rsp->LastAccessTime =3D 0;
> +       rsp->LastWriteTime =3D 0;
> +       rsp->ChangeTime =3D 0;
>
>         if (req->Flags =3D=3D SMB2_CLOSE_FLAG_POSTQUERY_ATTRIB) {
>                 struct kstat stat;
>                 int ret;
>
> -               fp =3D ksmbd_lookup_fd_fast(work, volatile_id);
> +               fp =3D ksmbd_lookup_handle_fast(work, volatile_id);
>                 if (!fp) {
>                         err =3D -ENOENT;
>                         goto out;
>                 }
> +               if (fp->is_quota) {
> +                       rsp->Flags =3D SMB2_CLOSE_FLAG_POSTQUERY_ATTRIB;
> +                       rsp->Attributes =3D fp->f_ci->m_fattr;
> +                       ksmbd_fd_put(work, fp);
> +                       goto close_fd;
> +               }
>
>                 ret =3D vfs_getattr(&fp->filp->f_path, &stat, STATX_BASIC=
_STATS,
>                                   AT_STATX_SYNC_AS_STAT);
> @@ -9061,17 +9692,9 @@ int smb2_close(struct ksmbd_work *work)
>                 rsp->LastWriteTime =3D cpu_to_le64(time);
>                 rsp->ChangeTime =3D cpu_to_le64(fp->change_time);
>                 ksmbd_fd_put(work, fp);
> -       } else {
> -               rsp->Flags =3D 0;
> -               rsp->AllocationSize =3D 0;
> -               rsp->EndOfFile =3D 0;
> -               rsp->Attributes =3D 0;
> -               rsp->CreationTime =3D 0;
> -               rsp->LastAccessTime =3D 0;
> -               rsp->LastWriteTime =3D 0;
> -               rsp->ChangeTime =3D 0;
>         }
>
> +close_fd:
>         err =3D ksmbd_close_fd(work, volatile_id);
>  out:
>         if (!err)
> @@ -9734,6 +10357,63 @@ static int smb2_set_info_sec(struct ksmbd_file *f=
p, int addition_info,
>                         addition_info & DACL_SECINFO);
>  }
>
> +static int smb2_set_info_quota(struct ksmbd_work *work, struct ksmbd_fil=
e *fp,
> +                              struct smb2_set_info_req *req)
> +{
> +       const u8 *buf;
> +       unsigned long deadline =3D jiffies + KSMBD_QUOTA_TIMEOUT;
> +       u32 len =3D le32_to_cpu(req->BufferLength);
> +       u32 pos =3D 0;
> +       int count, i, rc;
> +
> +       rc =3D smb2_check_quota_access(work, fp, true);
> +       if (rc)
> +               return rc;
> +       if (le16_to_cpu(req->BufferOffset) < offsetof(typeof(*req), Buffe=
r) ||
> +           le16_to_cpu(req->BufferOffset) >
> +                       smb2_current_req_len(work, &req->hdr) ||
> +           len > smb2_current_req_len(work, &req->hdr) -
> +                       le16_to_cpu(req->BufferOffset))
> +               return -EINVAL;
> +       buf =3D (const u8 *)req + le16_to_cpu(req->BufferOffset);
> +       count =3D smb2_quota_list_count(buf, len, true);
> +       if (count < 0)
> +               return count;
> +
> +       struct ksmbd_quota_entry *entries __free(kfree) =3D
> +               kzalloc_objs(*entries, count, KSMBD_DEFAULT_GFP);
> +
> +       if (!entries)
> +               return -ENOMEM;
> +
> +       /* Validate the whole list before applying any of its entries. */
> +       for (i =3D 0; i < count; i++) {
> +               const struct smb2_file_quota_info *item =3D (const void *=
)(buf + pos);
> +               struct ksmbd_quota_entry *entry =3D &entries[i];
> +
> +               rc =3D smb2_quota_sid_to_uid(item->Sid, le32_to_cpu(item-=
>SidLength),
> +                                          &entry->uid);
> +               if (rc)
> +                       return rc =3D=3D -ENOENT ? -EOPNOTSUPP : rc;
> +               entry->threshold =3D le64_to_cpu(item->QuotaThreshold);
> +               entry->limit =3D le64_to_cpu(item->QuotaLimit);
> +               if (entry->threshold < -1 || entry->limit < -2)
> +                       return -EINVAL;
> +               /* Deleting a quota entry is not supported by these backe=
nds. */
> +               if (entry->limit =3D=3D -2)
> +                       return -EOPNOTSUPP;
> +               pos +=3D le32_to_cpu(item->NextEntryOffset);
> +       }
> +
> +       struct ksmbd_quota_request *ipc_req __free(kfree) =3D
> +               ksmbd_ipc_quota_alloc(work, &fp->filp->f_path);
> +
> +       if (IS_ERR(ipc_req))
> +               return PTR_ERR(ipc_req);
> +       ipc_req->command =3D KSMBD_QUOTA_SET;
> +       return ksmbd_ipc_quota_batch(work, ipc_req, entries, count, deadl=
ine);
> +}
> +
>  /**
>   * smb2_set_info() - handler for smb2 set info command handler
>   * @work:      smb work containing set info request buffer
> @@ -9780,9 +10460,9 @@ int smb2_set_info(struct ksmbd_work *work)
>                 pid =3D req->PersistentFileId;
>         }
>
> -       fp =3D ksmbd_lookup_fd_slow(work, id, pid);
> -       if (!fp) {
> -               ksmbd_debug(SMB, "Invalid id for close: %u\n", id);
> +       fp =3D ksmbd_lookup_handle_slow(work, id, pid);
> +       if (!fp || (fp->is_quota && req->InfoType !=3D SMB2_O_INFO_QUOTA)=
) {
> +               ksmbd_debug(SMB, "Invalid SET_INFO handle %u\n", id);
>                 rc =3D -ENOENT;
>                 goto err_out;
>         }
> @@ -9807,6 +10487,9 @@ int smb2_set_info(struct ksmbd_work *work)
>                                        (char *)req + le16_to_cpu(req->Buf=
ferOffset),
>                                        le32_to_cpu(req->BufferLength));
>                 break;
> +       case SMB2_O_INFO_QUOTA:
> +               rc =3D smb2_set_info_quota(work, fp, req);
> +               break;
>         default:
>                 rc =3D -EOPNOTSUPP;
>         }
> @@ -9842,6 +10525,8 @@ int smb2_set_info(struct ksmbd_work *work)
>                 rsp->hdr.Status =3D STATUS_INSUFFICIENT_RESOURCES;
>         else if (rc =3D=3D -ESHARE)
>                 rsp->hdr.Status =3D STATUS_SHARING_VIOLATION;
> +       else if (rc =3D=3D -ENOENT && req->InfoType =3D=3D SMB2_O_INFO_QU=
OTA)
> +               rsp->hdr.Status =3D fp ? STATUS_NOT_FOUND : STATUS_FILE_C=
LOSED;
>         else if (rc =3D=3D -ENOENT)
>                 rsp->hdr.Status =3D STATUS_OBJECT_NAME_INVALID;
>         else if (rc =3D=3D -EBUSY || rc =3D=3D -ENOTEMPTY)
> @@ -9852,7 +10537,20 @@ int smb2_set_info(struct ksmbd_work *work)
>                 rsp->hdr.Status =3D STATUS_INVALID_HANDLE;
>         else if (rc =3D=3D -EEXIST)
>                 rsp->hdr.Status =3D STATUS_OBJECT_NAME_COLLISION;
> -       else if (rsp->hdr.Status =3D=3D 0 || rc =3D=3D -EOPNOTSUPP)
> +       else if (req->InfoType =3D=3D SMB2_O_INFO_QUOTA && !rsp->hdr.Stat=
us) {
> +               if (rc =3D=3D -EOPNOTSUPP || rc =3D=3D -ENOSYS || rc =3D=
=3D -ESRCH)
> +                       rsp->hdr.Status =3D STATUS_NOT_SUPPORTED;
> +               else if (rc =3D=3D -EROFS)
> +                       rsp->hdr.Status =3D STATUS_MEDIA_WRITE_PROTECTED;
> +               else if (rc =3D=3D -ETIME || rc =3D=3D -ETIMEDOUT)
> +                       rsp->hdr.Status =3D STATUS_IO_TIMEOUT;
> +               else if (rc =3D=3D -ECANCELED)
> +                       rsp->hdr.Status =3D STATUS_CANCELLED;
> +               else if (rc =3D=3D -ESHUTDOWN)
> +                       rsp->hdr.Status =3D STATUS_CONNECTION_DISCONNECTE=
D;
> +               else
> +                       rsp->hdr.Status =3D STATUS_UNEXPECTED_IO_ERROR;
> +       } else if (rsp->hdr.Status =3D=3D 0 || rc =3D=3D -EOPNOTSUPP)
>                 rsp->hdr.Status =3D STATUS_INVALID_INFO_CLASS;
>         smb2_set_err_rsp(work);
>         ksmbd_fd_put(work, fp);
> @@ -11123,6 +11821,7 @@ int smb2_cancel(struct ksmbd_work *work)
>                                     le16_to_cpu(iter->req_cmd));
>                         if (iter->cancel_fn)
>                                 iter->cancel_fn(iter->cancel_argv);
> +                       wake_up_interruptible_all(&conn->ipc_wait_q);
>                         break;
>                 }
>                 spin_unlock(&conn->request_lock);
> diff --git a/fs/smb/server/smb2pdu.h b/fs/smb/server/smb2pdu.h
> index 3edd7747b96f..f3870c7aa63a 100644
> --- a/fs/smb/server/smb2pdu.h
> +++ b/fs/smb/server/smb2pdu.h
> @@ -227,6 +227,32 @@ struct file_sparse {
>  #define FILE_NETWORK_OPEN_INFORMATION_SIZE    56
>  #define FILE_ATTRIBUTE_TAG_INFORMATION_SIZE   8
>
> +struct smb2_query_quota_info {
> +       u8 ReturnSingle;
> +       u8 RestartScan;
> +       __le16 Reserved;
> +       __le32 SidListLength;
> +       __le32 StartSidLength;
> +       __le32 StartSidOffset;
> +       u8 SidBuffer[];
> +} __packed;
> +
> +struct smb2_get_quota_info {
> +       __le32 NextEntryOffset;
> +       __le32 SidLength;
> +       u8 Sid[];
> +} __packed;
> +
> +struct smb2_file_quota_info {
> +       __le32 NextEntryOffset;
> +       __le32 SidLength;
> +       __le64 ChangeTime;
> +       __le64 QuotaUsed;
> +       __le64 QuotaThreshold;
> +       __le64 QuotaLimit;
> +       u8 Sid[];
> +} __packed;
> +
>  /* FS Info response  size */
>  #define FS_DEVICE_INFORMATION_SIZE     8
>  #define FS_ATTRIBUTE_INFORMATION_SIZE  16
> diff --git a/fs/smb/server/transport_ipc.c b/fs/smb/server/transport_ipc.=
c
> index c10882826238..655660e2d973 100644
> --- a/fs/smb/server/transport_ipc.c
> +++ b/fs/smb/server/transport_ipc.c
> @@ -14,11 +14,16 @@
>  #include <linux/socket.h>
>  #include <linux/workqueue.h>
>  #include <linux/overflow.h>
> +#include <linux/statfs.h>
> +#include <linux/kdev_t.h>
> +#include <linux/fs.h>
> +#include <linux/fs_struct.h>
>
>  #include "vfs_cache.h"
>  #include "transport_ipc.h"
>  #include "server.h"
>  #include "smb_common.h"
> +#include "ksmbd_work.h"
>
>  #include "mgmt/user_config.h"
>  #include "mgmt/share_config.h"
> @@ -30,15 +35,44 @@
>  #include "transport_rdma.h"
>
>  #define IPC_WAIT_TIMEOUT       (2 * HZ)
> +#define QUOTA_PROBE_CACHE_TIMEOUT      (5 * HZ)
> +#define QUOTA_PROBE_RETRY_TIMEOUT      HZ
>
>  #define IPC_MSG_HASH_BITS      3
>  static DEFINE_HASHTABLE(ipc_msg_table, IPC_MSG_HASH_BITS);
>  static DECLARE_RWSEM(ipc_msg_table_lock);
>  static DEFINE_MUTEX(startup_lock);
> +/* Serialize daemon replacement with feature checks and message delivery=
. */
> +static DECLARE_RWSEM(ipc_daemon_lock);
>
>  static DEFINE_IDA(ipc_ida);
>
>  static unsigned int ksmbd_tools_pid;
> +static unsigned int ksmbd_tools_features;
> +static u64 ksmbd_tools_generation;
> +static atomic64_t quota_cookie =3D ATOMIC64_INIT(0);
> +
> +static bool ipc_has_features(unsigned int features)
> +{
> +       guard(rwsem_read)(&ipc_daemon_lock);
> +       return ksmbd_tools_pid && (ksmbd_tools_features & features) =3D=
=3D features;
> +}
> +
> +static u64 ipc_quota_generation(void)
> +{
> +       guard(rwsem_read)(&ipc_daemon_lock);
> +       if (ksmbd_tools_pid && (ksmbd_tools_features & KSMBD_IPC_FEATURE_=
QUOTA))
> +               return ksmbd_tools_generation;
> +       return 0;
> +}
> +
> +static void ipc_set_daemon(unsigned int pid, unsigned int features)
> +{
> +       guard(rwsem_write)(&ipc_daemon_lock);
> +       ksmbd_tools_features =3D features;
> +       ksmbd_tools_pid =3D pid;
> +       ksmbd_tools_generation++;
> +}
>
>  static bool ksmbd_ipc_validate_version(struct genl_info *m)
>  {
> @@ -62,6 +96,8 @@ struct ksmbd_ipc_msg {
>  struct ipc_msg_table_entry {
>         unsigned int            handle;
>         unsigned int            type;
> +       u64                     quota_cookie;
> +       unsigned int            quota_max_entries;
>         wait_queue_head_t       wait;
>         struct hlist_node       ipc_table_hlist;
>
> @@ -128,6 +164,10 @@ static const struct nla_policy ksmbd_nl_policy[KSMBD=
_EVENT_MAX + 1] =3D {
>         [KSMBD_EVENT_LOGIN_RESPONSE_EXT] =3D {
>                 .len =3D sizeof(struct ksmbd_login_response_ext),
>         },
> +       [KSMBD_EVENT_QUOTA_REQUEST] =3D
> +               NLA_POLICY_MIN_LEN(sizeof(struct ksmbd_quota_request)),
> +       [KSMBD_EVENT_QUOTA_RESPONSE] =3D
> +               NLA_POLICY_MIN_LEN(sizeof(struct ksmbd_quota_response)),
>  };
>
>  static struct genl_ops ksmbd_genl_ops[] =3D {
> @@ -203,6 +243,14 @@ static struct genl_ops ksmbd_genl_ops[] =3D {
>                 .cmd    =3D KSMBD_EVENT_LOGIN_RESPONSE_EXT,
>                 .doit   =3D handle_generic_event,
>         },
> +       {
> +               .cmd    =3D KSMBD_EVENT_QUOTA_REQUEST,
> +               .doit   =3D handle_unsupported_event,
> +       },
> +       {
> +               .cmd    =3D KSMBD_EVENT_QUOTA_RESPONSE,
> +               .doit   =3D handle_generic_event,
> +       },
>  };
>
>  static struct genl_family ksmbd_genl_family =3D {
> @@ -221,9 +269,13 @@ static void ksmbd_nl_init_fixup(void)
>  {
>         int i;
>
> -       for (i =3D 0; i < ARRAY_SIZE(ksmbd_genl_ops); i++)
> +       /* Keep the legacy IPC ABI. Validate new commands strictly. */
> +       for (i =3D 0; i < ARRAY_SIZE(ksmbd_genl_ops); i++) {
> +               if (ksmbd_genl_ops[i].cmd >=3D ksmbd_genl_family.resv_sta=
rt_op)
> +                       continue;
>                 ksmbd_genl_ops[i].validate =3D GENL_DONT_VALIDATE_STRICT =
|
>                                                 GENL_DONT_VALIDATE_DUMP;
> +       }
>
>         ksmbd_genl_family.policy =3D ksmbd_nl_policy;
>  }
> @@ -275,12 +327,11 @@ static int handle_response(int type, void *payload,=
 size_t sz)
>         handle =3D *(unsigned int *)payload;
>
>         ipc_update_last_active();
> -       down_read(&ipc_msg_table_lock);
> +       down_write(&ipc_msg_table_lock);
>         hash_for_each_possible(ipc_msg_table, entry, ipc_table_hlist, han=
dle) {
>                 if (handle !=3D entry->handle)
>                         continue;
>
> -               entry->response =3D NULL;
>                 /*
>                  * Response message type value should be equal to
>                  * request message type + 1.
> @@ -291,6 +342,30 @@ static int handle_response(int type, void *payload, =
size_t sz)
>                         continue;
>                 }
>
> +               if (entry->type =3D=3D KSMBD_EVENT_QUOTA_REQUEST) {
> +                       struct ksmbd_quota_response resp;
> +
> +                       if (sz < sizeof(resp)) {
> +                               ret =3D -EINVAL;
> +                               break;
> +                       }
> +                       memcpy(&resp, payload, sizeof(resp));
> +                       /* Old daemons may leave the reserved count word =
nonzero. */
> +                       if (!entry->quota_max_entries)
> +                               resp.count =3D 0;
> +                       if (resp.cookie !=3D entry->quota_cookie ||
> +                           resp.count > entry->quota_max_entries ||
> +                           (resp.status && resp.count) ||
> +                           sz !=3D struct_size(&resp, entries, resp.coun=
t)) {
> +                               ret =3D -EINVAL;
> +                               break;
> +                       }
> +               }
> +               if (entry->response) {
> +                       ret =3D -EALREADY;
> +                       break;
> +               }
> +
>                 entry->response =3D kvzalloc(sz, KSMBD_DEFAULT_GFP);
>                 if (!entry->response) {
>                         ret =3D -ENOMEM;
> @@ -303,7 +378,7 @@ static int handle_response(int type, void *payload, s=
ize_t sz)
>                 ret =3D 0;
>                 break;
>         }
> -       up_read(&ipc_msg_table_lock);
> +       up_write(&ipc_msg_table_lock);
>
>         return ret;
>  }
> @@ -405,6 +480,8 @@ static int ipc_server_config_on_startup(struct ksmbd_=
startup_request *req)
>
>  static int handle_startup_event(struct sk_buff *skb, struct genl_info *i=
nfo)
>  {
> +       struct ksmbd_startup_request *req;
> +       bool init_server =3D false;
>         int ret =3D 0;
>
>  #ifdef CONFIG_SMB_SERVER_CHECK_CAP_NET_ADMIN
> @@ -417,6 +494,7 @@ static int handle_startup_event(struct sk_buff *skb, =
struct genl_info *info)
>
>         if (!info->attrs[KSMBD_EVENT_STARTING_UP])
>                 return -EINVAL;
> +       req =3D nla_data(info->attrs[KSMBD_EVENT_STARTING_UP]);
>
>         mutex_lock(&startup_lock);
>         if (!ksmbd_server_configurable()) {
> @@ -433,17 +511,16 @@ static int handle_startup_event(struct sk_buff *skb=
, struct genl_info *info)
>
>                 pr_err("Reconnect to a new user space daemon\n");
>         } else {
> -               struct ksmbd_startup_request *req;
> -
> -               req =3D nla_data(info->attrs[info->genlhdr->cmd]);
>                 ret =3D ipc_server_config_on_startup(req);
>                 if (ret)
>                         goto out;
> -               server_queue_ctrl_init_work();
> +               init_server =3D true;
>         }
>
> -       ksmbd_tools_pid =3D info->snd_portid;
> +       ipc_set_daemon(info->snd_portid, req->ipc_features);
>         ipc_update_last_active();
> +       if (init_server)
> +               server_queue_ctrl_init_work();
>
>  out:
>         mutex_unlock(&startup_lock);
> @@ -480,19 +557,38 @@ static int handle_generic_event(struct sk_buff *skb=
, struct genl_info *info)
>
>         payload =3D nla_data(info->attrs[info->genlhdr->cmd]);
>         sz =3D nla_len(info->attrs[info->genlhdr->cmd]);
> +       if (type =3D=3D KSMBD_EVENT_QUOTA_RESPONSE) {
> +               if (!net_eq(genl_info_net(info), &init_net))
> +                       return -EPERM;
> +               guard(rwsem_read)(&ipc_daemon_lock);
> +               if (info->snd_portid !=3D ksmbd_tools_pid)
> +                       return -EPERM;
> +               return handle_response(type, payload, sz);
> +       }
>         return handle_response(type, payload, sz);
>  }
>
> +static unsigned int quota_features(unsigned int command)
> +{
> +       switch (command) {
> +       case KSMBD_QUOTA_GET_STATE:
> +               return KSMBD_IPC_FEATURE_QUOTA | KSMBD_IPC_FEATURE_QUOTA_=
STATE;
> +       case KSMBD_QUOTA_GET_BATCH:
> +       case KSMBD_QUOTA_GET_NEXT_BATCH:
> +       case KSMBD_QUOTA_SET_BATCH:
> +               return KSMBD_IPC_FEATURE_QUOTA | KSMBD_IPC_FEATURE_QUOTA_=
BATCH;
> +       default:
> +               return KSMBD_IPC_FEATURE_QUOTA;
> +       }
> +}
> +
>  static int ipc_msg_send(struct ksmbd_ipc_msg *msg)
>  {
>         struct genlmsghdr *nlh;
>         struct sk_buff *skb;
>         int ret =3D -EINVAL;
>
> -       if (!ksmbd_tools_pid)
> -               return ret;
> -
> -       skb =3D genlmsg_new(msg->sz, KSMBD_DEFAULT_GFP);
> +       skb =3D genlmsg_new(nla_total_size(msg->sz), KSMBD_DEFAULT_GFP);
>         if (!skb)
>                 return -ENOMEM;
>
> @@ -507,11 +603,28 @@ static int ipc_msg_send(struct ksmbd_ipc_msg *msg)
>         }
>
>         genlmsg_end(skb, nlh);
> +       down_read(&ipc_daemon_lock);
> +       if (!ksmbd_tools_pid) {
> +               ret =3D -EINVAL;
> +               goto out_unlock;
> +       }
> +       if (msg->type =3D=3D KSMBD_EVENT_QUOTA_REQUEST) {
> +               struct ksmbd_quota_request *req =3D (void *)msg->payload;
> +               unsigned int features =3D quota_features(req->command);
> +
> +               if ((ksmbd_tools_features & features) !=3D features) {
> +                       ret =3D -EOPNOTSUPP;
> +                       goto out_unlock;
> +               }
> +       }
>         ret =3D genlmsg_unicast(&init_net, skb, ksmbd_tools_pid);
> +       up_read(&ipc_daemon_lock);
>         if (!ret)
>                 ipc_update_last_active();
>         return ret;
>
> +out_unlock:
> +       up_read(&ipc_daemon_lock);
>  out:
>         nlmsg_free(skb);
>         return ret;
> @@ -606,16 +719,70 @@ static int ipc_validate_msg(struct ipc_msg_table_en=
try *entry)
>         return entry->msg_sz !=3D msg_sz ? -EINVAL : 0;
>  }
>
> -static void *ipc_msg_send_request(struct ksmbd_ipc_msg *msg, unsigned in=
t handle)
> +int ksmbd_ipc_request_status(const struct ksmbd_work *work)
>  {
> -       struct ipc_msg_table_entry entry;
> +       if (!work)
> +               return 0;
> +       if (READ_ONCE(work->state) !=3D KSMBD_WORK_ACTIVE)
> +               return -ECANCELED;
> +       if (ksmbd_conn_exiting(work->conn) ||
> +           ksmbd_conn_releasing(work->conn) ||
> +           ksmbd_conn_need_reconnect(work->conn))
> +               return -ESHUTDOWN;
> +       return 0;
> +}
> +
> +static long ipc_wait_response(struct ipc_msg_table_entry *entry,
> +                             const struct ksmbd_work *work,
> +                             unsigned long deadline)
> +{
> +       DECLARE_WAITQUEUE(cancel, current);
> +       unsigned long now;
> +       long ret;
> +       int status;
> +
> +       /* Listen for disconnect and CANCEL without making the SMB reques=
t async. */
> +       if (work)
> +               add_wait_queue(&work->conn->ipc_wait_q, &cancel);
> +       now =3D jiffies;
> +       ret =3D wait_event_interruptible_timeout(entry->wait,
> +                       (status =3D ksmbd_ipc_request_status(work)) || RE=
AD_ONCE(entry->response),
> +                       time_before(now, deadline) ? deadline - now : 0);
> +       if (work)
> +               remove_wait_queue(&work->conn->ipc_wait_q, &cancel);
> +       return status ?: ret;
> +}
> +
> +static void *ipc_msg_send_request_timeout(struct ksmbd_ipc_msg *msg,
> +                                         unsigned int handle,
> +                                         const struct ksmbd_work *work,
> +                                         unsigned long deadline, int *er=
ror)
> +{
> +       struct ipc_msg_table_entry entry =3D {};
>         int ret;
>
> -       if ((int)handle < 0)
> +       if ((int)handle < 0) {
> +               *error =3D -EINVAL;
>                 return NULL;
> +       }
> +       ret =3D ksmbd_ipc_request_status(work);
> +       /* Distinguish an exhausted budget from a timeout waiting for mou=
ntd. */
> +       if (!ret && time_after_eq(jiffies, deadline))
> +               ret =3D -ETIME;
> +       if (ret) {
> +               *error =3D ret;
> +               return NULL;
> +       }
>
>         entry.type =3D msg->type;
> -       entry.response =3D NULL;
> +       if (entry.type =3D=3D KSMBD_EVENT_QUOTA_REQUEST) {
> +               const struct ksmbd_quota_request *req =3D (const void *)m=
sg->payload;
> +
> +               entry.quota_cookie =3D req->cookie;
> +               if (req->command =3D=3D KSMBD_QUOTA_GET_BATCH ||
> +                   req->command =3D=3D KSMBD_QUOTA_GET_NEXT_BATCH)
> +                       entry.quota_max_entries =3D req->count;
> +       }
>         init_waitqueue_head(&entry.wait);
>
>         down_write(&ipc_msg_table_lock);
> @@ -623,30 +790,372 @@ static void *ipc_msg_send_request(struct ksmbd_ipc=
_msg *msg, unsigned int handle
>         hash_add(ipc_msg_table, &entry.ipc_table_hlist, entry.handle);
>         up_write(&ipc_msg_table_lock);
>
> -       ret =3D ipc_msg_send(msg);
> +       ret =3D ksmbd_ipc_request_status(work);
> +       if (!ret)
> +               ret =3D time_after_eq(jiffies, deadline) ? -ETIME :
> +                       ipc_msg_send(msg);
>         if (ret) {
>                 down_write(&ipc_msg_table_lock);
> -               goto out;
> +               goto out_free;
>         }
>
> -       ret =3D wait_event_interruptible_timeout(entry.wait,
> -                                              entry.response !=3D NULL,
> -                                              IPC_WAIT_TIMEOUT);
> -
> +       ret =3D ipc_wait_response(&entry, work, deadline);
>         down_write(&ipc_msg_table_lock);
> -       if (entry.response) {
> -               ret =3D ipc_validate_msg(&entry);
> -               if (ret) {
> -                       kvfree(entry.response);
> -                       entry.response =3D NULL;
> -               }
> +       if (ret >=3D 0)
> +               ret =3D entry.response ? ipc_validate_msg(&entry) : -ETIM=
EDOUT;
> +out_free:
> +       if (ret < 0) {
> +               kvfree(entry.response);
> +               entry.response =3D NULL;
>         }
> -out:
>         hash_del(&entry.ipc_table_hlist);
>         up_write(&ipc_msg_table_lock);
> +       *error =3D ret;
>         return entry.response;
>  }
>
> +static void *ipc_msg_send_request(struct ksmbd_ipc_msg *msg, unsigned in=
t handle)
> +{
> +       int error;
> +
> +       return ipc_msg_send_request_timeout(msg, handle, NULL,
> +                                           jiffies + IPC_WAIT_TIMEOUT, &=
error);
> +}
> +
> +struct ksmbd_quota_request *
> +ksmbd_ipc_quota_alloc(struct ksmbd_work *work, const struct path *target=
)
> +{
> +       struct ksmbd_quota_request *req;
> +       struct kstatfs fsstat;
> +       struct kstat stat;
> +       char *buf, *path;
> +       size_t path_len;
> +       int ret;
> +
> +       /* The daemon's quota IDs do not account for mount idmapping. */
> +       if (is_idmapped_mnt(target->mnt))
> +               return ERR_PTR(-EOPNOTSUPP);
> +       if (!ipc_has_features(KSMBD_IPC_FEATURE_QUOTA))
> +               return ERR_PTR(-EOPNOTSUPP);
> +       ret =3D vfs_getattr(target, &stat, STATX_BASIC_STATS,
> +                         AT_STATX_SYNC_AS_STAT);
> +       if (ret)
> +               return ERR_PTR(ret);
> +       ret =3D vfs_statfs(target, &fsstat);
> +       if (ret)
> +               return ERR_PTR(ret);
> +       buf =3D kmalloc(KSMBD_QUOTA_MAX_PATH, KSMBD_DEFAULT_GFP);
> +       if (!buf)
> +               return ERR_PTR(-ENOMEM);
> +       scoped_with_init_fs()
> +               path =3D d_path(target, buf, KSMBD_QUOTA_MAX_PATH);
> +       if (IS_ERR(path)) {
> +               req =3D ERR_CAST(path);
> +               goto out;
> +       }
> +       path_len =3D strlen(path) + 1;
> +       req =3D kzalloc(sizeof(*req) + path_len, KSMBD_DEFAULT_GFP);
> +       if (!req) {
> +               req =3D ERR_PTR(-ENOMEM);
> +               goto out;
> +       }
> +       req->session_id =3D work->sess->id;
> +       req->connect_id =3D work->tcon->id;
> +       req->ino =3D stat.ino;
> +       req->dev_major =3D MAJOR(stat.dev);
> +       req->dev_minor =3D MINOR(stat.dev);
> +       req->fsid[0] =3D fsstat.f_fsid.val[0];
> +       req->fsid[1] =3D fsstat.f_fsid.val[1];
> +       req->path_len =3D path_len;
> +       memcpy(req->path, path, path_len);
> +out:
> +       kfree(buf);
> +       return req;
> +}
> +
> +static bool quota_response_valid(const struct ksmbd_quota_request *req,
> +                                const struct ksmbd_quota_response *resp)
> +{
> +       if (resp->status > 0 || resp->status < -MAX_ERRNO)
> +               return false;
> +       if (resp->status)
> +               return true;
> +       if (resp->used > S64_MAX || resp->threshold < -1 || resp->limit <=
 -1)
> +               return false;
> +       if (req->command =3D=3D KSMBD_QUOTA_GET_STATE &&
> +           (resp->flags & ~KSMBD_QUOTA_STATE_MASK ||
> +            (resp->flags & (KSMBD_QUOTA_STATE_TRACK |
> +                            KSMBD_QUOTA_STATE_ENFORCE)) =3D=3D
> +                           (KSMBD_QUOTA_STATE_TRACK |
> +                            KSMBD_QUOTA_STATE_ENFORCE)))
> +               return false;
> +       if (req->command =3D=3D KSMBD_QUOTA_GET_NEXT)
> +               return resp->uid >=3D req->uid && resp->uid !=3D U32_MAX;
> +       if (req->command =3D=3D KSMBD_QUOTA_GET_NEXT_BATCH)
> +               return true; /* quota_batch_result() checks each UID agai=
nst the cursor. */
> +       return resp->uid =3D=3D req->uid;
> +}
> +
> +/* handle_response() has checked the cookie, count and exact payload len=
gth. */
> +static int quota_batch_result(const struct ksmbd_quota_request *req,
> +                             const struct ksmbd_quota_response *resp,
> +                             struct ksmbd_quota_entry *entries)
> +{
> +       u32 next =3D req->uid;
> +       unsigned int i;
> +
> +       if (req->command =3D=3D KSMBD_QUOTA_SET_BATCH)
> +               return resp->count ? -EIO : 0;
> +       if (req->command =3D=3D KSMBD_QUOTA_GET_BATCH && resp->count !=3D=
 req->count)
> +               return -EIO;
> +       for (i =3D 0; i < resp->count; i++) {
> +               const struct ksmbd_quota_entry *entry =3D &resp->entries[=
i];
> +
> +               if (req->command =3D=3D KSMBD_QUOTA_GET_BATCH) {
> +                       if (entry->uid !=3D entries[i].uid)
> +                               return -EIO;
> +                       if (entry->status =3D=3D -ENOENT)
> +                               continue;
> +               } else {
> +                       if (entry->uid < next || entry->uid =3D=3D U32_MA=
X)
> +                               return -EIO;
> +                       next =3D entry->uid + 1;
> +               }
> +               if (entry->status || entry->used > S64_MAX ||
> +                   entry->threshold < -1 || entry->limit < -1)
> +                       return -EIO;
> +       }
> +       memcpy(entries, resp->entries, resp->count * sizeof(*entries));
> +       return resp->count;
> +}
> +
> +static int ipc_quota_send(struct ksmbd_work *work, struct ksmbd_quota_re=
quest *req,
> +                         struct ksmbd_quota_response *resp,
> +                         struct ksmbd_quota_entry *entries, unsigned lon=
g deadline)
> +{
> +       struct ksmbd_quota_response *reply;
> +       struct ksmbd_ipc_msg *msg;
> +       size_t len =3D sizeof(*req) + req->path_len;
> +       size_t offset =3D 0;
> +       int handle, ret;
> +
> +       ret =3D ksmbd_ipc_request_status(work);
> +       if (ret)
> +               return ret;
> +       if (time_after_eq(jiffies, deadline))
> +               return -ETIME;
> +       if (!ipc_has_features(quota_features(req->command)))
> +               return -EOPNOTSUPP;
> +       handle =3D ksmbd_ipc_id_alloc();
> +       if (handle < 0)
> +               return handle;
> +       if (req->command =3D=3D KSMBD_QUOTA_GET_BATCH ||
> +           req->command =3D=3D KSMBD_QUOTA_SET_BATCH) {
> +               offset =3D ALIGN(len, 8);
> +               len =3D offset + req->count * sizeof(*entries);
> +       }
> +       msg =3D ipc_msg_alloc(len);
> +       if (!msg) {
> +               ret =3D -ENOMEM;
> +               goto out_handle;
> +       }
> +       req->handle =3D handle;
> +       req->cookie =3D atomic64_inc_return(&quota_cookie);
> +       msg->type =3D KSMBD_EVENT_QUOTA_REQUEST;
> +       memcpy(msg->payload, req, sizeof(*req) + req->path_len);
> +       if (offset)
> +               memcpy(msg->payload + offset, entries, len - offset);
> +       reply =3D ipc_msg_send_request_timeout(msg, handle, work, deadlin=
e, &ret);
> +       if (reply) {
> +               if (!quota_response_valid(req, reply))
> +                       ret =3D -EIO;
> +               else if (reply->status)
> +                       ret =3D reply->status;
> +               else if (entries)
> +                       ret =3D quota_batch_result(req, reply, entries);
> +               else
> +                       *resp =3D *reply;
> +               kvfree(reply);
> +       }
> +       ipc_msg_free(msg);
> +out_handle:
> +       ipc_msg_handle_free(handle);
> +       return ret;
> +}
> +
> +int ksmbd_ipc_quota_request(struct ksmbd_work *work,
> +                           struct ksmbd_quota_request *req,
> +                           struct ksmbd_quota_response *resp,
> +                           unsigned long deadline)
> +{
> +       return ipc_quota_send(work, req, resp, NULL, deadline);
> +}
> +
> +/* Return the number of results for reads, zero for updates, or an error=
. */
> +int ksmbd_ipc_quota_batch(struct ksmbd_work *work,
> +                         struct ksmbd_quota_request *req,
> +                         struct ksmbd_quota_entry *entries,
> +                         unsigned int count, unsigned long deadline)
> +{
> +       unsigned int i;
> +       int ret;
> +
> +       if (!count || count > KSMBD_QUOTA_MAX_ENTRIES)
> +               return -EINVAL;
> +       if (count > 1 && ipc_has_features(KSMBD_IPC_FEATURE_QUOTA_BATCH))=
 {
> +               switch (req->command) {
> +               case KSMBD_QUOTA_GET:
> +                       req->command =3D KSMBD_QUOTA_GET_BATCH;
> +                       break;
> +               case KSMBD_QUOTA_GET_NEXT:
> +                       req->command =3D KSMBD_QUOTA_GET_NEXT_BATCH;
> +                       break;
> +               case KSMBD_QUOTA_SET:
> +                       req->command =3D KSMBD_QUOTA_SET_BATCH;
> +                       break;
> +               default:
> +                       return -EINVAL;
> +               }
> +               req->count =3D count;
> +               return ipc_quota_send(work, req, NULL, entries, deadline)=
;
> +       }
> +
> +       /* Older daemons use one request per UID with the same SMB deadli=
ne. */
> +       for (i =3D 0; i < count; i++) {
> +               struct ksmbd_quota_response resp;
> +               struct ksmbd_quota_entry *entry =3D &entries[i];
> +
> +               if (req->command !=3D KSMBD_QUOTA_GET_NEXT)
> +                       req->uid =3D entry->uid;
> +               else if (req->uid =3D=3D U32_MAX)
> +                       break;
> +               if (req->command =3D=3D KSMBD_QUOTA_SET) {
> +                       req->threshold =3D entry->threshold;
> +                       req->limit =3D entry->limit;
> +               }
> +               ret =3D ksmbd_ipc_quota_request(work, req, &resp, deadlin=
e);
> +               if (ret =3D=3D -ENOENT && req->command =3D=3D KSMBD_QUOTA=
_GET_NEXT)
> +                       break;
> +               if (ret =3D=3D -ENOENT && req->command =3D=3D KSMBD_QUOTA=
_GET) {
> +                       entry->status =3D -ENOENT;
> +                       continue;
> +               }
> +               if (ret)
> +                       return ret;
> +               if (req->command =3D=3D KSMBD_QUOTA_SET)
> +                       continue;
> +               entry->uid =3D resp.uid;
> +               entry->used =3D resp.used;
> +               entry->threshold =3D resp.threshold;
> +               entry->limit =3D resp.limit;
> +               if (req->command =3D=3D KSMBD_QUOTA_GET_NEXT)
> +                       req->uid =3D resp.uid + 1;
> +       }
> +       return req->command =3D=3D KSMBD_QUOTA_SET ? 0 : i;
> +}
> +
> +static int ipc_wait_quota_probe(struct ksmbd_share_config *share,
> +                               const struct ksmbd_work *work,
> +                               unsigned long seq, unsigned long deadline=
)
> +{
> +       DECLARE_WAITQUEUE(cancel, current);
> +       unsigned long now;
> +       long ret;
> +       int status;
> +
> +       add_wait_queue(&work->conn->ipc_wait_q, &cancel);
> +       now =3D jiffies;
> +       ret =3D wait_event_interruptible_timeout(share->quota_probe_wait,
> +                       (status =3D ksmbd_ipc_request_status(work)) ||
> +                       READ_ONCE(share->quota_probe_seq) !=3D seq,
> +                       time_before(now, deadline) ? deadline - now : 0);
> +       remove_wait_queue(&work->conn->ipc_wait_q, &cancel);
> +       if (status)
> +               return status;
> +       if (ret < 0)
> +               return ret;
> +       return ret ? 0 : -ETIMEDOUT;
> +}
> +
> +int ksmbd_ipc_quota_probe(struct ksmbd_work *work)
> +{
> +       struct ksmbd_share_config *share =3D work->tcon->share_conf;
> +       struct ksmbd_quota_request *req;
> +       struct ksmbd_quota_response resp;
> +       unsigned long deadline =3D jiffies + KSMBD_QUOTA_PROBE_TIMEOUT;
> +       unsigned long cache_timeout =3D 0;
> +       unsigned long seq;
> +       u64 generation;
> +       bool waited =3D false;
> +       int ret;
> +
> +       for (;;) {
> +               ret =3D ksmbd_ipc_request_status(work);
> +               if (ret)
> +                       return ret;
> +               if (is_idmapped_mnt(share->vfs_path.mnt))
> +                       return -EOPNOTSUPP;
> +               generation =3D ipc_quota_generation();
> +               if (!generation)
> +                       return -EOPNOTSUPP;
> +
> +               mutex_lock(&share->quota_probe_lock);
> +               if (share->quota_probe_cached &&
> +                   share->quota_probe_generation =3D=3D generation &&
> +                   time_before(jiffies, share->quota_probe_expires)) {
> +                       ret =3D share->quota_probe_status;
> +                       mutex_unlock(&share->quota_probe_lock);
> +                       return ret;
> +               }
> +               if (!share->quota_probe_inflight) {
> +                       if (time_after_eq(jiffies, deadline)) {
> +                               mutex_unlock(&share->quota_probe_lock);
> +                               return -ETIMEDOUT;
> +                       }
> +                       share->quota_probe_inflight =3D true;
> +                       mutex_unlock(&share->quota_probe_lock);
> +                       break;
> +               }
> +               seq =3D share->quota_probe_seq;
> +               mutex_unlock(&share->quota_probe_lock);
> +               ret =3D ipc_wait_quota_probe(share, work, seq, deadline);
> +               if (ret)
> +                       return ret;
> +               waited =3D true;
> +       }
> +
> +       req =3D ksmbd_ipc_quota_alloc(work, &share->vfs_path);
> +       if (IS_ERR(req)) {
> +               ret =3D PTR_ERR(req);
> +       } else {
> +               req->command =3D KSMBD_QUOTA_PROBE;
> +               ret =3D ksmbd_ipc_quota_request(work, req, &resp, deadlin=
e);
> +               kfree(req);
> +               /*
> +                * A caller's permission or signal error says nothing abo=
ut the
> +                * share. Back off on a daemon timeout only if this reque=
st did
> +                * not spend part of its budget waiting for another probe=
.
> +                */
> +               if (!ret || ret =3D=3D -EOPNOTSUPP || ret =3D=3D -ENOSYS =
||
> +                   ret =3D=3D -ESRCH || (ret =3D=3D -ETIMEDOUT && !waite=
d))
> +                       cache_timeout =3D QUOTA_PROBE_CACHE_TIMEOUT;
> +               else if (ret =3D=3D -ECONNREFUSED || ret =3D=3D -EAGAIN |=
| ret =3D=3D -ENOBUFS)
> +                       cache_timeout =3D QUOTA_PROBE_RETRY_TIMEOUT;
> +       }
> +       mutex_lock(&share->quota_probe_lock);
> +       if (cache_timeout && generation =3D=3D ipc_quota_generation()) {
> +               share->quota_probe_status =3D ret;
> +               share->quota_probe_generation =3D generation;
> +               share->quota_probe_expires =3D jiffies + cache_timeout;
> +               share->quota_probe_cached =3D true;
> +       }
> +       share->quota_probe_inflight =3D false;
> +       WRITE_ONCE(share->quota_probe_seq, share->quota_probe_seq + 1);
> +       mutex_unlock(&share->quota_probe_lock);
> +       wake_up_all(&share->quota_probe_wait);
> +       return ret;
> +}
> +
>  static int ksmbd_ipc_heartbeat_request(void)
>  {
>         struct ksmbd_ipc_msg *msg;
> @@ -1014,7 +1523,7 @@ static int __ipc_heartbeat(void)
>         }
>         WRITE_ONCE(server_conf.state, SERVER_STATE_RESETTING);
>         server_conf.ipc_last_active =3D 0;
> -       ksmbd_tools_pid =3D 0;
> +       ipc_set_daemon(0, 0);
>         pr_err("No IPC daemon response for %lus\n", delta / HZ);
>         mutex_unlock(&startup_lock);
>         return -EINVAL;
> @@ -1047,7 +1556,7 @@ void ksmbd_ipc_soft_reset(void)
>         mutex_lock(&startup_lock);
>         if (ksmbd_server_configurable())
>                 WRITE_ONCE(server_conf.state, SERVER_STATE_RESETTING);
> -       ksmbd_tools_pid =3D 0;
> +       ipc_set_daemon(0, 0);
>         mutex_unlock(&startup_lock);
>         cancel_delayed_work_sync(&ipc_timer_work);
>  }
> diff --git a/fs/smb/server/transport_ipc.h b/fs/smb/server/transport_ipc.=
h
> index e54be2a9ccd2..12dee8aaac14 100644
> --- a/fs/smb/server/transport_ipc.h
> +++ b/fs/smb/server/transport_ipc.h
> @@ -6,9 +6,13 @@
>  #ifndef __KSMBD_TRANSPORT_IPC_H__
>  #define __KSMBD_TRANSPORT_IPC_H__
>
> +#include <linux/jiffies.h>
>  #include <linux/wait.h>
>
>  #define KSMBD_IPC_MAX_PAYLOAD  4096
> +/* One deadline covers all IPC round trips belonging to an SMB quota req=
uest. */
> +#define KSMBD_QUOTA_TIMEOUT            (30 * HZ)
> +#define KSMBD_QUOTA_PROBE_TIMEOUT      (2 * HZ)
>
>  struct ksmbd_login_response *
>  ksmbd_ipc_login_request(const char *account);
> @@ -20,6 +24,24 @@ struct ksmbd_session_rpc;
>  struct ksmbd_share_config;
>  struct ksmbd_tree_connect;
>  struct sockaddr;
> +struct path;
> +struct ksmbd_work;
> +struct ksmbd_quota_entry;
> +struct ksmbd_quota_request;
> +struct ksmbd_quota_response;
> +
> +int ksmbd_ipc_request_status(const struct ksmbd_work *work);
> +struct ksmbd_quota_request *
> +ksmbd_ipc_quota_alloc(struct ksmbd_work *work, const struct path *path);
> +int ksmbd_ipc_quota_request(struct ksmbd_work *work,
> +                           struct ksmbd_quota_request *req,
> +                           struct ksmbd_quota_response *resp,
> +                           unsigned long deadline);
> +int ksmbd_ipc_quota_batch(struct ksmbd_work *work,
> +                         struct ksmbd_quota_request *req,
> +                         struct ksmbd_quota_entry *entries,
> +                         unsigned int count, unsigned long deadline);
> +int ksmbd_ipc_quota_probe(struct ksmbd_work *work);
>
>  struct ksmbd_tree_connect_response *
>  ksmbd_ipc_tree_connect_request(struct ksmbd_session *sess,
> diff --git a/fs/smb/server/vfs_cache.c b/fs/smb/server/vfs_cache.c
> index ac8a32011792..f83a771a06d0 100644
> --- a/fs/smb/server/vfs_cache.c
> +++ b/fs/smb/server/vfs_cache.c
> @@ -548,6 +548,7 @@ static int ksmbd_inode_init(struct ksmbd_inode *ci, s=
truct ksmbd_file *fp)
>         atomic_set(&ci->sop_count, 0);
>         ci->m_flags =3D 0;
>         ci->m_fattr =3D 0;
> +       INIT_HLIST_NODE(&ci->m_hash);
>         INIT_LIST_HEAD(&ci->m_fp_list);
>         INIT_LIST_HEAD(&ci->m_op_list);
>         init_rwsem(&ci->m_lock);
> @@ -560,11 +561,13 @@ static struct ksmbd_inode *ksmbd_inode_get(struct k=
smbd_file *fp)
>         struct ksmbd_inode *ci, *tmpci;
>         int rc;
>
> -       read_lock(&inode_hash_lock);
> -       ci =3D ksmbd_inode_lookup(fp);
> -       read_unlock(&inode_hash_lock);
> -       if (ci)
> -               return ci;
> +       if (!fp->is_quota) {
> +               read_lock(&inode_hash_lock);
> +               ci =3D ksmbd_inode_lookup(fp);
> +               read_unlock(&inode_hash_lock);
> +               if (ci)
> +                       return ci;
> +       }
>
>         ci =3D kmalloc_obj(struct ksmbd_inode, KSMBD_DEFAULT_GFP);
>         if (!ci)
> @@ -577,6 +580,10 @@ static struct ksmbd_inode *ksmbd_inode_get(struct ks=
mbd_file *fp)
>                 return NULL;
>         }
>
> +       /* Quota handles do not share delete or oplock state with the dir=
ectory. */
> +       if (fp->is_quota)
> +               return ci;
> +
>         write_lock(&inode_hash_lock);
>         tmpci =3D ksmbd_inode_lookup(fp);
>         if (!tmpci) {
> @@ -591,7 +598,8 @@ static struct ksmbd_inode *ksmbd_inode_get(struct ksm=
bd_file *fp)
>
>  static void ksmbd_inode_free(struct ksmbd_inode *ci)
>  {
> -       ksmbd_inode_unhash(ci);
> +       if (!hlist_unhashed_lockless(&ci->m_hash))
> +               ksmbd_inode_unhash(ci);
>         kfree(ci);
>  }
>
> @@ -1186,6 +1194,26 @@ int ksmbd_close_fd(struct ksmbd_work *work, u64 id=
)
>         return 0;
>  }
>
> +/* The caller holds a reference until after the idr-owned reference is d=
ropped. */
> +void ksmbd_close_fd_by_fp(struct ksmbd_work *work, struct ksmbd_file *fp=
)
> +{
> +       struct ksmbd_file_table *ft =3D &work->sess->file_table;
> +       bool closed =3D false;
> +
> +       write_lock(&ft->lock);
> +       if (fp->f_state =3D=3D FP_INITED && has_file_id(fp->volatile_id) =
&&
> +           idr_find(ft->idr, fp->volatile_id) =3D=3D fp) {
> +               set_close_state_blocked_works(fp);
> +               fp->f_state =3D FP_CLOSED;
> +               idr_remove(ft->idr, fp->volatile_id);
> +               fp->volatile_id =3D KSMBD_NO_FID;
> +               closed =3D true;
> +       }
> +       write_unlock(&ft->lock);
> +       if (closed)
> +               ksmbd_fd_put(work, fp);
> +}
> +
>  void ksmbd_fd_put(struct ksmbd_work *work, struct ksmbd_file *fp)
>  {
>         if (!fp)
> @@ -1205,12 +1233,7 @@ static bool __sanity_check(struct ksmbd_tree_conne=
ct *tcon, struct ksmbd_file *f
>         return true;
>  }
>
> -struct ksmbd_file *ksmbd_lookup_foreign_fd(struct ksmbd_work *work, u64 =
id)
> -{
> -       return __ksmbd_lookup_fd(&work->sess->file_table, id);
> -}
> -
> -struct ksmbd_file *ksmbd_lookup_fd_fast(struct ksmbd_work *work, u64 id)
> +struct ksmbd_file *ksmbd_lookup_handle_fast(struct ksmbd_work *work, u64=
 id)
>  {
>         struct ksmbd_file *fp =3D __ksmbd_lookup_fd(&work->sess->file_tab=
le, id);
>
> @@ -1221,8 +1244,8 @@ struct ksmbd_file *ksmbd_lookup_fd_fast(struct ksmb=
d_work *work, u64 id)
>         return NULL;
>  }
>
> -struct ksmbd_file *ksmbd_lookup_fd_slow(struct ksmbd_work *work, u64 id,
> -                                       u64 pid)
> +struct ksmbd_file *ksmbd_lookup_handle_slow(struct ksmbd_work *work, u64=
 id,
> +                                           u64 pid)
>  {
>         struct ksmbd_file *fp;
>
> @@ -1231,18 +1254,43 @@ struct ksmbd_file *ksmbd_lookup_fd_slow(struct ks=
mbd_work *work, u64 id,
>                 pid =3D work->compound_pfid;
>         }
>
> -       fp =3D __ksmbd_lookup_fd(&work->sess->file_table, id);
> -       if (!__sanity_check(work->tcon, fp)) {
> +       fp =3D ksmbd_lookup_handle_fast(work, id);
> +       if (fp && fp->persistent_id !=3D pid) {
>                 ksmbd_fd_put(work, fp);
>                 return NULL;
>         }
> -       if (fp->persistent_id !=3D pid) {
> +       return fp;
> +}
> +
> +/* Keep the share root's O_PATH file out of ordinary file operations. */
> +static struct ksmbd_file *ksmbd_non_quota_fd(struct ksmbd_work *work,
> +                                            struct ksmbd_file *fp)
> +{
> +       if (fp && fp->is_quota) {
>                 ksmbd_fd_put(work, fp);
>                 return NULL;
>         }
>         return fp;
>  }
>
> +struct ksmbd_file *ksmbd_lookup_foreign_fd(struct ksmbd_work *work, u64 =
id)
> +{
> +       struct ksmbd_file *fp =3D __ksmbd_lookup_fd(&work->sess->file_tab=
le, id);
> +
> +       return ksmbd_non_quota_fd(work, fp);
> +}
> +
> +struct ksmbd_file *ksmbd_lookup_fd_fast(struct ksmbd_work *work, u64 id)
> +{
> +       return ksmbd_non_quota_fd(work, ksmbd_lookup_handle_fast(work, id=
));
> +}
> +
> +struct ksmbd_file *ksmbd_lookup_fd_slow(struct ksmbd_work *work, u64 id,
> +                                       u64 pid)
> +{
> +       return ksmbd_non_quota_fd(work, ksmbd_lookup_handle_slow(work, id=
, pid));
> +}
> +
>  struct ksmbd_file *ksmbd_lookup_global_fd(unsigned long long id)
>  {
>         return __ksmbd_lookup_fd(&global_ft, id);
> @@ -1466,6 +1514,8 @@ struct ksmbd_file *ksmbd_lookup_fd_cguid(char *cgui=
d)
>
>         read_lock(&global_ft.lock);
>         idr_for_each_entry(global_ft.idr, fp, id) {
> +               if (fp->is_quota)
> +                       continue;
>                 if (!memcmp(fp->create_guid,
>                             cguid,
>                             SMB2_CREATE_GUID_SIZE)) {
> @@ -1529,7 +1579,7 @@ bool ksmbd_has_other_nonposix_open(struct dentry *d=
entry)
>                         continue;
>                 if (inode !=3D file_inode(fp->filp))
>                         continue;
> -               if (fp->is_posix_ctxt)
> +               if (fp->is_posix_ctxt || fp->is_quota)
>                         continue;
>
>                 ret =3D true;
> @@ -1553,6 +1603,8 @@ bool ksmbd_has_nonposix_open_child(struct ksmbd_fil=
e *old_fp)
>
>                 if (fp->f_state !=3D FP_INITED)
>                         continue;
> +               if (fp->is_quota)
> +                       continue;
>                 if (fp_dentry =3D=3D dentry)
>                         continue;
>                 if (old_fp->is_posix_ctxt && fp->is_posix_ctxt)
> @@ -1607,7 +1659,8 @@ unsigned int ksmbd_open_durable_fd(struct ksmbd_fil=
e *fp)
>         return fp->persistent_id;
>  }
>
> -struct ksmbd_file *ksmbd_open_fd(struct ksmbd_work *work, struct file *f=
ilp)
> +struct ksmbd_file *ksmbd_open_fd(struct ksmbd_work *work, struct file *f=
ilp,
> +                                bool quota)
>  {
>         struct ksmbd_file *fp;
>         int ret;
> @@ -1628,6 +1681,10 @@ struct ksmbd_file *ksmbd_open_fd(struct ksmbd_work=
 *work, struct file *filp)
>         INIT_LIST_HEAD(&fp->lock_list);
>         spin_lock_init(&fp->f_lock);
>         mutex_init(&fp->readdir_lock);
> +       if (quota) {
> +               init_waitqueue_head(&fp->quota_wait);
> +               atomic_set(&fp->quota_busy, 0);
> +       }
>         atomic_set(&fp->refcount, 1);
>
>         fp->filp                =3D filp;
> @@ -1644,6 +1701,7 @@ struct ksmbd_file *ksmbd_open_fd(struct ksmbd_work =
*work, struct file *filp)
>         fp->volatile_id         =3D KSMBD_NO_FID;
>         fp->persistent_id       =3D KSMBD_NO_FID;
>         fp->f_state             =3D FP_NEW;
> +       fp->is_quota            =3D quota;
>         fp->f_ci                =3D ksmbd_inode_get(fp);
>
>         if (!fp->f_ci) {
> diff --git a/fs/smb/server/vfs_cache.h b/fs/smb/server/vfs_cache.h
> index 3abe70de2ce6..ced3bc6687d3 100644
> --- a/fs/smb/server/vfs_cache.h
> +++ b/fs/smb/server/vfs_cache.h
> @@ -130,6 +130,7 @@ struct ksmbd_file {
>         __u64                           open_mtime;
>
>         bool                            is_nt_open;
> +       bool                            is_quota;
>         bool                            attrib_only;
>         /* writes data on open, see ksmbd_sharing_daccess() */
>         bool                            implied_write;
> @@ -159,6 +160,9 @@ struct ksmbd_file {
>         /* if ls is happening on directory, below is valid*/
>         struct ksmbd_readdir_data       readdir_data;
>         struct mutex                    readdir_lock;
> +       wait_queue_head_t               quota_wait;
> +       atomic_t                        quota_busy;
> +       u32                             current_quota_id;
>         int                             dot_dotdot[2];
>         unsigned int                    f_state;
>         bool                            reserve_lease_break;
> @@ -207,8 +211,15 @@ static inline bool ksmbd_stream_fd(struct ksmbd_file=
 *fp)
>  int ksmbd_init_file_table(struct ksmbd_file_table *ft);
>  void ksmbd_destroy_file_table(struct ksmbd_session *sess);
>  int ksmbd_close_fd(struct ksmbd_work *work, u64 id);
> +void ksmbd_close_fd_by_fp(struct ksmbd_work *work, struct ksmbd_file *fp=
);
>  void ksmbd_unpublish_reopened_fd(struct ksmbd_work *work,
>                                  struct ksmbd_file *fp);
> +
> +/* These lookups also return virtual quota handles. */
> +struct ksmbd_file *ksmbd_lookup_handle_fast(struct ksmbd_work *work, u64=
 id);
> +struct ksmbd_file *ksmbd_lookup_handle_slow(struct ksmbd_work *work, u64=
 id,
> +                                           u64 pid);
> +
>  struct ksmbd_file *ksmbd_lookup_fd_fast(struct ksmbd_work *work, u64 id)=
;
>  struct ksmbd_file *ksmbd_lookup_foreign_fd(struct ksmbd_work *work, u64 =
id);
>  struct ksmbd_file *ksmbd_lookup_fd_slow(struct ksmbd_work *work, u64 id,
> @@ -238,7 +249,8 @@ bool ksmbd_dir_blocks_rename(struct dentry *dir);
>  bool ksmbd_has_other_nonposix_open(struct dentry *dentry);
>  bool ksmbd_has_nonposix_open_child(struct ksmbd_file *old_fp);
>  unsigned int ksmbd_open_durable_fd(struct ksmbd_file *fp);
> -struct ksmbd_file *ksmbd_open_fd(struct ksmbd_work *work, struct file *f=
ilp);
> +struct ksmbd_file *ksmbd_open_fd(struct ksmbd_work *work, struct file *f=
ilp,
> +                                bool quota);
>  void ksmbd_launch_ksmbd_durable_scavenger(void);
>  void ksmbd_stop_durable_scavenger(void);
>  bool ksmbd_durable_scavenger_active(void);
> --
> 2.25.1
>
