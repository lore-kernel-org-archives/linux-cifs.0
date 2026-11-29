Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795940445;
	b=XH9bfKZUMBtyFa/Y+s840gKVWoicRQIvAWDu9jUIwaTXBIUy1+HwSOPGzAFN3uIeh4NS
	 R92p20tucoQ6QwedNC2CCulQ7FRjUOnfDSWQFK6iGKX4ap9wppQMGvVZ4XY4+Na43EiZy
	 /6tHpBd5baYbzBhnqDNinu2srVyBAnn4cqaAsTQf0yqW7bMgLytuqSTolVUZRiShGktcT
	 1yrkzDQw1vZESB/WSeYbI3Amx8DEGQU3u0hiAP5w8gN0V3DyQg5dlnzStW1tAKYo2kup0
	 YStBS8hR956WeomnZcFsnf3yz6WVSzL0zrcvjTbMqDGnXJvv9TNCQ4HNsF6QXeKLtPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795940445;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=cHojPb8UUJUC4ajGmMqtqKB5iVuWqvS6DCfGjbztIds=;
	b=zk5+fC4V/2leAZ0hZKD3qTvEx+IJ+/rePMbVVHyXT7e5rBqOXvoMYShsP76L0GigI075
	 qm0yvNyrbfuly0YW955akLjBvPMdgzOUt2apvksC1LawUNTAvHnRBwVDmWuQtM2+ieCzf
	 Sg5I5b4xUJiyROpGB10zvqPprpSaQ2Z07NELrWrgtbr29hFQH0AWcgJmMBwDMw7h4Bzg2
	 uydYTErwqM4xrx4Mp75EqKRpALLeVUgsG771H7V9FsfvU6WAAiCIyhq1wX5Q7NT0QFRiH
	 7GNP4Dj5c0jzSLh2fDgv3+nDzKFQJLXdWn2F69An36W8eL3gO+SH1QuRgqzeeGMoaPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=VAkh+Sz6;
	arc=none smtp.remote-ip=209.85.222.226
