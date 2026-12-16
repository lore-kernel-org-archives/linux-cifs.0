Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797434628;
	b=C9qpOLnDsEFrE8hBcoelaGiejNYqZnjdDA/77eAZDoED9r2cZmdB+LK3m9DrAh+gufHN
	 KaLD1/MTdMuz6ro4Bkg+1edFbPlrxuiWB/x0+HBEEtjFn+nIIXG1Q93wycf+gQO2p6fPK
	 +WlQkSSczEPnFQVSJ6arRNSkZpfzAvgbEjb4CBF0NqAmZh0e8oOyn9s8i4HAhhJpRfva4
	 rhN+Nxa/EM4lbYaqN4TqFcloak0s8Xu7RBe4vj24HinXIU+1rte5xDPYw42iwb9GC6vXu
	 YbjHGSieqYi0uvhIKqYJRsPXbbQSG4TgkiMvJ8i4nCzWyh1XJqPgdPjI9DGz05tJlag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434628;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=FeYqD+8aSEW1eJEfQWFBmgefTsS084vwrhJs8D0RqRY=;
	b=JoCDSGdH0axskinpgdO0YAjWQRJMO+8YCLYB5a4/Aog/O9KcZ5b0tFeRgfVw1a29w6Fq
	 edg83HUkrHXb7pXMPSX5jfF2WLwdsL1UTJJMff9+Wdk9qBrp31M8aNLDPAPWSc1VPA/2x
	 OJStltAjRTfaPjvjXBI4dNDJCK3bSUFAEfXM22Cu/hoM6u7cKDNkQGzUAtm1+3s037LUS
	 Xv2Z90/RFiXqinYvbwftrgp9+uedK4kLhcH9mONTJ8y7Axy3kqop2He2bfcnwgRXGG2v2
	 nQCT4TsaEHhMMLBdngGZRwZGmSx1fGLrW7imLsVJPmiqxLB4oXMZHVNDpYvmKNnXkOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G635IXis;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.179
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1929606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 15:23:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1929606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G635IXis
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5f02470d653so645391e0c.3
        for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 07:23:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797434626; cv=none;
        d=google.com; s=arc-20260327;
        b=sJVvfTs/zpFsgJBDHb+iY2m9WG5XKeGqbGYulMNALrdvc7492UXiUugHNfUPytbWSK
         GrhX8JPegdoKgD6G5XgxjY/fY8NPNonAHmiiu/bWpBi81YPgagP7rWsYd025tX0JR0bT
         UR0+2nDHlF3MT1MKKxGB0tsiuKpwnVqj77DgiVDe0FDDC5cSV/J9/uXYOGBypvQXPB3W
         liMSzXOu9/x2WDSFxU6uxhOYZs+K1kkUb+72lQfikOv6STh8vnEg/x16uEehI5LuMDfk
         nzbYGi3LIyIzeOOOnAc1HqbraiO97EKh6SyDbhVyT9wFMtmiN8ojRnc1EVplw12jL0SR
         JCGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FeYqD+8aSEW1eJEfQWFBmgefTsS084vwrhJs8D0RqRY=;
        fh=XYi8ZUvkpmIv/9/jwMdrk/WLWuyNHZ2Q/nLvuZtWlMo=;
        b=T6MRZhg3sX4O3Oo9w01op/euIK8EgE7gb9dDnIupYScbIE/waXfjS3IAGFP0D1Ket5
         29HYXHZMtYkM8VhuD/QD+BlsQXe0oLHcqExxms91U9AiODbkof8wRk5daOhfwsa21JUl
         nH+dFBFGO5xRwNhV+M1BteZ5PlKIwULOIsq3ekpnCFj9VQvQ6iTCzVXXvXk2zUxx3Tkw
         R9qnQw5ne/rgoC7bIJUGE0PClOl/l0DZBr+CHa4RrtEL9UuNy3fa6VQyAYHQaTF8l2tr
         ZGvte5UiP48SgKqIXz7gxiM5d98EuIk/kvY4jpgDcARf09k9PDz9T4JXDN7JzLHmn9CD
         48Sg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797434626; x=1798039426; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FeYqD+8aSEW1eJEfQWFBmgefTsS084vwrhJs8D0RqRY=;
        b=G635IXis+f+l4P/u7XUz13SrzxzPEBPS7Q6B8PdBAU45KDEntm7Pcscau0OWB5uZey
         ZihdHfosxcR8TiM1Eip29TNfwk47Egv4R78Xlt3PSn5ZwnY9IJ/b7wdN3XGrRO5bc6+H
         XiVvrowQ3dENKnJFRr/2LhaF4LYFHNNmzjn7wAWmRdOg4lieZwboPT2X7k14BFZr5WC2
         bVkd+hYJAY+d/a6QpDI3+jURaogJeXL1cTvrROhs7dnTjZnSMnvQMPA4nPl1I6C0k8UH
         dB+AYwZM8YEEmmyYoz5QUIuX0c+0xxnESyF51WtOawY41W1gMmrxqoX751F6rPMg6ZnG
         5dHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434626; x=1798039426;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FeYqD+8aSEW1eJEfQWFBmgefTsS084vwrhJs8D0RqRY=;
        b=1B74LgbYwJPYNwoFKAZEviDwPO9Pf5d5WO73RWBB11Gm8+gDy8ZaqNZyIss89/0l+B
         2IR15//8jLucXaKfcJCq/4odmdSVuDadCPaTDzzgqeNsYDh7qyv5ygB2VTc+4P5nahc7
         xlrdrCDt7kh2twO4qDtQwIvZ7xwJacZFOYRKG9sw+9pJyw9vsLoFZCeF9RzUcDHTb7wk
         Uklq5yT6vhGGqJHpw3JSMBl3BYL7bH3qy6lBOQcbgwWpVAt3r20gzu0J0O/rXbC4XBrq
         lHo/lfiqHtQuZGC/wTiUgBgqu/32aZ1UiSJuXLr04E+LHh9q2+Vc+/gEVVS+ZBmCHhQy
         RIjw==
