Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797719291;
	b=skzEsqNlp0rhpLQ54T4ZU1s67XWtEHD/Cerc+dQHwuPLbZH8jtJDJLlptKDNdMx5NdcZ
	 mJhzUA7vdJTg41QONE8VUFwdlU02xUOFP5oJeOxI49Hbi89TM8GJpycXEgK/RWI8r5d/C
	 oGDIT2TiYivJKZpC+ok3g7EQs5DHmPpbFRdIYgEtmOcAIxd5B7aYR5dotfTJdbDC+iAXd
	 PYF7+BmzwSYS9pUkgJgF2XCpeFrUY4q2aGOUb1hF7/cP51acZ4tm7PMvob2t7KJ56bRXC
	 CAUhWM9GeFsb2Lzr0xAm4jPGpVZhcAAv0CgukDzn+ok0PB+yUGNH8aYj5h7cB5ZUTBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797719291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Pr1Om7KuOWzn3Ob6fzZiz/orH1FMfVtxxpjs3y1Vi88=;
	b=sX2XLV0PWUVlJTi3dP/HHK5YRQuTHdIBVjls+56y+X0gbd0nBE/hhTH9qcy+WjM+pDdl
	 iPp6I7EoeNzAooUAHcRlLcEUvoat9R/ZA5cF4bG/rDaCYjaY4JcDtC04qR0CPBCQwLIvq
	 1EfuPevD3bu6/Qu/jzmI0WoRd1teGaOTK8GrdysxvGJWnh5lfjkxEauWD2KbPQ4pIFqDi
	 jxFeCR/jlb/D30vtV53A74OijiYxqklyVoDjK+PXZ4UxiDPUKEyrfaT9VFBhWK8CbDStC
	 xEmn9Hs6sNAV5gcGGtewcB9eZ7Rwrj8fGhDhZvCU4ueouhdJPy1v3MqaVj9k8vJDYKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gxkt6qM5;
	arc=fail smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75C74606A32F
	for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 22:28:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75C74606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gxkt6qM5
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-680b0717952so3055399d50.0
        for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 14:28:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797719290; cv=none;
        d=google.com; s=arc-20260327;
        b=CVahWUPz9NRnxrCU/kXVzkm95mrhWTofOK3EITxWUALyGyHaTM5xGIiE4t+kuEWG6h
         Uush+DwF2kzTO3kd0lp3lXKiD20jTTj7eIFsGZFA1KKfUDptne6LN9dtfy6qxTdK/DZH
         SMeBLEfkgvA81tyhDv3NGmT1fIZ74JXLmEqlC+0Rv8Q7PHFLR3d3FUMKPJmNAG4TQpxt
         rFmLBBoKwhIzgIxvqoTwybKVjAOvs9ltKp5BOZGdVmIBF4Ue625j5cVZ6qmlhB5iHwbN
         JO11S2pWlHCWyVOXSX21EOLjbpxvxkloE4Ieyi6y2hCD6LzvZZvDBOPjfixvau5Sjt6P
         mQrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Pr1Om7KuOWzn3Ob6fzZiz/orH1FMfVtxxpjs3y1Vi88=;
        fh=9IZdmwN40P5Ey14ZIRDkeNHVyuPL66vCv374cV//yTk=;
        b=rLhJa2C5VDIvVC9lJp9b8N0SkKNoCIFKWQ11EFIt5gR2yvDjFxx4N0Yq0vUjASo35c
         ipxSXnWQCc9iWeAMXFbJaFCZ0bp2cmcJimaRupSkgOezOKGbYSDCQVYB+VfwL5vvNKvb
         CK40lDMPPdJNi4tsfaYdGlOJQYUZsXS54SU6DPH6FtH3wt77PirGX4K4Kv+APDejfvVN
         G7/xg4Vecc53xVPXi03u0TySmJwrHy9T8M2oEHxbvWx4RmvP5K+hWd3K78zrbaXCe7D5
         vW9PQH27+PtfrIHxhLpEhuoS1Tw+wmr77+z1KfQ7akmEnuNAOeohOud4BSpEJ4ej4Z/k
         FhjA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797719290; x=1798324090; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pr1Om7KuOWzn3Ob6fzZiz/orH1FMfVtxxpjs3y1Vi88=;
        b=Gxkt6qM5ZkEDC4zT0NPNbVsL7W41+yzzf9WTAPYEd8QpMFhNH1Njh933+zp8oh2Hbz
         3wRBPO6oD+vBOxsNplVtM9YU0FYE758bsut44uHFz5xa72mOjLoaxSUVpbM+Qw+/QHcR
         IXwxx652nEyjedM2Cs/B41VYMat8VVkHyiX0dE+I4Rw3TEfC15MNoWDxjlXgOkI0E2TN
         Hzb2xI2R0qMSJ6kmzZhMLhxoKjCeKBHc15c85dwj18Rhxpgy67akNUy0L1KGMXcf7/Kc
         i8FYnCXLP6hkIO1MNfDmZtINIoQQx4ZnPzeCSxOuexEtPoC0xgc+4XDXWv6it031vPCC
         ixPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797719290; x=1798324090;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Pr1Om7KuOWzn3Ob6fzZiz/orH1FMfVtxxpjs3y1Vi88=;
        b=NiPPwiCj0IAcw3NVZDDGyf8lw1AKuQC0f0dwB5RFCj3vs3QxLtVABWzuY2HQZMRs6E
         PoqHenWaeXKOnJDyzD16xNjJws6fwLT1faoTpDJwOHQxPFkvRxctr/l447L5MP61Ro2g
         JCOhj/OdRWgunv2HXSVZHVfSRDbHiVqt2ZmLnUsxsIKDnyL1R9BxRyLQ8BYbejbdMfTl
         tdrwy8qHcjqSsF6qlz1TXIzev6q4pGXEv5fgzb9r/J0QVOKX602sutq99/tgZ4mgpPYd
         jW47IXk7nUBZbQyE065eY9+8HcF87u3BnbstbnQFzJJRUFp+PH05Den9WEkl+VcHt1OT
         BzmQ==
