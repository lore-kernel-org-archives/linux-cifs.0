Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797120348;
	b=mN4MghcPry94PD9LxY14XhzSEt0RwAHLd9BB2NHC2VJ6uniGkoKE7Rk1NmVQVWrBZoV0
	 Tmy9h23wYemriJ+SKG3Fb/MsyhP93DCue4b3MUlxP0u7JXJOikpXvLTxHt03cIzKndbaj
	 5SJWTvBAO91kDuS88tsqARWIK/xmXpnJ080l7Nvy62JRGZWana2R7SZavtfs1Iv73ctdK
	 RBMLR6RLblTp8cpep6LcHfO20aVPSmH4nMNeR+vXr6ijOAMJDm8VCoXB5oYpGEbjts2jd
	 QYbahWHG4f1pBfVNRGnD50/A4F175hvNDgC8QzbqtQadgZq5ol2ih2Hka9RyMwIN6CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797120348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=u6KyAaTpnyyPnAgboesRioeGo+diqyJs58M+7GnHoS4=;
	b=4FI2pwDEGdplbGAdZEgC9Y1K9RxZkaxu44mU1paRezAqb/HtJraLXKvmuM7jNYjEbQpJ
	 z3BQMw2H7TYhSIsSuDOSkeMgL4XaDADR3WdQ4HH3hqHoHlHj099pnN/t0r8U0qvCN2sOX
	 W+hgEyWZPQl3sGF27SyuU1uvKuqG67qYQcXe+1SjYI8OZs7jyHOIEFVN87tPMVAgr6gNK
	 AkP5OGuZ6UNc0DkyM/SCVpK3y9ZBoaOSMOvY00ams+6jOXc20+CmO7iT3JhL5oUAN3Zhy
	 H/rA9xbvGs3uxk4w3j8yFno7rgIF2MrL50wH5KdeiEUUfL814j33aMxspRFo6Og5sCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SZj2OTp0;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF8F9606A31A
	for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 00:05:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF8F9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SZj2OTp0
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94b0803169eso38333085a.3
        for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 16:05:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797120347; x=1797725147; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=u6KyAaTpnyyPnAgboesRioeGo+diqyJs58M+7GnHoS4=;
        b=SZj2OTp0dKu6BlQVgiOcqKfvgd1sve1bNjPCID/Sv6+n8HUEFCzNYx0Oy5vMq++91A
         L+csmvyYNgKrIKmtyop00/12Avgtp2+yNuX2hC7VoA21kj6uA7DBzGkjAhfwW2ZtWO6/
         9WwiIQQ9h2KzBbfUusAk3GQcGs2+PUJmN1aBOnL5KyZ7fSpNfxshaKISjX8ikhUGG9Lf
         ciQZvqW5EemX3Y35FiZQGET/vxAArZLKQWcK2oCwJg2u4PNqYRMNCxe5NPl2QREdfl9T
         Po23oGbegcTOhF1PzbDq6frgm+qDf4wFloKtf7FMKulPRZdlPwmNMBuSTzF6cMNhGAHI
         wNVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797120347; x=1797725147;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u6KyAaTpnyyPnAgboesRioeGo+diqyJs58M+7GnHoS4=;
        b=ha/LHS6lgYjZRA23OIB8ERePH6rmNmQqXlMiNOWEOngnR5ba+VRwBQCrJD6pBmNVcb
         qN5aNq/zXoCBuGnP5fl/ik6re2p1hJFjTA0dY6KcTxsXsS5FtQSDZROxa5KSG5zokUmX
         hhrPnvTiEiw1kANUvPELi14mwxiqTExeVguyQXBOHOcGLje36qyUJzxZQpiAluZ8HnG+
         ROw7OuyQ4NH2CavgCPn+ttTjY4GN727iStS9UuYxpZInWA+plo3Yy+HdZcAExmfU0tR6
         jI4gaz0MWCnkGtfN4pQtN/ygVjcuEfD0h6wUv1AaZc9WmgsiJ3EDrA3Gb1GgEmt6FziH
         npGg==
X-Forwarded-Encrypted: i=1; AL+hErE3EweSzs98xlxK3nUluw3R3rOkxrC67xXmufE8BbfS8uUm0CvcTjFTbw4KEVDgnAE/b1TQShIjf/Yu@vger.kernel.org
X-Gm-Message-State: APuU4Z+B2Tg8oQyya5JvCD4Hu0a2n4vpudTNzam6TndJrJExCz6CLEny
	b0R0/uQzukboSWLFVqTYQNjJ6PAUWaTrRbx8EPoM+XKpaOdMy9S4JNM1
X-Gm-Gg: AZFdTZdugOxBN4WewAnfF6TbvENtr7jYutE0XQXI4tyhaPDHPtJtDfEsPGZsPlE6EZD
	Ie3SOVkp4AvcWJBVmy+eQrrnQaHtH8sA3FJwU+xwdZdEeAYRsM+smv8KK39r1MRomFpQ/xPTJwb
	TTZcauF07LbxEjgbth4Tizd6oGEzpjyx+OHBpIsxdBN6pYNaQ2Kg+usphEuDjbuuBaYUUTyuwXW
	Giy+Ll6vosvi482W5GiL0bH8iAgDACq6uit6eYsJS/JvRJyafZXe4cWNUSvvqWobL7UGqzuGtfC
	UxVTsj2vMWLYAVRNNbVgiamaCUqGA5u9ybWBIy3KwbjFmKh+/aGmFKndb5Z1u6+E70aSnC5UBas
	ZSroVXl6qsjY42sPQSdg0RpVNtheE1J7uH38JYnk0R8Cita9QqX5P3gq1mNHMjeHKHRDIzGmq3S
	opQsFjtncs5hhHZaEf/BCRluInMySK+auTN8Bf1XQMsa4USp4sutpPf2eoYb+Dgwf4Ef78OpVqM
	ur9ZJieKj7xqEkn21Lf00nIzTsRaMkymgG14wQzdoLde7RKzki4SCSXRTrkjyhyhmBWtD+TLntP
	8aV6f13AkdSJa3twI6FU/Yr4GwKID7jJ8ZX52ITU1gT11WgPg9jT26IK5ZdtaX4rS4KeILN+sMV
	6OidfLnGzhLZeke0O4RzWMGOZy0Et8vEvj/lSiWg84Zn6Qk83ALztvxqkHnZDWmNLXass65s=
X-Received: by 2002:a05:620a:4145:b0:939:a0f3:6aef with SMTP id af79cd13be357-94b0030b19fmr444664985a.23.1797120346052;
        Sat, 12 Dec 2026 16:05:46 -0800 (PST)
Received: from wsfd-netdev58.anl.eng.rdu2.dc.redhat.com ([66.187.232.140])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c27323300sm19211685a.23.2026.12.12.16.05.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 16:05:44 -0800 (PST)
From: Xin Long <lucien.xin@gmail.com>
To: network dev <netdev@vger.kernel.org>,
	quic@lists.linux.dev
Cc: davem@davemloft.net,
	kuba@kernel.org,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Stefan Metzmacher <metze@samba.org>,
	Moritz Buhl <mbuhl@openbsd.org>,
	Tyler Fanelli <tfanelli@redhat.com>,
	Pengtao He <hepengtao@xiaomi.com>,
	Thomas Dreibholz <dreibh@simula.no>,
	Jamie Bainbridge <jamie.bainbridge@gmail.com>,
	=?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>,
	Yaroslav Syrytsia <me@ys.lc>,
	Shardul Bankar <shardul.b@mpiricsoftware.com>,
	Hiroshi Ioka <hirochachacha@gmail.com>,
	Cristian Calin <cristian.calin@simplekube.ro>,
	Marc Blanchet <marc.blanchet@viagenie.ca>,
	Geliang Tang <geliang@kernel.org>,
	linux-cifs@vger.kernel.org,
	Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Tom Talpey <tom@talpey.com>,
	Henrique Carvalho <henrique.carvalho@suse.com>,
	kernel-tls-handshake@lists.linux.dev,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Steve Dickson <steved@redhat.com>,
	Hannes Reinecke <hare@suse.de>,
	Alexander Aring <aahringo@redhat.com>,
	David Howells <dhowells@redhat.com>,
	Matthieu Baerts <matttbe@kernel.org>,
	John Ericson <mail@johnericson.me>,
	Cong Wang <xiyou.wangcong@gmail.com>,
	"D . Wythe" <alibuda@linux.alibaba.com>,
	Jason Baron <jbaron@akamai.com>,
	illiliti <illiliti@protonmail.com>,
	Sabrina Dubroca <sd@queasysnail.net>,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Daniel Stenberg <daniel@haxx.se>,
	Andy Gospodarek <andrew.gospodarek@broadcom.com>,
	mef@scarletmail.rutgers.edu,
	paul@jakma.org,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Hangbin Liu <hangbin.liu@linux.dev>
