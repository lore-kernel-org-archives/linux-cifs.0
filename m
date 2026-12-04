Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387742;
	b=rANyll+3JxSuHN6KK2FzXf0BilRDpYnluSmNzJ6Fp/f0PUBjgDlC/WUOWJ/WDnguQmwf
	 yHPlmsdOlvdfgHDycHsSwCXskMW+VLQwmHLXvh8veApYuQZ73k0+XF5U6Vq1g8AtS7fyw
	 X8Oetj3gG+0PkHkMtvsu/iVXwVqOlpylarv2Kcn63kXJgcta8bO3OvgfwbeokonqgG2dz
	 9LkQN9hV+T4blFQeAc7LdgsTsecsJZ8vmS5Mn8s8lUtzFHNnmSC8hD/1mZQS+dZ/rhOVC
	 EDcm54Ec4X+ZIx2N67P96H7pONWc+OEAm96O+jTUQilU2NPetLtWRxjN8AcNBpRn/7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387742;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SSPEdrliO/cTKpAX5TZgbG5HEg7YR8rCyGu56IlbV6A=;
	b=WgFCp5CLoWjLeDisSAzaQ0PssTCOOhAG0tEZy+s8q4Hg4Ht3f0NHVRsCIjjQYCTTwxe4
	 HA2JiUy3hkLD/FZJHLK9B9BiQrgWkDYPtbOZcC14wjd7Is5dpsVGWB6n8aCiySx2kGTd7
	 MA/3aq21dyJvhpXcH7SMtO9JvUonao0SU0DwflGnrwuhqUbJf9NO7b/ir8rvv/dvxAen8
	 pdfw69+TYsI4PNeiITavjep0dSrBIRbbxNHPJ6IsuS9zCHNzUW7WnMt+yLXu0QjyoTL9+
	 OmWn66d4K9mpyuEciTQkxC+XgpNUfwELOeLOx84V/sQZtKu7aip2GOZsMU+qzNpy+7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FD/h3EIe";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96586606A32C
	for <linux-cifs@vger.kernel.org>; Fri,  4 Dec 2026 12:35:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FD/h3EIe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 642E91F00934
	for <linux-cifs@vger.kernel.org>; Fri,  4 Dec 2026 12:35:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796387742;
	bh=SSPEdrliO/cTKpAX5TZgbG5HEg7YR8rCyGu56IlbV6A=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=FD/h3EIe3TyAF6xMLtrtczwx4cmUPrOWEKmcdC+Czgm0MgfC5MKgeEyyyPTHRGbuY
	 ltb4Ed51Ee+h27V50eR4ZTNS2NnIhi3zAcvJ0+tH2y3We44CmnrrAu4szTPw4pnO0M
	 2GnEemGpviqMjoK0CWPSDw/hSFQ5ddCpVoOEOBYBRMRbbTOug+sM1r5kB65G0M/UGI
	 pGDpwo+IBcI7mzkT5K4GaUJ7EO6r2ALLRaBjN5msd9rTRH93d2evdgFry/oa+/lc8J
	 S8G2DQNhdU5KA1p8SNMTuYX0zYIDaDi9oFBihy+8g2kVnf48dxHEDLn/3E3MjGgzC3
	 kjuiZeJXubxGQ==
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so865204a12.0
        for <linux-cifs@vger.kernel.org>; Fri, 04 Dec 2026 04:35:42 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGn4jGvFnZn3YohEHw/fRPy6zP32UbyjvcgffSGKGtA5l4e7tdktXaKk/1yPqnZtY+J4nRfNVfQhJDV@vger.kernel.org
X-Gm-Message-State: APuU4Z+LPnt/osg4AsUyCD4ufsOteYkUbqAfacOBpHfc9eL5sSNLvTAt
	vSkiPKmzBUSo/2OWAVafa1BSwXkeodUp/KquEFDEuDxfCxPbjwhDaM1/xsOk+HXz1G9knV91Jqn
	vZDLHarkuZTiZ85Lo7MeuICmZqgRnujc=
