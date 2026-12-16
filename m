Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453643;
	b=Xb7cN/FxikJn2edeJgSFj9rgwkMLg9IfIxI5HDMHfl9wn1HPD4MvwspJLoMRihLR1Mzw
	 t07mhB2MPB/sH+z7cqV+W8O14pCWmsgsSvDxfrWTDfY/sgGnp4EMA+kldHDsCbfrxIPkd
	 oOoqcLGSvElyzRyiuCkiHKPLQJc9qL2BxCZ7nkl3DplNpbaw1mtrHYFpcCEV+VRw1/MWc
	 wXCo8CGjJx06ITk06N/rCkvieJ9NynEeb9hTq3rEXfV/dS+9N2BgdrNKuKO80KkjMB+Hh
	 25rhDFwqyUxyqMF0C4UGK8j/Ggrwgc/H363K3Wv8PGyYs8icnlzQhLxtyOmqxQ7GbJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453643;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zAjMF625vYO3Seu5vunyFyWTIpavapbNmFbkNIVB9Cs=;
	b=QrwdYWXp6stMeA/30Q9i2BqMH7QPwIRWBrE76i240SBXnZWEwKssz8yVdYJYYEAzuzjJ
	 844dGLp2f6NdJTqIul8WEy3aaZCGhAS3UnUM2qV7WRuAyY19POxRPGkq309vYtn7xgk++
	 1SdIxzbE4FVbzZgGJsTH+bKwUbXSGeMFwyqFCHZKrUOewKR8WB/R09W45rbfn6SMMvey8
	 tnEQS0Skikign+DQJIOApDR+8nnP9X6ai471PKkkbIn0Wr4bHrBWNMVFUhvnKDu7LT1Sv
	 AZaWh6cSZDqSwZufzULIg50m/mqSMEmxH70rdt5G3F3UovG18SrQywfk8cPU4nnCljg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b="x4/ojRO7";
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC0B7606A6B0;
	Wed, 16 Dec 2026 20:40:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC0B7606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=x4/ojRO7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=zAjMF625vYO3Seu5vunyFyWTIpavapbNmFbkNIVB9Cs=; b=x4/ojRO70IgYN0hUEHeFTa8Bmq
	ef7P8YyDQzhSXuPz2wqUAHnAgtvParKIYNYIk9r2JSbcR1m0AcrX2nUV/2dwMU4/ELcX5Ues9EkTf
	ErPW+swuKMpF3v8uk/uOOp2p28vzhWpbP/vbPtESXD0Toi25H6jLLdQZQ4XvMVbPelKMqGh/zsFg4
	NIVBGtg49Pn0qQIbH3TgaQIu9l2bvUaSjGasEKQdBDrulc93h8zBzYlfO9PfaTWAvNeWT8sX/mTIz
	DhGBO/BN+L0WbPR8GBBE8jTDHfYKZ9VrrKyG73f2FeLCLmWTy51f+7csO4Ka4imvvXpwzoviqrlba
	rf5Fv21nmpKb75otuW5MLU89TJYZhGOkGJEQTfgkT3avLKwQPXPfoqnUTrK0N7Xv2gOarl65jWZBT
	ua+Lno6M4Al5YTv6JZQjRg2ZeNR6F2AmuDC4VjxNNBpIhwLxAEigb3qLxg+okjGQ0aitMeJKVJKGw
	IBFlokm7aiz0uhg1juumR8sR;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xdvnj-00000003of8-0M3A;
	Wed, 16 Dec 2026 20:40:39 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Cc: metze@samba.org,
	stable@vger.kernel.org,
	David Howells <dhowells@redhat.com>,
	Wang Zhaolong <wangzhaolong3@outlook.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v9 03/24] smb: client: install the cancelled callback only if the callback didn't run
