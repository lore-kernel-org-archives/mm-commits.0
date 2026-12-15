Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797313625;
	b=hmGINjlqJ3yvlM5EOatZJQcVxjEV52060do73jknNvD2MoRk+2zaQVUg6x4RHXOEs4xW
	 JpP/EwZiynB5sozQg9XCkgKAg3NpP/EQyvCioVf9s5tmd3HovhhGPWtyeDV6W0LhQZJCg
	 VPzktabr1ytULxsjhXkVcEzaRHYHti/djKHCfkMjFNOuctqHI+ew5W0h4RYcwGufhNSmI
	 TxILchMiY5vabkZGGs5SywJC/GSJOhWnnHAwQig0Ujk9pbrrXf8oa1DW1+bpXKCzZJ8qS
	 H0bZ597wbY/J4GBjFy3sOaV/zsKjG98bnw8VNJpaukvuDDjgyXOoA105WBcVoKPQvfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313625;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=4rQzXQzPDRoeoA8AZd6NfLpoQgBZu9fZdPeQQWgJPHA=;
	b=x9wRT05mb6t0Eeg67TwZ4PHMRFbDeSm6BcrqRfmZ5L7OyD5Oa9Xx5z8LgoqUeVijnGsn
	 PH/fY1YgRAiYWBaqgFElx3JWjTURfP9k0v3l7Dcn/opHNXO9bJgY/1Ugw7YKNisHCnHKN
	 IIS8bq/1LbFqR3VKY79FZ0WAZTl5obNcImpglGvIk2Hp+nz19+/tQvvCOVq7bfssyRmXw
	 vq+QwkGtzvEZIA3jBULwHP758USME2XxSc+hTGFOqn4wFSh+rBmFURQpaUsJ9xJf4+soO
	 nIomxPgcOTnn2Jx6wEfe+DpcQZ/3kNApLcAOifn78mOCPaSbvvfJurvfQwi7OFb08FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=nqj5Yon4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9492606A322
	for <mm-commits@vger.kernel.org>; Tue, 15 Dec 2026 05:47:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=nqj5Yon4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B216E1F00936;
	Tue, 15 Dec 2026 05:47:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797313624;
	bh=4rQzXQzPDRoeoA8AZd6NfLpoQgBZu9fZdPeQQWgJPHA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=nqj5Yon4dnCp17X01eEjz0WLCPh8n6uzwhG9OtyczZiHOJnAxJ6XA3e79JBTKWZYB
	 IXDg/vf9DY2rEsLhc/X6soQQKng22iWCfSSLp8WOIUfOsmdIGgEhMg0ZSvTrZS3Na6
	 upFkVmt/jB90/SNRgnYBI+txslpmECGqcrwmcHak=
Date: Mon, 14 Dec 2026 21:47:04 -0800
To: mm-commits@vger.kernel.org,kerneljasonxing@gmail.com,
	bradley.morgan@linux.dev,axboe@kernel.dk,linuxsatellite@gmail.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261209.relay-buf-cpu-v1@kernel-lab>
References: <20261209.relay-buf-cpu-v1@kernel-lab>
Subject: [merged mm-nonmm-stable] relay-set-buf-cpu-before-relay_open_buf-can-fail.patch removed from -mm tree
Message-Id: <20261215054704.B216E1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: relay: set buf->cpu before relay_open_buf() can fail
has been removed from the -mm tree.  Its filename was
     relay-set-buf-cpu-before-relay_open_buf-can-fail.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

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


