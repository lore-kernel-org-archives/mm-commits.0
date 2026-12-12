Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065610;
	b=cGOxZTmttfUE0w/P7vPAl8Ct/iu5M95XsPUwDLHcoLOpONwfM9yertNKmVHuNvy8HwFb
	 Qkaf23+EUzEW2HeiNT9pDyWhyRQZK8oQzLSATAvEjz9uJRplaU7SeIrbeZpRxv63oCqiL
	 UzYEswTaPYuaaDWU5z7Q/2Y1TqCcs+AZsR9V35fOvddrq2EskH1Mri8dOGvvZsuk868+P
	 gYgLoCv3v//8jPjBRK0k9sXc5HvsL476Vx6eedYDf6/E9o90/fiiYs6svPo0MJAdp2+eG
	 /YKy+Pq3Ww6tHHkHC6sbR/yGN3MCMGrlp+Hhc9hmy7PQpXoadbKYWU8jL7UQG3E9H0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065610;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=U3aVlk+nJLl6mN1B57U3gz4qjvTvoNi8NAQIygwRzAc=;
	b=q820/yRhLsFOWXMSBhSYaTa9WMUIS5hzkspF2j8GL05pv6irV1NIPyBOZ/QzI+oFaKoL
	 DIo3+UN4rg3TjPlEMqQP+89MNEE1XZFWlm0xQLh+Jhcnos3Xfrmw5wwg1eCAyW3BFBYll
	 MTv59gbobaGSAqAzUPtoca7rrvujFBLvFsmgCYYh9ZMXcCeyD9hvaTErxM6u4QASwmkpY
	 HAO2uWSwQ871BvPDqsWE+FutX61vhIzxzl1kFDHCYdV6ElapZKWeynMG/ayowOA81+TAx
	 SIYkBs76EBPE0//8ezI/456Deb7iXBpzmUERu/OGsHuzaEMJym8q2U7iomE0QTjk3Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=lVl611z+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2597160A262B;
	Sat, 12 Dec 2026 08:53:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=lVl611z+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D70911F01565;
	Sat, 12 Dec 2026 08:53:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065610;
	bh=U3aVlk+nJLl6mN1B57U3gz4qjvTvoNi8NAQIygwRzAc=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=lVl611z+IRMlliZIR76ftDSAtGd5osMUMho4g/zXR5F63rZb6utdvNR8hA12lc9xV
	 fQuMCuPXRBIgTwcsT5fUysUoirR8jQUfUcHKCXkWe8W8mA0SH44JsBdq/scftv3R23
	 U58cq8M47cz6+Yp1HTfO7b2oC8o+UFJsFscPtKlc=
Date: Sat, 12 Dec 2026 00:53:29 -0800
To: mm-commits@vger.kernel.org,zhangjiao2@cmss.chinamobile.com,
	stable@vger.kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,
	muchun.song@linux.dev,mhocko@kernel.org,husong@kylinos.cn,hannes@cmpxchg.org,
	cuitao@kylinos.cn,chris@chrisdown.name,alireza@asgari.net,zhuhui@kylinos.cn,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <1ef1fa130f9bd4a94bf92335486729f05034c30d.1796367145.git.zhuhui@kylinos.cn>
References: <1ef1fa130f9bd4a94bf92335486729f05034c30d.1796367145.git.zhuhui@kylinos.cn>
Subject: [merged mm-stable] mm-memcg-fix-zero-throttle-delay-on-32-bit-kernels.patch removed from -mm tree
Message-Id: <20261212085329.D70911F01565@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm: memcg: fix zero throttle delay on 32-bit kernels
has been removed from the -mm tree.  Its filename was
     mm-memcg-fix-zero-throttle-delay-on-32-bit-kernels.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Hui Zhu <zhuhui@kylinos.cn>
Subject: mm: memcg: fix zero throttle delay on 32-bit kernels
Date: Fri, 04 Dec 2026 15:18:19 +0800

Patch series "mm: memcg: fix memory.high allocator throttling", v2.

calculate_high_delay() turns how far a cgroup is over memory.high or
memory.swap.high into a sleep penalty. Two independent defects corrupt
that penalty, and since the caller treats "penalty_jiffies <= HZ / 100"
as "nothing to do", a small result silently skips both the throttle and
the MAX_RECLAIM_RETRIES reclaim loop.

1/2: the u64 product is stored into an unsigned long before being shifted
right 34 bits, so on 32-bit kernels it truncates to zero and throttling is
completely inert there. Broken since v5.6.

