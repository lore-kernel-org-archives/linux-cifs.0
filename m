Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797350480;
	b=JZdq35hvuTRmteDhxyBGyOgnR/50eC4enIxQis/QmNNRjsnd5x9FaMbBTAsbQvYFM66l
	 3NgY4h6OEON7X7u8ouEoHHgcYjt1n0erzLrvenb8KtKnHdg3uxeRPLIkq9hgoCtPE00T6
	 VHj4mDHFFYtTmSbXNPN53BNRJR8POOmQO7vKa9ZS5gLlly3aigjjJFfiK+a/rlXmHQm2q
	 WEhL0GlEBR1Qp8s9KeTSCd37G26Q6sI0rju+O694pIxDY5QH7cDF26Or+eLWUYEOBvhor
	 nUU8mKrpWvLq9W3LZR7Xv4GyDhApz3peeCCtAoDRm6ja5vDygk+ZvKetg/xW9dy6+6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/Q9IXDMlD93DImGWtjbVAXAoZwr9/nw88PRnCdecX+8=;
	b=WR+UKkjBmclrReQLzJMWFiDhUnBjkPB49GcMDaOoRkYIxSyC6BBKkt/em/tK0VVRp9wM
	 WU476kBqNGwpARmFMcKLnKxqMrxj2MHB/UJUEl42QlXMABXyhX/tzZsIjk7vkNfuVPUa2
	 Gxv9tfYiRNPoS3mToqmkhi/iY9Hsb59bO6VNebRqxCw1EJNYtaCDNJNQps7CECAMJ/x//
	 Ae4xAnKTck1Ny0ZFCwPzifrBBEdwZNNbH0eZis9tnR/jtUijUma5aVeQmbxQp4CGv/sxR
	 8fX3W98Y0lLcG1PSD13Gwuv5D7/k6GAHejemtR4Ahht6yojdx+34F4WUON3vQef7Xvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DMdFUTWj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AF55606A31F
	for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 16:01:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AF55606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DMdFUTWj
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e1e3569cf9so423887b3a.1
        for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 08:01:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797350478; cv=none;
        d=google.com; s=arc-20260327;
        b=UyMtrpWmQc8P8I95GLP7deBFrdwkyvLZLhL+6Dh9dNoY5ObcKq1i+2Wpk9FedBnyN0
         UE3fhuSivuiPYqECCLo+YyUBE7t/5Np0FwzFjuXyZZJX+A9Cn/2ouCdrUoCEyJWVFrUO
         9CcDhxLcv3u3s03iviP1iogtugEEnxu+V4AUa7XM+0JSRPn7iaRgMbqhlYyHOPZpo692
         4W8lzxxJ1dHPvk3ekWBG0L6OQ/p1oVijBVLvzpa3clbtJ7XXRLg7eOFSRQCFu58E3KJs
         /fC0pQ9kPRJYEcLIYRgyxSzi9GhmIykNKgW2hQfnmE+B+pN9cqTWXd9XS/ic9Cw0GazB
         ojmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/Q9IXDMlD93DImGWtjbVAXAoZwr9/nw88PRnCdecX+8=;
        fh=ide4IilCPHkN7W2ANMh2PRuHqnxw7X2PsVk68LsuUgs=;
        b=OIs56tZcRqpIIAy7AeAsv/tuguEZ3PNik5zl5lJMOaUlT9nGpExr8b4vaiZPtH/FK4
         lA5xUl6F3dCgHjdjhIPxw+ifhJwrwN8Liq6jrb5gdsKxCrhzELn5JJ/hHLp4R/hRu58w
         QpuwlOjRw4kSyeqKG6cvNloL3hHsax3qom38H9rbR9FzuFF0L0iNnXWXvuokmhpu8LBL
         Sm/xqtZk791MAX2qbVoW9zqL0524a2chj9JOVji19qvFjD1+bpLyWwfyjP+dfGAex19Z
         /nwop5kLbpHiOkH6vYq2eweDp/fOeCQd+tqBEnJQ88vg9kfSfe+YIxsgz/x1fRxMEme4
         oOiQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797350477; x=1797955277; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/Q9IXDMlD93DImGWtjbVAXAoZwr9/nw88PRnCdecX+8=;
        b=DMdFUTWj63NJkTlxYcaG+stH+T7j6PwuLnIZS6SV2j6fvH5VbqstGWN3R2hgQEa3/f
         G6SMVlHCOphW/lJvC8U5ODpgL/MCy7xWEvCKgfXfv2tsANc94OKKL1TKS7kZAvilCWmP
         ZunBGx1Qm+QKiq49RzYvn9uginBBnxpvy5uMRCLPGrhLJGlhqSVeu84Swi39qi8eEdPA
         Vms9Pc+w9Sk2yW4qBDk0Zx0ID2M+yVySKWtg3jlP2v3bXYEonlbxv3upDl9yCeMQZs0d
         oRBKVrHfGX5AyeQwE1ZvFtFiKrEAZ5onePVQ8vR2hnLHNjy3Z+4tox0A/97IHNsbmcZB
         UdzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350477; x=1797955277;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Q9IXDMlD93DImGWtjbVAXAoZwr9/nw88PRnCdecX+8=;
        b=Dt0w1d9kHDtoKCwi+qNR0GGYwVuWr3mHGV9MCrxxCa0T9oxdlENH1TdNyTxonq13mw
         rftvl32hNumHIXtsAoJBHCKnuFbXSpKhbi+R8jKciupjB3+oUALS1fFlL3VhBtL86ggs
         seO84iDoDI24zIv1Nr8shAtYJ+gpyai7MtyxExQxDINuI/Uizm9IaATYhnl0786ms2Gc
         +Uwas26fDrDjj7qsuQPrJ/37fU1Psw9bxWitYjP7sQwS/YQoo+SBP2NrjW2ziIC22qgq
         Km9uuGtBIb+8568z57DsLtAe/uFkdf12hv3vUfKawYK/k7cT4CSR/R2QE/Q6Dzs4b16c
         oT+g==
X-Forwarded-Encrypted: i=1; AL+hErHoaZVWOcNj6YLuaYFNxMWVx5adY1CaiLc0+8PqRjGLTXue/LNLHWUJ3lR9X4m7Rq6oEmzJPtMssiBS@vger.kernel.org
X-Gm-Message-State: AB4q+uG7tQ6o68BMTDYuVI+CmElSRxQ7tEZNWNbArFESO2zXxAqQ+tTX
	uxDrrLyJ15LAoqgyo+W3MowSCjGIzGYPP8vajl1MOsuIMOltPoq/3PVGScwCboDbFDtlozNdolr
	NE5uCsrYdPQ7srdoHAHakvO7uw5xlFxw=
X-Gm-Gg: AZFdTZfTtIwxPRKodL78QuJPghpWuPZuv7ttGaFEtX0wOoMx5TeCkAWJbRwrnzEV+GH
	XhKEPamahFhopEw1Nxp1vGRHw9X+Ct+UGRLn6mv59maLv0w4SrazxRzVIhAtU2NWMYiONY5pgR8
	PzxlPsFS2xM8cQMGibFoZEp+raqbQpyoT85PouNYMJJ9edKJdHb68dKA0LRcrYoEyYveYzwweAp
	ALIwrCIGImsmxh77nFLqAqwtYw3/f+LPVbW4tTavua0+j6Z1JuCcM+k6+z4oFxgzWkYyFGTRAcH
	Jiss1US4167iXQ8pyEP054nDrInHDjyXKjMrfqYQNfOf0mftE+a4DohmRj8R1E5FTMFUoG1EoaL
	ktK6MxOgjNaSLJ5GNXk1zj76x5CfNRYvp5DMvNFE3hfLVmOUcgIEny2M8DRDOpMDfNYwhlg7c18
	K1+rAc26LRYW2fIFIIFZAwARdqytIS7NSsVLNS5BPOpQtwWmF1JNxpFxFjMu7CLSL0dpj1WWKiv
	kblKi8PkUx96hSuktgf8o6HZ/uwZrwPm7/ZSwMg
X-Received: by 2002:a05:6a00:4517:b0:8a0:76ea:36a2 with SMTP id
 d2e1a72fcca58-8e9ebd703b8mr6886035b3a.54.1797350476029; Tue, 15 Dec 2026
 08:01:16 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <2f69afb5c539cbc27c04bbe76a11cb09af674901.1797120240.git.lucien.xin@gmail.com>
 <179734710726.3136.8631868586130626765@kernel.org>
