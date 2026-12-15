Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347091;
	b=o1kk5AoebbHej3cqqBieJRvONo7eyAptBzGBZwK0mDpmILgNdEGT+Jka3591LJXrwsS4
	 ux+Kdql5ZUCzCSXAivO33PJEBJI+yPQLVF8Zsfps6pZqQsfwxI3TV+LM88aKXfQF5FN1D
	 2lvj+lUG+XKbgtkXJTcw2eZj/QLP4VKw1gsZDIt3Ya377DWoIJZRmEX7aRm7gjdqdt9Oy
	 skP2Ldwxm6qwYzuw7vguhi/Hr6rYbFYku9DJBasvpQ0oxMXL1ElTjjCKOdtamkCmRNPuM
	 dodSKXYH+B4OXFk1k5XE0ZRRK3KzBoBDQHVRz++EcuYpUAHym/MGC+/C8UoijPw65Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347091;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=IVmK1vbKcHQ39KBhvqpnH23HMUc0gLZLNONohBa7ggg=;
	b=c0ibdacCs1CqdBpeH9hp7UK2uq7OEK78WASSj4POWM1lHjYf4IxtxE70mUruXJ4mq8Lg
	 FUhLWQsIRcGcLqN2rXZr+IvGsQ1oBG1hj7JkDJeSS1ECMI3UKp89J6xhVc20a7qUsaGR7
	 dCVWuIJSdrHw7Q+fd/80DlIpPSs7PG7Wg4IkeU3MI8/oigYDCpY+YUazDawxrQN1mgdws
	 amHDJrvoQRyanKvVtS+R15rhimLNrHOyD5qITQD9LIXtaSaMvaDKi2cwh7UGy7FcmUP3e
	 xvsnFvUzx+/bH6SamD0hivOQ3NSElCT+xHIKIa6kdiWP4hSAkqkz95IB2G8Ote0N+hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GfNTXZTK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7250C606A31D;
	Tue, 15 Dec 2026 15:04:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GfNTXZTK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECAA71F01564;
	Tue, 15 Dec 2026 15:04:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347091;
	bh=IVmK1vbKcHQ39KBhvqpnH23HMUc0gLZLNONohBa7ggg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=GfNTXZTKq4DU1L4EoUOOhjh8HPUcp7jY+RLu3yp7p0zXD3PvVvdjCP+Ycnr1YxA7e
	 V3fkPHsQsF9ezAIuVGdYduf0MeBjGAOaTqfPVyyfbwXQZXG1h3UEQP0FpG/HfaVuZL
	 O7XTUuuf5str+i8JG2KqAR1aSzYMzMPwjhCaF/D6sqgteimPAzGQ/FUoGb+5280TVE
	 ofZYg9HAqWj4ub/SrW7Kc5YuAjgxpZ7z4/5icXEDMFNyzzxehnMJ8rLrMPOBG7Eavy
	 f7MnhLDYWk+vieSf0LqzYYQRDFwMVYnKzFWrbMN0EN6aJpCzW9fHfGgqynKpDtAhOD
	 ksY4YtsubAsGQ==
Subject: Re: [PATCH net-next 01/15] quic: add frame encoder and decoder base
From: netdev-bot+sashiko@kernel.org
To: lucien.xin@gmail.com
Cc: netdev@vger.kernel.org, quic@lists.linux.dev, davem@davemloft.net,
 kuba@kernel.org, edumazet@kernel.org, pabeni@redhat.com, horms@kernel.org,
 metze@samba.org, mbuhl@openbsd.org, tfanelli@redhat.com, hepengtao@xiaomi.com,
 dreibh@simula.no, jamie.bainbridge@gmail.com, omermetekaya0@gmail.com,
 me@ys.lc, shardul.b@mpiricsoftware.com, hirochachacha@gmail.com,
 cristian.calin@simplekube.ro, marc.blanchet@viagenie.ca, geliang@kernel.org,
 linux-cifs@vger.kernel.org, pc@manguebit.org, linkinjeon@kernel.org,
 tom@talpey.com, henrique.carvalho@suse.com,
 kernel-tls-handshake@lists.linux.dev, cel@kernel.org, jlayton@kernel.org,
 steved@redhat.com, hare@suse.de, aahringo@redhat.com, dhowells@redhat.com,
 matttbe@kernel.org, mail@johnericson.me, xiyou.wangcong@gmail.com,
 alibuda@linux.alibaba.com, jbaron@akamai.com, illiliti@protonmail.com,
 sd@queasysnail.net, marcelo.leitner@gmail.com, daniel@haxx.se,
 andrew.gospodarek@broadcom.com, mef@scarletmail.rutgers.edu, paul@jakma.org,
 kuniyu@google.com, hangbin.liu@linux.dev
Date: Tue, 15 Dec 2026 15:04:48 +0000
Message-ID: <179734708851.3136.5158445823354549985@kernel.org>
In-Reply-To: <ef047a55f90e2ba56bed55a698747278db4a6587.1797120240.git.lucien.xin@gmail.com>
References: <ef047a55f90e2ba56bed55a698747278db4a6587.1797120240.git.lucien.xin@gmail.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The comment on `struct quic_frame::level` in net/quic/frame.h
  says the field is a "Packet number space: Initial, Handshake, or App".
