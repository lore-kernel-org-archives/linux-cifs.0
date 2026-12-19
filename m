Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797661793;
	b=L/fEk5D3B+/dd6RYVFbviyukG841LKvMfqgkCBrO/JMJP9D8gtoKCMKYgXo1nIrmb+Gb
	 KZBB1douU04RGSvDBXHA2ygQ6QkBWXIkbsl0rgX0SBXAuNwhrGMP0Do2nHz8hmkY320ah
	 rRKrL6jAuzJLlerOZmd0foOXjhMik+ZF7MHAKNvf5v8RTTRgnvPtp3hNc71T1mRFEOT8t
	 MJvmXDaGTSc2mUMgo638er3CWLvvx0FbA9MvuorBli80mbr1fQLZDCldErFMQxtpXHNDh
	 InPeYeDupUMg2YUotK9rwuvLtrY0AOdhPKZviOSbbQO8W36PVTqZAHancY0KGtmHRtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797661793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=0ZWLZ8utAR6NuWMqFz9UTiB5JGyX9SrttLn6hZwK8kY=;
	b=txqOJBSzGiabf3WgGA6XTqDnezYrkvPRRrgAcWSeYiFxGmoQdw1mv6lE3dASJvfkzVcv
	 NudKX5zqxug0CE9qGVrrVI/DvUsFr9UDxEtXm/N1PuXh3QVjBoywc/xRZNJK36fI4d/sv
	 UiE6cRrqor0aFAr5P/yDabh2IoMhTl2bMAAAWkRrtKoN5O5bYS4fJFqu+84jkGV79N+Qn
	 u+7ZZOf/qlL2+3ETxX054yU4/wiz2Ey2lJNswAJpVZTQCd4Kw5Z0b9kBhanBx5y/sjb4x
	 MmO6eaqBFXrb3Sw6+G2CuuXOIAIrtxUTnNs1d0D6VamS9PwCphb07kiMjTdq0Yq7Bkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BZNGgyfE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9808606A33E
	for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 06:29:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9808606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BZNGgyfE
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-680c678a6caso2270416d50.2
        for <linux-cifs@vger.kernel.org>; Fri, 18 Dec 2026 22:29:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797661792; cv=none;
        d=google.com; s=arc-20260327;
        b=j6OpgOOzVNIm74jw4XIoBnESf/HL9AfK6ArXej8Ba7NGiXgE8yEYF6t61B2O7JcyPm
         4bT5Rnl7LUNwBmrkUHve4XS4GrDDaEDMkAVLzEzlsCKKDsv6P/Js7hQcbxa+xVzFx/n+
         Pga19igWctQAJu0RGmMOmLx6ChUv69AoVhF1XHL3Xjf5e0ainLfBJonveBP4ahT7ayLF
         CQXTVXVrDkpY1PBEyyAMgOk5LqtV8FzMlCyjz7VRLTLuT/vBPaAUoF5zjipHS8xGRp63
         Cmxpr49/dsvEFxXVvYnDMez6us0SrxUfiAQI84MzTCGRP/xd95qjvnJaw/rq7fUebsru
         vlAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=0ZWLZ8utAR6NuWMqFz9UTiB5JGyX9SrttLn6hZwK8kY=;
        fh=0gZYFJPAVhxDhZnSt7q71+ctylgeMOXqnIbsFOJohMc=;
        b=LrHREM0fs/oMztDLWHt0ufBtADr7wtKusRWa5Fb6OUBZfO/HmNcXqEs4wzEDQ+HF7F
         Opt0vJoC170vlyEAz2UwWHNVh0XczAmddCVzg8ULfq5llM/Q2iEY/r3l9k1zeEE2SiEh
         JvBQLxrcQLwp9avqVHs5vXg8qSqf3rSZochjePI4nRh7pwHGx7+zFqpJHX8PZGYSluCG
         bN+BBxzaFAn5OwqZfLkt6EfbMIIjbzdYA3lwfA3aRD/X6EOAYTS0JAod6vqrcJcoTG2t
         urlrrW2iWEfrDPTFF45OVqo/jzv1UziSfH5WvNBJXagY/ZTBfARmevudor2skkGucNTt
         Apsw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797661792; x=1798266592; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0ZWLZ8utAR6NuWMqFz9UTiB5JGyX9SrttLn6hZwK8kY=;
        b=BZNGgyfEjOwEEIuudbDPPOOyJECpe0cpSbEEZYE/t2d7Y369DeME1PUFHAbFIFVdzd
         usm/m4bffSBEa0qHivoGwVP4ZQKMHk9Ab4xIl6qpa4qyI0vhs7PJvpexYc9NlO6/3Dro
         EuO2uYRRVOzbCIO+AJtaGMBywXZ/ZiKlpSYOMzP4BoNwQcKuPFxc8l2U2ncHnrC/Uj75
         IYIgOFYUuRDmby9sr+D34LACxwFdTrSez6iE5mjDd6z7BDlghs5xD6cm01H/hhpK0KeX
         p67F+txYS1q4sTYOzpekhCse9CiY+GqqtH4rH48i2+1RjTHpPbE+5atWGHv3NhYASI04
         vyjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797661792; x=1798266592;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0ZWLZ8utAR6NuWMqFz9UTiB5JGyX9SrttLn6hZwK8kY=;
        b=pzEPspfzaNt93P6M4U4CI0T05cBl90bDI2c80+5qQlH/n51mADaCwjTWzyT48x3Ahg
         seJMwy7oJUD0F6/Ch/nYsUUiO1pQMWjgCiUDuyNWu4i/7naZ8flivTkYJIobs2zMIeK5
         hphY9inaz9NO+suUgPyJFRniYlfXjQHmcrKvVzoOt+irwMQPi/arVeQjDpZo3arO+0Rw
         ZlwgiQCgdJyUODzkHCMRMBDtJ52LI6UoPHVIrp69APtd/lHkwM5EPJfC3ZBlXNktZ370
         vXg6dek6jEdRFddVXj/tCxg7H3c6oFX6XHH+AxASc9pLz/yZ1Pxcf78ebzM1e8URqs/G
         4kDQ==
