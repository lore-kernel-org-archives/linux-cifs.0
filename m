Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492302;
	b=bxtGgmzeo6uRN9gxBHzTEjP067dEsQCarXyUtmUci3A9TCgGVh1T3QauVdVy3cl/K3Ko
	 rTo4jj0LCpI19+8CCl3n+CCmo6c4Rcl9Gb+OhgWiNb0QVWgNNXm+GROQ5UOJ5hVw+suPI
	 72z5sbEcI0kBniNgy65YBdnRjin5RPLJb5L8g2YRi1Sw8/JWbEzM9lc+nRrLbJ0AuOh6N
	 p0DUiWDCydBCO2feWXXA+kVGU2KyRBsxnGF+OpctCMhRlBDThx5mayXdJdokbBpCobS1M
	 t/kCzDwnYgvmidR4MiohhmBb3hzxnR0hehcYS8AK/R2Psxzo/cu+iwynCEsAIZthcCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=m9Wv2H1ii6W9lmqXdwgDR4D7N4mOSVGUURAKcY+XoTg=;
	b=1TMMcmzJAVFBhGctfNQzI6cmb4O/I9rLeA/+4Yl1knab9ihB58fNC1Pccx3+5pJvbQhM
	 W6h6Qsi/VXQeijB8UxxG9P4nzuurazDYxAsSM9S3tAQpQgJD2E5OjFUYwqGwIPrlIW52y
	 gRShxAvOSNmCCk3ICGo8Zbam+67hHOkHGBkRxnZ36a3ErQYaUxJWddH0Yqp+NMUHPjFxC
	 zv5GdKLHuEM+BzdjBXOdWsMSJgaWpzauDecz+fdBUBK5ohFFvrkBtY5uLvggsb6mSkW32
	 jXpRoobRS/zLzRSJcfpXowUWg5626/jZ5Aq0YEe/UyE7BSVbk1IEDtEQd2pkUzArzOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OlfQoIwF;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBF11606A32C
	for <linux-cifs@vger.kernel.org>; Thu, 17 Dec 2026 07:25:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBF11606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OlfQoIwF
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8b2f59de176so312989b3a.2
        for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 23:25:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797492301; x=1798097101; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m9Wv2H1ii6W9lmqXdwgDR4D7N4mOSVGUURAKcY+XoTg=;
        b=OlfQoIwFdL1eh+3LTd6/DWd7jYBvmP3yo4B2HZHfMRuTT+frAm9JF8zHqEh8PxneyT
         nlokA+1/Xo9GE5e+lgqzofO/DEYq18YD54NSRqtgo4VZKmy3uf/h18fEHfgS35EVZVpj
         2MxggDOntREc3EszT+daOAsVsUV10ePhY1DphxzsGkz7DdGHbUsZ7fBdH9m5TI4ztu1W
         f6okx+tjCqkAnX8H3onQHxCH+c/hr5k+uYM9wK4TJWkUEdonKIqQgNqcKrSJvjXjFI40
         bbgeTde86+YzIlTlKFdFldFgNamcPNev4xTHihlgYmnO9tkbEAoiHmz2PpzIOZgBxf2t
         edCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797492301; x=1798097101;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m9Wv2H1ii6W9lmqXdwgDR4D7N4mOSVGUURAKcY+XoTg=;
        b=X49EmQrwKgphRhnSows2hHBWWbNTkjI9Q3jeWtIbQNUclzMAwOsW/F3yD63jgcN6ok
         UWuAY2nzYG3qpEIsED5QyNjo3h467Wzajc5MvNKqumGVjeOuUv4wfkdc4/ZYAdAUrYzk
         0ookNI1u266jPOz4nIrrMLawBKZ+uYG3YU/2woG0kNsCQGkarCghApk0aEV/EgmMEIwI
         dkq0/AHRh1pk7tlAu8FcJSlzFRKDorKe6hPatg2akNrJcv0uxR83cW80QhL5mJKE2Xaa
         RJa0DyPP9UlThVqb9UkVVao0NkUTyqTIr87XtbkpbcvR+bZq8u4xUJnIZ5YWRW+FIwdf
         Ji7Q==
X-Gm-Message-State: AB4q+uH9nafTLzFtZqCGwdesc5xBkLDqGTQsjpisE+leir7cdBIc3TTy
	uT8F/KYpYhApMVGa9YFq9kJ4II7NJerS0uEIYQtQsM8VjOxIRnRQNL77
