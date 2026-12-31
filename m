Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798676312;
	b=gyPnNxht4GGd+UPyIfA/y8bf3LXUedRj0LzcdOf2JIl2eOZcWqZd0XUvbIhPGvlRLF8G
	 lQ1hjUHteOUmNwr7IdnMjMJzc6UomF1PQXMWcsYnXcNiwQAlIYsTAbMwyrrDoZ+1TpIs3
	 MjR0gqEyoIwrX1mbzH7dirmxPVTMQO0SzmgUx+JnH8+msc4I9yNf/dOeS4ZF3Ac5OeMhC
	 G8D1No4JKzJS46Fu3gO81Q+e0Fcr5XgKj+0vAd2grwDcHsayUhjiFZ8erjHwFwduh75XA
	 ssqp0CXAgqlL4AqWD+iFgP2YzPcP5IIk8F+Vkzy5xGOZgip0Bwq4Aygs2kX2zYVByKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798676312;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6cAnYN4GvJ3RhsFj3AgTOWMqg3wfNyfEekjoSmeQV4Q=;
	b=ZFJxSMXeo307/P6hqqQPuKQnuceno/MTd4nZc1wTlCKl3Kje8hlpm0qhr/t+hO7n3m64
	 7hoKeai88FlcO530G+aATOQAU4pkAVBN8VLGhQfBfURcQJDbYg2gpxTZbaxHzt0EUpAAQ
	 fHLoWakm+IDC9zMlBX8EpPoXWCPE/SJH3CYdDiBGbGB62CziAJdmA/PnLCenHqJhfEWht
	 ANBQqx405gQUpvrFcom2YOhB0/RO6tljjm+14/kIlUiU7K/NtIo44HyuPZ0aH2Be7ZMyL
	 eTnDeYCPg0qst90oV5WSQIL6yiDqXu8+wusD5iQhpHo+LCzTz7PHDDxSD8Elipjdupw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mJtFaN/l";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3811E606A31F
	for <linux-cifs@vger.kernel.org>; Thu, 31 Dec 2026 00:18:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mJtFaN/l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C998E1F000DA
	for <linux-cifs@vger.kernel.org>; Thu, 31 Dec 2026 00:18:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798676311;
	bh=6cAnYN4GvJ3RhsFj3AgTOWMqg3wfNyfEekjoSmeQV4Q=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=mJtFaN/lUthd/8+5auSFvJryfdc7ZSWcM8hgDArnEQa+gYmaNJSSFNXhWeLsedKhv
	 1xO2jn4VlSXLpbxzfqNrI/uFQhoA75JoqfZfUX2gS5/zMkPXeuqVJJaZ0qdQ4JuI7n
	 o2xnT8wKUHyMBJEs2CThCH0DE8eK3dr8QPEMIzuym+AvU9AMNVEwu++DtSNUaGCU6X
	 KODKR4ne9/NtsiIy/KCQNL4+nRKsLERXykbD8Zw1+Qu7qhYnz8xjkNfmHLLWnCr1cH
	 PsvkXMa06BUo0clXbVNM6x165ZGBrPIsYYvFH0HYwR1z7Xf3NJyCUtoiz464uMYdPi
	 Zj9y2rjpKWtaw==
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5a4df40fd7so501500566b.0
        for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 16:18:31 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFSBj/PppXcft3ge8zg6m65F8nHtxSvZmnvsUsgmOAahKzExvLhRsL4tizKJ42O0Mx0c0pPYNPg9TFO@vger.kernel.org
X-Gm-Message-State: AB4q+uFTXtOgvZBkQDO01FdIgVADxHKTCwpHBUFLdWSQcexk/nctALnE
	htcs8VCuE6feKKYxihz5Z7+/nxZYdMPcAqQdM2PdGPvuWdK8y4mW5DBoWvXnpC5TvD8eLEJsG9q
	+B82pmIy7zEji/Y7ApBLkE3lEa3Lq/D0=
X-Received: by 2002:a17:907:60ce:b0:c56:4e60:6165 with SMTP id
 a640c23a62f3a-c59ea5fd53bmr1356088566b.1.1798676310545; Wed, 30 Dec 2026
 16:18:30 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230162517.777920-1-icb@fastmail.org>
In-Reply-To: <20261230162517.777920-1-icb@fastmail.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Thu, 31 Dec 2026 09:18:17 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8otTgX4fE=Pfz_gBcN8GU_oJzkuZvPT6t7NwLN0esk+Q@mail.gmail.com>
X-Gm-Features: Aa3M54qElsI6zrQOMiadm2rGZOKZnJzbsoN_OYezuWkAFbG3YG66oYmnIq9j5NQ
Message-ID: <CAKYAXd8otTgX4fE=Pfz_gBcN8GU_oJzkuZvPT6t7NwLN0esk+Q@mail.gmail.com>
Subject: Re: [PATCH] ksmbd: do not open a directory with O_PATH if the client
 can write
To: Ian Bridges <icb@fastmail.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 31, 2026 at 1:25=E2=80=AFAM Ian Bridges <icb@fastmail.org> wrot=
e:
>
> smb2_create_open_flags() uses O_PATH if the client only asks for
> FILE_READ_ATTRIBUTES. For a directory, the function first removes the
> write rights from the request. A client that asks for FILE_WRITE_DATA and
> FILE_READ_ATTRIBUTES then gets an O_PATH file, too. Such a file cannot be
> synced, and SMB2_FLUSH on the directory or on one of its named streams
> fails.
>
> Check for this before the write rights are removed. The directory is then
> opened with O_RDONLY. That lets no one in who was refused before, because
> smb2_open() already checks for read permission in this case.
>
> Fixes: e2e33caa5dc2 ("ksmbd: discard write access to the directory open")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ian Bridges <icb@fastmail.org>
Applied it to #ksmbd-for-next.
Thanks!
