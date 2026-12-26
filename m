Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798291479;
	b=1AmCs43xSu3mpGG5J0TaD4DqFGAndH9ZSAEwlaMWXN9KQ4Q36eTa9it3VCYo75te2pS4
	 c6NYDW7g6XNR0bq+lUeteTyXb7jMde0gJvn9xyvhqnhJcuD19KhOOpMsBAs9qkwbfp2/E
	 958avB/q4VhvC0YwKVpz07OP1QEqPzwlwuZOq7c74MoWudTKGjq4xjU8xKZtCy8L70+2x
	 gnr+bO5dBUOpP6zvqP2DBNBXCFYR5K/l5ApIlH6W5W4AUCvMIkoksLr8MI57LK69DxESF
	 6tJ+FremspoyvvIcAjEGJe7pzxXOg+MsGhBHZw5F/P5UBh/B7QdvPVftZf7A6fgbq+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798291479;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=v3vkFSCOW2lO3MyFOqVU1vOavFU6gsexiSoHglIRBg8=;
	b=fL6zNdHMvLdYDbvUKf0c+Brrn0T0arQWyAM7uFnayJLUHdTek3mPIZb+S92N4V6UR4su
	 +K+gu+XeHqfpgWzgKXOZ/1zmtCVFbkhZcTqcxvm3K6M/82Zu0JGa1jv9blHgExtGcnfO+
	 S/bj0JR8MpfbtCf1zvXJ/Nikw0n6iD5XzI2Gj2zjbBniTjkB3tq7eQeeKRAUHbuhU7LzG
	 U9lbkkkon2F/BYGWi1mPWgB3hwiFgFrYK+6MuMMB51olyrdsfUJBBV2/4MlJxtM47HBxz
	 gOMHROToXG3l3eMYeNIiLguKVui3rk/mqMQI/ADEE4cdIa3vv/F9x0tGYwm1ahBbE5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XUBLW3Gc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17ABB606A31A
	for <linux-cifs@vger.kernel.org>; Sat, 26 Dec 2026 13:24:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17ABB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XUBLW3Gc
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so5113375a12.2
        for <linux-cifs@vger.kernel.org>; Sat, 26 Dec 2026 05:24:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798291477; cv=none;
        d=google.com; s=arc-20260327;
        b=SIfIUbseV8JANKMyMR6ews5OcIrIT88GLhpmYpYkJLPXOGN8Xw/LOtOiqMceNC8iiC
         2DhPFau8JGdc9lwarZ7fPZx/4KwCeK9Qi8L5dkRx0meSXTLrLK2mtra/rtw594LDcj9z
         eLi4nQGD9MX7oOPQUylWQMqXeWQHakig3r3p1KbpTcHuLj658JadRzaDa6hriguwUiDl
         WaGmQVQdaQNb+K4IDPyWAqCbdOBR+WOMkBuabzS1jFjdYNJ12YDSHtbuxkyzSIv9NVSo
         D90MOGjlLvl55mu2s7LXjZI4H4tdYDCkmIDpuAWGY2FT0LxBuH+xtAStOvvshdYyfZQR
         1BKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=v3vkFSCOW2lO3MyFOqVU1vOavFU6gsexiSoHglIRBg8=;
        fh=XYi8ZUvkpmIv/9/jwMdrk/WLWuyNHZ2Q/nLvuZtWlMo=;
        b=SqPBgcxZF9dNv23EB8FX67RC+QiqzZwTLMcrYXcp9pd60peRucLn3eEGk0PJMN1XmB
         lOedO0FZPYSUgEngpWE4Fyx0uF8jW4BIMkEvQZHJYriFDpZTBc47/C+gZ0KnA7nSmZ/q
         4ga2TChSYZbxhJbPdKrdKOMuFhHxXH7LG6rwHPa+n6Q6FTlpVV6kwk2Rmn91mY7Ioo/K
         CDORhKLn4sCXukgei3Y3jNfvAMdSoe/mwGoi/fukbcQLLyYb5KPv6RFWsWFkg49mqqP6
         cME4Bzpve+P5hm9375xbf10JqcTWWhRJRkG93k7UxUOc5ysicMcL2k7uAi19su+k+dur
         qOTA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798291477; x=1798896277; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v3vkFSCOW2lO3MyFOqVU1vOavFU6gsexiSoHglIRBg8=;
        b=XUBLW3GchqxJfatSmFF4knN7iPc9MYKhK99jTLLfLgF+CgWYHVkXpIAF4UxPBjjSlT
         Zx46K1auGF0xTqC274p9jtY7BrpLspAZXwwRiayJucJQLhTHveb5EYzDkcUOznda9bIJ
         Z7EmtGVhXD4zShBjTGIs6wIjNjDNyXOQU+lIuOJ8uIN+VuAIzLsr56BL21r+DfdQ+5DR
         6nymIFK/e20Xjcc695/DYwZl3vaxIXZ35lu/9vhAKuROzC0cHIduFGGJ+4pqDJurwsrY
         9LmiKsjBoEAEi+h5S1JbbUnf7kJvLPprVSkOaBXkI/fVWFdc5FuynjHOrBd41/8FO1jz
         P/4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798291477; x=1798896277;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v3vkFSCOW2lO3MyFOqVU1vOavFU6gsexiSoHglIRBg8=;
        b=ocFDVNUVJ/DMe+M3e4wfBUqEz076oxWK0j42+uY9lxpPBpXYPoWkDj1aGCGRyMHALP
         1gVKdreUOUorQi5OOzL7hEDrDEduE6Un7B1LVwbZLnEIJBDhgemYhKWkUKlztMxzK35F
         xQT/9+8INMxlgcqr4cAsALr3PSRJHi13SnptnaEkDN3gucLNlLiN7xc4qESdfl2xKXMU
         ePRVpYYML/aBPdqm2nFlTBahEC/rcB86lyXqCQrLZHdj2OCxAz//wZ9/wbTfon0guKVC
         YnGAuL7XGfSvX35qff2/aGLTYalI/sHcuWz3IYN3TQnunx9XR7TRQkLfleG0wULAMA4t
         fqRQ==