Subject: [PATCH net-next 05/15] quic: implement frame creation functions
Date: Sat, 12 Dec 2026 19:03:50 -0500
Message-ID: <ab35fa9ae85283a9aaf21325a24ca71893cf9644.1797120240.git.lucien.xin@gmail.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797120240.git.lucien.xin@gmail.com>
References: <cover.1797120240.git.lucien.xin@gmail.com>
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch implements the frame creation operations in struct
quic_frame_ops, including quic_frame_stream_append(), which attempts
to append a stream message to a stream frame.

These functions are used for creating frames in the transmit path. For
example, STREAM frames are created via .create() and enqueued on the
stream_list, then transmitted and moved to the transmitted_list.

If a packet is detected as lost, the frames are moved back to stream_list
for retransmission.

Data path: socket -> outqueue -> [frame] -> packet -> UDP tunnel

Frame encoding relies on the quic_put_xxx() APIs previously introduced in
the common utilities patch.

Signed-off-by: Xin Long <lucien.xin@gmail.com>
Signed-off-by: Pengtao He <hepengtao@xiaomi.com>
Signed-off-by: Tyler Fanelli <tfanelli@redhat.com>
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
Signed-off-by: Shardul Bankar <shardul.b@mpiricsoftware.com>
Signed-off-by: Geliang Tang <geliang@kernel.org>
---
Sashiko:
  - Ignore the concern about the ACK frame buffer being too small for
    range. space->min_pn_seen can only be a packet number present in the
    bitmap or base_pn - 1, so range = largest - space->min_pn_seen can
    never exceed QUIC_PN_MAP_SIZE. Therefore, quic_var_len(range) is
    bounded by quic_var_len(QUIC_PN_MAP_SIZE), and the allocated buffer
    is sufficient.

  - Ignore the concern about GFP_KERNEL in quic_frame_frag_alloc(). Its
    callers, quic_frame_stream_create() and quic_frame_stream_append(), can
    only be reached from quic_sendmsg(), which runs in process context.
    Therefore, GFP_KERNEL is safe here and cannot cause a sleep-in-atomic
    issue.

  - Ignore the concern about max_frame_len - hlen underflow in
    quic_frame_stream_create() and quic_frame_stream_append(). For stream
    frames, the PMTU is always at least QUIC_PATH_MIN_PMTU (1200), so
    max_frame_len is guaranteed to be larger than the stream frame header
    length hlen. Therefore, these subtractions cannot underflow.

  - Ignore the concern about earlier PATH_CHALLENGE entropy being
    overwritten in quic_frame_path_challenge_create(). The path validation
    logic intentionally tracks only the most recently generated
    PATH_CHALLENGE entropy, so a PATH_RESPONSE is expected to match the
    latest challenge rather than any outstanding earlier challenge.
    Therefore, overwriting the shared entropy buffer is intentional and
    does not cause a valid response to be incorrectly rejected.

  - Ignore the concern about buf overflowing in
    quic_frame_connection_close_create(). phrase_len cannot exceed
    QUIC_CLOSE_PHRASE_BUFFER_SIZE (64) when close_phrase is set in a later
    patch, while QUIC_FRAME_BUF_LARGE is 100 bytes. Therefore, the encoded
    error fields and phrase always fit within buf, so quic_put_data()
    cannot overflow the stack buffer.

  - Ignore the concern about the Gap and ACK Range calculations being off
    by one in quic_frame_ack_create(). With gabs[i].start and .end
    representing inclusive packet-number bounds, RFC 9000 Section 19.3.1
    defines the ACK Range Length as largest - smallest and the Gap as
    previous_smallest - current_largest - 2. Therefore, the calculations
    here are correct and do not introduce an off-by-one error.

  - Ignore the concern about type being incremented incorrectly in
    quic_frame_ack_create(). All callers pass QUIC_FRAME_ACK to this
    function, and it intentionally selects QUIC_FRAME_ACK_ECN by adding
    quic_pnspace_has_ecn_local(space) when local ECN is enabled. Therefore,
    type cannot already be QUIC_FRAME_ACK_ECN, and the resulting frame type
    is correct.

  - Ignore the concern about the stateless reset token being derivable from
    the public QUIC Initial context in quic_frame_new_conn_id_create().
    quic_crypto_derive_secret() derives token from crypto->tx_secret[1],
    which is not used to encrypt outgoing packets and is not exposed to the
    peer. Therefore, an observer cannot derive the stateless reset token
    from the Initial packet data, and using this secret is safe.

  - Ignore the concern about quic_crypto_generate_token() overwriting the
    token flag in buf[0] in quic_frame_new_token_create(). The function
    does not overwrite the byte containing QUIC_TOKEN_FLAG_REGULAR; it
    generates the token data after the existing flag. Therefore, the token
    flag is preserved and the resulting NEW_TOKEN frame is correctly
    formatted.

  - Ignore the concern about internal events being lost when
    quic_inq_event_recv() fails. These events are best-effort notifications
    to userspace and are not required for maintaining the internal QUIC
    protocol state. If event allocation fails due to memory pressure or
    socket buffer limits, the event is intentionally dropped; userspace
    does not currently have a separate fallback notification mechanism for
    these failures.

  - Ignore the concern about active being NULL in
    quic_frame_retire_conn_id_create(). The active connection ID is
    initialized during quic_connect() or quic_accept() and may be updated
    later, but it is never set to NULL, so quic_conn_id_number(active) is
    safe here.

  - Ignore the concern about a negative sk_stream_wspace() value wrapping
    to a large u32 in quic_frame_crypto_create(). A later patch will ensure
    sk_stream_wspace() cannot be negative before quic_frame_crypto_create()
    is called, with the check enforced in quic_sendmsg().

  - Ignore the concern about the smallest calculation in
    quic_frame_ack_create(). As documented in struct quic_gap_ack_block,
    both start and end are stored as offsets from base_pn with an
    additional +1. Therefore, space->base_pn + gabs[num_gabs - 1].end
    correctly identifies the smallest acknowledged packet number.

  - Ignore the concern about u64 underflow in the range calculation in
    quic_frame_ack_create().  space->min_pn_seen is always less than
    space->base_pn, so largest cannot be less than space->min_pn_seen in
    quic_frame_ack_create().

  - Ignore the concern about O(N^2) fragment-list traversal in
    quic_frame_stream_append(). Although appending walks the fragment list
    from the head, frames are only appended under limited conditions and
    are typically filled to MSS before being transmitted, so the fragment
    list remains small in practice and a tail pointer is unnecessary.

  - Ignore the concern about a heap buffer overflow when switching from
    DATAGRAM_LEN to DATAGRAM. This function is only called with
    QUIC_FRAME_DATAGRAM in the subsequent patches; QUIC_FRAME_DATAGRAM_LEN
    is never passed as the initial type. Therefore, the length-field
    omission path cannot trigger the reported overflow.

  - Ignore the concern about duplicate STOP_SENDING frames causing
    unbounded RESET_STREAM generation. QUIC_STREAM_SEND_STATE_RESET_SENT
    (4) is greater than QUIC_STREAM_SEND_STATE_RECVD (3), so after the
    first STOP_SENDING transitions the stream to RESET_SENT, subsequent
    duplicates are caught by the existing state check and skipped. The
    guard also covers RESET_RECVD (5), preventing redundant resets.

  - Ignore the concern about allocation size truncation in
    quic_frame_padding_create(). It is never called with frame_len greater
    than 65535, so the reported overflow scenario cannot occur.

  - Ignore the concern about deriving stateless reset tokens from public
    Initial keys. The token secret is independently generated using
    get_random_bytes() and stored in tx_secret[1] of the Initial crypto
    context. Reusing the Initial crypto structure does not make this secret
    publicly derivable.

  - Ignore the concerns about frame type bits and buffer overflows. These
    creation functions are only called with their respective base frame
    types: QUIC_FRAME_ACK, QUIC_FRAME_STREAM, and QUIC_FRAME_DATAGRAM. The
    type parameter cannot arrive with the additional flags or variants
    already set, so the described overflow scenarios cannot occur.
