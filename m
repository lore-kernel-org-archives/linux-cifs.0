Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797898008;
	b=jaWeV5hnxf10IPmxq+Iot9MXc3bSuDpcm4Fj3sSRS3Z2+fBAXNH/kwhi4KWBXabA84F1
	 V0k/QjdhOJ1Jm6OFoYvFK09w7ACTJxlz+CsSgUQRIAuWQh9bGJ4TNX2tQvDLdb70kzDb2
	 hBK1tEX1DRPdP0/mTGdN5whAyiJL232rO2MH+w/dV+ILql+HNdFhdELFElMHCaEcZU+ZL
	 NxXgWBbR1+9UHZRhh5wBDXqUb+ha9I/b27sznGvgf/80GPnNMtLoDYJo7FBa/GAuMO28L
	 V1J97OBGdG/2FxPPy8JNcIkIUhmgHun9Adm2uUuze8cziHEAAUs5W+WRiD7WlZltLoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797898008;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bSHt6quv5LBz7ovBfQsNezcG0AZX0HWEi8KB+rccqlc=;
	b=e7fo9RYlVKDphRDSv784mThAsidKjXFEhp5UPlu8yQMkNZJsaWKXmSuF+J19lBBR9hjt
	 PSPwJbsIqvLJkfWZVPtWAPM2g36ZcX0Ou11DLSpI+ey1V1ne2MTKAQSGyFRPr8KGEJIHk
	 B1ZKmrv2H7kUU+CvmwCrTf7acr6pWz1dFfFvSMdol+sPqeA8g0CpUid41Yt/Fw3651OLQ
	 IUxMkWxf1Q82SJTl3FAyi0ssewD9VyJZUWa2fLNVUkzFelTvX7jcNH14bfbLEtJj6ZHMa
	 fu00cKot4sQFkCOCQrRSpgRYBzJGk4sR4aEl9yMipta3srA7WL9S7fYzHgwJHJidfPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X+IZOFYs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29BE9606A31A
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 00:06:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X+IZOFYs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2C871F000DE
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 00:06:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797898007;
	bh=bSHt6quv5LBz7ovBfQsNezcG0AZX0HWEi8KB+rccqlc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=X+IZOFYsaZDjPEAW09WXpHM9tpP2BEJNlQapuDwGYAXn8t//udTFUBsc1y478V7yY
	 hA/ipEtpAYSmL1IUwSnxC1HhRRlJAop9E+ONau8wFddirb4UWoxAbgC8SPs0umsgL3
	 bKiQCRmydiV0iqkrcq1JrrdcsxexLMR8i3mJ0xLGMeLy3SddyT7+VmKF1geTp9NXuP
	 rrYnZYIj31THrnao3FIVUwa8wtkwZBLg4vxbskFemUsDi3WUH2Q8xQ0ui60cVo2Phd
	 Eg4odeOgKt0PcxSw/7ehGoYR3jGunnCEX36rV8MHR8OLl+iTS2clCKxmpn3USIEQs3
	 VYFK6qB+H0aGg==
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c526cd606f0so45890166b.3
        for <linux-cifs@vger.kernel.org>; Mon, 21 Dec 2026 16:06:47 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFXxrUJiHkLLlDkrsNGqTUyHOqbolgMDOL8Ggsi/b6Si0etfGTeqs8q45ocikZ/QeF1VnJV9FmTkLK4@vger.kernel.org
X-Gm-Message-State: AB4q+uFPcGof1WkTA80heYEevwVGLAhQ23c7g73e/MSFcXemGCx9R7E4
	gcO7IGOiDyTiNmJU0UVkp1aZdSNt/Te/AMwY8x72SB5FANF6fXcmoZcFvaUNAJVv2t5TuBm3YoL
	TbsxEFs9sk0vug3/iQ/gbzlcVMQCgkgI=