X-Forwarded-Encrypted: i=1; AL+hErFHoO4S+WB5XHHVjikkXdHsslwtgKc0kQV5BX6YZQrNHaeRKsimW7p9+DhMY5YIKJGjNI2Fhftu37n4@vger.kernel.org
X-Gm-Message-State: AB4q+uECi2shsjmFH+Q/POpwkJWfo/fYmVThe7q1p4D2CmD9gaH0DuVz
	VJSbFj+leeIY78pRR0cVe7U+wWhE5eDaWB0fd1MSpF65jvzq0gUBVuWcflw5nsm7+9MkKmqz8d0
	3C8Nape5lFFsyAjqSf+JawyGqVYPaEsc=
X-Gm-Gg: AZFdTZcHRT89MRrdRiP3AIAYkOOnRxUWR8P7AIwo38tUAhMLR8g21svuaXFjQEsVKr8
	eK9KB2UFhhQzzTGietsnm4FwXrUT7BJG/220q85R6pP8ucMdia/p6Hz6HNcNvwan0gBGndc14oA
	JAcXDVjVH9Eg+m2HF1Xx90npGyc1hR6nLaCfhSWJVDFDKY0WDf6YwJEzJy2ww0c1Jv6nMMBfCng
	8Di75DcBLcKXk9gAZKuLOViM8HZZUOqe4ZOjRSRdiL94tlqdA4leMpNnoFryKhgEfvfiUlbErq1
	mYWoZYy/AAzhqPURslMYF0sqrtv8JdM49YCtZ3/O3OHDvdAk7w3GLejf1WS6YbxQgYdTIH1p9Ga
	UYcl94GZ8xUdIHd38aef8wzULZsAmIlWbKvsfzIU6/iekilsXWs2JbvkF
X-Received: by 2002:a05:690e:1385:b0:67d:a511:5e71 with SMTP id
 956f58d0204a3-681d9f7e39dmr701031d50.150.1797719290336; Sat, 19 Dec 2026
 14:28:10 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219023133.45-1-ndokutovich@gmail.com> <CABJonzb9P2sQ9gOPLV-A=bonpd2D+d1kRqNyh_9uR1J647DH1Q@mail.gmail.com>