---
 net/quic/frame.c | 1033 ++++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 1001 insertions(+), 32 deletions(-)

diff --git a/net/quic/frame.c b/net/quic/frame.c
index b49b8f815361..2ffcd5f2b5ca 100644
--- a/net/quic/frame.c
+++ b/net/quic/frame.c
@@ -14,7 +14,9 @@
 
 #include "socket.h"
 
-/* ACK Frame {
+/* rfc9000#section-19.3:
+ *
+ * ACK or ACK_ECN Frame {
  *  Type (i) = 0x02..0x03,
  *  Largest Acknowledged (i),
  *  ACK Delay (i),
@@ -23,157 +25,982 @@
  *  ACK Range (..) ...,
  *  [ECN Counts (..)],
  * }
+ *
+ * ACK Range {
+ *   Gap (i),
+ *   ACK Range Length (i),
+ * }
+ *
+ * ECN Counts {
+ *   ECT0 Count (i),
+ *   ECT1 Count (i),
+ *   ECN-CE Count (i),
+ * }
+ *
+ * Receivers send ACK or ACK_ECN frames to inform senders of packets they have
+ * received and processed. The ACK frame contains one or more ACK Ranges. ACK
+ * Ranges identify acknowledged packets. If ACK_ECN frames also contain the
+ * cumulative count of QUIC packets with associated ECN marks received on the
+ * connection up until this point.
  */
-
 static struct quic_frame *
 quic_frame_ack_create(struct sock *sk, void *data, u8 type, gfp_t gfp)
 {
-	return NULL;
+	struct quic_gap_ack_block gabs[QUIC_PN_MAP_MAX_GABS];
+	u64 largest, smallest, range, delay, *ecn_count;
+	struct quic_inqueue *inq = quic_inq(sk);
+	u8 *p, level = *((u8 *)data);
+	struct quic_pnspace *space;
+	u32 frame_len, num_gabs, i;
+	struct quic_frame *frame;
+
+	space = quic_pnspace(sk, level);
+	/* If ECN counts are present, use ACK_ECN frame type. */
+	type += quic_pnspace_has_ecn_local(space);
+	/* Collect gap-based ACK blocks from the PN space. */
+	num_gabs = quic_pnspace_num_gabs(space, gabs);
+
+	/* Determine the Largest Acknowledged and First ACK Range. */
+	largest = space->max_pn_seen;
+	smallest = space->min_pn_seen;
+	if (num_gabs)
+		smallest = space->base_pn + gabs[num_gabs - 1].end;
+	/* rfc9000#section-19.3.1: smallest = largest - ack_range. */
+	range = largest - smallest;
+	/* Calculate ACK Delay, adjusted by the ACK delay exponent. */
+	delay = quic_ktime_get_us() - space->max_pn_time;
+	delay >>= inq->ack_delay_exponent;
+
+	/* Estimate the maximum frame length:
+	 *   type + 4 * varints + ranges + ECN Counts.
+	 */
+	frame_len = 1 + quic_var_len(largest) + quic_var_len(delay) +
+		    quic_var_len(num_gabs) + quic_var_len(range) +
+		    quic_var_len(QUIC_PN_MAP_SIZE) * 2 * num_gabs +
+		    sizeof(*ecn_count) * QUIC_ECN_MAX;
+	frame = quic_frame_alloc(frame_len, NULL, gfp);
+	if (!frame)
+		return ERR_PTR(-ENOMEM);
+	p = quic_put_var(frame->data, type);
+	p = quic_put_var(p, largest); /* Largest Acknowledged. */
+	p = quic_put_var(p, delay); /* ACK Delay. */
+	p = quic_put_var(p, num_gabs); /* ACK Count. */
+	p = quic_put_var(p, range); /* First ACK Range. */
+
+	if (num_gabs) { /* Encode additional ACK Ranges and Gaps if present. */
+		for (i = num_gabs - 1; i > 0; i--) {
+			/* Gap. */
+			p = quic_put_var(p, gabs[i].end - gabs[i].start);
+			/* ACK Range Length. */
+			p = quic_put_var(p,
+					 gabs[i].start - gabs[i - 1].end - 2);
+		}
+		/* Final gap and range. */
+		p = quic_put_var(p, gabs[0].end - gabs[0].start); /* Gap. */
+		largest = gabs[0].start - 1 + space->base_pn - 1;
+		range = largest - space->min_pn_seen;
+		p = quic_put_var(p, range); /* ACK Range Length. */
+	}
+	if (type == QUIC_FRAME_ACK_ECN) {
+		ecn_count = space->ecn_count[QUIC_ECN_LOCAL];
+		p = quic_put_var(p, ecn_count[QUIC_ECN_ECT0]); /* ECT0 Count. */
+		p = quic_put_var(p, ecn_count[QUIC_ECN_ECT1]); /* ECT1 Count. */
+		p = quic_put_var(p, ecn_count[QUIC_ECN_CE]); /* ECN-CE Count. */
+	}
+	/* Finalize frame metadata. */
+	frame->type = type;
+	frame->len = (u16)(p - frame->data);
+	frame->dlen = frame->len;
+	frame->level = level;
+
+	return frame;
 }
 
+/* rfc9000#section-19.2:
+ *
+ * PING Frame {
+ *   Type (i) = 0x01,
+ * }
+ *
+ * Endpoints can use PING frames to verify that their peers are still alive or
+ * to check reachability to the peer.
+ *
+ * It is also used for PMTUD probing. When probe size is provided, it fills the
+ * rest of the frame with zeros and sets the padding flag.
+ */
 static struct quic_frame *
 quic_frame_ping_create(struct sock *sk, void *data, u8 type, gfp_t gfp)
 {
-	return NULL;
+	struct quic_probeinfo *info = data;
+	u8 *p, buf[QUIC_FRAME_BUF_SMALL];
+	struct quic_frame *frame;
+	u32 overhead, frame_len;
+
+	p = quic_put_var(buf, type);
+	frame_len = (u32)(p - buf);
+
+	frame = quic_frame_alloc(frame_len, NULL, gfp);
+	if (!frame)
+		return ERR_PTR(-ENOMEM);
+	frame->level = info->level;
+	quic_put_data(frame->data, buf, frame_len);
+
+	/* If a probe size is specified and larger than the overhead, request
+	 * padding to reach that total size.
+	 */
+	overhead = quic_packet_overhead(sk, info->level, 0);
+	if (info->size > overhead + frame_len)
+		frame->padding = info->size - overhead - frame_len;
+	return frame;
 }
 
+/* rfc9000#section-19.1:
+ *
+ * PADDING Frame {
+ *   Type (i) = 0x00,
+ * }
+ *
+ * A PADDING frame (type=0x00) has no semantic value. PADDING frames can be
+ * used to increase the size of a packet.
+ */
 static struct quic_frame *
 quic_frame_padding_create(struct sock *sk, void *data, u8 type, gfp_t gfp)
 {
-	return NULL;
+	struct quic_frame *frame;
+	u32 *frame_len = data;
+
+	frame = quic_frame_alloc(*frame_len + 1, NULL, gfp);
+	if (!frame)
+		return ERR_PTR(-ENOMEM);
+	quic_put_var(frame->data, type);
+	memset(frame->data + 1, 0, *frame_len);
+
+	return frame;
 }
 
