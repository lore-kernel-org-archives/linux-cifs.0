Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798532710;
	b=Jm36FBvC6sqOQqM+rz/7b90WZTbBXvk/Rr0mJVXjMNp6c2Vkvbuj2YJqicXxN+CV3ay5
	 1oLm29iJgnO3sWrDLTws8D2FX8ktoWsV26l/a6N57/X8RL9JZ9OYFxI3MxkPacCdbLlB1
	 gf18MYat0BnfZOAy1M5r87h82y6djBQVzkpvx3hOLg1fpg+BU2WF01g4RQgngHIBUsxW4
	 U0Ytbp3v9JoFNfHAaBB4dWf24IGTjqxok5Jh1xRe8IGGdqtXGNqzeBRRHxSSGJ9uJEBD6
	 q0w7iSJgtyiyR8l+1lpGJFNQFojCnWuMd44cjwSDQ/WBIQ+Ev3pp1NKm/oB8oFqfHOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798532710;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=h2i/Skrr6jdPjOAo4Ii4KJOo4JLqeVJRDAIfva6jgWM=;
	b=W0GsmymAkLoBJPywRXESRK69coQqDLD3MgX03xOTp3y3UG3DhDGVHYIkneKt7Tvlz2si
	 2DAHTgjfQm4glIK7Mp6yVQNwa/ozRUG80KY78QyOR7nvuprlEZNMOVseFEoGSASLVA+lS
	 AVqjZYfkcLg2JZ+zA0eYrQ9BjF7BSLdUs/SEmj6Km1QgIPYSj1wnhWCQqTfF4BhXmM6H8
	 m4eo7/dpNQEEbmFeEbHs4fqIYBUdX1s4a5lURYlrPs6u0RESfVQ+G1AHMprlsKVCPI1wX
	 yeQLGlI9FhLfnl0Uc7hO50xSOZcA+cdboG5fxHYtkdn7QlCkj6ANgulvnOv8G9J7PUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DMKh417x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0D50606A335
	for <linux-cifs@vger.kernel.org>; Tue, 29 Dec 2026 08:25:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DMKh417x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BE121F000D9
	for <linux-cifs@vger.kernel.org>; Tue, 29 Dec 2026 08:25:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798532710;
	bh=h2i/Skrr6jdPjOAo4Ii4KJOo4JLqeVJRDAIfva6jgWM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=DMKh417xIgxOu3Nc7illFuZ50FYzPpyGV8MJ4hAawy8Wj9gYADt/Ku9Sex25i/AiI
	 MqQIFOFiB0Zhez9Mg3S4V7hROR3krNxl/a9rlTAqz1Up9EoHV7k0NOLXVdkAqUODH/
	 9bWkTwf3xgzbCz+cNUksRBje/z/7/N5fg6x/3JP3Yi5UD+K9jGrv94crtRNQDPCNdl
	 Vk2niesmDDJZOaCzPxY+hI7RSkK1W3Gz26jtLaXH36R60j6QeMaqYJDsIZhmbRg2Us
	 XL59rUYuuAn9TLJJlL5ijAJ0QkNqpvlWaCsqNe5dtpRGqgrxnS9lDbvJfff7ERE9RM
	 0BvLOwBQ83hBg==
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5a82078eb6so2626266b.2
        for <linux-cifs@vger.kernel.org>; Tue, 29 Dec 2026 00:25:10 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFcxegiHImRIAWwN2jD7oaOTJhI7gakd74yshzpKbLGluS58js0ppZvEgr/6d2u+YyWMiG5Lh/8BlrV@vger.kernel.org
X-Gm-Message-State: AB4q+uHi9GN6az5mae2RC+Oy/KbsQeAeybBgtoEpZZgJyjivugNHDsai
	GLtE5Ln49g6u7pbdih0NsOdhFRc1hnDCxGEQpOlmAoLwlBhWRJ2aJPszgb5mxFpU05GsH2/BqvM
	f7CIabms1psH6u7grbzUOtvVdDz62bKs=
X-Received: by 2002:a17:907:1a98:b0:c1c:4a80:30c4 with SMTP id
 a640c23a62f3a-c59ea7f882fmr1241508466b.11.1798532709023; Tue, 29 Dec 2026
 00:25:09 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228175059.1632491-1-slow@samba.org>
In-Reply-To: <20261228175059.1632491-1-slow@samba.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Tue, 29 Dec 2026 17:24:55 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9huZQQVB=6z3o=mV6kh4T6yA5Awqf=0jD_Nh9wYVP+=Q@mail.gmail.com>
X-Gm-Features: Aa3M54oXgjK9PxPGlklslVQeLN2YhR5_HlfrY9-rjncWRL8hQZFrPRA6wmNfth4
Message-ID: <CAKYAXd9huZQQVB=6z3o=mV6kh4T6yA5Awqf=0jD_Nh9wYVP+=Q@mail.gmail.com>
Subject: Re: [PATCH] ksmbd: accept POSIX negotiate contexts longer than 16 bytes
To: Ralph Boehme <slow@samba.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 2:51=E2=80=AFAM Ralph Boehme <slow@samba.org> wrote=
:
>
> Since commit 33bcc30505fb ("ksmbd: validate POSIX negotiate contexts")
> ksmbd fails an SMB2 NEGOTIATE with STATUS_INVALID_PARAMETER if the
> SMB2_POSIX_EXTENSIONS_AVAILABLE context is not exactly 16 bytes long. A
> proposed revision of the SMB3 POSIX extensions adds an optional
> capabilities field after the 16 byte tag, so a client that offers
> capabilities sends a 32 byte context and can no longer connect.
>
> Accept any multiple of 16 bytes, like Samba does, and keep checking the
> tag in the first 16 bytes. ksmbd ignores the extra bytes and answers
> with the 16 byte tag, which tells the client that the server supports
> no capabilities.
>
> Fixes: 33bcc30505fb ("ksmbd: validate POSIX negotiate contexts")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ralph Boehme <slow@samba.org>
> ---
> Hi Namjae,
Hi Ralph,
>
> we'd like to add an optional capabilities field to the SMB3 POSIX
> extensions: 8 bytes of flags plus 8 reserved bytes after the 16 byte
> tag in the POSIX negotiate context. The first flag will allow xattr
> names from namespaces other than "user." on the wire.
>
> Samba and ksmbd before 7.4 accept the longer context and answer with
> just the tag. This patch keeps your validation and only allows the
> extra bytes, so clients don't have to reconnect without capabilities
> when talking to 7.4.
>
> Comments on the capabilities idea are very welcome too.
Applied it to #ksmbd-for-next.
Thanks for the patch!