X-Gm-Gg: AZFdTZfF720pz6WoxhiWJevNmcs6KGOogpVkyFWxTutkZyib9rbsGPI84IX+GsdNLP1
	u3Eq3/2lOfYNTS+tQWZrbs1UzXViN/8SXUE8Tl7a1h/hjj71xNRzucSjlBNt7miBGRzKywlelD1
	XSOBpydtKmgsPiLGt+7GBEsl1Tis6TEJUXTPrqGXwCbbA0faJJPyM2ZUA4gbye7/2RAvP3LHo2f
	tbJV8KhG5fZvN0WqVBkzrakJE1A9gRpUSpwYqhBpYipHigPJAZbtR7cABbFu/SC+KMphhxPgDTv
	k9C5mKQ5geKjD51UUE+g6odvzwqJs+OztsQaXzsn2fg7hlzZboQip2DSrEBVTE+uVAYNIGU6VJm
	UGVmv+lH5TZb0GnWzD/E3XJ+s0GxXfwBoXiJVFYcGgtJshXY+W6JbPpH5eQhtUauzbIEd/WLO68
	V7195vaPH4bCdnri1l+scUkzJxeZbzpoP5xuDHbrHs/bQ3mriKzLF49rscwEuAHNYaSchwOt2VP
	vO3j24/DI/bPYwguixE6vsP962byrxPjBcIkth3kVdrZWLp5J7v3ejhqft3phtagFqgl57I9Y4d
	klld+3RFApIrKe9Rl04V7pKA0yjHbs/ucmOXsUDfiW28ork3Nq0o7XmyjLo46p1v7fsppnpnMOa
	lbjgseF3fYtoRSy0s0R5h2h3z1pjM0PJnBiVmI52CFSnttoPL+n3EBHSov2O7Yof7FhLXcZmGIO
	c1BB6nURBQi9IgAqOZbI6v2QIY
X-Received: by 2002:a05:6a00:1d99:b0:89e:99a6:4673 with SMTP id d2e1a72fcca58-8f213389facmr632728b3a.60.1797492301064;
        Wed, 16 Dec 2026 23:25:01 -0800 (PST)
Received: from dev-vm-rm.hzz4ddxqtfeetjrh00qlbgyytb.rx.internal.cloudapp.net ([20.197.52.255])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c9easm7401699b3a.8.2026.12.16.23.24.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:25:00 -0800 (PST)
From: Rajasi Mandal <rajasimandalos@gmail.com>
To: stable@vger.kernel.org
Cc: linux-cifs@vger.kernel.org,
	pc@manguebit.org,
	dhowells@redhat.com,
	sfrench@samba.org,
	sprasad@microsoft.com,
	bharathsm@microsoft.com,
	gregkh@linuxfoundation.org,
	sashal@kernel.org,
	Rajasi Mandal <rajasimandalos@gmail.com>
Subject: Re: [PATCH 6.6.y] smb: client: pick channel before taking credits when resending direct writes
Date: Thu, 17 Dec 2026 07:24:49 +0000
Message-ID: <20261217072449.3874742-1-rajasimandalos@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217072404.3874406-1-rajasimandalos@gmail.com>
References: <20261217072404.3874406-1-rajasimandalos@gmail.com>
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

Here is the reproducer behind the results in the patch. It is a private
xfstests-style test (cifs/002 in my local tree). I'm not proposing it for
upstream fstests; it's posted here so the results can be reproduced.

What it does:
 - runs 4 libaio O_DIRECT writers (iodepth 64, 256k random writes) for
   60 seconds on the scratch share,
 - meanwhile kills the TCP connection of one SMB channel every 1-3
   seconds with "ss -K", only while at least 2 channels are up,
 - fails if the writers are still running 180 seconds after the workload
   ends (it saves their kernel stacks), if the failed SMB2 write count in
   /proc/fs/cifs/Stats shows a resend loop, or if a verified O_DIRECT
   write fails after the reconnects. The harness also fails it on any
   kernel WARNING.

To run it, save the two files below as tests/cifs/002 and
tests/cifs/002.out in an xfstests tree, set FSTYP=cifs and SCRATCH_DEV
to an SMB3 share, add "multichannel,max_channels=4" to MOUNT_OPTIONS,
and run "./check cifs/002". It needs fio with libaio, and ss -K
(CONFIG_INET_DIAG_DESTROY=y).

Warning: it kills every established TCP connection to port 445 on the
client. On an unpatched kernel the writers stay stuck in exit_aio() and
the machine has to be rebooted.