+/* rfc9000#section-19.7:
+ *
+ *
+ * NEW_TOKEN Frame {
+ *   Type (i) = 0x07,
+ *   Token Length (i),
+ *   Token (..),
+ * }
+ *
+ * The NEW_TOKEN frame is used by servers to provide address validation tokens
+ * to clients.  These tokens can be used by clients to skip address validation
+ * in future connections.
+ */
 static struct quic_frame *
 quic_frame_new_token_create(struct sock *sk, void *data, u8 type, gfp_t gfp)
 {
-	return NULL;
+	struct quic_crypto *crypto = quic_crypto(sk, QUIC_CRYPTO_INITIAL);
+	struct quic_conn_id_set *id_set = quic_source(sk);
+	struct quic_path_group *paths = quic_paths(sk);
+	struct quic_outqueue *outq = quic_outq(sk);
+	u8 *p, buf[QUIC_FRAME_BUF_LARGE];
+	struct quic_frame *frame;
+	u32 tlen;
+	int err;
+
+	/* Write token flags into buffer: QUIC_TOKEN_FLAG_REGULAR means regular
+	 * token.
+	 */
+	buf[0] = QUIC_TOKEN_FLAG_REGULAR;
+	/* Generate token into buf; includes client's address and conn ID. */
+	err = quic_crypto_generate_token(crypto, quic_path_daddr(paths, 0),
+					 sizeof(union quic_addr),
+					 quic_conn_id_active(id_set),
+					 buf, &tlen);
+	if (err)
+		return ERR_PTR(err);
+
+	frame = quic_frame_alloc(tlen + 1 + quic_var_len(tlen), NULL, gfp);
+	if (!frame)
+		return ERR_PTR(-ENOMEM);
+	p = quic_put_var(frame->data, type);
+	p = quic_put_var(p, tlen);
+	p = quic_put_data(p, buf, tlen);
+	frame->len = (u16)(p - frame->data);
+	frame->dlen = frame->len;
+	outq->token_pending = 1; /* Mark token pending until it gets ACKed. */
+
+	return frame;
+}
+
+static struct quic_frame_frag *quic_frame_frag_alloc(u16 len)
+{
+	struct quic_frame_frag *frag;
+
+	frag = kmalloc(sizeof(*frag) + len, GFP_KERNEL);
+	if (frag) {
+		frag->dlen = len;
+		frag->next = NULL;
+	}
+
+	return frag;
 }
 
-/* STREAM Frame {
+/* rfc9000#section-19.8:
+ *
+ * STREAM Frame {
  *  Type (i) = 0x08..0x0f,
  *  Stream ID (i),
  *  [Offset (i)],
  *  [Length (i)],
  *  Stream Data (..),
  * }
+ *
+ * STREAM frames implicitly create a stream and carry stream data. The Type
+ * field in the STREAM frame takes the form 0b00001XXX (or the set of values
+ * from 0x08 to 0x0f). The three low-order bits of the frame type determine the
+ * fields that are present in the frame: The OFF bit (0x04); The LEN bit
+ * (0x02); The FIN bit (0x01).
  */
-
 static struct quic_frame *
 quic_frame_stream_create(struct sock *sk, void *data, u8 type, gfp_t gfp)
 {
-	return NULL;
+	struct quic_msginfo *info = data;
+	struct quic_frame_frag *frag;
+	u32 max_frame_len, hlen = 1;
+	struct quic_stream *stream;
+	struct quic_frame *frame;
+	u64 msg_len, wspace;
+	u8 *p, nodelay = 0;
+
+	stream = info->stream;
+	/* Estimate header length: type (1 byte) + varint stream ID. */
+	hlen += quic_var_len(stream->id);
+	/* If there is a non-zero offset, include it and set OFF bit. */
+	if (stream->send.bytes) {
+		type |= QUIC_STREAM_BIT_OFF;
+		hlen += quic_var_len(stream->send.bytes); /* varint Offset. */
+	}
+	max_frame_len = quic_packet_max_payload(quic_packet(sk)); /* MSS. */
+	msg_len = iov_iter_count(info->msg); /* Total user message length. */
+	wspace = quic_outq_wspace(sk, stream); /* Flow control limit. */
+
+	/* Trim msg_len to respect flow control and MSS constraints. */
+	if (msg_len <= wspace) { /* All data fits in flow control limit. */
+		if (msg_len <= max_frame_len - hlen) { /* Fits in MSS. */
+			/* If fully fits, include FIN bit if requested. */
+			if (info->flags & MSG_QUIC_STREAM_FIN)
+				type |= QUIC_STREAM_BIT_FIN;
+		} else { /* Limit to MSS and mark as nodelay. */
+			nodelay = 1;
+			msg_len = max_frame_len - hlen;
+		}
+	} else { /* Limit to flow control limit. */
+		msg_len = wspace;
+		if (msg_len > max_frame_len - hlen) {
+			/* Limit to MSS and mark as nodelay. */
+			nodelay = 1;
+			msg_len = max_frame_len - hlen;
+		}
+	}
+
+	/* Use LEN when data is small so more frames can be appended;
+	 * omit LEN when data is big as it extends to the end of the packet.
+	 */
+	if (msg_len + hlen + quic_var_len(msg_len) < max_frame_len) {
+		type |= QUIC_STREAM_BIT_LEN;
+		hlen += quic_var_len(QUIC_MAX_UDP_PAYLOAD);
+	}
+
+	frame = quic_frame_alloc(hlen, NULL, gfp);
+	if (!frame)
+		return ERR_PTR(-ENOMEM);
+	frame->stream = stream;
+
+	if (msg_len) { /* Allocate and attach frame fragment for the payload. */
+		frag = quic_frame_frag_alloc(msg_len);
+		if (!frag) {
+			quic_frame_put(frame);
+			return ERR_PTR(-ENOMEM);
+		}
+		/* Copy user data into the frame fragment. */
+		if (!copy_from_iter_full(frag->data, msg_len, info->msg)) {
+			quic_frame_put(frame);
+			kfree(frag);
+			return ERR_PTR(-EFAULT);
+		}
+		frame->flist = frag;
+	}
+
+	/* Encode STREAM frame header. */
+	p = quic_put_var(frame->data, type);
+	p = quic_put_var(p, stream->id);
+	if (type & QUIC_STREAM_BIT_OFF)
+		p = quic_put_var(p, stream->send.bytes);
+	if (type & QUIC_STREAM_BIT_LEN)
+		p = quic_put_var(p, msg_len);
+	else
+		frame->last = 1;
+
+	/* Finalize frame metadata. */
+	frame->type = type;
+	frame->dlen = (u16)(p - frame->data);
+	frame->bytes = (u16)msg_len;
+	frame->len = frame->dlen + frame->bytes;
+	frame->nodelay = nodelay;
+	frame->stream_fin = !!(type & QUIC_STREAM_BIT_FIN);
+
+	return frame;
 }
 
+/* rfc9000#section-19.20:
+ *
+ * HANDSHAKE_DONE Frame {
+ *   Type (i) = 0x1e,
+ * }
+ *
+ * The server uses a HANDSHAKE_DONE frame (type=0x1e) to signal confirmation of
+ * the handshake to the client.
+ */
 static struct quic_frame *
 quic_frame_handshake_done_create(struct sock *sk, void *data, u8 type,
 				 gfp_t gfp)
 {
-	return NULL;
+	u8 *p, buf[QUIC_FRAME_BUF_SMALL];
+	struct quic_frame *frame;
+	u32 frame_len;
+
+	p = quic_put_var(buf, type);
+	frame_len = (u32)(p - buf);
+
+	frame = quic_frame_alloc(frame_len, NULL, gfp);
+	if (!frame)
+		return ERR_PTR(-ENOMEM);
+	quic_put_data(frame->data, buf, frame_len);
+
+	return frame;
 }
 