X-Received: by 2002:a05:6402:4501:b0:6b3:baae:fd29 with SMTP id
 4fb4d7f45d1cf-6bcc1837ac9mr1319531a12.23.1796387741025; Fri, 04 Dec 2026
 04:35:41 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-fix-k2-ksmbd-get-file-ids-bound-v2-1-72f188fdf1cd@tuta.io>
In-Reply-To: <20261203-fix-k2-ksmbd-get-file-ids-bound-v2-1-72f188fdf1cd@tuta.io>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 4 Dec 2026 21:35:27 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9gtHoiF8d0sv9LX1gvZz=4ocsYus7m9wrKoyJpuSa+Jg@mail.gmail.com>
X-Gm-Features: Aa3M54pcwvtb3Bv8TgXKk33KVMPJkOQ37UQvS8PJ8kdGE4Z7M_tvwubwJ2ZNb8M
Message-ID: <CAKYAXd9gtHoiF8d0sv9LX1gvZz=4ocsYus7m9wrKoyJpuSa+Jg@mail.gmail.com>
Subject: Re: [PATCH v2] ksmbd: bound the FileId reads of an unvalidated
 compound request
To: bobmcd@tuta.io
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, Steve French <stfrench@microsoft.com>, 
	Ian Bridges <icb@fastmail.org>, linux-cifs@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 11:12=E2=80=AFPM Yashvardhan Saraf via B4 Relay
<devnull+bobmcd.tuta.io@kernel.org> wrote:
>
> From: Yashvardhan Saraf <bobmcd@tuta.io>
>
> init_chained_smb2_rsp() calls smb2_get_file_ids() on the request that was
> just processed to find the FileId to inherit into the next request of a
> related compound. The function reads the CtlCode of an IOCTL, the
> StructureSize of an oplock break and the 16-byte FileId at a per-command
> offset up to 104 bytes from the start of the SMB2 header, without checkin=
g
> that this many bytes are part of the message.
>
> For a request that went through ksmbd_verify_smb_message() that is
> implied by the size validation. But __process_request() returns
> SERVER_HANDLER_CONTINUE when check_conn_state() fires, before the
> validation, and the compound is then still chained by
> is_chained_smb2_message(), which only checks that the next 64-byte
> header fits. An element that is, say, a QUERY_INFO with a small
> NextCommand is then only guaranteed to contain its 64-byte header, and
> the FileId is read up to 38 bytes past the end of the request buffer
> (a heap or vmalloc object of the PDU size plus one byte). The value is
> only stored in work->compound_fid and never returned to the client, so
> this is an out-of-bounds read, not an information leak, and it needs the
> connection state to change while the compound is being processed.
>
> Pass the length of the current compound element to smb2_get_file_ids()
> and return false when the fields it needs are not inside it. Both
> callers use smb2_current_req_len(), moved above smb2_get_file_ids() for
> this, which takes the length from NextCommand, or from the end of the
> message for the last element. Both callers have already checked that
> NextCommand against the PDU length. Requests that passed validation are
> unaffected, since their fixed size covers the FileId.
>
> This issue was found by manual code review with the help of an AI coding
> assistant (Claude Opus 5.5), which also drafted this patch. It has been
> compile-tested with W=3D1 on x86_64 allmodconfig on top of
> ksmbd-for-next. I have not runtime-tested it myself and no reproducer was
> built: the connection state has to flip inside a window of a few
> microseconds.
>
> Fixes: 318cd7461a7f ("ksmbd: inherit FileIds in related compound requests=
")
> Fixes: 3f67e624e591 ("ksmbd: propagate failed command status in related c=
ompounds")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yashvardhan Saraf <bobmcd@tuta.io>
Applied it to #ksmbd-for-next.
Thanks!