X-Gm-Message-State: AB4q+uE7w6bBpvXROpAj2EEUIZNlHx7hH8moDE40732dGailoCPPg1MT
	RQrGHI5mJ+0UxoNDAM/u4TQ7Ycrc/d/K1Gl/AtjDyYiTVSc+eX1W3P29g+kBu7PKOTxkxr9f8eD
	jQ+k4Jwahh6CyND1xSNRDXK8qtb+Av2Q=
X-Gm-Gg: AZFdTZfiZnH+GhxLu+JYNL5rfOYwAcRGVYJ3jvG3KfmHYj/K7yRYK7aVLnDnc+XMJHZ
	HjpiDmGU9WEIURJ2sRn/xDDqlwDbIq7jE3KuI3wep2SpuC6isstDHxqp66XFF6PmjQWmGEJUkFK
	gRfPXJsQbdEzNsbFHQqfYSOPj4sLDmo6+Wi7qn2+pMTcjMqqff9aEK5T1i/u82U7m3tpm2H2r9K
	h9sGwR9WV22Ect/GUDejyXgDIBqSM5qSEvpYlBXZpYv6gJaa9C/g/noEsgNs69A6Z3bPc4TT31o
	xNyq8BwFiR3mrVAlRWCZgxLT/b2HkVLKgX6NriwgrY38jtk65ochDHfD46OLzefO5ghkHSyeEDK
	sUJT5L6Mc/IrzyaIYA5cgiH4laX5hA7neBVvrzJuKntr7nqtqJp7ZMJPXMnyuoq8tk5L/mxVbS8
	kgTMmGZrF4/XVBoqFLlPBo607ZJUap4WcwzqsOSelUpVQ=
X-Received: by 2002:a05:6402:3554:b0:6b8:7d2b:4dcb with SMTP id
 4fb4d7f45d1cf-6d2ff4efcecmr7500353a12.14.1798291477231; Sat, 26 Dec 2026
 05:24:37 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226003701.96383-1-linkinjeon@kernel.org>