- [Low] quic_init() in net/quic/protocol.c creates quic_frame_cachep with
  `SLAB_HWCACHE_ALIGN | SLAB_ACCOUNT`, so memcg_slab_post_alloc_hook()…

--

quic: add frame encoder and decoder base

This patch adds struct quic_frame and struct quic_frame_ops, a per-type
table of create/process/ack callbacks with level and attribute flags, and
the quic_frame_create(), quic_frame_process() and quic_frame_ack() hooks.
Frame lifetime is managed with quic_frame_get(), quic_frame_put() and
quic_frame_alloc(). Frames come from a new quic_frame_cachep kmem_cache.

> diff --git a/net/quic/frame.h b/net/quic/frame.h
> new file mode 100644
> index 0000000000000..ed1ebe7ce77f3
> --- /dev/null
> +++ b/net/quic/frame.h

[ ... ]

> +struct quic_frame {
> +	union {
> +		struct quic_frame_frag *flist; /* TX: list of data fragments */
> +		struct sk_buff *skb;           /* RX: skb with raw frame data */
> +	};

[ ... ]

> +	refcount_t refcnt;
> +	union {
> +		u16 read_offset; /* READ: offset already read in frame data */
> +		u16 errcode;     /* RX: error code set in frame processing */
> +		u16 padding;     /* TX: padding bytes to append after frame */
> +	};
> +	u8  level;   /* Packet number space: Initial, Handshake, or App */
                     ^^^^

[Severity: Low]
Is this comment accurate for the RX side? quic_frame_process() reads
frame->level and passes it to quic_frame_level_valid():

    return !!(quic_frame_ops[type].frame_attr & BIT(level));

The attribute table uses QUIC_A_0 = BIT(QUIC_CRYPTO_EARLY) to reject frames
that are not allowed in 0-RTT (ACK, CRYPTO, NEW_TOKEN, RETIRE_CONNECTION_ID,
PATH_RESPONSE, HANDSHAKE_DONE). That check only works if the field holds an
encryption level, and EARLY is a fourth value with no packet number space
of its own.

Later in the series the RX path sets frame.level = cb->level, and that can
be QUIC_CRYPTO_EARLY. TX frames, on the other hand, store the packet number
space. Stream frames get level 0 even in 0-RTT, and packet.c compares:

    frame->level != (packet->level % QUIC_CRYPTO_EARLY)

The final code in the series works. But suppose someone follows this comment
and stores the packet number space on RX. Then 0-RTT frames would be checked
as App, and the RFC 9000 section 12.5 PROTOCOL_VIOLATION check for 0-RTT
would quietly stop working.

Could the comment describe both the TX and the RX meaning of this field?

> +	u8  type;    /* Frame type identifier */
> +	u16 bytes;   /* Number of user data bytes */
> +	u16 dlen;    /* Length of the data buffer */
> +	u16 len;     /* Total frame length including appended fragments */

[ ... ]

> diff --git a/net/quic/protocol.c b/net/quic/protocol.c
> index 0d600e688f6c2..3b4c30b43e36c 100644
> --- a/net/quic/protocol.c
> +++ b/net/quic/protocol.c

[ ... ]

> @@ -338,6 +339,12 @@ static __init int quic_init(void)
>  	sysctl_quic_wmem[1] = 16 * 1024;
>  	sysctl_quic_wmem[2] = max(64 * 1024, max_share);
>  
> +	quic_frame_cachep =
> +		kmem_cache_create("quic_frame", sizeof(struct quic_frame),
> +				  0, SLAB_HWCACHE_ALIGN | SLAB_ACCOUNT, NULL);
                                                            ^^^^^^^^^^^^

[Severity: Low]
Is SLAB_ACCOUNT intended here? With it, memcg_slab_post_alloc_hook()
charges every struct quic_frame to the allocating task's memcg.

quic_frame_size() in net/quic/frame.h also counts the frame header in
socket accounting:

    return frame->bytes + sizeof(*frame);

Later patches pass that value to sk_mem_charge() through
quic_outq_data_wcharge() and quic_inq_data_rcharge(), and sk_mem_charge()
also charges sk->sk_memcg.

For frames that carry user bytes or a stream FIN, is the header then counted
twice in memcg on the sendmsg path, once as slab and once as socket memory?

The data buffer in quic_frame_alloc(), in contrast, is allocated without
__GFP_ACCOUNT:

    frame->data = kmalloc(size, gfp);

so it never gets a slab charge.

The slab charge also depends on context. TX frames allocated in sendmsg are
charged to the sender's memcg. RX frames allocated in softirq or on the
quic_wq kworker get no slab charge.

TCP skbs and SCTP chunks charge per-packet metadata only through socket
accounting. Would dropping SLAB_ACCOUNT and relying on socket accounting
make this consistent?

> +	if (!quic_frame_cachep)
> +		goto err;
> +
>  	err = percpu_counter_init(&quic_sockets_allocated, 0, GFP_KERNEL);
>  	if (err)
>  		goto err_percpu_counter;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797120240.git.lucien.xin%40gmail.com
