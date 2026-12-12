Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065611;
	b=KZyDFzmC7+T/6xasx9I1PkRy/7csQ9v//9Gq3GObHuB3u4hY73hL/l9fz79FDLWrUAWF
	 nm5QmwioD4wBHsc6mr5oI2RhtB/nSGkaFNKDcCM5xAsupLzjEp+DIMnebjgoSNQvb5gWt
	 wu8OO1tsiRovJWNzZea6AMV+txqov8DQohbf3u6wMJH7BE+Qtb7O/nVqpCzoGBNOQqqcf
	 UfBHeHKLLJgOHaA8ZNzgEs4FC67yVpPJqpq4BAWpBUYXDtkX8FSoZGHUy6srP/6GtcDah
	 jjsdZohittbxxpCkSxBvm4ezUnpf5Rkvz1eX5Nlmh+rKyDxopM/wdwt0dOy/5jQLtpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065611;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=fLrgleOB8yig0/OATaymTOQ3VW3+gUtcRLwlFY1evLU=;
	b=f1HYNUQWwd+wEmz/oQVWa8AhrWPiQqfKNG96QLhGrrFtCrD3VXVgB6oYOZ1URQgKMDTr
	 Slj2S7yoQPt1xqZIeedJVkHLh0ACGtDfuA7INIUrIB/cXcp+mTU57p5sT07vkXmlrZn1w
	 4cHgF4GB3tQGThZ7bwPF6a5eQr31SvEkboR8iA+MtlQvq5FNFkmZfO34jCyB5zjE9HTAN
	 WMoEu19eKdxzNtwZ0riRn8ZS5xXU3Mtc/CYYUeyZ2JCjOq4/2fRPdcUxSEk+obVM94OzV
	 F+uQ79sHsIx+ffwuK9lRArKonrAWZ1piivWPzrhfYOHlcpaVfhIY0ai3YNd9hYtOo2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=pPzzU2Ah;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5886760A2639;
	Sat, 12 Dec 2026 08:53:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=pPzzU2Ah
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DF4A1F01562;
	Sat, 12 Dec 2026 08:53:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065611;
	bh=fLrgleOB8yig0/OATaymTOQ3VW3+gUtcRLwlFY1evLU=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=pPzzU2Ahzhvd5JnGjAd/r6/FK/r8SBYhfMEEKR2yOqxc2leXuKZZRkeWs5FcGBzfW
	 52cOShW1KmutY+T8giCBhOoMkTvoWALgtAwvMUni74qtPmrW8Lztn95FusJYlm7B78
	 XgTrOAcZiLCNQgZmGGLVivNXR/mDIY6dsUaU36fA=
Date: Sat, 12 Dec 2026 00:53:30 -0800
To: mm-commits@vger.kernel.org,zhangjiao2@cmss.chinamobile.com,
	stable@vger.kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,
	muchun.song@linux.dev,mhocko@kernel.org,husong@kylinos.cn,hannes@cmpxchg.org,
	cui.tao@linux.dev,cuitao@kylinos.cn,chris@chrisdown.name,alireza@asgari.net,
	zhuhui@kylinos.cn,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <32198723709067dfefc0d7048e03586a25714453.1796367145.git.zhuhui@kylinos.cn>
References: <32198723709067dfefc0d7048e03586a25714453.1796367145.git.zhuhui@kylinos.cn>
Subject: [merged mm-stable] mm-memcg-fix-memoryhigh-throttle-lost-to-u64-overflow.patch removed from -mm tree
Message-Id: <20261212085331.1DF4A1F01562@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm: memcg: fix memory.high throttle lost to u64 overflow
has been removed from the -mm tree.  Its filename was
     mm-memcg-fix-memoryhigh-throttle-lost-to-u64-overflow.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Hui Zhu <zhuhui@kylinos.cn>
Subject: mm: memcg: fix memory.high throttle lost to u64 overflow
Date: Fri, 04 Dec 2026 15:18:20 +0800

calculate_high_delay() squares max_overage and scales it by HZ in u64.
max_overage is the ratio ((usage - high) << 20) / high, and memory.high has
no lower bound, so the product wraps once a cgroup is about 130x over its
limit (at HZ=1000). The wrapped value is arbitrary and can be exactly zero:
with memory.high set to one page and usage at 2049 pages, max_overage is
2^31, the product wraps to zero and the penalty comes out 0 jiffies instead
of the 2 seconds the formula calls for. The caller then takes its
"penalty_jiffies <= HZ / 100" exit, skipping both the throttle and the
reclaim retry loop.

Use check_mul_overflow() for the two multiplications and return
MEMCG_MAX_HIGH_DELAY_JIFFIES when either of them wraps. An overflow means
the exact product is at least 2^64, so the delay is past its cap even when
nr_pages is a single page, and the caller clamps to the same value anyway.

Song Hu reported this and proposed check_mul_overflow(). Zhang Jiao posted
an earlier fix using an overage cap; per Johannes Weiner's review this
version uses check_mul_overflow() instead.

Link: https://patch.msgid.link/32198723709067dfefc0d7048e03586a25714453.1796367145.git.zhuhui@kylinos.cn
Link: https://lore.kernel.org/all/20260818012115.65838-1-husong@kylinos.cn/
Link: https://lore.kernel.org/all/20261029073857.974-1-zhangjiao2@cmss.chinamobile.com/
Fixes: 0e4b01df8659 ("mm, memcg: throttle allocators when failing reclaim over memory.high")
Signed-off-by: Song Hu <husong@kylinos.cn>
Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Co-developed-by: Song Hu <husong@kylinos.cn>
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
Reviewed-by: Johannes Weiner <hannes@cmpxchg.org>
Reviewed-by: Tao Cui <cuitao@kylinos.cn>
Reviewed-by: Chris Down <chris@chrisdown.name>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Alireza Asgari <alireza@asgari.net>
Cc: zhang jiao <zhangjiao2@cmss.chinamobile.com>
Cc: Tao Cui <cui.tao@linux.dev>
Cc: <stable@vger.kernel.org>

 mm/memcontrol.c |    6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

--- a/mm/memcontrol.c~mm-memcg-fix-memoryhigh-throttle-lost-to-u64-overflow
+++ a/mm/memcontrol.c
@@ -2634,7 +2634,11 @@ static u64 calculate_high_delay(unsigned
 	 * its crazy behaviour, so we exponentially increase the delay based on
 	 * overage amount.
 	 */
-	penalty_jiffies = max_overage * max_overage * HZ;
+	/* An overflow puts the delay far past the cap the caller applies. */
+	if (check_mul_overflow(max_overage, max_overage, &penalty_jiffies) ||
+	    check_mul_overflow(penalty_jiffies, (u64)HZ, &penalty_jiffies))
+		return MEMCG_MAX_HIGH_DELAY_JIFFIES;
+
 	penalty_jiffies >>= MEMCG_DELAY_PRECISION_SHIFT;
 	penalty_jiffies >>= MEMCG_DELAY_SCALING_SHIFT;
 
_

Patches currently in -mm which might be from zhuhui@kylinos.cn are

revert-mm-memcg-skip-the-rcu-lock-when-the-memcg-is-not-dying.patch

