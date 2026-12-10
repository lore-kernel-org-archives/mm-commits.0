Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924114;
	b=halgGbLdMWv1tgBdHjdlFmg1Ef5zeFRskGdst1v109tqYwoAIM8Q8zkWAeap/6Z9t7s4
	 AK1qLcc/xaCCUWRYhMeA5LLVsMNR5++XyPnW6xITvoPoSeo7MsiigtIoBoTVtmvr2kmkH
	 fpyF1VdFK86F3b85lx0vP9DEzNhE95iFZpYpQH2mHridUqwqAUhpKS8r96raAtaSOGDm0
	 rYmE/Idsvod+8QeGPLK3/76rBo0fdX0tgvuEQ8cdthwNfNhGmE/MBlsynNFNtJarW7Rf3
	 LVYCe8ZfoKKTy9NBcE2XKR6vZT/nwJQkwkeUbUqm9JRdvLg3V7Ju8SPH9yNSbqDKjog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924114;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=AUh6uwjEE1S/1zO9vwc+Fs3lRw4dO1zmeRiASEEY5zU=;
	b=dTHEamBP8btJ4zMHvJo/EPxma7oVV4qiIwoDE7u0mlAtwyaJLWpI1mTltQBz3SmeKeO+
	 8ZuKNTZmLuG+c5jy6sBD+r+2vycHl5jKzlFOBrSAE2P4bUPPPqlcmiqH9RoV3jb5JdD1S
	 VWK/rzpndhqf6TdyFJ0buF7a+YZRcBmNgnSDYdeFJ6dXtvCEqwnbNcZtXAcvY3VM3gIQY
	 LT7fzSwtbHFY8NJExBL3tn9Wo3p9FAmCxstY/KZJN6ZZf19dXQcy1YY1LwigZoXvTMhet
	 /gR2iOHLjYSOlbrXp8im7GzuXhh3cy7KNnxuXJq82AJBd5HMAOyYjO+QLFoTiTjRd2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=xmsKsQdU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28DD1606A32F
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 17:35:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=xmsKsQdU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C46CE1F00A06;
	Thu, 10 Dec 2026 17:35:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796924113;
	bh=AUh6uwjEE1S/1zO9vwc+Fs3lRw4dO1zmeRiASEEY5zU=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=xmsKsQdU/RrEqdhTc1Kp1T0KM48r5W0R61HeOJP9y+GxHR8aCWGwP1d+WMmGu9K1U
	 BV5RS1V49JirOROT79IrL85+lZtE05Q+NkK0jftltEu7hpAh7t2NYDTP0n3D5PnoVI
	 AEPekoPx1XSvAroQ8b6mJFyQQh1Ue+5xjpVqRzhw=
Date: Thu, 10 Dec 2026 09:35:13 -0800
To: mm-commits@vger.kernel.org,kerneljasonxing@gmail.com,
	bradley.morgan@linux.dev,axboe@kernel.dk,linuxsatellite@gmail.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261209.relay-buf-cpu-v1@kernel-lab>
References: <20261209.relay-buf-cpu-v1@kernel-lab>
Subject: + relay-set-buf-cpu-before-relay_open_buf-can-fail.patch added to mm-nonmm-unstable branch
Message-Id: <20261210173513.C46CE1F00A06@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: relay: set buf->cpu before relay_open_buf() can fail
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     relay-set-buf-cpu-before-relay_open_buf-can-fail.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/relay-set-buf-cpu-before-relay_open_buf-can-fail.patch

This patch will later appear in the mm-nonmm-unstable branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

Before you just go and hit "reply", please:
   a) Consider who else should be cc'ed
   b) Prefer to cc a suitable mailing list as well
   c) Ideally: find the original patch on the mailing list and do a
      reply-to-all to that, adding suitable additional cc's

*** Remember to use Documentation/process/submit-checklist.rst when testing your code ***

The -mm tree is included into linux-next via various
branches at git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm
and is updated there most days

------------------------------------------------------
From: Björn Bärtschi <linuxsatellite@gmail.com>
Subject: relay: set buf->cpu before relay_open_buf() can fail
Date: Wed, 09 Dec 2026 21:45:46 +0100

relay_open_buf() only sets buf->cpu once the buffer file has been created.
If creating the file fails, the error path calls relay_destroy_buf(),
which clears chan->buf[buf->cpu] - with buf->cpu still 0 from the zeroed
allocation.  When this happens for CPU 1 or later during relay_open(), it
wipes the pointer to the CPU 0 buffer that was already set up.  The
free_bufs loop in relay_open() then skips CPU 0, so that buffer and its
file are leaked.

For blktrace this leaves debugfs block/<disk>/trace0 behind after a failed
BLKTRACESETUP, and every later setup on that disk fails with -EIO because
"trace0" already exists, until reboot.

The same error path is reached from relay_prepare_cpu() when a CPU comes
online.  There it clears the CPU 0 slot of a channel that is in use, and
the next relay_reserve() on CPU 0 dereferences NULL.  With blktrace set up
while CPU 1 was offline, a failed allocation while onlining CPU 1 followed
by BLKTRACESTART crashes in relay_blktrace_event():

  KASAN: null-ptr-deref in range [0x0000000000000010-0x0000000000000017]
  RIP: 0010:relay_blktrace_event+0x153/0xc50
  Call Trace:
   trace_note
   blk_trace_startstop
   blk_trace_ioctl

Set buf->cpu right after the buffer is allocated, so the error path only
clears the slot of the CPU being set up, which is still empty.

Tested in QEMU (2 CPUs, KASAN) with fail-nth fault injection, stepping
through every allocation: on BLKTRACESETUP, before the change a failed
kasprintf() for the "trace1" file name leaves trace0 behind and the next
setup returns -EIO; on onlining CPU 1 with a channel open, the kernel
crashes as above.  After the change no file is left behind, and all failed
CPU onlines, including those failing inside relay_open_buf(), followed by
tracing on CPU 0 complete without a crash.

Triage, the reproducers, the patch and this changelog were done with an AI
coding assistant (Claude Opus 5.5).  I reviewed the change and re-ran the
tests above.

Link: https://patch.msgid.link/20261209.relay-buf-cpu-v1@kernel-lab
Fixes: 20d8b67c06fa ("relay: add buffer-only channels; useful for early logging")
Signed-off-by: Björn Bärtschi <linuxsatellite@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>
Cc: Jens Axboe <axboe@kernel.dk>
Cc: Jason Xing <kerneljasonxing@gmail.com>

 kernel/relay.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/kernel/relay.c~relay-set-buf-cpu-before-relay_open_buf-can-fail
+++ a/kernel/relay.c
@@ -388,6 +388,7 @@ static struct rchan_buf *relay_open_buf(
 	buf = relay_create_buf(chan);
 	if (!buf)
 		return NULL;
+	buf->cpu = cpu;
 
 	if (chan->has_base_filename) {
 		dentry = relay_create_buf_file(chan, buf, cpu);
@@ -403,7 +404,6 @@ static struct rchan_buf *relay_open_buf(
 			goto free_buf;
 	}
 
- 	buf->cpu = cpu;
  	__relay_reset(buf, 1);
 
  	if(chan->is_global) {
_

Patches currently in -mm which might be from linuxsatellite@gmail.com are

relay-set-buf-cpu-before-relay_open_buf-can-fail.patch