X-Gm-Message-State: AB4q+uHfaS59ML8fnpdbTMC5QsK2UFVId9HyuH3oHDz9tHmk/y+wpS7C
	PtLeqswEEPJgsPcrvaR+SsQ0y+nRXHBt/vteTdy/EMhmK5DINzR3n9FsPtSFqpWPKUMI3hQ8zqI
	S5c/au2AfsJIWuSNipq01rJLEO54nLhA=
X-Gm-Gg: AZFdTZda0MLc8T9Wa1cKXPnJyVpXJvgbXeFl/fuG6io3UpRDjQekgyiQbA2PDzFqYM0
	QAATDIZTQmO5rxFiGXGAdmTYL8PJKOmhjmxaGqHnD8DvG0LPWsoBxJ3Si6koXWWrrosCaqTlF7U
	E0tEZusaA9OiNyJ6VWuPDoAE1GR0+Nmer6Yigq/AxgVTESQxkQT4mrZ5JETPsasdNNbTC16WxDA
	ezzeCwzRXi3ncv8/K5N4DUMpG3zdbXxuUWldnK/xOHaTr86zRqm8Pq+Kq1cWoQ3tO6zV+odJVPL
	XTSKFgX50vaH0zCTjwF4X15nxXGrvZrQj21CV+th98vDeMrC1KaVOQwRwHsaJ4xDKPrOc7qWz9Z
	DgYom2PeS+pO5XLX9I9cHrpqT4WxsN1OJn5VUjhqIZJ5ZjPYevmZUKQUNks7gUvxpfknApihuEA
	RqctrSYOEKP9lF
X-Received: by 2002:a05:6122:4f93:b0:5f0:ef8:8a79 with SMTP id
 71dfb90a1353d-5f1adabb932mr901035e0c.0.1797434626377; Wed, 16 Dec 2026
 07:23:46 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216131126.53330-1-linkinjeon@kernel.org>
In-Reply-To: <20261216131126.53330-1-linkinjeon@kernel.org>
From: mixalhs <mike.michalo@gmail.com>
Date: Wed, 16 Dec 2026 16:23:34 +0100
X-Gm-Features: Aa3M54pttGZ8u0Nlc4_TBUZB7fIyO5rBmkAfAqPZZtoi_7-oWyu3NwJnTapzKu8
Message-ID: <CAO+rqLhvBucqYUb+aBMAt8A=SoOex7Y-n0hC18nFzTWpMtaSWA@mail.gmail.com>
Subject: Re: [PATCH] ksmbd: statically initialize ipc_timer_work
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: linux-cifs@vger.kernel.org, senozhatsky@chromium.org, tom@talpey.com, 
	atteh.mailbox@gmail.com, chenxiaosong@chenxiaosong.com, 
	chenxiaosong@kylinos.cn, icb@fastmail.org, wangzhaolong633@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Namjae!

I reproduced this on ksmbd-for-next 1779a66b47d8 (KASAN and lockdep
build) by loading and unloading ksmbd 200 times while two loops wrote
"hard" to kill_server. Without the patch I got 15 warnings at
__flush_work(), from kill_server_store() -> ksmbd_ipc_soft_reset() ->
cancel_delayed_work_sync(). With the patch there were none, over about
6500 kill commands. It also builds with W=3D1 without warnings.

Tested-by: Michail Andreas Michalopoulos <mike.michalo@gmail.com>

Best,
Michalis

On Wed, Dec 16, 2026 at 2:11=E2=80=AFPM Namjae Jeon <linkinjeon@kernel.org>=
 wrote:
>
> ksmbd_server_init() registers the ksmbd-control class before calling
> ksmbd_ipc_init(). Write of "hard" to the kill_server attribute can
> therefore reach ksmbd_ipc_soft_reset() before ipc_timer_work has been
> initialized. Calling cancel_delayed_work_sync() on it then triggers
> a warning in __flush_work() because the work function is NULL.
>
> Use DECLARE_DELAYED_WORK() to initialize ipc_timer_work before the
> kill_server attribute becomes visible.
>
> Fixes: 0626e6641f6b ("cifsd: add server handler for central processing an=
d tranport layers")
> Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
> ---
>  fs/smb/server/transport_ipc.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/fs/smb/server/transport_ipc.c b/fs/smb/server/transport_ipc.=
c
> index f2335145edaf..aac93cd8158f 100644
> --- a/fs/smb/server/transport_ipc.c
> +++ b/fs/smb/server/transport_ipc.c
> @@ -69,7 +69,8 @@ struct ipc_msg_table_entry {
>         unsigned int            msg_sz;
>  };
>
> -static struct delayed_work ipc_timer_work;
> +static void ipc_timer_heartbeat(struct work_struct *work);
> +static DECLARE_DELAYED_WORK(ipc_timer_work, ipc_timer_heartbeat);
>
>  static int handle_startup_event(struct sk_buff *skb, struct genl_info *i=
nfo);
>  static int handle_unsupported_event(struct sk_buff *skb, struct genl_inf=
o *info);
> @@ -1056,7 +1057,6 @@ int ksmbd_ipc_init(void)
>         int ret =3D 0;
>
>         ksmbd_nl_init_fixup();
> -       INIT_DELAYED_WORK(&ipc_timer_work, ipc_timer_heartbeat);
>
>         ret =3D genl_register_family(&ksmbd_genl_family);
>         if (ret) {
> --
> 2.25.1
>