2/2: the u64 product itself wraps once a cgroup is about 130x over its
limit (at HZ=1000), leaving an arbitrary result that can be exactly zero.
memory.high has no lower bound, so a one-page limit with a few MB of usage
gets there. Affects 64-bit kernels too. Broken since v5.4.

v2 reworks both per Johannes Weiner's review [3] of Zhang Jiao's earlier
patch [1]: the v1 overage cap is replaced by check_mul_overflow(), and
calculate_high_delay() and the caller's penalty_jiffies are now u64, so
the value is narrowed only after the caller's clamp. That also drops v1's
in-function min(), which was undoing commit ff144e69f733 ("mm/memcg: move
penalty delay clamping out of calculate_high_delay()"). The series is now
9 insertions and 5 deletions instead of 19 and 2.

The two problems stay separate patches: different regressions with
different Fixes tags and stable lifetimes (e26733e0d0ec, v5.6, for the
32-bit truncation; 0e4b01df8659, v5.4, for the overflow). Both are Cc'd to
stable.

This series consolidates the earlier duplicate work: Song Hu reported the
overflow, proposed check_mul_overflow() [2] and co-developed the fix, and
Zhang Jiao posted the first fix [1]. I offered Zhang Jiao a combined series
with the overflow fix under his name and followed up a week later, but had
no reply, so I am carrying it forward under my own name with credit to
both.

Verified: built for arm64 and for arm (multi_v7_defconfig plus MEMCG) with
W=1, no warnings; checkpatch --strict is clean. The arithmetic matches
exact 128-bit results across the whole tuning table and a 28M-case sweep:
the reworked version is correct on every case, while the current code is
wrong on 1439 of them at 64-bit and on all of them at 32-bit. Neither
patch was run on real 32-bit hardware.


This patch (of 2):

calculate_high_delay() stores max_overage * max_overage * HZ, computed as
u64, into an unsigned long before shifting it right by 34 bits in total.
On 32-bit kernels the store truncates the value to its low 32 bits, so the
shift always yields zero: memory.high and memory.swap.high throttling is
completely inert there. And since the caller reads "penalty_jiffies <=
HZ / 100" as "nothing to do", the MAX_RECLAIM_RETRIES reclaim loop is
skipped as well.

Keep the intermediate in u64 so the shifts see the full width. Also make
the function return u64, and the caller's penalty_jiffies u64, so the
value is narrowed only after the caller has clamped it to
MEMCG_MAX_HIGH_DELAY_JIFFIES. Nothing changes on 64-bit kernels, where
unsigned long is already 64 bits wide.

Link: https://lore.kernel.org/cover.1796367145.git.zhuhui@kylinos.cn
Link: https://patch.msgid.link/1ef1fa130f9bd4a94bf92335486729f05034c30d.1796367145.git.zhuhui@kylinos.cn
Fixes: e26733e0d0ec ("mm, memcg: throttle allocators based on ancestral memory.high")
Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
Reviewed-by: Johannes Weiner <hannes@cmpxchg.org>
Reviewed-by: Chris Down <chris@chrisdown.name>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Alireza Asgari <alireza@asgari.net>
Cc: zhang jiao <zhangjiao2@cmss.chinamobile.com>
Cc: Song Hu <husong@kylinos.cn>
Cc: Tao Cui <cuitao@kylinos.cn>
Cc: <stable@vger.kernel.org>

 mm/memcontrol.c |    8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

--- a/mm/memcontrol.c~mm-memcg-fix-zero-throttle-delay-on-32-bit-kernels
+++ a/mm/memcontrol.c
@@ -2618,10 +2618,10 @@ static u64 swap_find_max_overage(struct
  * Get the number of jiffies that we should penalise a mischievous cgroup which
  * is exceeding its memory.high by checking both it and its ancestors.
  */
-static unsigned long calculate_high_delay(unsigned int nr_pages,
-					  u64 max_overage)
+static u64 calculate_high_delay(unsigned int nr_pages,
+				u64 max_overage)
 {
-	unsigned long penalty_jiffies;
+	u64 penalty_jiffies;
 
 	if (!max_overage)
 		return 0;
@@ -2655,7 +2655,7 @@ static unsigned long calculate_high_dela
  */
 void __mem_cgroup_handle_over_high(gfp_t gfp_mask)
 {
-	unsigned long penalty_jiffies;
+	u64 penalty_jiffies;
 	unsigned long pflags;
 	unsigned long nr_reclaimed;
 	unsigned int nr_pages = current->memcg_nr_pages_over_high;
_

Patches currently in -mm which might be from zhuhui@kylinos.cn are

revert-mm-memcg-skip-the-rcu-lock-when-the-memcg-is-not-dying.patch