+/* rfc9000#section-19.6:
+ *
+ * CRYPTO Frame {
+ *   Type (i) = 0x06,
+ *   Offset (i),
+ *   Length (i),
+ *   Crypto Data (..),
+ * }
+ *
+ * A CRYPTO frame (type=0x06) is used to transmit cryptographic handshake
+ * messages. It can be sent in all packet types except 0-RTT. The CRYPTO frame
+ * offers the cryptographic protocol an in-order stream of bytes. CRYPTO frames
+ * are functionally identical to STREAM frames, except that they do not bear a
+ * stream identifier.
+ */
 static struct quic_frame *
 quic_frame_crypto_create(struct sock *sk, void *data, u8 type, gfp_t gfp)
 {
-	return NULL;
+	u32 max_frame_len, wspace, hlen = 1;
+	struct quic_msginfo *info = data;
+	struct quic_crypto *crypto;
+	struct quic_frame *frame;
+	u64 msg_len, offset;
+	u8 *p;
+
+	max_frame_len = quic_packet_max_payload(quic_packet(sk)); /* MSS. */
+	/* Reserve space for a possible retry token in Client Initial. */
+	if (info->level == QUIC_CRYPTO_INITIAL && !quic_is_serv(sk))
+		max_frame_len -= (quic_var_len(QUIC_TOKEN_MAX_LEN) +
+				  QUIC_TOKEN_MAX_LEN);
+	crypto = quic_crypto(sk, info->level);
+	msg_len = iov_iter_count(info->msg);
+	wspace = sk_stream_wspace(sk);
+
+	offset = crypto->send_offset;
+	hlen += quic_var_len(offset);
+	hlen += quic_var_len(max_frame_len);
+	/* Trim msg_len to respect socket sndbuf and MSS constraints. */
+	if (msg_len > wspace)
+		msg_len = wspace;
+	if (msg_len > max_frame_len - hlen)
+		msg_len = max_frame_len - hlen;
+
+	frame = quic_frame_alloc(msg_len + hlen, NULL, gfp);
+	if (!frame)
+		return ERR_PTR(-ENOMEM);
+	p = quic_put_var(frame->data, type);
+	p = quic_put_var(p, offset);
+	p = quic_put_var(p, msg_len);
+	if (!copy_from_iter_full(p, msg_len, info->msg)) {
+		quic_frame_put(frame);
+		return ERR_PTR(-EFAULT);
+	}
+	p += msg_len;
+
+	frame->bytes = (u16)msg_len;
+	frame->len = (u16)(p - frame->data);
+	frame->dlen = frame->len;
+	frame->level = info->level;
+
+	return frame;
 }
 
+/* rfc9000#section-19.16:
+ *
+ * RETIRE_CONNECTION_ID Frame {
+ *   Type (i) = 0x19,
+ *   Sequence Number (i),
+ * }
+ *
+ * An endpoint sends a RETIRE_CONNECTION_ID frame (type=0x19) to indicate that
+ * it will no longer use a connection ID that was issued by its peer.
+ */
 static struct quic_frame *
 quic_frame_retire_conn_id_create(struct sock *sk, void *data, u8 type,
 				 gfp_t gfp)
 {
-	return NULL;
+	struct quic_conn_id_set *id_set = quic_dest(sk);
+	struct quic_connection_id_info info = {};
+	u8 *p, buf[QUIC_FRAME_BUF_SMALL];
+	struct quic_conn_id *active;
+	struct quic_frame *frame;
+	u64 *seqno = data; /* Sequence number to retire. */
+	u32 frame_len;
+
+	p = quic_put_var(buf, type);
+	p = quic_put_var(p, *seqno);
+	frame_len = (u32)(p - buf);
+
+	frame = quic_frame_alloc(frame_len, NULL, gfp);
+	if (!frame)
+		return ERR_PTR(-ENOMEM);
+	quic_put_data(frame->data, buf, frame_len);
+	/* Remove the specified connection ID from the destination CID set. */
+	quic_conn_id_retire(id_set, *seqno);
+
+	/* Notify the QUIC stack that a CID has been retired. */
+	info.dest = 1;
+	info.prior_to =  quic_conn_id_first_number(id_set);
+	active = quic_conn_id_active(id_set);
+	info.active = quic_conn_id_number(active);
+	quic_inq_event_recv(sk, QUIC_EVENT_CONNECTION_ID, &info, sizeof(info),
+			    gfp);
+
+	return frame;
 }
 
+/* rfc9000#section-19.15:
+ *
+ * NEW_CONNECTION_ID Frame {
+ *   Type (i) = 0x18,
+ *   Sequence Number (i),
+ *   Retire Prior To (i),
+ *   Length (8),
+ *   Connection ID (8..160),
+ *   Stateless Reset Token (128),
+ * }
+ *
+ * An endpoint sends a NEW_CONNECTION_ID frame (type=0x18) to provide its peer
+ * with alternative connection IDs that can be used to break linkability when
+ * migrating connections.
+ */
 static struct quic_frame *
 quic_frame_new_conn_id_create(struct sock *sk, void *data, u8 type, gfp_t gfp)
 {
-	return NULL;
+	struct quic_crypto *crypto = quic_crypto(sk, QUIC_CRYPTO_INITIAL);
+	u8 *p, buf[QUIC_FRAME_BUF_LARGE], token[QUIC_CONN_ID_TOKEN_LEN];
+	struct quic_conn_id_set *id_set = quic_source(sk);
+	u32 frame_len, tlen = QUIC_CONN_ID_TOKEN_LEN;
+	struct quic_conn_id scid = {};
+	u64 seqno, *prior = data; /* Retire Prior To. */
+	struct quic_frame *frame;
+	int err;
+
+	/* Compute the next sequence number for the new connection ID. */
+	seqno = quic_conn_id_last_number(id_set) + 1;
+
+	p = quic_put_var(buf, type);
+	p = quic_put_var(p, seqno);
+	p = quic_put_var(p, *prior);
+	/* Generate value for the new source connection ID (SCID). */
+	quic_conn_id_generate(&scid);
+	p = quic_put_int(p, scid.len, 1);
+	p = quic_put_data(p, scid.data, scid.len);
+	/* rfc9000#section-10.3:
+	 *
+	 * A stateless reset token is specific to a connection ID. An endpoint
+	 * issues a stateless reset token by including the value in the
+	 * Stateless Reset Token field of a NEW_CONNECTION_ID frame.
+	 */
+	err = quic_crypto_derive_secret(crypto, scid.data, scid.len,
+					"stateless_reset", token, tlen);
+	if (err)
+		return ERR_PTR(err);
+	p = quic_put_data(p, token, tlen);
+	frame_len = (u32)(p - buf);
+
+	frame = quic_frame_alloc(frame_len, NULL, gfp);
+	if (!frame)
+		return ERR_PTR(-ENOMEM);
+	quic_put_data(frame->data, buf, frame_len);
+
+	/* Register the new SCID in the connection ID set with the new sequence
+	 * number.
+	 */
+	err = quic_conn_id_add(id_set, &scid, seqno, sk, gfp);
+	if (err) {
+		quic_frame_put(frame);
+		return ERR_PTR(err);
+	}
+
+	return frame;
 }
 
+/* rfc9000#section-19.18:
+ *
+ * PATH_RESPONSE Frame {
+ *   Type (i) = 0x1b,
+ *   Data (64),
+ * }
+ *
+ * A PATH_RESPONSE frame (type=0x1b) is sent in response to a PATH_CHALLENGE
+ * frame.
+ */
 static struct quic_frame *
 quic_frame_path_response_create(struct sock *sk, void *data, u8 type, gfp_t gfp)
 {
-	return NULL;
+	u8 *p, buf[QUIC_FRAME_BUF_SMALL], *entropy = data;
+	struct quic_frame *frame;
+	u32 frame_len;
+
+	p = quic_put_var(buf, type);
+	p = quic_put_data(p, entropy, QUIC_PATH_ENTROPY_LEN);
+	frame_len = (u32)(p - buf);
+
+	frame = quic_frame_alloc(frame_len, NULL, gfp);
+	if (!frame)
+		return ERR_PTR(-ENOMEM);
+	quic_put_data(frame->data, buf, frame_len);
+
+	return frame;
 }
 