X-Forwarded-Encrypted: i=1; AL+hErEQTkqXHH7HDCKHV7r3B2A4tiTXEgVeBeSCIbjVWGZGXTmdEC2FVnfG6PAALR832NkgsolN8mQ1J2IB@vger.kernel.org
X-Gm-Message-State: AB4q+uHZKshp9LsMqBvYaAB1oITmbqXfodw1KGhedd3p8C9ggqySVL/P
	QTMzwABoYAQ+rfX//xOOeKTZkLsMY2pSjO+sDfL95PqhhgylfJHpVc6dqyw/wnLLmq4e4j1PJ4r
	l4uxv+haElp4+rSqSn6bSppOEyZABEgU=
X-Gm-Gg: AZFdTZcyXEQZm4ALcs76/rTG0AKO17SzSf3Ufa9HWno+EYaeVDlPs/G2MVBftUTIwSt
	8hTjUTmleGKetdsZaEg7uRAKlDZ7oKi1R/HW5ffVCJrsn0DB6wu/b79m16Qaw0+q9bTrm2fyGuG
	LxUmCRpil2cQrnMIG0qR625rvMDAa3eZTdCM3johCfm7NNokk+a9nJKlvA1G055EBlZRrcysiLX
	1Pl72Sp0FQ0PEhB3uARBZPrgz5S87reWHSgyPkaAh5jkqIUPixUKbiijd1mfyIl7JUG9fqEGmeE
	CPeYzvYrrERWBtkR8ZtKxPAHsFe2Q7bi7sFwKMb32unbfDhEsghUdxaPQm+co+QOWigVYPZqjkg
	KCfDLiGHAvIUURgyUtYuCDUiq8138bB/dZSdpcyhM9s1jPnVl/FbpDBkK
X-Received: by 2002:a05:690e:13cd:b0:67d:d80e:bd7 with SMTP id
 956f58d0204a3-681d9f96e41mr203461d50.95.1797661791798; Fri, 18 Dec 2026
 22:29:51 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219023133.45-1-ndokutovich@gmail.com>
In-Reply-To: <20261219023133.45-1-ndokutovich@gmail.com>
From: Roman Rus <rus.roman@gmail.com>
Date: Sat, 19 Dec 2026 01:29:40 -0500
X-Gm-Features: Aa3M54rvEw5o0ujrnw5sbuxMguRBgsbGzFBAZkGuhATPBqNCRW5eB2WLCXrIRfg
Message-ID: <CABJonzb9P2sQ9gOPLV-A=bonpd2D+d1kRqNyh_9uR1J647DH1Q@mail.gmail.com>
Subject: Re: [PATCH] netfs: Retry atomic copy after source pages are reclaimed
To: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: David Howells <dhowells@redhat.com>, Paulo Alcantara <pc@manguebit.org>, netfs@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, linux-cifs@vger.kernel.org, 
	regressions@lists.linux.dev, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Nikolai,

Sorry, not a kernel dev here :)
Tried to run some repeat tests on my proxmox using the same
`7.4.0-rc5-cifslab` kernel, with and without your patch:

| Result | Unpatched | Patched |
| --- | --- | --- |
| Data written | 4.28 GiB | 4.30 GiB |
| `EFAULT` | Yes | **No** |
| Retry branch triggered | N/A | **36 times** |
| OOM killed | No | Yes |
| Full 10 GiB copy | Failed | Incomplete |

Will try to get more details, but Codex is refusing to do anything,
considers it cyberthreat

On Fri, 18 Dec 2026 at 21:31, Nikolai Dokutovich <ndokutovich@gmail.com> wrote:
>
> netfs_perform_write() faults in the source iov before grabbing the
> destination folio, then copies with copy_folio_from_iter_atomic().  The
> faulted-in pages are not pinned and can be reclaimed again between the
> fault-in and the atomic copy, for example while waiting for the folio or
> under memory pressure.  If that happens, the atomic copy can return zero
> and netfs_perform_write() returns -EFAULT when no bytes were written in
> the syscall, even though the source buffer is valid; retrying the write
> with the same buffer succeeds.
>
> This was reported for CIFS buffered writes under memory-cgroup pressure,
> where the write fails with -EFAULT after several GiB while the mapped
> source buffer remains readable afterwards.  The bug was introduced when
> netfs_perform_write() was added in v6.8 (c38f4e96e605); 9p has used this
> path since then, while CIFS only began routing buffered writes through it
> in v6.10 (3ee1a1fc3981, "cifs: Cut over to using netfslib"), which is when
> the regression appeared.  On the unpatched kernel the same race can also
> end the syscall as a short write.  The failure is reproducible on 9p with
> concurrent reclaim of the source pages: write() returns -EFAULT and a
> retry of the same buffer succeeds, so the same mechanism can explain the
> reported CIFS regression.
>
> Mirror generic_perform_write(): on a zero-byte atomic copy, unlock and
> drop the folio, reduce the chunk size if allowed, fault the source pages
> back in on the next iteration and retry the loop.  Only return -EFAULT
> if the source pages cannot be faulted in.
>
> At the minimum chunk size, retries continue until the source pages stay
> resident or the task is interrupted.  Each retry passes through
> balance_dirty_pages_ratelimited_flags(); when that does not return an
> error, cond_resched() allows the task to reschedule.  Signals are checked
> after acquiring the folio.  A genuinely unreadable source still returns
> -EFAULT at the loop-top prefault when no bytes were written, and partial
> progress is returned as a short write.  On the same base kernel with this
> patch applied, the 9p reproducer completes 2048 MiB without -EFAULT, with
> the invalid-buffer, resident-buffer, fsync and readback controls passing.
>
> Reported-by: Roman Rus <rus.roman@gmail.com>
> Closes: https://lore.kernel.org/regressions/CABJonzZYerAPD02qvdDUh+RJBYeL7ps9M6p+cBRcC_F671auYw@mail.gmail.com/
> Fixes: c38f4e96e605 ("netfs: Provide func to copy data to pagecache for buffered write")
> Cc: stable@vger.kernel.org
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> ---
>
> Roman, could you please test this patch against your original CIFS
> reproducer? I reproduced the same failure mode on 9p, but have not yet
> confirmed the fix with your CIFS workload.
>
>  fs/netfs/buffered_write.c | 16 ++++++++++++++--
>  1 file changed, 14 insertions(+), 2 deletions(-)
>
> diff --git a/fs/netfs/buffered_write.c b/fs/netfs/buffered_write.c
> index 42ca521fcad3..cab03444b9d5 100644
> --- a/fs/netfs/buffered_write.c
> +++ b/fs/netfs/buffered_write.c
> @@ -368,6 +368,20 @@ ssize_t netfs_perform_write(struct kiocb *iocb, struct iov_iter *iter,
>                         break;
>
>                 cond_resched();
> +               continue;
> +
> +copy_failed:
> +               /*
> +                * The source pages can be reclaimed after the fault-in above,
> +                * e.g. under memory pressure, in which case the atomic copy
> +                * above can return zero.  Drop the folio, fault the source back
> +                * in on the next iteration and retry instead of returning
> +                * -EFAULT.
> +                */
> +               folio_unlock(folio);
> +               if (max_chunk > PAGE_SIZE)
> +                       max_chunk /= 2;
> +               goto retry;
>         } while (iov_iter_count(iter));
>
>  out:
> @@ -384,8 +398,6 @@ ssize_t netfs_perform_write(struct kiocb *iocb, struct iov_iter *iter,
>         _leave(" = %zd [%zd]", written, ret);
>         return written ? written : ret;
>
> -copy_failed:
> -       ret = -EFAULT;
>  error_folio_unlock:
>         folio_unlock(folio);
>         folio_put(folio);
> --
> 2.43.0
>
