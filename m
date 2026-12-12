Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065618;
	b=VrZ97gMlmecdbFQCEtHHjHJceB0wgi6fWSNz7fv0/5aZ2fvY0X8qSdWzyhxlZYQjxGsA
	 y6w7BdUkJGMpjmrAk50svtfOS3oXI7Sre3NZ5Py9h/irKwrbkqA+j5xlt/pvcIBYbIl4e
	 g2ACLXsfcjqq8hbfyYsYeoTZNQ95ah87BVt98p+AiOMssVcBGr9h+zH3GblbD1Nb7khm8
	 zN/YYWRMCWk55I9uEmhd6Sn/jUbqoGsST4ujT82sxJ71faivRk0yg1i0aWAi9LdKACW22
	 B7gxKEJ7FDWaN4UNGQ8mXhiw2VsdLK1nhXGRk+BNNef8dB0xgpTpV+5N4JU4yU0wYiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065618;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=cqHOalNEPW1jn5Oi7/57Vb5WR6+W6F9R7EqTXsLEmcU=;
	b=0jJ09pJcJyGdqqUhzttBFrR/VVqCnJMcQhyuuKC1j0mEy6++sme5BBPycKdYOKWINOSd
	 gCEEhHK+uxyC0ZNQwtfi35qcJmoCfB7B9GTGRJcofy9pGokCaLNhwhOxPAvtuB8aJDbRl
	 35yfUDZdP2H2NV+9LDIuQfyxTbrRh6ggZxMMNlFR/oEVt8v2Ca6cMgo3GIvWE7UShFRsP
	 cdQU5TslFknejq42blS9dsROB8hoSV1mKzgYE0q1AHyItXeX3xUpb5HcY2SvYqODC0UF6
	 NesjzTFLlEc9YRkwd8GB6rh5KNJLfG0Ms7P2hrkXl7ToPvrlPWPhxRJ+HAp6I/K2bIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=T1E292as;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B461B606A687
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:53:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=T1E292as
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CF741F00936;
	Sat, 12 Dec 2026 08:53:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065618;
	bh=cqHOalNEPW1jn5Oi7/57Vb5WR6+W6F9R7EqTXsLEmcU=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=T1E292asDCfTimLrz+3UY+HsH0lkIc5KeZ2Zo3TSkHtIe1XsHGNUZPFGHPqHfA5lz
	 Fhw+nHN/Bm7UuZetjrHfpbMrbNmcKjUb3n+nCDHVYdx2SGewyeN7X7y9rQyHh0cWdP
	 kiP2Gu3V9kVcx/aMM6ATTjD67mWluL0VP5s4XJKE=
Date: Sat, 12 Dec 2026 00:53:38 -0800
To: mm-commits@vger.kernel.org,willy@infradead.org,jack@suse.cz,
	1045704958@qq.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <tencent_8B77365D820A03A16DF87AB48716BB531C07@qq.com>
References: <tencent_8B77365D820A03A16DF87AB48716BB531C07@qq.com>
Subject: [merged mm-stable] mm-page-writeback-avoid-32-bit-truncation-of-balanced_dirty_ratelimit.patch removed from -mm tree
Message-Id: <20261212085338.7CF741F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/page-writeback: avoid 32-bit truncation of balanced_dirty_ratelimit
has been removed from the -mm tree.  Its filename was
     mm-page-writeback-avoid-32-bit-truncation-of-balanced_dirty_ratelimit.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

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
Reviewed-by: Jan Kara <jack@suse.cz>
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