Received: from mail-qk1-f226.google.com (mail-qk1-f226.google.com [209.85.222.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA8F3606A325
	for <linux-cifs@vger.kernel.org>; Sun, 29 Nov 2026 08:20:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA8F3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=VAkh+Sz6
Received: by mail-qk1-f226.google.com with SMTP id af79cd13be357-9496317b730so1100130285a.1
        for <linux-cifs@vger.kernel.org>; Sun, 29 Nov 2026 00:20:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795940444; x=1796545244;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:dkim-signature
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cHojPb8UUJUC4ajGmMqtqKB5iVuWqvS6DCfGjbztIds=;
        b=sgtiBr0pRK4CTMULnY+2WSwZD3H7oJLJ+GO2x9CmwWGTM6bMqzzc59M6Utip1gtoRm
         GpMZc/eK0lvuTalMuc0fUbG0egTzPnvUuqjlPZd1t3LslHOMc3ukiADy6n63yJYAc3ZU
         hbVYLM/02JqFIzjgubPWUx5nWvhG8qmIXAhbdJdhUgkJTK6mLmwNnJfL7pIQz+iFyi8X
         OtWTC0P4hq6RK5b1akWiICUjjuDLA2j+1RztF2+3gNqNGnn/3QfmcdLSGy0wCQRDpFhn
         Zb9S/pxrFi3U1B0OCod3HTgLxhJckKpLzcRybQmYRSsnuAxBaV8HlxwJbIV31bNLokUg
         PRjQ==
X-Forwarded-Encrypted: i=1; AL+hErH6wFTomNgBRccod/WfMUrAWsmzpb9JlUKnRILAgJpzEo1P7ZtoGMct2f9c1jGkmZD/zC+qiOSYuT2g@vger.kernel.org
X-Gm-Message-State: APuU4Z+SdywJvCG/4dZfNDYmJXz3pSS5cSnNUjy3ch8bk3SHyKE+LLbU
	sEAeox9G5umetJ1BJ8nXegD1WDur3KpdB89X8DtCFBHD+6zdbfmpki896Dk6FxXzqNcxe3I4yFK
	Vy5yYnRODhBKVURijUyP+Dbgmw4acpMDp7NfTgyyJ4qI8HCLg8ycOGe/FMFRZCNgiTQ/uFcKcBH
	WWtk614ZCUVWRvQ2dNv6+IyUuFBeewn7gUMcqwVrEIP0jCaAQOIHVRzztPHYU4R5zS0KDUeUxC7
	t4qlyJ2iFtf2k9LsYg=
X-Gm-Gg: AZFdTZfREikJw3bFrZfErmlQuW0JFAgl2DdFXV7zP+VDDqRbpMP3JJykmRXWa4P3a3N
	CdaTRyPDZmzIsAYqU0B+A8q0Nzlx8kuxLcU4gdF4SSfz+ZHdEHV7qUA590EZMgVN7n0UxmY7tLe
	wLl/jRuvuVwAe/IgGlDxtIz2eWoNclSKfa1pGR7puUpttSdW3lU2/BfoCb05pL+7woVxSw/vLv8
	A9WRvhSRJWhVnz87SrnuHYIBTWJRpwuymvyWMX5f5Sp0bufXt+E48m9LW7QjUl9Wuy2NC7abR4C
	vlt8SofZnqvSrnWTzJK5r521qgb1DQRC4xDbXlBBodsrFHHVCyIdQa2wirlwGtYJY5lMLjmV34s
	EJ7zAynLbBu2jQS4T/pZqGayo5aX5VPX5M+O5cmuISwZf6PWJtcdG5OLoIFtw9x5IFTBfwHfTmN
	55wo65VfeTFNEAmTiZnFq2Tjdl3M7s7nB+Hb65wg5B
X-Received: by 2002:a05:620a:1725:b0:93e:f931:a886 with SMTP id af79cd13be357-949bab0ee9bmr5578256985a.57.1795940443748;
        Sun, 29 Nov 2026 00:20:43 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id af79cd13be357-949bb379222sm245687585a.11.2026.11.29.00.20.42
        for <linux-cifs@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 29 Nov 2026 00:20:43 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8b69b8c6dd5so8963592b3a.3
        for <linux-cifs@vger.kernel.org>; Sun, 29 Nov 2026 00:20:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1795940442; x=1796545242; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cHojPb8UUJUC4ajGmMqtqKB5iVuWqvS6DCfGjbztIds=;
        b=VAkh+Sz6a0WuiTUDMGdQ7EL/KJXhN56BIRwzlhKDCByWaVR2twIP9BSDpltqJKSgP8
         fi0PoiIhD7F4oTbmjXsKwtfgS+quDEgBeL1CXkfeW7loJwfpPQJMGr0TcHjzcCej6zBE
         mGkV2IFq5Wo/yI8V0iD37ZxBAGouhnBodcans=
X-Forwarded-Encrypted: i=1; AL+hErHtnJW3gX4qgfcPYdiRP+YbJIP/Qg2Fr6/63G7GzL7XU9w/VEOD8WLY1yw4KIsPLZT36/qNUkq9v6rH@vger.kernel.org
X-Received: by 2002:a05:6a00:2d06:b0:878:34d7:697c with SMTP id d2e1a72fcca58-8c87c8602cemr28577352b3a.42.1795940441900;
        Sun, 29 Nov 2026 00:20:41 -0800 (PST)
X-Received: by 2002:a05:6a00:2d06:b0:878:34d7:697c with SMTP id
 d2e1a72fcca58-8c87c8602cemr28577340b3a.42.1795940441499; Sun, 29 Nov 2026
 00:20:41 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261116074849.475815-1-stefan.chulski@broadcom.com>
 <CAKYAXd9KT=1vLYsnRKxmiM6pLJQNACXuodD8wNQzb8S5apiuRQ@mail.gmail.com>
 <CA+Fu+LPL7xqpV_vjjjehedOFtuuBqgZHZTSqJ+FgweUpYo2uBw@mail.gmail.com>
 <CAKYAXd--x9UajLQwzRUwxRZ7PFW5T02xyHdSAnThAo326p_kxw@mail.gmail.com>
 <CA+Fu+LPnXMd9rMtywkZL77XzLq8n+8AiBW2T8Cau10YnVbofiQ@mail.gmail.com>
 <CAKYAXd-xM=gmpjz7g0+n+ZBA4Vb0Sz2i7B89Cs7XdHUY7U6WdA@mail.gmail.com>
 <1840b905-479a-46e3-97a9-b2f40cd50c29@kylinos.cn> <CA+Fu+LNry=dgUdEpULq6vZhnLRdVX39syn4E0Qafia36dHTn8w@mail.gmail.com>
In-Reply-To: <CA+Fu+LNry=dgUdEpULq6vZhnLRdVX39syn4E0Qafia36dHTn8w@mail.gmail.com>
From: Stefan Chulski <stefan.chulski@broadcom.com>
Date: Sun, 29 Nov 2026 10:20:29 +0200
X-Gm-Features: Aa3M54qXMnqx8hJ9rNw-Gdd7yCZuMXyMqbvFHhBvYar6VTC1CitLzXKF1Vnz8qU
Message-ID: <CA+Fu+LO0zw-pnZuBUeYg1eKsNqMVzG+e+HkPdVtFr-11QgTnsA@mail.gmail.com>
Subject: Re: [PATCH RFC v1] ksmbd: add use_unbound_wq module parameter for the
 ksmbd-io workqueue
To: Huiwen He <hehuiwen@kylinos.cn>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Tom Talpey <tom@talpey.com>, ChenXiaoSong <chenxiaosong@chenxiaosong.com>, 
	linux-cifs@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ilya Lifshits <ilya.lifshits@broadcom.com>, 
	Gil Benamar <gil.benamar@broadcom.com>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	bcm-kernel-feedback-list@broadcom.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On Tue, Nov 17, 2026 at 4:57=E2=80=AFPM Stefan Chulski
<stefan.chulski@broadcom.com> wrote:
>
> On Tue, Nov 17, 2026 at 4:40=E2=80=AFPM Huiwen He <hehuiwen@kylinos.cn> w=
rote:
> >
> > Hi Namjae, Stefan,
> >
> > Simply routing WRITE requests to an unbound workqueue is not sufficient=
,
> > as I've observed performance regressions across a number of workloads.
> > I've since developed a more complete approach and will post it soon.
> >
> > Thanks,
> > Huiwen
>
> Sounds good, please cc me on the new patchset when you post it.
> I originally tried to keep my changes as simple as possible, but I
> look forward to seeing your approach.
>
> Regards,
> Stefan

Hi Huiwen,

Any update on this?

Regards, Stefan.