--8<-- tests/cifs/002 --8<--
#! /bin/bash
# SPDX-License-Identifier: GPL-2.0
# Copyright (c) 2026 Microsoft Corporation.  All Rights Reserved.
#
# FS QA Test No. cifs/002
#
# Regression test for O_DIRECT writes hanging on an SMB3 multichannel mount
# when one of the channels reconnects.
#
# Kernels that have commit 4cdad8026186 ("cifs: set replay flag for retries
# of write command") but not the netfs write path (e.g. 6.6.y) take credits
# from the old channel in cifs_resend_wdata() and then send the write on a
# newly picked channel in smb2_async_writev().  cifs_call_async() rejects the
# credits because they belong to another reconnect instance and returns
# -EAGAIN, and the resend loop retries immediately with no limit.  The write
# never reaches the server and the application hangs.  If the reconnect
# instances happen to match, the write goes out with the wrong channel's
# credits and smb2_add_credits() warns about in_flight going to zero.
#
# Run direct I/O writers with a deep queue while repeatedly killing the TCP
# connection of one SMB channel with "ss -K", then check that:
#  - the writers finish soon after the workload ends (no hung I/O),
#  - the client did not spin resending writes (bounded failed-write count),
#  - the mount still does verified direct I/O after the reconnects,
#  - no kernel warning was logged (checked by the harness).
#
# Requirements:
#  - the scratch share is mounted with "multichannel,max_channels=N", N >= 2
#    (e.g. CIFS_MOUNT_OPTIONS="-o ...,multichannel,max_channels=4"),
#  - "ss -K" can destroy sockets (CONFIG_INET_DIAG_DESTROY=y).
#
# The test kills established TCP connections to port 445 on this client, so
# other SMB mounts on the machine are disconnected too.  On an affected
# kernel the writers get stuck in exit_aio() and the machine has to be
# rebooted after a failure.
#
. ./common/preamble
_begin_fstest auto rw aio stress

_cleanup()
{
	if [ -n "$killer_pid" ]; then
		kill $killer_pid > /dev/null 2>&1
		wait $killer_pid > /dev/null 2>&1
	fi
	# Don't wait for fio: on an affected kernel it can't be reaped.
	[ -n "$fio_pid" ] && kill -9 $fio_pid > /dev/null 2>&1
	cd /
	rm -f $tmp.*
}

# On 6.6.y the fix is "smb: client: pick channel before taking credits when
# resending direct writes".
_fixed_by_kernel_commit de40579b9038 \
	"cifs: Fix server re-repick on subrequest retry"

_require_scratch
_require_odirect
_require_aio
SS_PROG="$(type -P ss)"
_require_command "$SS_PROG" ss

nr_jobs=4
iodepth=64
runtime=$((60 * TIME_FACTOR))
grace=180

# Writes that were being sent on a killed socket fail with ECONNABORTED
# (103); that is expected.  Any other write error stops fio.
cat > $tmp.write.fio <<EOF
[global]
directory=$SCRATCH_MNT
ioengine=libaio
direct=1
thread=1
rw=randwrite
bs=256k
size=256m
iodepth=$iodepth
numjobs=$nr_jobs
time_based=1
runtime=$runtime
group_reporting=1
continue_on_error=write
ignore_error=,103
[mc-dio-write]
EOF

cat > $tmp.verify.fio <<EOF
[global]
directory=$SCRATCH_MNT
ioengine=libaio
direct=1
thread=1
rw=write
bs=256k
size=64m
iodepth=16
verify=crc32c
do_verify=1
[mc-dio-verify]
EOF

_require_fio $tmp.write.fio
_require_fio $tmp.verify.fio

# Local ports of the established SMB connections, one per channel.
smb_ports()
{
	$SS_PROG -tnH state established '( dport = :445 )' 2>/dev/null | \
		$AWK_PROG '{ n = split($3, a, ":"); print a[n] }'
}

kill_channel()
{
	$SS_PROG -K state established "( dport = :445 and sport = :$1 )" \
		>> $seqres.full 2>&1
}

wait_for_channels()
{
	local i

	for ((i = 0; i < 60; i++)); do
		[ $(smb_ports | wc -l) -ge $1 ] && return 0
		ls $SCRATCH_MNT > /dev/null 2>&1
		sleep 1
	done
	return 1
}

# Sockets of sessions that were just unmounted can linger for a few seconds,
# so wait until the channel count stops changing before using it.
stable_channel_count()
{
	local i prev=-1 cur

	for ((i = 0; i < 30; i++)); do
		cur=$(smb_ports | wc -l)
		if [ $cur -eq $prev ] && [ $cur -ge 2 ]; then
			echo $cur
			return 0
		fi
		prev=$cur
		ls $SCRATCH_MNT > /dev/null 2>&1
		sleep 2
	done
	echo $cur
}

