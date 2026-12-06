Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796594135;
	b=tZfSElnixt7xckC6m96T61pvRcr3TkG7YFx8626dX7hu2fPTKC9EAtOB48F/j4fxzg9e
	 PIMEYL2wX8Llx88RKFaQZt2m2lWaLTG79QzDXQG78NeiyBCCUnTIoE/z+5hlWsY7VTutf
	 5oMaMinaOVhCJ/tCGpMJ9/cuRiMvOs1k0lVgFdtHz2sl5DLafSNXTJTLEfYozyIkYlCej
	 PqgO4LRqbtVF7jR/cWKC30NcycWmaCCdm3YbUMe2sU42H1htSx4XMJKGd7iHhK30OClUL
	 wZU6sJTMV2YQlooYJBGcGU5OZhRVsKmI/aPfsDaSxDxnHrTws2E6KTn/nrnvH5z4UGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796594135;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=okB6RkaBekkcHwS3hUarW6yxQ5qM3q4jftt3BPWf5mY=;
	b=cIAEjdTdIOH3Q70WPHdYZJ0NCTIWexHcDKE3pJ1O31+Derx4hapnE/45DropHB4DsVyA
	 uGV1RTWOq3azG2YHpliihEV2D7j8axXdoFgkr3kRi0FG/ja9OmXuukrL2D6sUXjewf80l
	 eEQ5hJO467SdtIlTXi8RsJrEJNV0MYxrEbgRPIqPBufdiU7P2JU/VJZt3mFxv0LAMhw7n
	 0e8kZ3la3LMqx4+jtRM9nN1QNkotbcRXDqAFdne9ps+UnCYRUTaIfhdKDNFEwFzoV8WCa
	 gVqVMekz1w+tEOblWLPeJNf73w0QCIqjTH6dyP2hOz4hE8PSgo9k/HZQB1K7eTq9/xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=MqbDd1zl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F16E0606A330
	for <mm-commits@vger.kernel.org>; Sun,  6 Dec 2026 21:55:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=MqbDd1zl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAA9C1F0093B;
	Sun,  6 Dec 2026 21:55:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796594134;
	bh=okB6RkaBekkcHwS3hUarW6yxQ5qM3q4jftt3BPWf5mY=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=MqbDd1zlAuc30G2Ye+KaXeZHZLg74PrR3YlI9uNIhzauTF4toAc2CnBDsbf8RnhSh
	 Gr9GJ4oA73q+xFhM98odhFRdxcWlKhIsarl/TR4vmyuJWKH9A0kWaTacZ5wrVn6Cm4
	 U2mvSPRgSUmBr6qTSKUdm9EEMw3z7cPRL/FhhLR4=
Date: Sun, 06 Dec 2026 13:55:34 -0800
To: mm-commits@vger.kernel.org,willy@infradead.org,jack@suse.cz,
	1045704958@qq.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <tencent_8B77365D820A03A16DF87AB48716BB531C07@qq.com>
References: <tencent_8B77365D820A03A16DF87AB48716BB531C07@qq.com>
Subject: + mm-page-writeback-avoid-32-bit-truncation-of-balanced_dirty_ratelimit.patch added to mm-unstable branch
Message-Id: <20261206215534.AAA9C1F0093B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/page-writeback: avoid 32-bit truncation of balanced_dirty_ratelimit
has been added to the -mm mm-unstable branch.  Its filename is
     mm-page-writeback-avoid-32-bit-truncation-of-balanced_dirty_ratelimit.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-page-writeback-avoid-32-bit-truncation-of-balanced_dirty_ratelimit.patch

This patch will later appear in the mm-unstable branch at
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
From: Jingyi Sun <1045704958@qq.com>
Subject: mm/page-writeback: avoid 32-bit truncation of balanced_dirty_ratelimit
Date: Sun,  6 Dec 2026 19:38:00 +0800

In wb_update_dirty_ratelimit(), balanced_dirty_ratelimit is computed with
div_u64() and then clamped to write_bw:

	balanced_dirty_ratelimit = div_u64((u64)task_ratelimit * write_bw,
					   dirty_rate | 1);
	if (unlikely(balanced_dirty_ratelimit > write_bw))
		balanced_dirty_ratelimit = write_bw;

Because balanced_dirty_ratelimit is unsigned long, on 32-bit architectures
the 64-bit quotient is silently truncated to 32 bits before the comparison
against write_bw.  The expected impact is that buffered writers on 32-bit
can be throttled slightly too hard for about a second, which is very
rare".

When write bandwidth is moderately high and dirty_rate is small during an
estimation interval (e.g.  dirty_rate == 0, making the divisor 1),
(u64)task_ratelimit * write_bw can exceed 2^32 (starting around 181 MiB/s
with pos_ratio == 2.0 or 256 MiB/s with pos_ratio == 1.0 on 4 KiB pages). 
If the truncated 32-bit result wraps below write_bw, it bypasses the clamp
and stores an erroneously small value (or zero) in
wb->balanced_dirty_ratelimit, distorting wb->dirty_ratelimit updates.

This was verified on QEMU ARM32 (virt, cortex-a15): with write_bw = 131072
pages/s (512 MiB/s), task_ratelimit = 131072, and dirty_rate = 0,
balanced_dirty_ratelimit wrapped to 0 instead of being clamped to 131072;
with write_bw = 200000 and task_ratelimit = 21475, it wrapped to 32704
instead of 200000.

Clamp the u64 quotient against write_bw with min_t(u64, ...) before
assigning it to balanced_dirty_ratelimit.

Link: https://patch.msgid.link/tencent_8B77365D820A03A16DF87AB48716BB531C07@qq.com
Fixes: be3ffa276446 ("writeback: dirty rate control")
Signed-off-by: Jingyi Sun <1045704958@qq.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Jan Kara <jack@suse.cz>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>

 mm/page-writeback.c |    8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

--- a/mm/page-writeback.c~mm-page-writeback-avoid-32-bit-truncation-of-balanced_dirty_ratelimit
+++ a/mm/page-writeback.c
@@ -1380,13 +1380,13 @@ static void wb_update_dirty_ratelimit(st
 	 * the dirty count meet the setpoint, but also where the slope of
 	 * pos_ratio is most flat and hence task_ratelimit is least fluctuated.
 	 */
-	balanced_dirty_ratelimit = div_u64((u64)task_ratelimit * write_bw,
-					   dirty_rate | 1);
 	/*
 	 * balanced_dirty_ratelimit ~= (write_bw / N) <= write_bw
 	 */
-	if (unlikely(balanced_dirty_ratelimit > write_bw))
-		balanced_dirty_ratelimit = write_bw;
+	balanced_dirty_ratelimit = min_t(u64,
+					 div_u64((u64)task_ratelimit * write_bw,
+						 dirty_rate | 1),
+					 write_bw);
 
 	/*
 	 * We could safely do this and return immediately:
_

Patches currently in -mm which might be from 1045704958@qq.com are

mm-page-writeback-avoid-32-bit-truncation-of-balanced_dirty_ratelimit.patch