In-Reply-To: <20261226003701.96383-1-linkinjeon@kernel.org>
From: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
Date: Sat, 26 Dec 2026 15:24:24 +0200
X-Gm-Features: Aa3M54pfZUtcp0FnOYjJf7NPY_-3y2cEAE0Zh1hGdnjlxZwZEFsEzyd9a3u_BrA
Message-ID: <CAO+rqLgpe5tWZikx-3FP8La_cvLxEzLpvVOJL4dym1uBdQE+vQ@mail.gmail.com>
Subject: Re: [PATCH v10 1/3] ksmbd: use file credentials for writes and copy operations
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: linux-cifs@vger.kernel.org, senozhatsky@chromium.org, tom@talpey.com, 
	atteh.mailbox@gmail.com, chenxiaosong@chenxiaosong.com, 
	chenxiaosong@kylinos.cn, icb@fastmail.org, wangzhaolong633@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Namjae!

Thanks for v10. I tested the series on f8e0cf7f8f7 (ext4, KASAN and
lockdep). A CREATE that fails on the quota no longer deletes the existing
file or leaves a new one behind, and quota-fake-file passes now.

I found two new problems in 1/3:

1) A durable reconnect can now set delete-on-close. It jumps to
   reconnected_fp, before the check for DELETE access, and still gets to th=
e
   new code at the end of smb2_open(). I opened a file for reading on a
   "read only =3D yes" share, dropped the connection and reconnected with
   FILE_DELETE_ON_CLOSE. The file was deleted on close. This works with
   durable handles v1 and v2, and does not happen with v9.
   From reading the code, a replay has the same problem.

2) CANCEL and disconnect no longer stop a copy on ext4. With flags =3D=3D 0=
,
   vfs_copy_file_range() falls back to splice by itself, so the 1 MiB limit
   is never used. For 180 MiB of duplicate extents, v9 stopped 1 MiB after
   the CANCEL. v10 copied everything and returned success after 20 seconds.

This fixes both for me:

--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -6225,7 +6225,8 @@ int smb2_open(struct ksmbd_work *work)
  if (!rc)
  rc =3D ksmbd_iov_pin_rsp(work, (void *)rsp, iov_len);
  }