In-Reply-To: <CABJonzb9P2sQ9gOPLV-A=bonpd2D+d1kRqNyh_9uR1J647DH1Q@mail.gmail.com>
From: Roman Rus <rus.roman@gmail.com>
Date: Sat, 19 Dec 2026 17:27:59 -0500
X-Gm-Features: Aa3M54qhptAZ5WZlCgkLfcOPSfobMYso63eDaVSPfdtEcikc7BjHO7p0ad8Oa0M
Message-ID: <CABJonzaHQSWPR1fs6Hqi=UgLunxuSds8iJ+LWsmUC3wxMDZTEw@mail.gmail.com>
Subject: Re: [PATCH] netfs: Retry atomic copy after source pages are reclaimed
To: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: David Howells <dhowells@redhat.com>, Paulo Alcantara <pc@manguebit.org>, netfs@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, linux-cifs@vger.kernel.org, 
	regressions@lists.linux.dev, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Nikolai,

I tested your patch against my isolated two-VM CIFS reproducer using
identical v7.4-rc5 builds (kernel 7.4.0-rc5-cifslab, same .config,
taint=0, separate fixed-kernel Samba 4.17.12 server VM on 6.1.0-54)
swapping only the signed netfs.ko module (pre-patch blob 42ca521fcad3,
patched blob cab03444b9d5).

1. With controlled memcg reclaim pressure and default dirty ratios
   (MemoryHigh=2500M, MemoryMax=4G, MemorySwapMax=4G,
    vm.dirty_ratio=20, vm.dirty_background_ratio=10):
   - Unpatched: FAIL, write() returned -EFAULT at 2,782,920,704 bytes
     (netfs_perform_write returned -14; source buffer readable and
     matched; ~4.6 MiB swap; high 166, max 0, oom 0).
   - Patched: PASS, full 10 GiB (10,737,418,240 bytes) copied, fsync
     and SHA-256 verified in 292.3s (~4.6 MiB swap; high 31009, max 0,
     oom 0). A kprobe on the new copy_failed branch recorded 2,432
     retries (2,445 in kprobe_profile) with zero negative returns from
     netfs_perform_write across 24,883 calls.

2. With my original lab settings (MemoryMax=4G, MemorySwapMax=4G,
   vm.dirty_ratio=80, vm.dirty_background_ratio=10):
   - Unpatched: FAIL with -EFAULT at 4,598,005,760 bytes (no OOM).
   - Patched (2/2 runs): hit copy_failed 36 and 13 times with zero
     negative returns from netfs_perform_write across 4,403 calls, but
     then hit a memcg OOM kill at 4,616,880,128 bytes with
     file_dirty=4,261,412,864 and file_writeback=12,582,912.
   - Note: this same memcg OOM also occurred earlier on unpatched 6.10
     when avoiding -EFAULT via mlock (file_dirty=4,276,813,824), so it
     appears unrelated to your retry patch (just dirty cache exhausting
     the 4 GiB cgroup once -EFAULT no longer aborts the write early).

With the caveat about the separate dirty_ratio=80 + MemoryMax=4G OOM
above, your patch fixes the CIFS -EFAULT regression in my tests.

Tested-by: Roman Rus <rus.roman@gmail.com>