+/* rfc9000#section-19.17:
+ *
+ * PATH_CHALLENGE Frame {
+ *   Type (i) = 0x1a,
+ *   Data (64),
+ * }
+ *
+ * Endpoints can use PATH_CHALLENGE frames (type=0x1a) to check reachability to
+ * the peer and for path validation during connection migration.
+ */
 static struct quic_frame *
 quic_frame_path_challenge_create(struct sock *sk, void *data, u8 type,
 				 gfp_t gfp)
 {
-	return NULL;
+	u8 *p, *entropy, buf[QUIC_FRAME_BUF_SMALL];
+	struct quic_frame *frame;
+	u32 frame_len;
+
+	entropy = quic_paths(sk)->entropy;
+	/* Generate new entropy each time. */
+	get_random_bytes(entropy, QUIC_PATH_ENTROPY_LEN);
+
+	p = quic_put_var(buf, type);
+	p = quic_put_data(p, entropy, QUIC_PATH_ENTROPY_LEN);
+	frame_len = (u32)(p - buf);
+
+	frame = quic_frame_alloc(frame_len, NULL, gfp);
+	if (!frame)
+		return ERR_PTR(-ENOMEM);
+	quic_put_data(frame->data, buf, frame_len);
+
+	return frame;
 }
 
+/* rfc9000#section-19.4:
+ *
+ * RESET_STREAM Frame {
+ *   Type (i) = 0x04,
+ *   Stream ID (i),
+ *   Application Protocol Error Code (i),
+ *   Final Size (i),
+ * }
+ *
+ * An endpoint uses a RESET_STREAM frame (type=0x04) to abruptly terminate the
+ * sending part of a stream.
+ */
 static struct quic_frame *
 quic_frame_reset_stream_create(struct sock *sk, void *data, u8 type, gfp_t gfp)
 {
-	return NULL;
+	struct quic_stream_table *streams = quic_streams(sk);
+	struct quic_errinfo *info = data; /* Error info. */
+	u8 *p, buf[QUIC_FRAME_BUF_LARGE];
+	struct quic_stream *stream;
+	struct quic_frame *frame;
+	u32 frame_len;
+
+	stream = quic_stream_find(streams, info->stream_id, sock_net(sk));
+	if (WARN_ON_ONCE(!stream))
+		return ERR_PTR(-ENOENT);
+
+	p = quic_put_var(buf, type);
+	p = quic_put_var(p, info->stream_id);
+	p = quic_put_var(p, info->errcode);
+	p = quic_put_var(p, stream->send.bytes);
+	frame_len = (u32)(p - buf);
+
+	frame = quic_frame_alloc(frame_len, NULL, gfp);
+	if (!frame)
+		return ERR_PTR(-ENOMEM);
+	quic_put_data(frame->data, buf, frame_len);
+	stream->send.errcode = info->errcode;
+	frame->stream = stream;
+
+	/* Clear active stream ID if this stream was active. */
+	if (streams->active_stream_id == stream->id)
+		streams->active_stream_id = -1;
+
+	return frame;
 }
 
+/* rfc9000#section-19.5:
+ *
+ * STOP_SENDING Frame {
+ *   Type (i) = 0x05,
+ *   Stream ID (i),
+ *   Application Protocol Error Code (i),
+ * }
+ *
+ * An endpoint uses a STOP_SENDING frame (type=0x05) to communicate that
+ * incoming data is being discarded on receipt per application request.
+ * STOP_SENDING requests that a peer cease transmission on a stream.
+ */
 static struct quic_frame *
 quic_frame_stop_sending_create(struct sock *sk, void *data, u8 type, gfp_t gfp)
 {
-	return NULL;
+	struct quic_stream_table *streams = quic_streams(sk);
+	struct quic_errinfo *info = data; /* Error info. */
+	u8 *p, buf[QUIC_FRAME_BUF_SMALL];
+	struct quic_stream *stream;
+	struct quic_frame *frame;
+	u32 frame_len;
+
+	stream = quic_stream_find(streams, info->stream_id, sock_net(sk));
+	if (WARN_ON_ONCE(!stream))
+		return ERR_PTR(-ENOENT);
+
+	p = quic_put_var(buf, type);
+	p = quic_put_var(p, info->stream_id);
+	p = quic_put_var(p, info->errcode);
+	frame_len = (u32)(p - buf);
+
+	frame = quic_frame_alloc(frame_len, NULL, gfp);
+	if (!frame)
+		return ERR_PTR(-ENOMEM);
+	quic_put_data(frame->data, buf, frame_len);
+	stream->recv.stop_sent = 1; /* Mark stop sending request sent. */
+	frame->stream = stream;
+
+	return frame;
 }
 
+/* rfc9000#section-19.9:
+ *
+ * MAX_DATA Frame {
+ *   Type (i) = 0x10,
+ *   Maximum Data (i),
+ * }
+ *
+ * A MAX_DATA frame (type=0x10) is used in flow control to inform the peer of
+ * the maximum amount of data that can be sent on the connection as a whole.
+ */
 static struct quic_frame *
 quic_frame_max_data_create(struct sock *sk, void *data, u8 type, gfp_t gfp)
 {
-	return NULL;
+	u8 *p, buf[QUIC_FRAME_BUF_SMALL];
+	struct quic_inqueue *inq = data;
+	struct quic_frame *frame;
+	u32 frame_len;
+
+	p = quic_put_var(buf, type);
+	p = quic_put_var(p, inq->max_bytes);
+	frame_len = (u32)(p - buf);
+
+	frame = quic_frame_alloc(frame_len, NULL, gfp);
+	if (!frame)
+		return ERR_PTR(-ENOMEM);
+	quic_put_data(frame->data, buf, frame_len);
+
+	return frame;
 }
 
+/* rfc9000#section-19.10:
+ *
+ * MAX_STREAM_DATA Frame {
+ *   Type (i) = 0x11,
+ *   Stream ID (i),
+ *   Maximum Stream Data (i),
+ * }
+ *
+ * A MAX_STREAM_DATA frame (type=0x11) is used in flow control to inform a peer
+ * of the maximum amount of data that can be sent on a stream.
+ */
 static struct quic_frame *
 quic_frame_max_stream_data_create(struct sock *sk, void *data, u8 type,
 				  gfp_t gfp)
 {
-	return NULL;
+	struct quic_stream *stream = data;
+	u8 *p, buf[QUIC_FRAME_BUF_SMALL];
+	struct quic_frame *frame;
+	u32 frame_len;
+
+	p = quic_put_var(buf, type);
+	p = quic_put_var(p, stream->id);
+	p = quic_put_var(p, stream->recv.max_bytes);
+	frame_len = (u32)(p - buf);
+
+	frame = quic_frame_alloc(frame_len, NULL, gfp);
+	if (!frame)
+		return ERR_PTR(-ENOMEM);
+	quic_put_data(frame->data, buf, frame_len);
+	frame->stream = stream;
+
+	return frame;
 }
 