- if (!rc && req->CreateOptions & FILE_DELETE_ON_CLOSE_LE) {
+ if (!rc && !dh_info.replay && !dh_info.reconnected &&
+    req->CreateOptions & FILE_DELETE_ON_CLOSE_LE) {
  smb_break_all_levII_oplock_for_delete(work, fp);
  ksmbd_fd_set_delete_on_close(fp, file_info);
  }
--- a/fs/smb/server/vfs.c
+++ b/fs/smb/server/vfs.c
@@ -2189,7 +2189,7 @@ int ksmbd_vfs_copy_range(struct ksmbd_work
*work, struct file *src, loff_t src_o
  size_t count =3D len - *written;
  ssize_t ret;

- if (flags & COPY_FILE_SPLICE)
+ if (flags & COPY_FILE_SPLICE || !dst->f_op->copy_file_range)
  count =3D min_t(size_t, count, SZ_1M);

  ret =3D ksmbd_work_status(work);

The series also needs a rebase, it conflicts with ksmbd-for-next
(77633aa6d1c) in each patch:
- 1/3: ksmbd_vfs_write() now sets fp->pos instead of f_pos.
- 2/3: smb2_create_sd_buffer() has a new posix_open argument.
- 3/3: the wait for mountd now also ends when ipc_msg_stopped is set.
  ipc_wait_response() needs this check too, and the early return for
  ipc_msg_stopped has to set *error.

I only tested ext4, so not the copy offload or the new clone errors.

Best,
Michalis

On Sat, Dec 26, 2026 at 2:37=E2=80=AFAM Namjae Jeon <linkinjeon@kernel.org>=
 wrote:
>
> ksmbd writes with the worker's credentials. Even without quotas,
> this can let non-root users modify files without clearing the setuid
> bit or consume blocks reserved for root on ext4. CAP_SYS_RESOURCE
> can also let them exceed quota limits.
>
> Drop CAP_SYS_RESOURCE where ksmbd already drops CAP_FSETID for
> non-root fsuids. Use the open file's credentials for writes and
> write-through syncs and the destination file's credentials for
> server-side copies.
>
> Propagate allocation errors from CREATE, report partial copy
> progress and map EDQUOT to STATUS_QUOTA_EXCEEDED.
>
> Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
> Fixes: f44158485826 ("cifsd: add file operations")
> Fixes: 96db370817d5 ("ksmbd: fall back to copy for duplicate extents")
> Tested-by: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
> Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
> ---
> v10:
> - Set delete-on-close after CREATE succeeds and remove newly created
>   files on failure after the file is opened.
> - Return hard clone errors. Use filesystem copy offload when available
>   and bound the splice fallback to 1 MiB per call.
>
> v9:
> - Explain how worker credentials affect setuid clearing, ext4 reserved
>  fs/smb/server/ksmbd_work.c | 13 ++++++
>  fs/smb/server/ksmbd_work.h |  1 +
>  fs/smb/server/smb2pdu.c    | 95 ++++++++++++++++++++++++++++----------
>  fs/smb/server/smb_common.c |  4 +-
>  fs/smb/server/vfs.c        | 74 +++++++++++++++++++++--------
>  fs/smb/server/vfs.h        |  3 ++
>  6 files changed, 145 insertions(+), 45 deletions(-)
>
> diff --git a/fs/smb/server/ksmbd_work.c b/fs/smb/server/ksmbd_work.c
> index 33e930a62b56..a305ed5190bb 100644
> --- a/fs/smb/server/ksmbd_work.c
> +++ b/fs/smb/server/ksmbd_work.c
> @@ -21,6 +21,19 @@ static struct workqueue_struct *ksmbd_break_wq;
>  static struct workqueue_struct *ksmbd_unbound_wq;
>  static struct workqueue_struct *ksmbd_req_wq;
>
> +int ksmbd_work_status(const struct ksmbd_work *work)
> +{
> +       if (!work)
> +               return 0;
> +       if (READ_ONCE(work->state) !=3D KSMBD_WORK_ACTIVE)
> +               return -ECANCELED;
> +       if (!ksmbd_server_running() || ksmbd_conn_exiting(work->conn) ||
> +           ksmbd_conn_releasing(work->conn) ||
> +           ksmbd_conn_need_reconnect(work->conn))
> +               return -ESHUTDOWN;
> +       return 0;
> +}
> +
>  static int ksmbd_reserve_iov(struct ksmbd_work *work, int need_iov_cnt)
>  {
>         struct kvec *new;
> diff --git a/fs/smb/server/ksmbd_work.h b/fs/smb/server/ksmbd_work.h
> index ef9fd66f3f7f..4e12ac4e171f 100644
> --- a/fs/smb/server/ksmbd_work.h
> +++ b/fs/smb/server/ksmbd_work.h
> @@ -158,6 +158,7 @@ static inline void *ksmbd_req_buf_next(struct ksmbd_w=
ork *work)
>         return work->request_buf + work->next_smb2_rcv_hdr_off + 4;
>  }
>
> +int ksmbd_work_status(const struct ksmbd_work *work);
>  struct ksmbd_work *ksmbd_alloc_work_struct(void);
>  void ksmbd_free_work_struct(struct ksmbd_work *work);
>
> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index da42fab68feb..c5fb6632bb15 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c
> @@ -5641,11 +5641,6 @@ int smb2_open(struct ksmbd_work *work)
>                         goto err_out1;
>         }
>
> -       if (req->CreateOptions & FILE_DELETE_ON_CLOSE_LE) {
> -               smb_break_all_levII_oplock_for_delete(work, fp);
> -               ksmbd_fd_set_delete_on_close(fp, file_info);
> -       }
> -
>         if (need_truncate) {
>                 rc =3D smb2_create_truncate(&fp->filp->f_path);
>                 if (rc)
> @@ -5680,14 +5675,18 @@ int smb2_open(struct ksmbd_work *work)
>                          * stream and would otherwise pre-allocate storag=
e on
>                          * the base file's data instead.
>                          */
> -                       if (!ksmbd_stream_fd(fp)) {
> +                       if (alloc_size && !ksmbd_stream_fd(fp)) {
>                                 smb_break_all_levII_oplock(work, fp, 1);
>                                 err =3D vfs_fallocate(fp->filp, FALLOC_FL=
_KEEP_SIZE, 0,
>                                                     alloc_size);
> -                               if (err < 0)
> -                                       ksmbd_debug(SMB,
> -                                                   "vfs_fallocate is fai=
led : %d\n",
> -                                                   err);
> +                               if (err =3D=3D -EDQUOT || err =3D=3D -ENO=
SPC) {
> +                                       rc =3D err;
> +                                       goto err_out1;
> +                               }
> +                               if (err) {
> +                                       alloc_size =3D 0;
> +                                       fp->allocation_size_set =3D false=
;
> +                               }
>                         }
>                 }
>
> @@ -6048,6 +6047,10 @@ int smb2_open(struct ksmbd_work *work)
>                 if (!rc)
>                         rc =3D ksmbd_iov_pin_rsp(work, (void *)rsp, iov_l=
en);
>         }
> +       if (!rc && req->CreateOptions & FILE_DELETE_ON_CLOSE_LE) {
> +               smb_break_all_levII_oplock_for_delete(work, fp);
> +               ksmbd_fd_set_delete_on_close(fp, file_info);
> +       }
>         if (rc) {
>                 if (rc =3D=3D -EINVAL)
>                         rsp->hdr.Status =3D STATUS_INVALID_PARAMETER;
> @@ -6077,6 +6080,10 @@ int smb2_open(struct ksmbd_work *work)
>                         rsp->hdr.Status =3D STATUS_OBJECT_NAME_COLLISION;
>                 else if (rc =3D=3D -EMFILE)
>                         rsp->hdr.Status =3D STATUS_INSUFFICIENT_RESOURCES=
;
> +               else if (rc =3D=3D -ENOSPC)
> +                       rsp->hdr.Status =3D STATUS_DISK_FULL;
> +               else if (rc =3D=3D -EDQUOT)
> +                       rsp->hdr.Status =3D STATUS_QUOTA_EXCEEDED;
>                 else if (rc =3D=3D -EINPROGRESS)
>                         rsp->hdr.Status =3D STATUS_FILE_NOT_AVAILABLE;
>                 else if (rc =3D=3D -EAGAIN)
> @@ -6085,6 +6092,8 @@ int smb2_open(struct ksmbd_work *work)
>                         rsp->hdr.Status =3D STATUS_UNEXPECTED_IO_ERROR;
>
>                 if (fp && !dh_info.replay) {
> +                       if (created)
> +                               ksmbd_vfs_unlink(fp->filp);
>                         if (work->request_open =3D=3D fp) {
>                                 ksmbd_close_fd(work, fp->volatile_id);
>                                 smb2_complete_request_open(work);
> @@ -9470,7 +9479,7 @@ static int set_end_of_file_info(struct ksmbd_work *=
work, struct ksmbd_file *fp,
>                 rc =3D ksmbd_vfs_truncate(work, fp, newsize);
>                 if (rc) {
>                         ksmbd_debug(SMB, "truncate failed!, err %d\n", rc=
);
> -                       if (rc !=3D -EAGAIN)
> +                       if (rc !=3D -EAGAIN && rc !=3D -EDQUOT)
>                                 rc =3D -EBADF;
>                         return rc;
>                 }
> @@ -9817,6 +9826,8 @@ int smb2_set_info(struct ksmbd_work *work)
>                 rsp->hdr.Status =3D STATUS_INFO_LENGTH_MISMATCH;
>         else if (rc =3D=3D -ENOSPC || rc =3D=3D -EFBIG || rc =3D=3D -E2BI=
G)
>                 rsp->hdr.Status =3D STATUS_DISK_FULL;
> +       else if (rc =3D=3D -EDQUOT)
> +               rsp->hdr.Status =3D STATUS_QUOTA_EXCEEDED;
>         else if (rc =3D=3D -ENOMEM)
>                 rsp->hdr.Status =3D STATUS_INSUFFICIENT_RESOURCES;
>         else if (rc =3D=3D -ESHARE)
> @@ -10956,6 +10967,8 @@ int smb2_write(struct ksmbd_work *work)
>
>         if (err =3D=3D -EAGAIN && !chseq_err)
>                 rsp->hdr.Status =3D STATUS_FILE_LOCK_CONFLICT;
> +       else if (err =3D=3D -EDQUOT)
> +               rsp->hdr.Status =3D STATUS_QUOTA_EXCEEDED;
>         else if (err =3D=3D -ENOSPC || err =3D=3D -EFBIG)
>                 rsp->hdr.Status =3D STATUS_DISK_FULL;
>         else if (err =3D=3D -ENOENT)
> @@ -11732,6 +11745,7 @@ static int fsctl_copychunk(struct ksmbd_work *wor=
k,
>                            unsigned long long persistent_id,
>                            struct smb2_ioctl_rsp *rsp)
>  {
> +       const struct cred *saved_cred;
>         struct copychunk_ioctl_rsp *ci_rsp;
>         struct ksmbd_file *src_fp =3D NULL, *dst_fp =3D NULL;
>         struct srv_copychunk *chunks;
> @@ -11823,11 +11837,13 @@ static int fsctl_copychunk(struct ksmbd_work *w=
ork,
>                 goto out;
>         }
>
> +       saved_cred =3D override_creds(dst_fp->filp->f_cred);
>         ret =3D ksmbd_vfs_copy_file_ranges(work, src_fp, dst_fp,
>                                          chunks, chunk_count,
>                                          &chunk_count_written,
>                                          &chunk_size_written,
>                                          &total_size_written);
> +       revert_creds(saved_cred);
>         if (ret < 0) {
>                 if (ret =3D=3D -EACCES)
>                         rsp->hdr.Status =3D STATUS_ACCESS_DENIED;
> @@ -11837,6 +11853,12 @@ static int fsctl_copychunk(struct ksmbd_work *wo=
rk,
>                         rsp->hdr.Status =3D STATUS_INVALID_HANDLE;
>                 else if (ret =3D=3D -EFBIG || ret =3D=3D -ENOSPC)
>                         rsp->hdr.Status =3D STATUS_DISK_FULL;
> +               else if (ret =3D=3D -ECANCELED)
> +                       rsp->hdr.Status =3D STATUS_CANCELLED;
> +               else if (ret =3D=3D -ESHUTDOWN)
> +                       rsp->hdr.Status =3D STATUS_CONNECTION_DISCONNECTE=
D;
> +               else if (ret =3D=3D -EDQUOT)
> +                       rsp->hdr.Status =3D STATUS_QUOTA_EXCEEDED;
>                 else if (ret =3D=3D -EINVAL)
>                         rsp->hdr.Status =3D STATUS_INVALID_PARAMETER;
>                 else if (ret =3D=3D -EISDIR)
> @@ -12799,7 +12821,7 @@ int smb2_ioctl(struct ksmbd_work *work)
>         {
>                 struct ksmbd_file *fp_in, *fp_out =3D NULL;
>                 struct duplicate_extents_to_file *dup_ext;
> -               loff_t src_off, dst_off, length, cloned;
> +               loff_t src_off, dst_off, length;
>
>                 if (in_buf_len < sizeof(struct duplicate_extents_to_file)=
) {
>                         ret =3D -EINVAL;
> @@ -12867,18 +12889,32 @@ int smb2_ioctl(struct ksmbd_work *work)
>                         goto dup_ext_out;
>                 }
>
> -               cloned =3D vfs_clone_file_range(fp_in->filp, src_off,
> -                                             fp_out->filp, dst_off, leng=
th, 0);
> -               if (cloned !=3D length) {
> -                       cloned =3D vfs_copy_file_range(fp_in->filp, src_o=
ff,
> -                                                    fp_out->filp, dst_of=
f,
> -                                                    length, 0);
> -                       if (cloned !=3D length) {
> -                               if (cloned < 0)
> -                                       ret =3D cloned;
> -                               else
> -                                       ret =3D -EINVAL;
> +               if (!length)
> +                       goto dup_ext_out;
> +               scoped_with_creds(fp_out->filp->f_cred) {
> +                       unsigned int copied;
> +                       loff_t done;
> +
> +                       done =3D vfs_clone_file_range(fp_in->filp, src_of=
f,
> +                                                   fp_out->filp, dst_off=
, length, 0);
> +                       if (done < 0 && done !=3D -EOPNOTSUPP &&
> +                           done !=3D -EXDEV && done !=3D -EINVAL) {
> +                               ret =3D done;
> +                               goto dup_ext_out;
> +                       }
> +                       if (done < 0)
> +                               done =3D 0;
> +
> +                       /* Bound the physical copy, not the filesystem cl=
one. */
> +                       if (length - done > ksmbd_server_side_copy_max_to=
tal_size()) {
> +                               ret =3D -EOPNOTSUPP;
> +                               goto dup_ext_out;
>                         }
> +                       if (done < length)
> +                               ret =3D ksmbd_vfs_copy_range(work, fp_in-=
>filp, src_off + done,
> +                                                          fp_out->filp, =
dst_off + done,
> +                                                          length - done,=
 0,
> +                                                          &copied);
>                 }
>
>  dup_ext_out:
> @@ -12907,7 +12943,18 @@ int smb2_ioctl(struct ksmbd_work *work)
>         else if (ret =3D=3D -EOPNOTSUPP)
>                 rsp->hdr.Status =3D STATUS_NOT_SUPPORTED;
>         else if (ret =3D=3D -ENOSPC)
> -               rsp->hdr.Status =3D STATUS_BUFFER_TOO_SMALL;
> +               rsp->hdr.Status =3D cnt_code =3D=3D FSCTL_DUPLICATE_EXTEN=
TS_TO_FILE ?
> +                       STATUS_DISK_FULL : STATUS_BUFFER_TOO_SMALL;
> +       else if (ret =3D=3D -EROFS && cnt_code =3D=3D FSCTL_DUPLICATE_EXT=
ENTS_TO_FILE)
> +               rsp->hdr.Status =3D STATUS_MEDIA_WRITE_PROTECTED;
> +       else if (ret =3D=3D -EIO && cnt_code =3D=3D FSCTL_DUPLICATE_EXTEN=
TS_TO_FILE)
> +               rsp->hdr.Status =3D STATUS_IO_DEVICE_ERROR;
> +       else if (ret =3D=3D -ECANCELED)
> +               rsp->hdr.Status =3D STATUS_CANCELLED;
> +       else if (ret =3D=3D -ESHUTDOWN)
> +               rsp->hdr.Status =3D STATUS_CONNECTION_DISCONNECTED;
> +       else if (ret =3D=3D -EDQUOT)
> +               rsp->hdr.Status =3D STATUS_QUOTA_EXCEEDED;
>         else if (!chseq_err && (ret < 0 || rsp->hdr.Status =3D=3D 0))
>                 rsp->hdr.Status =3D STATUS_INVALID_PARAMETER;
>
> diff --git a/fs/smb/server/smb_common.c b/fs/smb/server/smb_common.c
> index 6595d40b06bc..59a8102e9113 100644
> --- a/fs/smb/server/smb_common.c
> +++ b/fs/smb/server/smb_common.c
> @@ -862,8 +862,10 @@ int __ksmbd_override_fsids(struct ksmbd_work *work,
>         set_groups(cred, gi);
>         put_group_info(gi);
>
> -       if (!uid_eq(cred->fsuid, GLOBAL_ROOT_UID))
> +       if (!uid_eq(cred->fsuid, GLOBAL_ROOT_UID)) {
>                 cred->cap_effective =3D cap_drop_fs_set(cred->cap_effecti=
ve);
> +               cap_lower(cred->cap_effective, CAP_SYS_RESOURCE);
> +       }
>
>         WARN_ON(work->saved_cred);
>         work->saved_cred =3D override_creds(cred);
> diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
> index 47681d3f3be2..8566f598c7f7 100644
> --- a/fs/smb/server/vfs.c
> +++ b/fs/smb/server/vfs.c
> @@ -586,20 +586,22 @@ int ksmbd_vfs_write(struct ksmbd_work *work, struct=
 ksmbd_file *fp,
>         /* Do we need to break any of a levelII oplock? */
>         smb_break_all_levII_oplock(work, fp, 1);
>
> -       err =3D kernel_write(filp, buf, count, pos);
> -       if (err < 0) {
> -               ksmbd_debug(VFS, "smb write failed, err =3D %d\n", err);
> -               goto out;
> -       }
> +       scoped_with_creds(filp->f_cred) {
> +               err =3D kernel_write(filp, buf, count, pos);
> +               if (err < 0) {
> +                       ksmbd_debug(VFS, "smb write failed, err =3D %d\n"=
, err);
> +                       goto out;
> +               }
>
> -       filp->f_pos =3D *pos;
> -       *written =3D err;
> -       err =3D 0;
> -       if (sync) {
> -               err =3D vfs_fsync_range(filp, *pos - *written, *pos, 0);
> -               if (err < 0)
> -                       pr_err("fsync failed for filename =3D %pD, err =
=3D %d\n",
> -                              fp->filp, err);
> +               filp->f_pos =3D *pos;
> +               *written =3D err;
> +               err =3D 0;
> +               if (sync) {
> +                       err =3D vfs_fsync_range(filp, *pos - *written, *p=
os, 0);
> +                       if (err < 0)
> +                               pr_err("fsync failed for filename =3D %pD=
, err =3D %d\n",
> +                                      fp->filp, err);
> +               }
>         }
>         ksmbd_counter_add(KSMBD_COUNTER_WRITE_BYTES, (s64)*written);
>
> @@ -2178,6 +2180,36 @@ static bool ksmbd_vfs_copy_range_valid(loff_t offs=
et, size_t len)
>         return offset >=3D 0 && (loff_t)len <=3D MAX_LFS_FILESIZE - offse=
t;
>  }
>
> +int ksmbd_vfs_copy_range(struct ksmbd_work *work, struct file *src, loff=
_t src_off,
> +                        struct file *dst, loff_t dst_off, unsigned int l=
en,
> +                        unsigned int flags, unsigned int *written)
> +{
> +       *written =3D 0;
> +       while (*written < len) {
> +               size_t count =3D len - *written;
> +               ssize_t ret;
> +
> +               if (flags & COPY_FILE_SPLICE)
> +                       count =3D min_t(size_t, count, SZ_1M);
> +
> +               ret =3D ksmbd_work_status(work);
> +               if (ret)
> +                       return ret;
> +               ret =3D vfs_copy_file_range(src, src_off + *written, dst,=
 dst_off + *written,
> +                                         count, flags);
> +               if (!flags && (ret =3D=3D -EOPNOTSUPP || ret =3D=3D -EXDE=
V)) {
> +                       flags =3D COPY_FILE_SPLICE;
> +                       continue;
> +               }
> +               if (ret <=3D 0)
> +                       return ret ?: -EIO;
> +
> +               /* Retry a short copy to surface errors such as EDQUOT. *=
/
> +               *written +=3D ret;
> +       }
> +       return 0;
> +}
> +
>  int ksmbd_vfs_copy_file_ranges(struct ksmbd_work *work,
>                                struct ksmbd_file *src_fp,
>                                struct ksmbd_file *dst_fp,
> @@ -2347,13 +2379,15 @@ int ksmbd_vfs_copy_file_ranges(struct ksmbd_work =
*work,
>                                                           dst_fp, src_off=
,
>                                                           dst_off, copy_l=
en);
>                 } else {
> -                       ret =3D vfs_copy_file_range(src_fp->filp, src_off=
,
> -                                       dst_fp->filp, dst_off, copy_len, =
0);
> -                       if (ret =3D=3D -EOPNOTSUPP || ret =3D=3D -EXDEV)
> -                               ret =3D vfs_copy_file_range(src_fp->filp,=
 src_off,
> -                                                         dst_fp->filp, d=
st_off,
> -                                                         copy_len,
> -                                                         COPY_FILE_SPLIC=
E);
> +                       ret =3D ksmbd_vfs_copy_range(work, src_fp->filp, =
src_off,
> +                                                  dst_fp->filp, dst_off,=
 copy_len,
> +                                                  0, chunk_size_written)=
;
> +                       if (ret) {
> +                               *total_size_written +=3D *chunk_size_writ=
ten;
> +                               return ret;
> +                       }
> +                       ret =3D *chunk_size_written;
> +                       *chunk_size_written =3D 0;
>                 }
>                 if (ret < 0)
>                         return ret;
> diff --git a/fs/smb/server/vfs.h b/fs/smb/server/vfs.h
> index 7d522aa65786..b7b083a6cdcc 100644
> --- a/fs/smb/server/vfs.h
> +++ b/fs/smb/server/vfs.h
> @@ -94,6 +94,9 @@ int ksmbd_vfs_rename(struct ksmbd_work *work, struct ks=
mbd_file *old_fp,
>  int ksmbd_vfs_check_rename_share(const struct path *old_path);
>  int ksmbd_vfs_truncate(struct ksmbd_work *work,
>                        struct ksmbd_file *fp, loff_t size);
> +int ksmbd_vfs_copy_range(struct ksmbd_work *work, struct file *src, loff=
_t src_off,
> +                        struct file *dst, loff_t dst_off, unsigned int l=
en,
> +                        unsigned int flags, unsigned int *written);
>  struct srv_copychunk;
>  int ksmbd_vfs_copy_file_ranges(struct ksmbd_work *work,
>                                struct ksmbd_file *src_fp,
> --
> 2.25.1
>