On Sat, 19 Dec 2026 at 01:29, Roman Rus <rus.roman@gmail.com> wrote:
>
> Hi Nikolai,
>
> Sorry, not a kernel dev here :)
> Tried to run some repeat tests on my proxmox using the same
> `7.4.0-rc5-cifslab` kernel, with and without your patch:
>
> | Result | Unpatched | Patched |
> | --- | --- | --- |
> | Data written | 4.28 GiB | 4.30 GiB |
> | `EFAULT` | Yes | **No** |
> | Retry branch triggered | N/A | **36 times** |
> | OOM killed | No | Yes |
> | Full 10 GiB copy | Failed | Incomplete |
>
> Will try to get more details, but Codex is refusing to do anything,
> considers it cyberthreat
>
> On Fri, 18 Dec 2026 at 21:31, Nikolai Dokutovich <ndokutovich@gmail.com> wrote:
> >
> > netfs_perform_write() faults in the source iov before grabbing the
> > destination folio, then copies with copy_folio_from_iter_atomic().  The
> > faulted-in pages are not pinned and can be reclaimed again between the
> > fault-in and the atomic copy, for example while waiting for the folio or
> > under memory pressure.  If that happens, the atomic copy can return zero
> > and netfs_perform_write() returns -EFAULT when no bytes were written in
> > the syscall, even though the source buffer is valid; retrying the write
> > with the same buffer succeeds.
> >
> > This was reported for CIFS buffered writes under memory-cgroup pressure,
> > where the write fails with -EFAULT after several GiB while the mapped
> > source buffer remains readable afterwards.  The bug was introduced when
> > netfs_perform_write() was added in v6.8 (c38f4e96e605); 9p has used this
> > path since then, while CIFS only began routing buffered writes through it
> > in v6.10 (3ee1a1fc3981, "cifs: Cut over to using netfslib"), which is when
> > the regression appeared.  On the unpatched kernel the same race can also
> > end the syscall as a short write.  The failure is reproducible on 9p with
> > concurrent reclaim of the source pages: write() returns -EFAULT and a
> > retry of the same buffer succeeds, so the same mechanism can explain the
> > reported CIFS regression.
> >
> > Mirror generic_perform_write(): on a zero-byte atomic copy, unlock and
> > drop the folio, reduce the chunk size if allowed, fault the source pages
> > back in on the next iteration and retry the loop.  Only return -EFAULT
> > if the source pages cannot be faulted in.
> >
> > At the minimum chunk size, retries continue until the source pages stay
> > resident or the task is interrupted.  Each retry passes through
> > balance_dirty_pages_ratelimited_flags(); when that does not return an
> > error, cond_resched() allows the task to reschedule.  Signals are checked
> > after acquiring the folio.  A genuinely unreadable source still returns
> > -EFAULT at the loop-top prefault when no bytes were written, and partial
> > progress is returned as a short write.  On the same base kernel with this
> > patch applied, the 9p reproducer completes 2048 MiB without -EFAULT, with
> > the invalid-buffer, resident-buffer, fsync and readback controls passing.
> >
> > Reported-by: Roman Rus <rus.roman@gmail.com>
> > Closes: https://lore.kernel.org/regressions/CABJonzZYerAPD02qvdDUh+RJBYeL7ps9M6p+cBRcC_F671auYw@mail.gmail.com/
> > Fixes: c38f4e96e605 ("netfs: Provide func to copy data to pagecache for buffered write")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> > ---
> >
> > Roman, could you please test this patch against your original CIFS
> > reproducer? I reproduced the same failure mode on 9p, but have not yet
> > confirmed the fix with your CIFS workload.
> >
> >  fs/netfs/buffered_write.c | 16 ++++++++++++++--
> >  1 file changed, 14 insertions(+), 2 deletions(-)
> >
> > diff --git a/fs/netfs/buffered_write.c b/fs/netfs/buffered_write.c
> > index 42ca521fcad3..cab03444b9d5 100644
> > --- a/fs/netfs/buffered_write.c
> > +++ b/fs/netfs/buffered_write.c
> > @@ -368,6 +368,20 @@ ssize_t netfs_perform_write(struct kiocb *iocb, struct iov_iter *iter,
> >                         break;
> >
> >                 cond_resched();
> > +               continue;
> > +
> > +copy_failed:
> > +               /*
> > +                * The source pages can be reclaimed after the fault-in above,
> > +                * e.g. under memory pressure, in which case the atomic copy
> > +                * above can return zero.  Drop the folio, fault the source back
> > +                * in on the next iteration and retry instead of returning
> > +                * -EFAULT.
> > +                */
> > +               folio_unlock(folio);
> > +               if (max_chunk > PAGE_SIZE)
> > +                       max_chunk /= 2;
> > +               goto retry;
> >         } while (iov_iter_count(iter));
> >
> >  out:
> > @@ -384,8 +398,6 @@ ssize_t netfs_perform_write(struct kiocb *iocb, struct iov_iter *iter,
> >         _leave(" = %zd [%zd]", written, ret);
> >         return written ? written : ret;
> >
> > -copy_failed:
> > -       ret = -EFAULT;
> >  error_folio_unlock:
> >         folio_unlock(folio);
> >         folio_put(folio);
> > --
> > 2.43.0
> >