Date: Wed, 16 Dec 2026 21:39:34 +0100
Message-ID: <f88b6ce66ca9826a00f5c4af8ab6cf13a31209b0.1797453367.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797453367.git.metze@samba.org>
References: <cover.1797453367.git.metze@samba.org>
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When a wait in compound_send_recv() is interrupted, the cancel loop
installs cifs_cancelled_callback() for a mid that is still in
MID_REQUEST_SUBMITTED or MID_RESPONSE_RECEIVED and marks it in
cancelled_mid[], so it isn't removed at the end, as the callback takes
care of it. But the demultiplex thread clears mid->callback under
mid_lock in mid_execute_callback() before it calls the callback, and
only the callback moves the mid to MID_RESPONSE_READY. In between the
state is still MID_RESPONSE_RECEIVED:

CPU0 (request)                      cifsd
compound_send_recv()
  wait_for_response()
                                    handle_mid()
                                      dequeue_mid()
                                        mid_state = MID_RESPONSE_RECEIVED
                                    mid_execute_callback()
                                      callback = mid->callback
                                      mid->callback = NULL
    fatal signal -> -ERESTARTSYS
  spin_lock(&mid->mid_lock)
  mid_state == MID_RESPONSE_RECEIVED
    mid->callback = cifs_cancelled_callback  <-- never called
    cancelled_mid[i] = true
  spin_unlock(&mid->mid_lock)
                                      cifs_compound_callback()
                                        mid_state = MID_RESPONSE_READY
  out:
    cancelled_mid[i] -> no delete_mid()  <-- the mid leaks

The reference of the request on the mid and its response buffer are
never released. Once the following patch lets each mid hold a reference
on the TCP_Server_Info, such a leaked mid also keeps the server struct
alive, including its network namespace reference, the crypto state and
the hostname. Commit e3835731e169 ("smb: client: fix mid_q_entry memleak
leak with per-mid locking") fixed exactly this by checking mid->callback
instead of the state, but commit 28405cb5b2fd ("cifs: Replace
SendReceiveBlockingLock() with SendReceive() plus flags") brought the
state check back when it restructured the cancel loop.

Check mid->callback again, it's only set while the callback didn't
run, under the mid_lock we hold. If it already ran, the mid is removed
at the end like after a completed wait.

Fixes: 28405cb5b2fd ("cifs: Replace SendReceiveBlockingLock() with SendReceive() plus flags")
Link: https://bugzilla.kernel.org/show_bug.cgi?id=220404
Cc: stable@vger.kernel.org
Cc: David Howells <dhowells@redhat.com>
Cc: Wang Zhaolong <wangzhaolong3@outlook.com>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>
Cc: Shyam Prasad N <sprasad@microsoft.com>
Cc: Tom Talpey <tom@talpey.com>
Cc: Bharath SM <bharathsm@microsoft.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Cc: linux-kernel@vger.kernel.org
Signed-off-by: Stefan Metzmacher <metze@samba.org>
---
 fs/smb/client/transport.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/fs/smb/client/transport.c b/fs/smb/client/transport.c
index ea1f4fe42ee5..a17316d977e6 100644
--- a/fs/smb/client/transport.c
+++ b/fs/smb/client/transport.c
@@ -1084,8 +1084,14 @@ compound_send_recv(const unsigned int xid, struct cifs_ses *ses,
 			send_cancel(ses, server, &rqst[i], mid[i], xid);
 			spin_lock(&mid[i]->mid_lock);
 			mid[i]->wait_cancelled = true;
-			if (mid[i]->mid_state == MID_REQUEST_SUBMITTED ||
-			    mid[i]->mid_state == MID_RESPONSE_RECEIVED) {
+			/*
+			 * Only if the callback didn't run yet: whoever runs
+			 * it, the demultiplex thread, the reconnect, the exit
+			 * or the decrypt offload, clears ->callback under
+			 * mid_lock first, while only the callback itself
+			 * moves the state to MID_RESPONSE_READY.
+			 */
+			if (mid[i]->callback) {
 				mid[i]->callback = cifs_cancelled_callback;
 				cancelled_mid[i] = true;
 				credits[i].value = 0;
-- 
2.43.0