+/* rfc9000#section-19.11:
+ *
+ * MAX_STREAMS (_UNI or _BIDI) Frame {
+ *   Type (i) = 0x12..0x13,
+ *   Maximum Streams (i),
+ * }
+ *
+ * A MAX_STREAMS frame (type=0x12 or 0x13) informs the peer of the cumulative
+ * number of streams of a given type it is permitted to open. A
+ * MAX_STREAMS_BIDI frame applies to bidirectional streams, and a
+ * MAX_STREAMS_UNI frame applies to unidirectional streams.
+ */
 static struct quic_frame *
 quic_frame_max_streams_uni_create(struct sock *sk, void *data, u8 type,
 				  gfp_t gfp)
 {
-	return NULL;
+	u8 *p, buf[QUIC_FRAME_BUF_SMALL];
+	struct quic_frame *frame;
+	u64 *max = data;
+	u32 frame_len;
+
+	p = quic_put_var(buf, type);
+	p = quic_put_var(p, *max);
+	frame_len = (u32)(p - buf);
+
+	frame = quic_frame_alloc(frame_len, NULL, gfp);
+	if (!frame)
+		return ERR_PTR(-ENOMEM);
+	quic_put_data(frame->data, buf, frame_len);
+
+	return frame;
 }
 
+/* Similar to quic_frame_max_streams_uni_create(). */
 static struct quic_frame *
 quic_frame_max_streams_bidi_create(struct sock *sk, void *data, u8 type,
 				   gfp_t gfp)
 {
-	return NULL;
+	u8 *p, buf[QUIC_FRAME_BUF_SMALL];
+	struct quic_frame *frame;
+	u64 *max = data;
+	u32 frame_len;
+
+	p = quic_put_var(buf, type);
+	p = quic_put_var(p, *max);
+	frame_len = (u32)(p - buf);
+
+	frame = quic_frame_alloc(frame_len, NULL, gfp);
+	if (!frame)
+		return ERR_PTR(-ENOMEM);
+	quic_put_data(frame->data, buf, frame_len);
+
+	return frame;
 }
 
+/* rfc9000#section-19.19:
+ *
+ * CONNECTION_CLOSE or CONNECTION_CLOSE_APP Frame {
+ *   Type (i) = 0x1c..0x1d,
+ *   Error Code (i),
+ *   [Frame Type (i)],
+ *   Reason Phrase Length (i),
+ *   Reason Phrase (..),
+ * }
+ *
+ * An endpoint sends a CONNECTION_CLOSE or CONNECTION_CLOSE_APP frame to notify
+ * its peer that the connection is being closed. The CONNECTION_CLOSE frame is
+ * used to signal errors at only the QUIC layer, or the absence of errors (with
+ * the NO_ERROR code). The CONNECTION_CLOSE_APP is used to signal an error with
+ * the application that uses QUIC.
+ */
 static struct quic_frame *
 quic_frame_connection_close_create(struct sock *sk, void *data, u8 type,
 				   gfp_t gfp)
 {
-	return NULL;
+	u8 *p, buf[QUIC_FRAME_BUF_LARGE], *phrase, *level = data;
+	struct quic_outqueue *outq = quic_outq(sk);
+	u32 frame_len, phrase_len = 0, ftype;
+	struct quic_frame *frame;
+
+	p = quic_put_var(buf, type);
+	p = quic_put_var(p, outq->close_errcode);
+
+	phrase = outq->close_phrase;
+	ftype = outq->close_frame;
+	if (type == QUIC_FRAME_CONNECTION_CLOSE) {
+		if (outq->close_errcode == QUIC_TRANSPORT_ERROR_APPLICATION) {
+			phrase = NULL;
+			ftype = 0;
+		}
+		p = quic_put_var(p, ftype);
+	}
+
+	if (phrase)
+		phrase_len = strlen(phrase);
+	p = quic_put_var(p, phrase_len);
+	p = quic_put_data(p, phrase, phrase_len);
+
+	frame_len = (u32)(p - buf);
+
+	frame = quic_frame_alloc(frame_len, NULL, gfp);
+	if (!frame)
+		return ERR_PTR(-ENOMEM);
+	if (type == QUIC_FRAME_CONNECTION_CLOSE)
+		QUIC_INC_STATS(sock_net(sk), QUIC_MIB_FRM_OUTCLOSES);
+	frame->level = *level;
+	quic_put_data(frame->data, buf, frame_len);
+
+	pr_debug("%s: level: %d, errcode: %u, frame: %u\n", __func__,
+		 frame->level, outq->close_errcode, outq->close_frame);
+
+	return frame;
 }
 
+/* rfc9000#section-19.12:
+ *
+ * DATA_BLOCKED Frame {
+ *   Type (i) = 0x14,
+ *   Maximum Data (i),
+ * }
+ *
+ * A sender SHOULD send a DATA_BLOCKED frame (type=0x14) when it wishes to send
+ * data but is unable to do so due to connection-level flow control.
+ */
 static struct quic_frame *
 quic_frame_data_blocked_create(struct sock *sk, void *data, u8 type, gfp_t gfp)
 {
-	return NULL;
+	struct quic_outqueue *outq = data;
+	u8 *p, buf[QUIC_FRAME_BUF_SMALL];
+	struct quic_frame *frame;
+	u32 frame_len;
+
+	p = quic_put_var(buf, type);
+	p = quic_put_var(p, outq->max_bytes);
+	frame_len = (u32)(p - buf);
+
+	frame = quic_frame_alloc(frame_len, NULL, gfp);
+	if (!frame)
+		return ERR_PTR(-ENOMEM);
+	quic_put_data(frame->data, buf, frame_len);
+
+	return frame;
 }
 
+/* rfc9000#section-19.13:
+ *
+ * STREAM_DATA_BLOCKED Frame {
+ *   Type (i) = 0x15,
+ *   Stream ID (i),
+ *   Maximum Stream Data (i),
+ * }
+ *
+ * A sender SHOULD send a STREAM_DATA_BLOCKED frame (type=0x15) when it wishes
+ * to send data but is unable to do so due to stream-level flow control. This
+ * frame is analogous to DATA_BLOCKED.
+ */
 static struct quic_frame *
 quic_frame_stream_data_blocked_create(struct sock *sk, void *data, u8 type,
 				      gfp_t gfp)
 {
-	return NULL;
+	struct quic_stream *stream = data;
+	u8 *p, buf[QUIC_FRAME_BUF_SMALL];
+	struct quic_frame *frame;
+	u32 frame_len;
+
+	p = quic_put_var(buf, type);
+	p = quic_put_var(p, stream->id);
+	p = quic_put_var(p, stream->send.max_bytes);
+	frame_len = (u32)(p - buf);
+
+	frame = quic_frame_alloc(frame_len, NULL, gfp);
+	if (!frame)
+		return ERR_PTR(-ENOMEM);
+	quic_put_data(frame->data, buf, frame_len);
+	frame->stream = stream;
+
+	return frame;
 }
 
+/* rfc9000#section-19.14:
+ *
+ * STREAMS_BLOCKED (_UNI or _BIDI) Frame {
+ *   Type (i) = 0x16..0x17,
+ *   Maximum Streams (i),
+ * }
+ *
+ * A sender SHOULD send a STREAMS_BLOCKED frame when it wishes to open a stream
+ * but is unable to do so due to the maximum stream limit set by its peer. A
+ * STREAMS_BLOCKED_BIDI frame is used to indicate reaching the bidirectional
+ * stream limit, and a STREAMS_BLOCKED_UNI frame is used to indicate reaching
+ * the unidirectional stream limit.
+ */
 static struct quic_frame *
 quic_frame_streams_blocked_uni_create(struct sock *sk, void *data, u8 type,
 				      gfp_t gfp)
 {
-	return NULL;
+	struct quic_stream_table *streams = quic_streams(sk);
+	s64 max = streams->send.max_uni_stream_id;
+	u8 *p, buf[QUIC_FRAME_BUF_SMALL];
+	struct quic_frame *frame;
+	u32 frame_len;
+
+	p = quic_put_var(buf, type);
+	p = quic_put_var(p, quic_stream_id_to_streams(max));
+	frame_len = (u32)(p - buf);
+
+	frame = quic_frame_alloc(frame_len, NULL, gfp);
+	if (!frame)
+		return ERR_PTR(-ENOMEM);
+	quic_put_data(frame->data, buf, frame_len);
+	streams->send.uni_blocked = 1;
+
+	return frame;
 }
 