X-Received: by 2002:a17:907:b420:b0:c59:920f:a120 with SMTP id
 a640c23a62f3a-c59ea807dffmr6135566b.18.1797898006313; Mon, 21 Dec 2026
 16:06:46 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219174946.708051-1-chenxiaosong@chenxiaosong.com>
In-Reply-To: <20261219174946.708051-1-chenxiaosong@chenxiaosong.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Tue, 22 Dec 2026 09:06:32 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9pqXE_4BtVNo4DrsjHBeXo4A=qx0Ow2+4DDJy48CyKYQ@mail.gmail.com>
X-Gm-Features: Aa3M54rkkFsF9-A3ra_I7lq0m24vnWfKWWHT2WkWEgNF1Zg63122mNRKcXMaRts
Message-ID: <CAKYAXd9pqXE_4BtVNo4DrsjHBeXo4A=qx0Ow2+4DDJy48CyKYQ@mail.gmail.com>
Subject: Re: [RFC PATCH] smb/server: match literal suffixes directly in
 directory searches
To: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Cc: tom@talpey.com, senozhatsky@chromium.org, metze@samba.org, 
	linux-cifs@vger.kernel.org, ChenXiaoSong <chenxiaosong@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 2:50=E2=80=AFAM ChenXiaoSong
<chenxiaosong@chenxiaosong.com> wrote:
>
> From: ChenXiaoSong <chenxiaosong@kylinos.cn>
>
> For patterns like "*.pdf", only the end of each file name can match.
> Compare the suffix directly to avoid scanning the whole name.
>
> Across 88 pairs of runs, full directory scans with "*" showed no
> repeatable slowdown.
>
> Key Test Steps:
>
>   # Server (ksmbd exports /tmp/s_test as "test")
>   # Use tmpfs or a warm ext4 directory on a RAM-backed loop device.
>   python: d =3D Path("/tmp/s_test/dir-bench")
>           d.mkdir()
>           for i in range(20000):
>               ext =3D ("jpg", "csv", "xlsx", "txt")[i % 4]
>               if i % 100 =3D=3D 0:
>                   ext =3D "PDF" if i % 200 else "pdf"
>               name =3D f"project-{i%47:02d}-2026-12-{1+i%28:02d}-"
>               (d / f"{name}report-revision-{i:06d}.{ext}").touch()
>
>   # Client (libsmb2, one connection per batch)
>   # Each scan opens dir-bench, queries until NO_MORE_FILES and closes.
>   C program: smb2_set_version(ctx, SMB2_VERSION_0311);
>              smb2_connect_share(ctx, server, "test", "root");
>              o.name =3D "dir-bench";
>              o.create_options =3D SMB2_FILE_DIRECTORY_FILE;
>              o.desired_access =3D SMB2_GENERIC_READ;
>              o.create_disposition =3D SMB2_FILE_OPEN;
>              wait_for(smb2_cmd_create_async(ctx, &o, result,
>                                             (void *)OPEN));
>              q.file_information_class =3D
>                      SMB2_FILE_ID_FULL_DIRECTORY_INFORMATION;
>              q.name =3D pattern;  /* "*" or "*.pdf" */
>              q.output_buffer_length =3D 65536;
>              memcpy(q.file_id, fid, sizeof(fid));
>              wait_for(smb2_cmd_query_directory_async(ctx, &q,
>                                                      result,
>                                                      (void *)QUERY));
>              memcpy(c.file_id, fid, sizeof(fid));
>              wait_for(smb2_cmd_close_async(ctx, &c, result,
>                                            (void *)CLOSE));
>
> Test Results (two 4-vCPU VMs):
>
>   Mode        Pattern Pairs Scans Before (scans/s) After (scans/s) Gain
>   tmpfs       *.pdf   8     250   163.85           236.89          +44.58=
%
>   ext4        *.pdf   8     250   159.40           216.71          +35.95=
%
>
> Signed-off-by: ChenXiaoSong <chenxiaosong@kylinos.cn>
Applied it to #ksmbd-for-next.
Thanks!