# Prints "<writes sent> <writes failed>" summed over all SMB2 tree connects.
cifs_write_stats()
{
	$AWK_PROG '/^Writes: / { t += $2; f += $4 } END { print t + 0, f + 0 }' \
		/proc/fs/cifs/Stats
}

# Wait for fio to exit; fail with the stacks of its threads if it hangs.
wait_for_fio()
{
	local deadline=$((SECONDS + grace))
	local task fio_rc

	while kill -0 $fio_pid > /dev/null 2>&1 && [ $SECONDS -lt $deadline ]; do
		sleep 1
	done
	if kill -0 $fio_pid > /dev/null 2>&1; then
		for task in /proc/$fio_pid/task/*; do
			echo "== $task" >> $seqres.full
			cat $task/stack >> $seqres.full 2>&1
		done
		cat /proc/fs/cifs/Stats /proc/fs/cifs/DebugData >> $seqres.full
		_fail "$1 did not finish within ${grace}s, direct writes are hung"
	fi
	wait $fio_pid
	fio_rc=$?
	fio_pid=
	cat $2 >> $seqres.full
	[ $fio_rc -eq 0 ] || _fail "$1 failed with $fio_rc, see $seqres.full"
}

# Kill one channel every 1-3 seconds, but only while at least two channels
# are up, so the resent writes have a live channel to move to.
channel_killer()
{
	local end=$((SECONDS + runtime - 5))
	local ports port

	while [ $SECONDS -lt $end ]; do
		sleep $((RANDOM % 3 + 1))
		ports=($(smb_ports))
		[ ${#ports[@]} -lt 2 ] && continue
		port=${ports[$((RANDOM % ${#ports[@]}))]}
		echo "$(date +%T.%N) killing channel with local port $port" \
			>> $seqres.full
		kill_channel $port
		echo $port >> $tmp.kills
	done
}

_scratch_mkfs >> $seqres.full 2>&1
_scratch_mount

_fs_options $SCRATCH_DEV | grep -qw multichannel || \
	_notrun "scratch share must be mounted with multichannel,max_channels=N"

wait_for_channels 2 || _notrun "fewer than 2 SMB channels are established"
nr_chans=$(stable_channel_count)
echo "channels: $nr_chans ports: $(smb_ports | xargs)" >> $seqres.full

# Make sure "ss -K" really destroys the socket and the channel comes back.
port=$(smb_ports | head -n 1)
kill_channel $port
sleep 2
smb_ports | grep -qx "$port" && \
	_notrun "ss -K cannot destroy sockets (CONFIG_INET_DIAG_DESTROY?)"
wait_for_channels $nr_chans || _fail "SMB channel did not reconnect"

touch $tmp.kills
read writes_before failed_before <<< "$(cifs_write_stats)"

$FIO_PROG $tmp.write.fio --output=$tmp.write.out >> $seqres.full 2>&1 &
fio_pid=$!
channel_killer &
killer_pid=$!
wait $killer_pid
killer_pid=

wait_for_fio "direct I/O writers" $tmp.write.out

nr_kills=$(wc -l < $tmp.kills)
[ $nr_kills -gt 0 ] || _fail "no channel was killed during the workload"

# Each kill fails the writes in flight on that channel, and resends can fail
# again while the channels reconnect and rebind (about 1100 failed writes per
# kill with the fix).  The resend loop fails the same write hundreds of
# thousands of times per second.
read writes_after failed_after <<< "$(cifs_write_stats)"
writes=$((writes_after - writes_before))
failed=$((failed_after - failed_before))
max_failed=$(((nr_kills + 1) * nr_jobs * iodepth * 32))
echo "kills: $nr_kills writes: $writes failed: $failed limit: $max_failed" \
	>> $seqres.full
[ $failed -le $max_failed ] || \
	echo "$failed SMB2 writes failed (limit $max_failed), writes were resent in a loop"

# The channels must still work after the reconnects.
wait_for_channels $nr_chans || _fail "SMB channels did not reconnect"
$FIO_PROG $tmp.verify.fio --output=$tmp.verify.out >> $seqres.full 2>&1 &
fio_pid=$!
wait_for_fio "verified direct I/O" $tmp.verify.out

rm -f $SCRATCH_MNT/mc-dio-*

echo "Silence is golden"
status=0
exit
--8<-- tests/cifs/002.out --8<--
QA output created by 002
Silence is golden