In-Reply-To: <179734710726.3136.8631868586130626765@kernel.org>
From: Xin Long <lucien.xin@gmail.com>
Date: Tue, 15 Dec 2026 11:01:03 -0500
X-Gm-Features: Aa3M54rtjITDeiYhl1cHMWgfxyKQzxcKTYSJegtwF9Av8tnugLHo8vPHiWsfRLg
Message-ID: <CADvbK_f80jPuzAxWmqC9tPowu9FC2wbD6KWoXXM=9wjrb_VFNw@mail.gmail.com>
Subject: Re: [PATCH net-next 08/15] quic: implement packet processing functions
To: netdev-bot+sashiko@kernel.org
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
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 10:05=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wr=
ote:
>
> Thank you for your contribution! Sashiko AI review found 18 potential
> issue(s) to consider.
>
> Critical: 1 =C2=B7 High: 4 =C2=B7 Medium: 11 =C2=B7 Low: 2
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Critical] quic: u16 truncation on IPv6 jumbograms causes softirq
>   infinite loop
> - [High] quic: unauthenticated version change corrupts state before
>   decryption
> - [High] quic: packet-number gap fails to trigger immediate ACK
> - [High] quic: missing ack-every-N-packets threshold delays 1-RTT ACKs
> - [High] quic: stale cb->sync across coalesced packets causes sleep-in-
>   atomic
> - [Medium] In quic_packet_handshake_process(), any error from
>   quic_packet_handshake_header_process() other than -EINPROGRESS causes=
=E2=80=A6
> - [Medium] quic_packet_retry_process() saves the Retry token with
>   `quic_data_dup(quic_token(sk), p, len - QUIC_TAG_LEN, gfp)` before it=
=E2=80=A6
> - [Medium] In quic_packet_handshake_process(), if any processed packet
>   needs an immediate ACK (PING, a duplicate, or `cb->number <=E2=80=A6
> - [Medium] quic_timer_sack_handler() closes the connection whenever
>   `inq->sack_flag =3D=3D QUIC_SACK_FLAG_NONE`.
> - [Medium] quic: quic_packet_handshake_process() unconditionally resets
>   QUIC_TIMER_PATH
> - [Medium] quic: 0-RTT errors fail to send CONNECTION_CLOSE via
>   QUIC_CRYPTO_EARLY
> - [Medium] quic: missing closed-socket checks after frame processing in
>   RX path
> - [Medium] quic: stale cb->path after path swap sends ACK on old path
> - [Medium] quic: quic_packet_retry_process() accepts zero-length Retry
>   tokens
> - [Medium] quic: stale cb->crypto_err breaks trailing cleartext 1-RTT
>   coalesced packet
> - [Medium] quic: quic_packet_app_process() skips path detection on out-
>   of-order packets
> - [Low] quic_packet_retry_process() uses `if (paths->ampl_rcvlen ||
>   paths->retry)` and quic_packet_version_process() uses `if=E2=80=A6
> - [Low] quic_packet_retry_process() stores `paths->retry =3D 1;` and then
>   `paths->retry_dcid =3D *active;` as plain stores with no release=E2=80=
=A6
>
> --
>
> quic: implement packet processing functions
>
> This patch adds processing for long header handshake packets and short
> header 1-RTT packets. That covers decryption, Version Negotiation and Ret=
ry
> handling, stateless reset detection, frame processing, ACK tracking and
> connection migration detection. It also adds
> quic_outq_transmit_reset_stream(), a serv_scid path flag and a Retry toke=
n
> timeout that scales with srtt.
>
> > diff --git a/net/quic/packet.c b/net/quic/packet.c
> > index b9a553fa0af7a..6102dddbaecac 100644
> > --- a/net/quic/packet.c
> > +++ b/net/quic/packet.c
>
> [ ... ]
>
> > @@ -1067,18 +1121,1045 @@ static void quic_packet_local_close(struct so=
ck *sk, u32 errcode, gfp_t gfp)
>
> [ ... ]
>
> > +static int quic_packet_retry_process(struct sock *sk, struct sk_buff *=
skb)
> > +{
>
> [ ... ]
>
> > +     /* rfc9000#section-17.2.5.2:
> > +      *
> > +      * A client MUST accept and process at most one Retry packet for =
each
> > +      * connection attempt. After the client has received and processe=
d an
> > +      * Initial or Retry packet from the server, it MUST discard any
> > +      * subsequent Retry packets that it receives.
> > +      */
> > +     if (paths->ampl_rcvlen || paths->retry) {
> > +             err =3D -EINVAL;
> > +             goto err;
> > +     }
>
> [Severity: Low]
> Is paths->ampl_rcvlen a reliable sign that a server packet has been
> received and successfully processed?
>
> In quic_packet_handshake_process(), ampl_rcvlen can become non-zero when
> nothing has been processed. Suppose a long-header packet fails AEAD (goto
> next) or fails the PN check, and the rest of the datagram starts with a
> short-form byte whose DCID does not match. The padding branch then runs:
>
>         if (!paths->validated)
>                 paths->ampl_rcvlen +=3D skb->len;
>         break;
>
> On the client, paths->validated stays 0 until a Handshake ACK or
> HANDSHAKE_DONE arrives. After that, this check would discard a legitimate
> Retry. The same applies to quic_packet_version_process():
>
>         if (paths->ampl_rcvlen || paths->retry || paths->version) {
>
> The server would keep answering tokenless Initials with Retry until the
> attempt hits idle timeout. Triggering this requires knowing the client's
> SCID, so it is mostly an on-path concern.
>
> paths->serv_scid is set only after a packet has actually been processed.
> Would it be a more accurate test for the RFC 9000 rule quoted above?
>
> [ ... ]
>
> > +     /* Save the Retry token into quic_token(). */
> > +     err =3D quic_data_dup(quic_token(sk), p, len - QUIC_TAG_LEN, gfp)=
;
> > +     if (err)
> > +             goto err;
> > +     /* Update crypto keys with new DCID (like version negotiation). *=
/
> > +     err =3D quic_packet_version_change(sk, &packet->scid, version);
> > +     if (err)
> > +             goto err;
>
> [Severity: Medium]
> What happens to the saved token if quic_packet_version_change() fails
> here?
>
> quic_packet_version_change() returns -EBUSY while an async Initial decryp=
t
> is pending:
>
>         if (unlikely(atomic_read(&crypto->async_pending[0])))
>                 return -EBUSY;
>
> It can also return -EINVAL if !recv_ready, or pass on an error from
> quic_crypto_initial_keys_install().
>
> In these cases goto err frees the Retry, but quic_token(sk) still holds t=
he
> Retry token. The active DCID is not updated, and paths->retry and
> paths->retry_dcid stay unset.
>
> Later Initial retransmissions would then send the Retry token with the
> original DCID and keys while paths->retry is 0. That looks inconsistent
> when retry_source_connection_id is validated later.
>
> Should the token be saved only after the key change succeeds, or rolled
> back when it fails?
>
> > +     quic_conn_id_update(active, packet->scid.data, packet->scid.len);
> > +     /* rfc9000#section-7.3:
> > +      *
> > +      * If it sends a Retry packet, a server also includes the Source
> > +      * Connection ID field from the Retry packet in the
> > +      * retry_source_connection_id transport parameter.
> > +      *
> > +      * (Save conn ID for authenticating this transport parameter late=
r).
> > +      */
> > +     paths->retry =3D 1;
> > +     paths->retry_dcid =3D *active;
>
> [Severity: Low]
> These are plain stores with no ordering between them. Can a lockless
> reader see paths->retry =3D=3D 1 before paths->retry_dcid is fully writte=
n?
>
> quic_sock_lookup() in socket.c runs in softirq under rcu_read_lock() only=
:
>
>         paths =3D quic_paths(tmp);
>         odcid =3D quic_path_orig_dcid(paths);
>
> quic_path_orig_dcid() reads paths->retry and returns &paths->retry_dcid,
> which is then passed to quic_conn_id_cmp(). This happens outside the
> path_seq seqcount, which only protects path[0].
>
> The new serv_scid bitfield shares a byte with retry. Its plain
> read-modify-write in quic_packet_handshake_process() is another
> unannotated write that races with the same reader.
>
> A torn read cannot go out of bounds here. Client sockets are normally
> found by the fast-path DCID lookup, so the impact is probably limited to
> a wrong fallback lookup comparison and KCSAN reports.
>
> Would WRITE_ONCE()/READ_ONCE(), or a release/acquire pairing, be
> appropriate here?
>
> [ ... ]
>
> > +static int quic_packet_handshake_header_process(struct sock *sk,
> > +                                             struct sk_buff *skb, gfp_=
t gfp)
> > +{
>
> [ ... ]
>
> > +     switch (type) {
> > +     case QUIC_PACKET_INITIAL:
> > +             if (!quic_crypto(sk, QUIC_CRYPTO_INITIAL)->recv_ready)
> > +                     return -EINVAL;
> > +             err =3D quic_packet_get_token(&token, &p, &len); /* Read =
Token. */
>
> [Severity: Medium]
> Can this drop valid Handshake packets coalesced after an Initial packet?
>
> The return happens before Token and Length are parsed, so cb->length and
> cb->number_offset are never set. The caller then gives up on the rest of
> the datagram:
>
> quic_packet_handshake_process() {
>     ...
>         err =3D quic_packet_handshake_header_process(sk, skb, gfp);
>         if (err) {
>                 if (err !=3D -EINPROGRESS) {
>                         QUIC_INC_STATS(net, QUIC_MIB_PKT_INVHDRDROP);
>                         cb->level =3D packet->level;
>                 }
>                 break;
>         }
>     ...
> }
>
> Once the client processes its first Handshake packet, it discards its
> Initial keys via quic_outq_space_discard(). If the client's Handshake
> packet or ACK is then lost, the server retransmits [Initial | Handshake]
> after PTO. The client drops the coalesced Handshake CRYPTO/ACK packets
> along with the Initial.
>
> Token and Length are not header-protected. Could this packet be skipped
> on its own, the way the decrypt failure path does with goto next, as RFC
> 9000 Section 12.2 requires?
>
> [ ... ]
>
> >  static int quic_packet_handshake_process(struct sock *sk, struct sk_bu=
ff *skb,
> >                                        gfp_t gfp)
> >  {
>
> [ ... ]
>
> > +     if (ack_immediate) {
> > +             quic_outq_transmit(sk, gfp);
> > +             goto out;
> > +     }
> > +     if (inq->sack_flag =3D=3D QUIC_SACK_FLAG_NONE && ack_eliciting) {
> > +             /* ACKs are not sent immediately, as they are typically b=
undled
> > +              * with other TLS messages from userspace. If userspace d=
oesn't
> > +              * send anything, start the ack_delay timer to ensure ACK=
s are
> > +              * eventually transmitted.
> > +              */
> > +             quic_timer_reset(sk, QUIC_TIMER_SACK, inq->max_ack_delay)=
;
> > +             inq->sack_flag =3D QUIC_SACK_FLAG_XMIT;
> > +     }
> > +out:
> > +     quic_timer_reset(sk, QUIC_TIMER_PATH, paths->keepalive_interval);
>
> [Severity: Medium]
> Should this reset of QUIC_TIMER_PATH depend on how the loop ended?
>
> Every exit from the loop reaches the out: label, including the error
> cases. That covers a header rejected by
> quic_packet_handshake_header_process(), an AEAD limit error, a frame or
> PN marking error, and packets that were deferred or queued with
> -EINPROGRESS. In all of them the timer is re-armed with
> paths->keepalive_interval before err is even looked at.
>
> QUIC_TIMER_PATH is also the timer that quic_outq_probe_path_alt() arms
> for alternate path probing. quic_packet_app_process_done() takes care
> not to touch it while the path is in QUIC_PATH_ALT_PROBING, but there
> is no such check here.
>
> Long-header packets still come through this function after the
> handshake. For example, a late Handshake retransmission from the peer
> fails with -EINVAL once the connection is established and the Handshake
> keys are gone. If that happens while probing, the short probe timeout
> is replaced with the keepalive interval. That delays PATH_CHALLENGE
> retransmission and the fallback in quic_timer_path_handler().
>
> It also lets packets that were never authenticated keep pushing the
> keepalive out.
>
> Would it make sense to use the same QUIC_PATH_ALT_PROBING guard as the
> 1-RTT path, and to re-arm the timer only after a packet has actually
> been processed?
>
> [Severity: Medium]
> Does the ack_immediate path skip restarting the idle timer?
>
> QUIC_TIMER_IDLE and QUIC_TIMER_SACK are the same timer:
>
>         QUIC_TIMER_IDLE =3D QUIC_TIMER_SACK,
>
> When a processed packet needs an immediate ACK (a PING, a duplicate, or
> cb->number < space->max_pn_seen), the goto out skips the only place in
> the handshake path that re-arms this timer. sack_flag stays
> QUIC_SACK_FLAG_NONE, so the idle timer started in connect/accept is not
> restarted, even though an ack-eliciting packet was processed.
>
> RFC 9000 Section 10.1 restarts the idle timer whenever a packet from the
> peer is processed. For 1-RTT, quic_packet_app_process_done() restarts it
> in both cases.
>
> In a slow handshake where the peer sends only keepalive or PTO PINGs,
> can quic_timer_sack_handler() close the connection on idle timeout while
> valid packets are still arriving?
>
> This case involves ack-eliciting packets, so it seems separate from the
> non-ack-eliciting cases covered in the commit message.
>
> [ ... ]
>
> > diff --git a/net/quic/timer.c b/net/quic/timer.c
> > index be47664622b26..24aed1590cf71 100644
> > --- a/net/quic/timer.c
> > +++ b/net/quic/timer.c
> > @@ -33,6 +33,34 @@ static void quic_timer_timeout(struct quic_timer *t,=
 int type, int defer_bit,
> >
> >  void quic_timer_sack_handler(struct sock *sk)
> >  {
>
> [ ... ]
>
> > +     if (quic_is_closed(sk))
> > +             return;
> > +
> > +     if (inq->sack_flag =3D=3D QUIC_SACK_FLAG_NONE) {
> > +             /* Idle timer expired, close the connection. */
> > +             quic_inq_event_recv(sk, QUIC_EVENT_CONNECTION_CLOSE, &c,
> > +                                 sizeof(c), gfp);
> > +             quic_set_state(sk, QUIC_SS_CLOSED);
>
> [Severity: Medium]
> Can a deferred run of this handler close a connection whose idle timer
> has just been re-armed?
>
> Nothing here checks whether the timer was re-armed after it fired. There
> is no timer_pending() or deadline check like the one in
> tcp_delack_timer_handler().
>
> If the timer fires while user context owns the socket,
> quic_timer_timeout() only sets QUIC_SACK_DEFERRED. Then:
>
> release_sock()
>   __release_sock()
>     ... quic_packet_app_process_done()
>           if (inq->sack_flag =3D=3D QUIC_SACK_FLAG_NONE)
>               quic_timer_reset(sk, QUIC_TIMER_IDLE, inq->timeout);
>   quic_release_cb()
>     if (flags & QUIC_F_SACK_DEFERRED)
>         quic_timer_sack_handler(sk);
>
> The backlogged packet re-arms the idle timer and leaves sack_flag as
> QUIC_SACK_FLAG_NONE. The deferred handler still sees NONE and closes a
> connection that has just received traffic.
>
> The commit message says sack_flag can only be cleared to NONE by the
> timer handler itself. That doesn't seem to cover this case, where
> sack_flag is legitimately NONE and the timer firing itself is stale.
>
> [ ... ]
>
> > @@ -1067,18 +1121,1045 @@ static void quic_packet_local_close(struct so=
ck *sk, u32 errcode, gfp_t gfp)
> >       quic_set_state(sk, QUIC_SS_CLOSED);
> >  }
> >
> > +static int quic_packet_stateless_reset_process(struct sock *sk,
> > +                                            struct sk_buff *skb, gfp_t=
 gfp)
> > +{
> > +     struct quic_conn_id_set *id_set =3D quic_dest(sk);
> > +     u8 *token;
> > +
> > +     if (skb->len < QUIC_STATELESS_RESET_MIN_LEN)
> > +             return -EINVAL;
> > +
> > +     /* rfc9000#section-10.3.1:
> > +      *
> > +      * An endpoint detects a potential Stateless Reset using the trai=
ling
> > +      * 16 bytes of the UDP datagram. An endpoint remembers all statel=
ess
> > +      * reset tokens associated with the connection IDs and remote add=
resses
> > +      * for datagrams it has recently sent. This includes Stateless Re=
set
> > +      * Token field values from NEW_CONNECTION_ID frames and the serve=
r's
> > +      * transport parameters but excludes stateless reset tokens assoc=
iated
> > +      * with connection IDs that are either unused or retired. The end=
point
> > +      * identifies a received datagram as a Stateless Reset by compari=
ng the
> > +      * last 16 bytes of the datagram with all stateless reset tokens
> > +      * associated with the remote address on which the datagram was
> > +      * received.
> > +      */
> > +     token =3D skb->data + skb->len - QUIC_CONN_ID_TOKEN_LEN;
> > +     if (!quic_conn_id_token_exists(id_set, token))
> > +             return -EINVAL;
> > +
> > +     /* rfc9000#section-10.3:
> > +      *
> > +      * To support this process, an endpoint issues a stateless reset =
token,
> > +      * which is a 16-byte value that is hard to guess. If the peer
> > +      * subsequently receives a Stateless Reset, which is a UDP datagr=
am
> > +      * that ends in that stateless reset token, the peer will immedia=
tely
> > +      * end the connection.
> > +      */
> > +     quic_packet_local_close(sk, QUIC_TRANSPORT_ERROR_CRYPTO, gfp);
> > +     consume_skb(skb);
> > +     pr_debug("%s: peer reset\n", __func__);
> > +     return 0;
> > +}
> > +
> > +static int quic_packet_retry_process(struct sock *sk, struct sk_buff *=
skb)
> > +{
> > +     struct quic_crypto *crypto =3D quic_crypto(sk, QUIC_CRYPTO_INITIA=
L);
> > +     struct quic_path_group *paths =3D quic_paths(sk);
> > +     struct quic_packet *packet =3D quic_packet(sk);
> > +     struct quic_conn_id *active;
> > +     u8 *p, tag[QUIC_TAG_LEN];
> > +     u32 hlen, len, version;
> > +     gfp_t gfp =3D GFP_KERNEL;
> > +     int err;
> > +
> > +     /* rfc9000#section-17.2.5.1:
> > +      *
> > +      * A client MUST discard a Retry packet that contains a Source
> > +      * Connection ID field that is identical to the Destination Conne=
ction
> > +      * ID field of its Initial packet.
> > +      */
> > +     active =3D quic_conn_id_active(quic_dest(sk));
> > +     if (active->len =3D=3D packet->scid.len &&
> > +         !memcmp(active->data, packet->scid.data, active->len)) {
> > +             err =3D -EINVAL;
> > +             goto err;
> > +     }
> > +     /* rfc9000#section-17.2.5.2:
> > +      *
> > +      * A client MUST accept and process at most one Retry packet for =
each
> > +      * connection attempt. After the client has received and processe=
d an
> > +      * Initial or Retry packet from the server, it MUST discard any
> > +      * subsequent Retry packets that it receives.
> > +      */
> > +     if (paths->ampl_rcvlen || paths->retry) {
> > +             err =3D -EINVAL;
> > +             goto err;
> > +     }
> > +
> > +     hlen =3D QUIC_LONG_HLEN(&packet->dcid, &packet->scid);
> > +     len =3D skb->len - hlen;
> > +     if (len < QUIC_TAG_LEN ||
>
> [Severity: Medium]
> Should a Retry with an empty token be accepted?
>
> len covers the Retry Token plus the 16-byte integrity tag. So
> len =3D=3D QUIC_TAG_LEN means the token is empty, and that passes this
> check. RFC 9000 Section 17.2.5.2 says a client MUST discard a Retry
> packet with a zero-length Retry Token field.
>
> The integrity tag uses fixed, public key material, so anyone who sees
> the client's Initial can build such a packet. When it is accepted:
>
> - quic_data_dup() is called with a length of 0, which frees whatever
>   token quic_token(sk) held, for example one from NEW_TOKEN.
> - The Initial keys and the active DCID are switched to the Retry SCID.
> - paths->retry is set, so any later genuine Retry is discarded.
> - The Initial is retransmitted with no token.
>
> A server that requires address validation would answer with another
> Retry. The client ignores it, and the attempt stalls until idle
> timeout.
>
> Should the check be len <=3D QUIC_TAG_LEN?
>
> > +         len - QUIC_TAG_LEN > QUIC_TOKEN_MAX_LEN) {
> > +             err =3D -EINVAL;
> > +             goto err;
> > +     }
> > +     p =3D skb->data + hlen;
> > +     version =3D packet->version;
> > +     /* rfc9000#section-17.2.5.2:
> > +      *
> > +      * Clients MUST discard Retry packets that have a Retry Integrity=
 Tag
> > +      * that cannot be validated.
> > +      */
> > +     err =3D quic_crypto_get_retry_tag(crypto, skb, &paths->orig_dcid,=
 version,
> > +                                     tag);
> > +     if (err)
> > +             goto err;
> > +     if (crypto_memneq(tag, p + len - QUIC_TAG_LEN, QUIC_TAG_LEN)) {
> > +             err =3D -EINVAL;
> > +             goto err;
> > +     }
> > +     /* Save the Retry token into quic_token(). */
> > +     err =3D quic_data_dup(quic_token(sk), p, len - QUIC_TAG_LEN, gfp)=
;
> > +     if (err)
> > +             goto err;
> > +     /* Update crypto keys with new DCID (like version negotiation). *=
/
> > +     err =3D quic_packet_version_change(sk, &packet->scid, version);
> > +     if (err)
> > +             goto err;
> > +     /* rfc9000#section-17.2.5.2:
> > +      *
> > +      * A client sets the Destination Connection ID field of this Init=
ial
> > +      * packet to the value from the Source Connection ID field in the=
 Retry
> > +      * packet.
> > +      */
> > +     quic_conn_id_update(active, packet->scid.data, packet->scid.len);
> > +     /* rfc9000#section-7.3:
> > +      *
> > +      * If it sends a Retry packet, a server also includes the Source
> > +      * Connection ID field from the Retry packet in the
> > +      * retry_source_connection_id transport parameter.
> > +      *
> > +      * (Save conn ID for authenticating this transport parameter late=
r).
> > +      */
> > +     paths->retry =3D 1;
> > +     paths->retry_dcid =3D *active;
> > +     /* rfc9000#section-17.2.5.2:
> > +      *
> > +      * The client responds to a Retry packet with an Initial packet t=
hat
> > +      * includes the provided Retry token to continue connection
> > +      * establishment.
> > +      *
> > +      * (Retransmit CRYPTO in Initial packet, save token in quic_token=
()).
> > +      */
> > +     quic_outq_retransmit_all(sk, QUIC_CRYPTO_INITIAL);
> > +     quic_outq_update_loss_timer(sk);
> > +     quic_outq_transmit(sk, gfp);
> > +
> > +     consume_skb(skb);
> > +     return 0;
> > +err:
> > +     kfree_skb(skb);
> > +     return err;
> > +}
> > +
> > +static int quic_packet_version_process(struct sock *sk, struct sk_buff=
 *skb)
> > +{
> > +     struct quic_path_group *paths =3D quic_paths(sk);
> > +     struct quic_packet *packet =3D quic_packet(sk);
> > +     u64 version, best =3D 0;
> > +     u32 hlen, len;
> > +     int err;
> > +     u8 *p;
> > +
> > +     /* rfc9000#section-6.2:
> > +      *
> > +      * A client MUST discard any Version Negotiation packet if it has
> > +      * received and successfully processed any other packet, includin=
g an
> > +      * earlier Version Negotiation packet.
> > +      */
> > +     if (paths->ampl_rcvlen || paths->retry || paths->version) {
> > +             err =3D -EINVAL;
> > +             goto err;
> > +     }
> > +     /* rfc9000#section-17.2.1:
> > +      *
> > +      * The value for Source Connection ID MUST be copied from the
> > +      * Destination Connection ID of the received packet, which is ini=
tially
> > +      * randomly selected by a client.
> > +      */
> > +     if (quic_conn_id_cmp(&paths->orig_dcid, &packet->scid)) {
> > +             err =3D -EINVAL;
> > +             goto err;
> > +     }
> > +     hlen =3D QUIC_LONG_HLEN(&packet->dcid, &packet->scid);
> > +     len =3D skb->len - hlen;
> > +     if (len < QUIC_VERSION_LEN) {
> > +             err =3D -EINVAL;
> > +             goto err;
> > +     }
> > +
> > +     /* rfc9368#section-2.1:
> > +      *
> > +      * Upon receiving the Version Negotiation packet, the client SHAL=
L
> > +      * search for a version it supports in the list provided by the s=
erver.
> > +      */
> > +     p =3D skb->data + hlen;
> > +     while (len >=3D QUIC_VERSION_LEN) {
> > +             /* Parse all versions and choose the highest one. */
> > +             quic_get_int(&p, &len, &version, QUIC_VERSION_LEN);
> > +             if (quic_packet_compatible_versions(version) && best < ve=
rsion)
> > +                     best =3D version;
> > +             /* A client MUST discard a Version Negotiation packet tha=
t lists
> > +              * the QUIC version selected by the client.
> > +              */
> > +             if (packet->version =3D=3D version) {
> > +                     err =3D -EINVAL;
> > +                     goto err;
> > +             }
> > +     }
> > +     if (best) {
> > +             /* Found one and update crypto keys using the new version=
. */
> > +             err =3D quic_packet_version_change(sk, &packet->scid, bes=
t);
> > +             if (err)
> > +                     goto err;
> > +             /* Retransmit CRYPTO in Initial packet with new version. =
*/
> > +             quic_outq_retransmit_all(sk, QUIC_CRYPTO_INITIAL);
> > +             quic_outq_update_loss_timer(sk);
> > +             quic_outq_transmit(sk, GFP_KERNEL);
> > +             paths->version =3D 1;
> > +     } else {
> > +             /* rfc9368#section-2.1: no supported version, abort. */
> > +             u32 errcode =3D QUIC_TRANSPORT_ERROR_VERSION_NEGOTIATION;
> > +
> > +             quic_packet_local_close(sk, errcode, GFP_KERNEL);
> > +     }
> > +
> > +     consume_skb(skb);
> > +     return 0;
> > +err:
> > +     kfree_skb(skb);
> > +     return err;
> > +}
> > +
> > +void quic_packet_flush_rxq(struct sock *sk)
> > +{
> > +     struct sk_buff_head *head;
> > +     struct sk_buff *skb;
> > +
> > +     head =3D &sk->sk_receive_queue;
> > +     if (quic_is_closed(sk)) { /* Drop pending SKBs if socket closed. =
*/
> > +             __skb_queue_purge(head);
> > +             return;
> > +     }
> > +
> > +     while ((skb =3D __skb_dequeue(head)) !=3D NULL) {
> > +             /* Mark SKB decrypted before processing. */
> > +             QUIC_SKB_CB(skb)->resume =3D 1;
> > +             QUIC_SKB_CB(skb)->backlog =3D 0;
> > +             quic_packet_process(sk, skb, GFP_ATOMIC);
> > +     }
> > +}
> > +
> > +static void quic_packet_decrypt_done(struct sk_buff *skb)
> > +{
> > +     struct sock *sk =3D skb->sk;
> > +
> > +     sock_hold(sk);
> > +     local_bh_disable();
> > +     bh_lock_sock(sk);
> > +     __skb_queue_tail(&sk->sk_receive_queue, skb);
> > +     if (sock_owned_by_user(sk)) {
> > +             if (!test_and_set_bit(QUIC_RXQ_DEFERRED, &sk->sk_tsq_flag=
s))
> > +                     sock_hold(sk);
> > +             goto out;
> > +     }
> > +
> > +     quic_packet_flush_rxq(sk);
> > +out:
> > +     bh_unlock_sock(sk);
> > +     local_bh_enable();
> > +     sock_put(sk);
> > +}
> > +
> > +static int quic_packet_process_error(struct sock *sk, struct sk_buff *=
skb,
> > +                                  int err)
> > +{
> > +     struct quic_outqueue *outq =3D quic_outq(sk);
> > +     struct quic_skb_cb *cb =3D QUIC_SKB_CB(skb);
> > +     int ret;
> > +
> > +     if (!err) /* Invoked from backlog scheduling path. */
> > +             goto send;
> > +
> > +     if (err =3D=3D -EINPROGRESS) /* Async decryption or already consu=
med. */
> > +             return err;
> > +
> > +     pr_debug("%s: failed, num: %llu, level: %d, err: %d\n",
> > +              __func__, cb->number, cb->level, err);
> > +
> > +     /* Do not generate a CONNECTION_CLOSE if the error is non-fatal (=
no
> > +      * transport errcode set), or a close is already pending.
> > +      */
> > +     if (!cb->errcode || outq->close_pending) {
> > +             kfree_skb(skb);
> > +             return err;
> > +     }
> > +
> > +     /* Schedule packet processing in backlog context so the CONNECTIO=
N_CLOSE
> > +      * can be sent from a safe/process context.
> > +      */
> > +     ret =3D quic_packet_deferred_schedule(skb);
> > +     if (ret) {
> > +             if (ret > 0) /* Mark it only if scheduling succeeded. */
> > +                     outq->close_pending =3D 1;
> > +             return err;
> > +     }
> > +
> > +send:
> > +     quic_outq_transmit_close(sk, cb->errframe, cb->errcode, cb->level=
);
> > +     kfree_skb(skb);
> > +     return err;
> > +}
> > +
> > +static int quic_packet_backlog_tail(struct sock *sk, struct sk_buff *s=
kb)
> > +{
> > +     int len =3D skb->truesize;
> > +
> > +     if (sk_rmem_alloc_get(sk) + len > sk->sk_rcvbuf ||
> > +         !__sk_rmem_schedule(sk, len, false)) {
> > +             QUIC_INC_STATS(sock_net(sk), QUIC_MIB_PKT_RCVDROP);
> > +             kfree_skb(skb);
> > +             return -ENOBUFS;
> > +     }
> > +     QUIC_SKB_CB(skb)->backlog =3D 1;
> > +     skb_set_owner_r(skb, sk);
> > +     __skb_queue_tail(&quic_packet(sk)->backlog_list, skb);
> > +     return 0;
> > +}
> > +
> > +/* Process the header of an incoming long-header QUIC handshake packet=
. Parses
> > + * the packet type and handles Version Negotiation and Retry if presen=
t. Returns
> > + * -EINPROGRESS if the packet has been consumed or queued for later pr=
ocessing.
> > + */
> > +static int quic_packet_handshake_header_process(struct sock *sk,
> > +                                             struct sk_buff *skb, gfp_=
t gfp)
> > +{
> > +     u8 *p =3D (u8 *)quic_hshdr(skb), type =3D quic_hshdr(skb)->type;
> > +     struct quic_path_group *paths =3D quic_paths(sk);
> > +     struct quic_packet *packet =3D quic_packet(sk);
> > +     struct quic_skb_cb *cb =3D QUIC_SKB_CB(skb);
> > +     bool is_serv =3D quic_is_serv(sk);
> > +     u32 len =3D skb->len, version;
> > +     struct quic_data token;
> > +     u64 length;
> > +     int err;
> > +
> > +     quic_packet_reset(packet); /* Reset packet for new parsing. */
> > +     /* Read VERSION, Destination Connection ID and Source Connection =
ID. */
> > +     err =3D quic_packet_get_long_header(&packet->dcid, &packet->scid,
> > +                                       &version, &p, &len);
> > +     if (err)
> > +             return err;
> > +     if (!version) { /* Version =3D=3D 0 means a Version Negotiation p=
acket. */
> > +             if (is_serv)
> > +                     return -EINVAL;
> > +             if (!quic_packet_deferred_schedule(skb))
> > +                     quic_packet_version_process(sk, skb);
> > +             return -EINPROGRESS;
> > +     }
> > +     /* Read Packet Type. */
> > +     type =3D quic_packet_version_get_type(version, type);
> > +     if (version !=3D packet->version) {
> > +             /* Version negotiation is already complete on this non-li=
sten
> > +              * socket; skip the packet if the negotiated version is
> > +              * unsupported.
> > +              */
> > +             if (type !=3D QUIC_PACKET_INITIAL ||
> > +                 !quic_packet_compatible_versions(version))
> > +                     return -EINVAL;
> > +             if (quic_packet_deferred_schedule(skb))
> > +                     return -EINPROGRESS;
> > +             /* Update crypto keys for the new negotiated version. */
> > +             err =3D quic_packet_version_change(sk, quic_path_orig_dci=
d(paths),
>
> [Severity: High]
> Is it safe to switch versions and re-install the Initial keys before
> the packet asking for it has been authenticated?
>
> The version field is cleartext and the Initial keys come from public
> values. Anyone who knows the connection IDs and the 4-tuple can send an
> Initial with a different compatible version.
> quic_packet_version_change() then overwrites both the RX and TX Initial
> keys and packet->version. If quic_crypto_decrypt() rejects the forged
> payload, the loop just takes goto next, and nothing restores the
> previous version or keys.
>
> The commit message says a later packet with the correct version
> switches things back. That only works if the peer sends another Initial
> after the forged one. When version !=3D packet->version, this branch
> rejects anything that is not QUIC_PACKET_INITIAL.
>
> Suppose the forged Initial lands after the peer's last Initial but
> before the local side has processed a Handshake packet, so Initial keys
> are still installed. From then on every legitimate Handshake packet is
> dropped with -EINVAL. The local Initial and Handshake packets go out
> with the wrong version, and Handshake and 1-RTT key derivation also
> picks its labels from packet->version. The handshake cannot complete,
> and the connection eventually hits its idle timeout.
>
> Could the new keys be tried tentatively and committed only once the
> packet decrypts, with a fallback to the previous version and keys
> otherwise? Or should a version change only be accepted while compatible
> version negotiation can still legitimately happen?
>
> > +                                              version);
> > +             if (err)
> > +                     return err;
> > +     }
> > +     switch (type) {
> > +     case QUIC_PACKET_INITIAL:
> > +             if (!quic_crypto(sk, QUIC_CRYPTO_INITIAL)->recv_ready)
> > +                     return -EINVAL;
> > +             err =3D quic_packet_get_token(&token, &p, &len); /* Read =
Token. */
> > +             if (err)
> > +                     return err;
> > +             packet->level =3D QUIC_CRYPTO_INITIAL;
> > +             if (!is_serv && token.len) {
> > +                     /* rfc9000#section-17.2.2:
> > +                      *
> > +                      * Initial packets sent by the server MUST set th=
e
> > +                      * Token Length field to 0; clients that receive =
an
> > +                      * Initial packet with a non-zero Token Length fi=
eld
> > +                      * MUST either discard the packet or generate a
> > +                      * connection error of type PROTOCOL_VIOLATION.
> > +                      */
> > +                     cb->errcode =3D QUIC_TRANSPORT_ERROR_PROTOCOL_VIO=
LATION;
> > +                     return -EINVAL;
> > +             }
> > +             break;
> > +     case QUIC_PACKET_HANDSHAKE:
> > +             if (!quic_crypto(sk, QUIC_CRYPTO_HANDSHAKE)->recv_ready) =
{
> > +                     if (quic_is_established(sk))
> > +                             return -EINVAL;
> > +                     /* Queue to backlog until Handshake keys are read=
y. */
> > +                     quic_packet_backlog_tail(sk, skb);
> > +                     return -EINPROGRESS;
> > +             }
> > +             packet->level =3D QUIC_CRYPTO_HANDSHAKE;
> > +             break;
> > +     case QUIC_PACKET_0RTT:
> > +             if (!is_serv)
> > +                     return -EINVAL;
> > +             if (!quic_crypto(sk, QUIC_CRYPTO_EARLY)->recv_ready) {
> > +                     if (quic_is_established(sk))
> > +                             return -EINVAL;
> > +                     /* Queue to backlog until 0-RTT keys are ready. *=
/
> > +                     quic_packet_backlog_tail(sk, skb);
> > +                     return -EINPROGRESS;
> > +             }
> > +             packet->level =3D QUIC_CRYPTO_EARLY;
> > +             break;
> > +     case QUIC_PACKET_RETRY:
> > +             if (is_serv)
> > +                     return -EINVAL;
> > +             if (!quic_packet_deferred_schedule(skb))
> > +                     quic_packet_retry_process(sk, skb); /* Handle Ret=
ry. */
> > +             return -EINPROGRESS;
> > +     default:
> > +             return -EINVAL;
> > +     }
> > +
> > +     /* Read Payload Length. */
> > +     if (!quic_get_var(&p, &len, &length) || length > (u64)len)
> > +             return -EINVAL;
> > +     cb->length =3D (u16)length;
> > +     cb->number_offset =3D (u16)(p - skb->data);
>
> [Severity: Critical]
> What happens here when the datagram is larger than 64 KB?
>
> udpv6_rcv() accepts IPv6 jumbograms (ulen =3D=3D 0 with a jumbo payload
> option). It hands skbs with skb->len above U16_MAX to the encap_rcv
> handler. Nothing on the QUIC receive path seems to reject them, and
> quic_packet_get_token() does not cap the token length either.
>
> Both u16 casts here silently truncate. Take a crafted Initial whose
> token pushes the Length field to offset 65536, with a Length of 0. It
> ends up with cb->number_offset =3D=3D 0 and cb->length =3D=3D 0. Then:
>
> - quic_crypto_decrypt() fails the minimum-length check in
>   quic_crypto_header_protect().
> - The loop takes goto next and calls skb_pull() with
>   cb->number_offset + cb->length, which is 0.
> - skb->len is unchanged, so the while (skb->len > 0) loop parses the
>   same packet again, forever, in softirq context with the socket lock
>   held.
>
> Other offsets wrap to small values instead, and the loop goes on
> parsing from the middle of the payload.
>
> The cb->length computation in quic_packet_app_process() truncates the
> same way for large short-header datagrams.
>
> Should oversized datagrams be rejected early, for example in
> quic_udp_rcv() or quic_packet_rcv(), or should these cb fields be
> widened? A check that the pull makes forward progress would also keep
> the loop from spinning if some other path produces a zero advance.
>
True.

IPv6 jumbograms is not a valid packet for QUIC, will simply drop it
in the v2 posts.

(will continue review the findings with High Severity)

Thanks.

pw-bot: cr

> > +     return 0;
> > +}
> > +
> > +/* Process an incoming long-header QUIC packet during the handshake ph=
ase. This
> > + * packet may be a coalesced packet, including multiple long headers a=
nd a
> > + * trailing short header.
> > + */
> >  static int quic_packet_handshake_process(struct sock *sk, struct sk_bu=
ff *skb,
> >                                        gfp_t gfp)
> >  {
> > -     kfree_skb(skb);
> > -     return -EOPNOTSUPP;
> > +     bool ack_eliciting =3D false, ack_immediate =3D false;
> > +     struct quic_path_group *paths =3D quic_paths(sk);
> > +     struct quic_packet *packet =3D quic_packet(sk);
> > +     struct quic_skb_cb *cb =3D QUIC_SKB_CB(skb);
> > +     struct quic_inqueue *inq =3D quic_inq(sk);
> > +     struct quic_cong *cong =3D quic_cong(sk);
> > +     bool is_serv =3D quic_is_serv(sk);
> > +     struct net *net =3D sock_net(sk);
> > +     struct quic_conn_id *conn_id;
> > +     struct quic_frame frame =3D {};
> > +     struct quic_crypto *crypto;
> > +     struct quic_pnspace *space;
> > +     struct udphdr *uh;
> > +     int err =3D 0;
> > +
> > +     if (cb->errcode) /* Re-entered after backlog scheduling. */
> > +             return quic_packet_process_error(sk, skb, err);
> > +
> > +     if (!quic_packet_addrs_valid(sk, skb, true)) {
> > +             kfree_skb(skb);
> > +             return -EINVAL;
> > +     }
> > +
> > +     /* Associate skb with sk to ensure sk is valid during async decry=
ption
> > +      * completion.
> > +      */
> > +     WARN_ON_ONCE(!skb_set_owner_sk_safe(skb, sk));
> > +     sock_rps_save_rxhash(sk, skb);
> > +
> > +     /* Loop to handle each QUIC packet in this coalesced packet. */
> > +     while (skb->len > 0) {
> > +             if (quic_hshdr(skb)->form =3D=3D QUIC_PACKET_FORM_SHORT) =
{
> > +                     /* If DCID doesn't match treat as padding, and in=
crease
> > +                      * anti-amplification credit if path isn't valida=
ted.
> > +                      */
> > +                     conn_id =3D &packet->dcid;
> > +                     if (skb->len < QUIC_HLEN + QUIC_CONN_ID_DEF_LEN |=
|
> > +                         conn_id->len !=3D QUIC_CONN_ID_DEF_LEN ||
> > +                         memcmp(conn_id->data, skb->data + QUIC_HLEN,
> > +                                conn_id->len)) {
> > +                             if (!paths->validated)
> > +                                     paths->ampl_rcvlen +=3D skb->len;
> > +                             break;
> > +                     }
> > +                     /* Handle short-header packet via
> > +                      * quic_packet_app_process().
> > +                      */
> > +                     cb->number_offset =3D 0;
> > +                     cb->level =3D QUIC_CRYPTO_APP;
> > +                     quic_packet_process(sk, skb, gfp);
> > +                     skb =3D NULL;
> > +                     break;
> > +             }
> > +             /* Parse long-header and handle Retry or Version Negotiat=
ion if
> > +              * present.
> > +              */
> > +             err =3D quic_packet_handshake_header_process(sk, skb, gfp=
);
> > +             if (err) {
> > +                     if (err !=3D -EINPROGRESS) {
> > +                             QUIC_INC_STATS(net, QUIC_MIB_PKT_INVHDRDR=
OP);
> > +                             cb->level =3D packet->level;
> > +                     }
> > +                     break;
> > +             }
> > +
> > +             cb->level =3D packet->level;
> > +             crypto =3D quic_crypto(sk, cb->level);
> > +             space =3D quic_pnspace(sk, cb->level);
> > +
> > +             /* Set highest received PN for PN decode during decryptio=
n. */
> > +             cb->number =3D space->max_pn_seen;
> > +             cb->crypto_done =3D quic_packet_decrypt_done;
> > +             err =3D quic_crypto_decrypt(crypto, skb, gfp);
> > +             if (err) {
> > +                     if (err =3D=3D -EKEYEXPIRED) {
> > +                             cb->errcode =3D
> > +                                     QUIC_TRANSPORT_ERROR_AEAD_LIMIT_R=
EACHED;
> > +                             break;
> > +                     }
> > +                     if (err =3D=3D -EINPROGRESS) {
> > +                             QUIC_INC_STATS(net, QUIC_MIB_PKT_DECBACKL=
OGS);
> > +                             break;
> > +                     }
> > +                     QUIC_INC_STATS(net, QUIC_MIB_PKT_DECDROP);
> > +                     /* rfc9000#section-12.2: skip only this packet an=
d keep
> > +                      * processing the remaining coalesced packets.
> > +                      */
> > +                     goto next;
> > +             }
> > +             if (!cb->resume) /* Synchronous decrypt (fast path). */
> > +                     QUIC_INC_STATS(net, QUIC_MIB_PKT_DECFASTPATHS);
> > +             if (quic_hshdr(skb)->reserved) {
> > +                     /* rfc9000#section-17.2:
> > +                      *
> > +                      * An endpoint MUST treat receipt of a packet tha=
t has
> > +                      * a non-zero value for these bits after removing=
 both
> > +                      * packet and header protection as a connection e=
rror
> > +                      * of type PROTOCOL_VIOLATION.
> > +                      */
> > +                     QUIC_INC_STATS(net, QUIC_MIB_PKT_INVHDRDROP);
> > +                     cb->errcode =3D QUIC_TRANSPORT_ERROR_PROTOCOL_VIO=
LATION;
> > +                     err =3D -EINVAL;
> > +                     break;
> > +             }
> > +
> > +             pr_debug("%s: recvd, num: %llu, level: %d, len: %d\n",
> > +                      __func__, cb->number, cb->level, skb->len);
> > +
> > +             /* Use packet arrival time as current (may be from backlo=
g). */
> > +             space->time =3D cb->time;
> > +             cong->time =3D cb->time;
> > +             err =3D quic_pnspace_check(space, cb->number);
> > +             if (err) {
> > +                     if (err > 0) { /* ACK if PN already marked. */
> > +                             packet->ack_eliciting =3D 1;
> > +                             goto skip;
> > +                     }
> > +                     QUIC_INC_STATS(net, QUIC_MIB_PKT_INVNUMDROP);
> > +                     goto next;
> > +             }
> > +
> > +             /* Prepare a 'coalesced' frame for parsing and processing=
. */
> > +             frame.data =3D skb->data + cb->number_offset + cb->number=
_len;
> > +             frame.len =3D cb->length - cb->number_len -
> > +                         quic_packet_taglen(packet);
> > +             frame.level =3D cb->level;
> > +             frame.skb =3D skb;
> > +             /* Process this 'coalesced' frame. */
> > +             err =3D quic_frame_process(sk, &frame, gfp);
>
> [Severity: Medium]
> What stops packet processing once a frame has closed the connection?
>
> quic_frame_connection_close_process() moves the socket to
> QUIC_SS_CLOSED and returns frame->len. quic_frame_process() then
> returns 0, so neither caller notices.
>
> In quic_packet_handshake_process() the loop carries on. It marks the
> PN, may update the loss timer if an earlier frame was an ACK, and
> decrypts and processes any remaining coalesced long-header packets in
> the datagram against the closed socket. After the loop,
> quic_outq_transmit() runs if ack_immediate was set, QUIC_TIMER_SACK may
> be armed, and QUIC_TIMER_PATH is always reset. The same epilogue also
> runs after quic_packet_version_process() has closed the socket through
> quic_packet_local_close().
>
> In quic_packet_app_process() the code falls through into
> quic_packet_app_process_done(). That may start alternate path probing
> or unbind path 1, queue MAX_STREAMS frames and update the loss timer.
> quic_is_established() is now false, so it then takes the "not yet
> established" branch, sets sack_flag to QUIC_SACK_FLAG_XMIT and arms
> QUIC_TIMER_SACK.
>
> The timer handlers check quic_is_closed(), so this does not seem to
> crash. However, RFC 9000 Section 10.2.2 says an endpoint in the
> draining state MUST NOT send any packets, and quic_outq_transmit() does
> not look at the socket state.
>
> Should both paths check quic_is_closed(sk) after quic_frame_process(),
> and at the top of the coalesced loop, and stop before doing any of the
> post-processing?
>
> > +             if (err) {
> > +                     QUIC_INC_STATS(net, QUIC_MIB_PKT_INVFRMDROP);
> > +                     break;
> > +             }
> > +             /* Mark packet number as received for ACK generation. */
> > +             err =3D quic_pnspace_mark(space, cb->number, gfp);
> > +             if (err)
> > +                     break;
> > +
> > +             /* rfc9000#section-13.4.1:
> > +              *
> > +              * On receiving an IP packet with an ECT(0), ECT(1), or E=
CN-CE
> > +              * codepoint, an ECN-enabled endpoint accesses the ECN fi=
eld
> > +              * and increases the corresponding ECT(0), ECT(1), or ECN=
-CE
> > +              * count. These ECN counts are included in subsequent ACK
> > +              * frames.
> > +              */
> > +             quic_pnspace_inc_ecn_local(space, quic_get_msg_ecn(skb));
> > +
> > +             if (paths->validated)
> > +                     goto skip;
> > +
> > +             /* Increase anti-amplification credit if not validated. *=
/
> > +             paths->ampl_rcvlen +=3D cb->number_offset + cb->length;
> > +             if (cb->level =3D=3D QUIC_CRYPTO_HANDSHAKE) {
> > +                     /* rfc9000#section-8.1:
> > +                      *
> > +                      * Once an endpoint has successfully processed a
> > +                      * Handshake packet from the peer, it can conside=
r the
> > +                      * peer address to have been validated.
> > +                      *
> > +                      * On the server this is PeerCompletedAddressVali=
dation
> > +                      * (rfc9002#appendix-A.8), so set validated here.=
  On
> > +                      * the client, PeerCompletedAddressValidation req=
uires a
> > +                      * Handshake ACK or handshake confirmation, so va=
lidated
> > +                      * is set when has_sack or on HANDSHAKE_DONE.
> > +                      *
> > +                      * Clean up transmitted initial packets on both s=
ides.
> > +                      */
> > +                     if (quic_is_serv(sk) || packet->has_sack)
> > +                             paths->validated =3D 1;
> > +                     if (quic_crypto(sk, QUIC_CRYPTO_INITIAL)->recv_re=
ady)
> > +                             quic_outq_space_discard(sk, QUIC_CRYPTO_I=
NITIAL,
> > +                                                     gfp);
> > +             }
> > +
> > +skip:
> > +             if (packet->has_sack) {
> > +                     /* rfc9002#section-6:
> > +                      *
> > +                      * QUIC senders use acknowledgments to detect los=
t
> > +                      * packets and a PTO to ensure acknowledgments ar=
e
> > +                      * received.
> > +                      */
> > +                     quic_outq_retransmit_mark(sk, cb->level);
> > +                     quic_outq_update_loss_timer(sk);
> > +             }
> > +
> > +             /* rfc9000#section-7.2: Upon first receiving an Initial o=
r Retry
> > +              * packet from the server, the client uses the Source Con=
nection
> > +              * ID supplied by the server as the Destination Connectio=
n ID
> > +              * for subsequent packets, including any 0-RTT packets.
> > +              */
> > +             if (!is_serv && !paths->serv_scid) {
> > +                     conn_id =3D quic_conn_id_active(quic_dest(sk));
> > +                     quic_conn_id_update(conn_id, packet->scid.data,
> > +                                         packet->scid.len);
> > +                     paths->serv_scid =3D 1;
> > +             }
> > +
> > +             if (!packet->ack_eliciting)
> > +                     goto next; /* No ACK-eliciting frame: skip ACK. *=
/
> > +
> > +             if (packet->ack_immediate || cb->number < space->max_pn_s=
een)
> > +                     ack_immediate =3D true;
> > +
> > +             /* On server, don't arm ACK timer for Initial; next hands=
hake
> > +              * msg can bundle the ACK.
> > +              */
> > +             space->need_sack =3D 1; /* ACK needed for this packet spa=
ce. */
> > +             if (cb->level !=3D QUIC_CRYPTO_INITIAL || !is_serv) {
> > +                     ack_eliciting =3D true;
> > +                     goto next;
> > +             }
> > +
> > +             /* rfc9000#section-14.1:
> > +              *
> > +              * A server MUST discard an Initial packet that is carrie=
d in a
> > +              * UDP datagram with a payload that is smaller than the
> > +              * smallest allowed maximum datagram size of 1200 bytes. =
A
> > +              * server MAY also immediately close the connection by se=
nding
> > +              * a CONNECTION_CLOSE frame with an error code of
> > +              * PROTOCOL_VIOLATION.
> > +              */
> > +             uh =3D udp_hdr(skb);
> > +             if (ntohs(uh->len) < sizeof(*uh) + QUIC_MIN_UDP_PAYLOAD) =
{
> > +                     cb->errcode =3D QUIC_TRANSPORT_ERROR_PROTOCOL_VIO=
LATION;
> > +                     err =3D -EINVAL;
> > +                     break;
> > +             }
> > +next:
> > +             err =3D 0;
> > +             cb->resume =3D 0; /* Clear resume for next decryption */
>
> [Severity: High]
> Should cb->sync be cleared before moving on to the next coalesced
> packet?
>
> quic_packet_get_alpn() sets cb->sync =3D 1 so the Initial is decrypted
> synchronously in workqueue context, and nothing clears it afterwards.
> The skb can then reach this function in atomic context with the flag
> still set:
>
>         quic_packet_listen_process()              /* workqueue */
>           quic_packet_get_alpn()                  /* cb->sync =3D 1 */
>           quic_listen_sock_switch()
>             quic_packet_process(nsk, skb, GFP_KERNEL)
>               quic_packet_listen_process()
>                 quic_accept_sock_exists()
>                   local_bh_disable(); bh_lock_sock_nested(sk);
>                   sk->sk_backlog_rcv()
>                     quic_packet_handshake_process(sk, skb, GFP_ATOMIC)
>
> The Initial itself takes the cb->resume fast path. The next: block then
> clears cb->resume and cb->number_len but leaves cb->sync at 1.
>
> The next coalesced packet (Handshake, 0-RTT or a trailing 1-RTT packet)
> goes through quic_crypto_payload_protect() with cb->sync set. If an
> async AEAD implementation returns -EINPROGRESS or -EBUSY, it calls
> crypto_wait_req(), which sleeps with BHs disabled and the socket
> spinlock held.
>
> Should quic_packet_get_alpn() clear cb->sync once its decrypt is done,
> or should the next: block reset it along with cb->resume?
>
> > +             /* Reset to mark header decryption incomplete. */
> > +             cb->number_len =3D 0;
> > +             /* Advance skb pointer to next QUIC packet. */
> > +             skb_pull(skb, cb->number_offset + cb->length);
> > +     }
> > +     if (paths->blocked) {
> > +             /* The path was previously blocked due to the
> > +              * anti-amplification limit. Now that additional credit m=
ay be
> > +              * available, unblock the path and update the loss timer =
to
> > +              * allow transmission of pending frames.
> > +              */
> > +             paths->blocked =3D 0;
> > +             quic_outq_update_loss_timer(sk);
> > +     }
> > +     if (ack_immediate) {
> > +             quic_outq_transmit(sk, gfp);
> > +             goto out;
> > +     }
> > +     if (inq->sack_flag =3D=3D QUIC_SACK_FLAG_NONE && ack_eliciting) {
> > +             /* ACKs are not sent immediately, as they are typically b=
undled
> > +              * with other TLS messages from userspace. If userspace d=
oesn't
> > +              * send anything, start the ack_delay timer to ensure ACK=
s are
> > +              * eventually transmitted.
> > +              */
> > +             quic_timer_reset(sk, QUIC_TIMER_SACK, inq->max_ack_delay)=
;
> > +             inq->sack_flag =3D QUIC_SACK_FLAG_XMIT;
> > +     }
> > +out:
> > +     quic_timer_reset(sk, QUIC_TIMER_PATH, paths->keepalive_interval);
> > +
> > +     if (err)
> > +             return quic_packet_process_error(sk, skb, err);
> > +     consume_skb(skb);
> > +     return 0;
> > +}
> > +
> > +/* Check if the packet arrived on an alternate path. If so and no alte=
rnate
> > + * connection ID is available, sends a RETIRE_CONNECTION_ID frame to r=
equest a
> > + * new one.
> > + */
> > +static int quic_packet_path_alt_detect(struct sock *sk, struct sk_buff=
 *skb,
> > +                                    gfp_t gfp)
> > +{
> > +     struct quic_conn_id_set *source =3D quic_source(sk);
> > +     struct quic_conn_id_set *dest =3D quic_dest(sk);
> > +     struct quic_packet *packet =3D quic_packet(sk);
> > +     struct quic_skb_cb *cb =3D QUIC_SKB_CB(skb);
> > +     u64 seqno;
> > +
> > +     /* Detect alternate path if migration occurred. */
> > +     cb->path =3D quic_path_detect_alt(quic_paths(sk), &packet->daddr,
> > +                                     &packet->saddr, sk);
> > +     if (!cb->path ||
> > +         quic_conn_id_select_alt(dest, cb->seqno =3D=3D source->active=
->number))
> > +             return 0;
> > +
> > +     /* Send RETIRE_CONNECTION_ID frame to request a new dest connecti=
on ID
> > +      * if no alternative one.
> > +      */
> > +     seqno =3D quic_conn_id_first_number(dest);
> > +     quic_outq_transmit_frame(sk, QUIC_FRAME_RETIRE_CONNECTION_ID, &se=
qno, 0,
> > +                              false, gfp);
> > +     return -EAGAIN;
> > +}
> > +
> > +/* Process detected connection migration. Either initiate probing on a=
 newly
> > + * discovered alternate path or finalize migration if new path is now =
active.
> > + */
> > +static void quic_packet_path_alt_process(struct sock *sk, struct sk_bu=
ff *skb,
> > +                                      gfp_t gfp)
> > +{
> > +     struct quic_path_group *paths =3D quic_paths(sk);
> > +     struct quic_skb_cb *cb =3D QUIC_SKB_CB(skb);
> > +
> > +     if (cb->path) {
> > +             /* Start path probe for connection migration if an altern=
ate
> > +              * path is detected and connection migration has not yet =
been
> > +              * initiated.
> > +              */
> > +             if (quic_path_alt_state(paths, QUIC_PATH_ALT_NONE))
> > +                     quic_outq_probe_path_alt(sk, true, gfp);
> > +             return;
> > +     }
> > +
> > +     if (!quic_packet(sk)->non_probing ||
> > +         !quic_path_alt_state(paths, QUIC_PATH_ALT_SWAPPED))
> > +             return;
> > +
> > +     /* Connection migration is complete: free old path resources if t=
his is
> > +      * a non-probing, highest-numbered received packet after the new =
path
> > +      * was successfully swapped in as active.
> > +      */
> > +     quic_path_unbind(sk, paths, 1);
> > +     /* A frame created after the swap is still tagged with the old pa=
th,
> > +      * which this unbind has just zeroed.
> > +      */
> > +     quic_outq_update_path(sk);
> > +     quic_conn_id_set_alt(quic_dest(sk), NULL);
> > +     /* Update the active source connection ID after connection migrat=
ion.
> > +      * This ID is not used in 1-RTT packets but is tracked to detect
> > +      * changes in the destination connection ID of incoming packets. =
If the
> > +      * ID remains the same, it likely indicates a NAT rebinding rathe=
r than
> > +      * a true migration, and there's no need to use a new connection =
ID for
> > +      * the new path.
> > +      */
> > +     quic_conn_id_update_active(quic_source(sk), cb->seqno);
> >  }
> >
> > +/* Final processing steps for a 1-RTT QUIC packet. */
> > +static int quic_packet_app_process_done(struct sock *sk, struct sk_buf=
f *skb,
> > +                                     gfp_t gfp)
> > +{
> > +     struct quic_pnspace *space =3D quic_pnspace(sk, QUIC_CRYPTO_APP);
> > +     struct quic_stream_table *streams =3D quic_streams(sk);
> > +     struct quic_path_group *paths =3D quic_paths(sk);
> > +     struct quic_packet *packet =3D quic_packet(sk);
> > +     struct quic_skb_cb *cb =3D QUIC_SKB_CB(skb);
> > +     struct quic_inqueue *inq =3D quic_inq(sk);
> > +     s64 max_bidi, max_uni;
> > +     u8 frame;
> > +
> > +     /* Only process migration on the latest PN seen. */
> > +     if (cb->number =3D=3D space->max_pn_seen)
> > +             quic_packet_path_alt_process(sk, skb, gfp);
> > +
> > +     if (packet->has_sack) {
> > +             /* rfc9002#section-6:
> > +              *
> > +              * QUIC senders use acknowledgments to detect lost packet=
s and
> > +              * a PTO to ensure acknowledgments are received.
> > +              */
> > +             quic_outq_retransmit_mark(sk, QUIC_CRYPTO_APP);
> > +             quic_outq_update_loss_timer(sk);
> > +     }
> > +
> > +     if (quic_stream_max_streams_update(streams, &max_uni, &max_bidi))=
 {
> > +             /* Stream limits changed: advertise updated credits. Rest=
ore the
> > +              * pending flag on send failure so a later packet retries=
.
> > +              */
> > +             if (max_uni) {
> > +                     frame =3D QUIC_FRAME_MAX_STREAMS_UNI;
> > +                     if (quic_outq_transmit_frame(sk, frame, &max_uni,=
 0,
> > +                                                  true, gfp))
> > +                             streams->recv.uni_pending =3D 1;
> > +             }
> > +             if (max_bidi) {
> > +                     frame =3D QUIC_FRAME_MAX_STREAMS_BIDI;
> > +                     if (quic_outq_transmit_frame(sk, frame, &max_bidi=
, 0,
> > +                                                  true, gfp))
> > +                             streams->recv.bidi_pending =3D 1;
> > +             }
> > +     }
> > +
> > +     if (!packet->ack_eliciting)
> > +             goto out; /* No ACK-eliciting frame: skip ACK. */
> > +
> > +     if (packet->ack_immediate || cb->number < space->max_pn_seen ||
>
> [Severity: High]
> Can this condition ever detect a gap?
>
> quic_pnspace_mark() has already run by the time we get here. It moves
> space->max_pn_seen up to cb->number whenever cb->number is larger. So
> cb->number < space->max_pn_seen is only true for a packet that arrives
> late, after a higher-numbered one.
>
> A packet that arrives after a loss creates or extends a hole in the PN
> map. It always sees cb->number =3D=3D space->max_pn_seen and takes the
> delayed path.
>
> RFC 9000 Section 13.2.1 asks for an immediate ACK in two cases:
>
> - the packet number is lower than one already received, or
> - it is higher than the highest one received, with missing packets in
>   between.
>
> Only the first case is handled, here and in the matching check in
> quic_packet_handshake_process().
>
> Say packet N is lost and N+1, N+2 and N+3 arrive. The sender does not
> learn about the hole until QUIC_TIMER_SACK fires (max_ack_delay, 25 ms
> by default). For stream data the reader cannot drain past the hole
> either, so no flow-control ACK helps. Packet-threshold loss detection
> at the sender is delayed by that amount on every loss.
>
> Could the previous max_pn_seen be saved before quic_pnspace_mark(), or
> could quic_pnspace_mark() report whether this packet left a gap? It
> already computes quic_pnspace_has_gap().
>
> > +         cb->path) {
> > +             space->need_sack =3D 1; /* ACK needed for this packet spa=
ce. */
> > +             space->sack_path =3D cb->path; /* ACK on same path as pac=
ket. */
> > +             space->sack_pending =3D 0;
> > +             goto out;
> > +     }
> > +
> > +     /* Start ack delay timer to generate ACK frames on 1-RTT level th=
en
> > +      * transmit all pending ACKs.
> > +      */
> > +     if (inq->sack_flag =3D=3D QUIC_SACK_FLAG_NONE)
> > +             quic_timer_reset(sk, QUIC_TIMER_SACK, inq->max_ack_delay)=
;
> > +     inq->sack_flag =3D QUIC_SACK_FLAG_APP;
>
> [Severity: High]
> Is there anything that bounds how many ack-eliciting packets can be
> received before an ACK goes out?
>
> A non-FIN STREAM frame sets packet->ack_eliciting but not
> packet->ack_immediate. Take an in-order 1-RTT packet on path 0. After
> quic_pnspace_mark(), cb->number equals space->max_pn_seen, and cb->path
> is 0. So the immediate branch above is skipped and the ACK is always
> left to QUIC_TIMER_SACK. Nothing counts the ack-eliciting packets
> received since the last ACK.
>
> RFC 9000 Section 13.2.2 says a receiver SHOULD send an ACK after
> receiving at least two ack-eliciting packets. Without that, a
> unidirectional transfer has no ACK clock. The receiver has nothing of
> its own to send. The only other trigger is quic_inq_flow_control(),
> which needs the reader to consume window >> QUIC_INQ_RWND_SHIFT bytes,
> about 64 KB with the default stream window.
>
> The initial congestion window is well below that. So during slow start
> each flight stalls for the full max_ack_delay (25 ms by default),
> whatever the path RTT.
>
> Should quic_packet_app_process_done() count ack-eliciting packets and
> set need_sack once a threshold is reached, either two or something
> configurable?
>
> > +     space->sack_pending =3D 1;
> > +
> > +out:
> > +     if (quic_is_established(sk)) {
> > +             /* If connection is established, send ACKs immediately.  =
Reuse
> > +              * ack_delay as an idle timer.
> > +              */
> > +             if (inq->sack_flag =3D=3D QUIC_SACK_FLAG_NONE)
> > +                     quic_timer_reset(sk, QUIC_TIMER_IDLE, inq->timeou=
t);
> > +             quic_outq_transmit(sk, gfp);
> > +     } else if (inq->sack_flag =3D=3D QUIC_SACK_FLAG_NONE) {
> > +             /* If not yet established, ACKs are not sent immediately,=
 as
> > +              * they are typically bundled with other TLS messages fro=
m
> > +              * userspace. If userspace doesn't send anything, start t=
he
> > +              * ack_delay timer to ensure ACKs are eventually transmit=
ted.
> > +              */
> > +             inq->sack_flag =3D QUIC_SACK_FLAG_XMIT;
> > +             quic_timer_reset(sk, QUIC_TIMER_SACK, inq->max_ack_delay)=
;
> > +     }
> > +     /* Shared path timer: keepalive when not ALT probing. */
> > +     if (!quic_path_alt_state(paths, QUIC_PATH_ALT_PROBING))
> > +             quic_timer_reset(sk, QUIC_TIMER_PATH,
> > +                              paths->keepalive_interval);
> > +     consume_skb(skb);
> > +     return 0;
> > +}
> > +
> > +/* Process an incoming 1-RTT packet. */
> >  static int quic_packet_app_process(struct sock *sk, struct sk_buff *sk=
b,
> >                                  gfp_t gfp)
> >  {
> > -     kfree_skb(skb);
> > -     return -EOPNOTSUPP;
> > +     struct quic_pnspace *space =3D quic_pnspace(sk, QUIC_CRYPTO_APP);
> > +     struct quic_crypto *crypto =3D quic_crypto(sk, QUIC_CRYPTO_APP);
> > +     struct quic_packet *packet =3D quic_packet(sk);
> > +     struct quic_skb_cb *cb =3D QUIC_SKB_CB(skb);
> > +     struct net *net =3D sock_net(sk);
> > +     struct quic_frame frame =3D {};
> > +     u8 taglen, key_phase;
> > +     int err =3D 0;
> > +
> > +     if (cb->errcode) /* Re-entered after backlog scheduling. */
> > +             goto err;
> > +
> > +     if (!quic_packet_addrs_valid(sk, skb, false)) {
> > +             kfree_skb(skb);
> > +             return -EINVAL;
> > +     }
> > +
> > +     sock_rps_save_rxhash(sk, skb);
> > +
> > +     quic_packet_reset(packet); /* Reset packet for new parsing. */
> > +     if (!quic_hdr(skb)->fixed && !quic_inq(sk)->grease_quic_bit) {
> > +             /* rfc9000#section-17.3.1:
> > +              *
> > +              * Packets containing a zero value for this bit are not v=
alid
> > +              * packets in this version and MUST be discarded.
> > +              *
> > +              * rfc9287#section-3:
> > +              *
> > +              * An endpoint that advertises the grease_quic_bit transp=
ort
> > +              * parameter MUST accept packets with the QUIC Bit set to=
 a
> > +              * value of 0.
> > +              */
> > +             QUIC_INC_STATS(net, QUIC_MIB_PKT_INVHDRDROP);
> > +             err =3D -EINVAL;
> > +             goto err;
> > +     }
> > +
> > +     if (cb->seqno =3D=3D -1) {
> > +             /* No valid matched connection ID was found, so treat thi=
s as a
> > +              * potential stateless reset packet.
> > +              */
> > +             err =3D quic_packet_stateless_reset_process(sk, skb, gfp)=
;
> > +             if (err)
> > +                     goto err;
> > +             return 0;
> > +     }
> > +
> > +     if (!crypto->recv_ready) {
> > +             /* Queue to backlog until 1-RTT keys are ready. */
> > +             quic_packet_backlog_tail(sk, skb);
> > +             return 0;
> > +     }
> > +     /* Calculate Payload Length. */
> > +     cb->number_offset =3D QUIC_CONN_ID_DEF_LEN + QUIC_HLEN;
> > +     cb->length =3D (u16)(skb->len - cb->number_offset);
> > +
> > +     /* draft-banks-quic-disable-encryption#section-2.1:
> > +      *
> > +      * Advertising the disable_1rtt_encryption transport parameter
> > +      * indicates that the endpoint wishes to disable encryption for 1=
-RTT
> > +      * packets.  If successfully negotiated, all packets that would
> > +      * normally be encrypted with the 1-RTT key are instead sent as
> > +      * cleartext; both header and packet protections are disabled.
> > +      */
> > +     taglen =3D quic_packet_taglen(packet);
> > +     if (!taglen) { /* Indicates disable_1rtt_encryption was negotiate=
d. */
> > +             cb->number_len =3D quic_hdr(skb)->pnl + 1;
>
> [Severity: Medium]
> Can a stale cb->crypto_err from an earlier coalesced packet make this
> packet fail?
>
> Suppose async decryption of a long-header packet in the datagram fails.
> quic_crypto_done() stores the error in cb->crypto_err, and the skb
> comes back through quic_packet_flush_rxq() with cb->resume set.
> quic_crypto_decrypt() returns cb->crypto_err, and
> quic_packet_handshake_process() skips only that packet via goto next.
> The next: block clears cb->resume and cb->number_len but leaves
> cb->crypto_err alone. Nothing else in net/quic clears it either.
>
> If the rest of the datagram is a short-header packet, it goes to
> quic_packet_app_process(). With disable_1rtt_encryption negotiated,
> taglen is 0, so cb->resume is set to 1 here. quic_crypto_decrypt() then
> reads the leftover error:
>
>         quic_packet_app_process()
>           cb->resume =3D 1
>           quic_crypto_decrypt()
>             if (cb->resume) err =3D cb->crypto_err;  /* stale -EBADMSG */
>
> A valid cleartext 1-RTT packet is dropped and counted against the
> QUIC_CRYPTO_APP rx_fails. Enough of these could eventually close the
> connection with AEAD_LIMIT_REACHED.
>
> Should cb->crypto_err be cleared in the next: block, or wherever
> cb->resume is set for the cleartext case?
>
> > +             cb->resume =3D 1;
> > +     }
> > +     /* Associate skb with sk to ensure sk is valid during async decry=
ption
> > +      * completion.
> > +      */
> > +     WARN_ON_ONCE(!skb_set_owner_sk_safe(skb, sk));
> > +
> > +     /* Set highest received PN for PN decode during decryption if pac=
ket
> > +      * number will be reconstructed in quic_crypto_decrypt().
> > +      */
> > +     if (cb->resume || !cb->number_len)
> > +             cb->number =3D space->max_pn_seen;
> > +     cb->crypto_done =3D quic_packet_decrypt_done;
> > +     err =3D quic_crypto_decrypt(crypto, skb, gfp);
> > +     if (err) {
> > +             if (err =3D=3D -EKEYEXPIRED) {
> > +                     cb->errcode =3D QUIC_TRANSPORT_ERROR_AEAD_LIMIT_R=
EACHED;
> > +                     goto err;
> > +             }
> > +             if (err =3D=3D -EINPROGRESS) {
> > +                     QUIC_INC_STATS(net, QUIC_MIB_PKT_DECBACKLOGS);
> > +                     return err;
> > +             }
> > +             if (err =3D=3D -EKEYREVOKED) {
> > +                     quic_packet_deferred_schedule(skb);
> > +                     return err;
> > +             }
> > +             QUIC_INC_STATS(net, QUIC_MIB_PKT_DECDROP);
> > +             goto err;
> > +     }
> > +     if (cb->key_update) {
> > +             /* Notify application of the key update with new key phas=
e. */
> > +             key_phase =3D cb->key_phase;
> > +             quic_inq_event_recv(sk, QUIC_EVENT_KEY_UPDATE, &key_phase=
,
> > +                                 sizeof(key_phase), gfp);
> > +     }
> > +     if (!cb->resume) /* Synchronous decrypt (fast path). */
> > +             QUIC_INC_STATS(net, QUIC_MIB_PKT_DECFASTPATHS);
> > +     if (quic_hdr(skb)->reserved) {
> > +             /* rfc9000#section-17.2:
> > +              *
> > +              * An endpoint MUST treat receipt of a packet that has a
> > +              * non-zero value for these bits after removing both pack=
et and
> > +              * header protection as a connection error of type
> > +              * PROTOCOL_VIOLATION.
> > +              */
> > +             QUIC_INC_STATS(net, QUIC_MIB_PKT_INVHDRDROP);
> > +             cb->errcode =3D QUIC_TRANSPORT_ERROR_PROTOCOL_VIOLATION;
> > +             err =3D -EINVAL;
> > +             goto err;
> > +     }
> > +
> > +     pr_debug("%s: recvd, num: %llu, len: %d\n", __func__, cb->number,
> > +              skb->len);
> > +
> > +     /* Use packet arrival time as current (may be from backlog). */
> > +     space->time =3D cb->time;
> > +     quic_cong(sk)->time =3D cb->time;
> > +     err =3D quic_pnspace_check(space, cb->number);
> > +     if (err) {
> > +             if (err > 0) { /* ACK if PN already marked. */
> > +                     packet->ack_eliciting =3D 1;
> > +                     goto out;
> > +             }
> > +             /* Drop if packet number is outside ACK tracking range. *=
/
> > +             QUIC_INC_STATS(net, QUIC_MIB_PKT_INVNUMDROP);
> > +             goto err;
> > +     }
> > +
> > +     if (cb->number >=3D space->max_pn_seen) {
> > +             /* Only detect migration on the latest PN seen. */
> > +             err =3D quic_packet_path_alt_detect(sk, skb, gfp);
> > +             if (err)
> > +                     goto err;
> > +     }
> > +
> > +     /* Prepare a 'coalesced' frame for parsing and processing. */
> > +     frame.data =3D skb->data + cb->number_offset + cb->number_len;
> > +     frame.len =3D cb->length - cb->number_len - taglen;
> > +     frame.path =3D cb->path;
> > +     frame.skb =3D skb;
> > +     /* Process this 'coalesced' frame. */
> > +     err =3D quic_frame_process(sk, &frame, gfp);
> > +     if (err) {
> > +             QUIC_INC_STATS(net, QUIC_MIB_PKT_INVFRMDROP);
> > +             goto err;
> > +     }
> > +     /* Mark packet number as received for ACK generation. */
> > +     err =3D quic_pnspace_mark(space, cb->number, gfp);
> > +     if (err)
> > +             goto err;
> > +
> > +     /* rfc9000#section-13.4.1:
> > +      *
> > +      * On receiving an IP packet with an ECT(0), ECT(1), or ECN-CE
> > +      * codepoint, an ECN-enabled endpoint accesses the ECN field and
> > +      * increases the corresponding ECT(0), ECT(1), or ECN-CE count. T=
hese
> > +      * ECN counts are included in subsequent ACK frames.
> > +      */
> > +     quic_pnspace_inc_ecn_local(space, quic_get_msg_ecn(skb));
> > +
> > +out:
> > +     return quic_packet_app_process_done(sk, skb, gfp);
> > +
> > +err:
> > +     return quic_packet_process_error(sk, skb, err);
> >  }
> >
> >  int quic_packet_process(struct sock *sk, struct sk_buff *skb, gfp_t gf=
p)
>
> [Severity: Medium]
> Does skipping quic_packet_path_alt_detect() for reordered packets leave
> cb->path pointing at the wrong path?
>
> Limiting the migration decision to the highest PN makes sense. But
> cb->path is also where frame.path and space->sack_path come from. When
> a packet arrives on the alternate path with
> cb->number < space->max_pn_seen, cb->path stays 0. A PATH_CHALLENGE on
> a slower path that was overtaken by a packet on the active path is one
> example.
>
> quic_frame_path_challenge_process() then queues the PATH_RESPONSE on
> frame->path, which is path 0. quic_packet_app_process_done() also sends
> the immediate ACK on path 0. RFC 9000 Section 8.2.2 requires
> PATH_RESPONSE to be sent on the path where the PATH_CHALLENGE was
> received, so the peer's validation of that path fails whenever the
> challenge is reordered.
>
> Could the arrival path be determined for every packet, with only the
> migration actions restricted to the latest PN? Those are requesting a
> new CID and starting a probe. quic_path_detect_alt() also records the
> alternate addresses as a side effect, so the split may need some care.
>
> [Severity: Medium]
> Does cb->path go stale when the frames in this packet swap the paths?
>
> A 1-RTT packet carrying PATH_RESPONSE that arrives on the probed path
> gets cb->path =3D 1 from quic_packet_path_alt_detect(), and that value is
> copied into frame.path here. quic_frame_path_response_process() then
> calls quic_path_swap(), so the validated path becomes path[0] and the
> old one becomes path[1]. It also sets frame->path =3D 0. Only the local
> frame is updated; QUIC_SKB_CB(skb)->path stays 1.
>
> quic_packet_app_process_done() then uses the stale value twice:
>
> - The immediate-ACK branch is taken because cb->path is set.
>   space->sack_path =3D cb->path then schedules the ACK on path[1], which
>   is now the old path and may no longer work.
> - quic_packet_path_alt_process() returns early because cb->path is
>   set. If the same packet also carried a non-probing frame, the
>   migration is not finalized: path 1 is not unbound and the active
>   source CID is not updated.
>
> Should cb->path be refreshed from frame.path after quic_frame_process()
> returns, or should the swap update the skb control block directly?
>
> [Severity: Medium]
> Can the CONNECTION_CLOSE generated here ever leave the host when the
> error came from a 0-RTT packet?
>
> For QUIC_PACKET_0RTT, quic_packet_handshake_header_process() sets
> packet->level to QUIC_CRYPTO_EARLY, and the loop copies it into
> cb->level. Any error that sets cb->errcode on such a packet ends up
> here with cb->level =3D=3D QUIC_CRYPTO_EARLY. Examples are the AEAD limit=
,
> non-zero reserved bits, a frame not allowed in 0-RTT, and a frame
> encoding error:
>
>         quic_packet_process_error()
>           quic_outq_transmit_close(sk, ..., QUIC_CRYPTO_EARLY)
>             quic_outq_transmit_frame(sk, QUIC_FRAME_CONNECTION_CLOSE, ...=
)
>               frame->level =3D QUIC_CRYPTO_EARLY
>             quic_outq_transmit()
>
> quic_outq_transmit() only calls quic_outq_transmit_ctrl() for
> QUIC_CRYPTO_INITIAL, QUIC_CRYPTO_HANDSHAKE and QUIC_CRYPTO_APP.
> quic_outq_transmit_ctrl() skips frames whose level does not match. A
> server never sends 0-RTT packets, so the frame just sits on
> outq->control_list while the socket moves to QUIC_SS_CLOSED. The client
> never gets a CONNECTION_CLOSE and only finds out through its idle
> timeout.
>
> RFC 9000 Section 10.2.3 expects the close to go out in an Initial,
> Handshake or 1-RTT packet. Should QUIC_CRYPTO_EARLY be mapped to a
> level the server can actually send on before calling
> quic_outq_transmit_close()? That could be QUIC_CRYPTO_APP when 1-RTT
> send keys are installed, and Handshake or Initial otherwise.
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/cover.1797120240.git.lucien.xin%40gmail.com