+/* Similar to quic_frame_streams_blocked_uni_create(). */
 static struct quic_frame *
 quic_frame_streams_blocked_bidi_create(struct sock *sk, void *data, u8 type,
 				       gfp_t gfp)
 {
-	return NULL;
+	struct quic_stream_table *streams = quic_streams(sk);
+	s64 max = streams->send.max_bidi_stream_id;
+	u8 *p, buf[QUIC_FRAME_BUF_SMALL];
+	struct quic_frame *frame;
+	u32 frame_len;
+
+	p = quic_put_var(buf, type);
+	p = quic_put_var(p, quic_stream_id_to_streams(max));
+	frame_len = (u32)(p - buf);
+
+	frame = quic_frame_alloc(frame_len, NULL, gfp);
+	if (!frame)
+		return ERR_PTR(-ENOMEM);
+	quic_put_data(frame->data, buf, frame_len);
+	streams->send.bidi_blocked = 1;
+
+	return frame;
 }
 
 static int quic_frame_crypto_process(struct sock *sk, struct quic_frame *frame,
@@ -328,13 +1155,78 @@ static int quic_frame_path_response_process(struct sock *sk,
 static struct quic_frame *
 quic_frame_invalid_create(struct sock *sk, void *data, u8 type, gfp_t gfp)
 {
-	return NULL;
+	return ERR_PTR(-EINVAL);
 }
 
+/* rfc9221#section-4:
+ *
+ * DATAGRAM or DATAGRAM_LEN Frame {
+ *   Type (i) = 0x30..0x31,
+ *   [Length (i)],
+ *   Datagram Data (..),
+ * }
+ *
+ * DATAGRAM frames are used to transmit application data in an unreliable
+ * manner. There is a Length field present in DATAGRAM_LEN Frame.
+ */
 static struct quic_frame *
 quic_frame_datagram_create(struct sock *sk, void *data, u8 type, gfp_t gfp)
 {
-	return NULL;
+	struct quic_outqueue *outq = quic_outq(sk);
+	u32 hlen, frame_len, max_frame_len;
+	struct iov_iter *msg = data;
+	struct quic_frame *frame;
+	u64 msg_len;
+	u8 *p;
+
+	/* MSS for dgram. */
+	max_frame_len = quic_packet_max_payload(quic_packet(sk));
+	if (max_frame_len > outq->max_datagram_frame_size)
+		max_frame_len = outq->max_datagram_frame_size;
+
+	/* rfc9221#section-5:
+	 *
+	 * DATAGRAM frames cannot be fragmented; therefore, application
+	 * protocols need to handle cases where the maximum datagram size is
+	 * limited by other factors.
+	 */
+	msg_len = iov_iter_count(msg);
+
+	/* Use DATAGRAM_LEN when data is small so more frames can be appended;
+	 * use DATAGRAM when data is big as it extends to the end of the packet.
+	 */
+	hlen = 1 + quic_var_len(msg_len);
+	if (msg_len + hlen >= max_frame_len) {
+		if (msg_len + 1 > max_frame_len)
+			return ERR_PTR(-EMSGSIZE);
+		hlen = 1;
+	} else {
+		type = QUIC_FRAME_DATAGRAM_LEN;
+	}
+
+	frame = quic_frame_alloc(msg_len + hlen, NULL, gfp);
+	if (!frame)
+		return ERR_PTR(-ENOMEM);
+
+	p = quic_put_var(frame->data, type);
+	if (type == QUIC_FRAME_DATAGRAM_LEN)
+		p = quic_put_var(p, msg_len);
+	else
+		frame->last = 1;
+
+	if (!copy_from_iter_full(p, msg_len, msg)) {
+		quic_frame_put(frame);
+		return ERR_PTR(-EFAULT);
+	}
+	p += msg_len;
+	frame_len = (u32)(p - frame->data);
+
+	frame->type = type;
+	frame->bytes = (u16)msg_len;
+	frame->len = (u16)frame_len;
+	frame->dlen = frame->len;
+
+	return frame;
 }
 
 static int quic_frame_invalid_process(struct sock *sk,
@@ -683,9 +1575,10 @@ struct quic_frame *quic_frame_create(struct sock *sk, u8 type, void *data,
 	if (type > QUIC_FRAME_MAX)
 		return ERR_PTR(-EINVAL);
 	frame = quic_frame_ops[type].frame_create(sk, data, type, gfp);
-	if (!frame) {
-		pr_debug("%s: failed, type: %x\n", __func__, type);
-		return ERR_PTR(-ENOMEM);
+	if (IS_ERR(frame)) {
+		pr_debug("%s: failed, type: %x, err: %pe\n", __func__, type,
+			 frame);
+		return frame;
 	}
 	INIT_LIST_HEAD(&frame->list);
 	if (!frame->type)
@@ -751,8 +1644,84 @@ void quic_frame_put(struct quic_frame *frame)
 		quic_frame_free(frame);
 }
 
+/* Appends stream data to a QUIC frame. */
 int quic_frame_stream_append(struct sock *sk, struct quic_frame *frame,
 			     struct quic_msginfo *info, bool pack)
 {
-	return -1;
+	struct quic_stream *stream = info->stream;
+	u8 *p, type = frame->type, nodelay = 0;
+	struct quic_frame_frag *frag, *pos;
+	u64 msg_len, wspace, offset = 0;
+	u32 max_frame_len, hlen = 1;
+
+	/* Calculate header length:
+	 *   frame type + stream ID + (optional) offset + length.
+	 */
+	hlen += quic_var_len(stream->id);
+	offset = stream->send.bytes - frame->bytes;
+	if (offset)
+		hlen += quic_var_len(offset);
+	max_frame_len = quic_packet_max_payload(quic_packet(sk)); /* MSS. */
+	if (type & QUIC_STREAM_BIT_LEN)
+		hlen += quic_var_len(max_frame_len);
+	if (max_frame_len - hlen <= frame->bytes)
+		return -EMSGSIZE; /* Not enough space for more payload. */
+
+	/* Trim msg_len to respect flow control and MSS constraints, similar to
+	 * quic_frame_stream_create().
+	 */
+	msg_len = iov_iter_count(info->msg);
+	wspace = quic_outq_wspace(sk, stream);
+	if (msg_len <= wspace) {
+		if (msg_len <= max_frame_len - hlen - frame->bytes) {
+			if (info->flags & MSG_QUIC_STREAM_FIN)
+				type |= QUIC_STREAM_BIT_FIN;
+		} else {
+			nodelay = 1;
+			msg_len = max_frame_len - hlen - frame->bytes;
+		}
+	} else {
+		msg_len = wspace;
+		if (msg_len > max_frame_len - hlen - frame->bytes) {
+			nodelay = 1;
+			msg_len = max_frame_len - hlen - frame->bytes;
+		}
+	}
+	if (!pack) /* Only calculating how much to append. */
+		return msg_len;
+
+	if (msg_len) { /* Attach data to frame as fragment. */
+		frag = quic_frame_frag_alloc(msg_len);
+		if (!frag)
+			return -ENOMEM;
+		if (!copy_from_iter_full(frag->data, msg_len, info->msg)) {
+			kfree(frag);
+			return -EFAULT;
+		}
+		if (frame->flist) {
+			pos = frame->flist;
+			while (pos->next)
+				pos = pos->next;
+			pos->next = frag;
+		} else {
+			frame->flist = frag;
+		}
+	}
+
+	/* Update stream data header and frame fields. */
+	p = quic_put_var(frame->data, type);
+	p = quic_put_var(p, stream->id);
+	if (offset)
+		p = quic_put_var(p, offset);
+	if (type & QUIC_STREAM_BIT_LEN)
+		p = quic_put_var(p, frame->bytes + msg_len);
+
+	frame->type = type;
+	frame->dlen = (u16)(p - frame->data);
+	frame->bytes += msg_len;
+	frame->len = frame->dlen + frame->bytes;
+	frame->nodelay = nodelay;
+	frame->stream_fin = !!(type & QUIC_STREAM_BIT_FIN);
+
+	return msg_len;
 }
-- 
2.47.1

