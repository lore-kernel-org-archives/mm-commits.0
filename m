Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836995;
	b=0bYiyso8w8DZPo61k8byHnUr0E01pLOxDOQiVRv2zRImMPrtqyqdgRxMLeoDr15YH4he
	 ZU6OBRDXWsjNnadP7NgBe5r+lOlCAN8ZT/PvXzTRJiKM94hhfbEHPFCWCGJUfrapnlaUA
	 0kGs/IZKE6xWtqvgVfMfq1JBKPgjIStSYVuiXO5tfYJim9XlHzaoSOOJUB3QcelztNkh5
	 TjnOASGegmjdITNiWPH+Q9Wbsf2d4zDuT96JUB8SrBJJGwJ4MeFGHJR4zhIG2VU91fJo4
	 /vq02t47gjdOr3OutLsXlQTu53+e846OA8VOLJTYZFBIO+2+87Z/s+7lEe7dweuh0JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836995;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=bm9BigFkysqMqsv7MqIrNIO2E1EDdNrlSe5+OdUFccA=;
	b=He9TJrrEJwZGQFvpH0KJFjKOSSGjO88yptdZiQ1+cJI88fS9heERpa2sySJkXf7dn6Kx
	 cA93flsGUFVxQ6yu2IMJnOzak4mX99P9/HKcEj4pTKobY71voXdsdnbW65WJn23H+enAr
	 vnMvYE/xaubzFTVpCvpNqiTFZX1xVIqo90YGjMRSedW3RJxbaCIwDzYBDzBQl/mi36hO7
	 mo+ozNkso8EnDT54HE/lx45vBGkTWJx7Nh2oFwVLkscSEoaBow85+IxngKGPP/EhWH/ia
	 fXWRxlwT1nF3DIZY+j31KU3xxSDRsXcawBIs7vQeJZ8cH7H7AGnQ8iJ37tNJNjvxWEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=OEr4RD1h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90CFB606A32F
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:23:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=OEr4RD1h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A9651F0092B;
	Wed,  9 Dec 2026 17:23:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796836995;
	bh=bm9BigFkysqMqsv7MqIrNIO2E1EDdNrlSe5+OdUFccA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=OEr4RD1hZusv2sf6eMNyFwb1i/1O/krgev3Ht9QR+MUwMlmsj0J5efrgio4H+MbHj
	 83/FzMNmZes3rqpwYTjlKAzDmb7izzTdDyNTsfqAGkqtdzpJRFiN7P2Ig4mA5u0mEX
	 Uh6JewrXphFiRFHT01blB2wfXEcuLQvLN301vwLo=
Date: Wed, 09 Dec 2026 09:23:14 -0800
To: mm-commits@vger.kernel.org,pmladek@suse.com,paulmck@kernel.org,
	kuniyu@google.com,akpm@linux-foundation.org,leitao@debian.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261103-ratelimit_race-v1-1-07486c49ec12@debian.org>
References: <20261103-ratelimit_race-v1-1-07486c49ec12@debian.org>
Subject: [merged mm-nonmm-stable] ratelimit-fix-data-race-on-burst-in-___ratelimit.patch removed from -mm tree
Message-Id: <20261209172315.5A9651F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ratelimit: fix data race on ->burst in ___ratelimit()
has been removed from the -mm tree.  Its filename was
     ratelimit-fix-data-race-on-burst-in-___ratelimit.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Breno Leitao <leitao@debian.org>
Subject: ratelimit: fix data race on ->burst in ___ratelimit()
Date: Tue, 03 Nov 2026 04:29:54 -0800

I am seeing the following race on my debug kernels:

  BUG: KCSAN: data-race in ___ratelimit / do_proc_int_conv

  write (marked) to 0xffffffff83084544 of 4 bytes by task 186 on cpu 3:
   do_proc_int_conv+0x94/0xa0
   proc_vec+0x48a/0x8d0
   proc_dointvec+0x16/0x20
   proc_sys_call_handler+0x263/0x3b0
   proc_sys_write+0x13/0x20
   vfs_write+0x559/0x610
   __x64_sys_pwrite64+0xce/0x110

  read to 0xffffffff83084544 of 4 bytes by task 185 on cpu 1:
   ___ratelimit+0x137/0x3b0
   __printk_ratelimit+0x18/0x20

  value changed: 0x00000001 -> 0x00000000

This could be reproduced by flipping kernel.printk_ratelimit_burst
between 0 and 1 while a kthread calls __printk_ratelimit() in a loop
makes KCSAN report:

___ratelimit() reads ->interval and ->burst once, with READ_ONCE(),
because sysctl writes like the one above change them without taking
rs->lock. Commit 6bae8ceb90ba ("ratelimit: Fix data-races in
___ratelimit().") added those snapshots.

Refill rs_n_left from the snapshot instead, which is also the value
the function has already checked to be positive.

Link: https://patch.msgid.link/20261103-ratelimit_race-v1-1-07486c49ec12@debian.org
Fixes: cf8cfa8a9978 ("ratelimit: Reduce ___ratelimit() false-positive rate limiting")
Signed-off-by: Breno Leitao <leitao@debian.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
Cc: Petr Mladek <pmladek@suse.com>
Cc: Kuniyuki Iwashima <kuniyu@google.com>

 lib/ratelimit.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/lib/ratelimit.c~ratelimit-fix-data-race-on-burst-in-___ratelimit
+++ a/lib/ratelimit.c
@@ -67,7 +67,7 @@ int ___ratelimit(struct ratelimit_state
 	if (!(rs->flags & RATELIMIT_INITIALIZED)) {
 		rs->begin = jiffies;
 		rs->flags |= RATELIMIT_INITIALIZED;
-		atomic_set(&rs->rs_n_left, rs->burst);
+		atomic_set(&rs->rs_n_left, burst);
 	}
 
 	if (time_is_before_jiffies(rs->begin + interval)) {
@@ -77,7 +77,7 @@ int ___ratelimit(struct ratelimit_state
 		 * Reset rs_n_left ASAP to reduce false positives
 		 * in parallel calls, see above.
 		 */
-		atomic_set(&rs->rs_n_left, rs->burst);
+		atomic_set(&rs->rs_n_left, burst);
 		rs->begin = jiffies;
 
 		if (!(rs->flags & RATELIMIT_MSG_ON_RELEASE)) {
_

Patches currently in -mm which might be from leitao@debian.org are

mm-kmemleak-drop-kmemleak_lock-in-scan_block-when-it-is-contended.patch
reboot-halt-when-power-off-fails.patch

