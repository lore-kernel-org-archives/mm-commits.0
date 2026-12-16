Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381309;
	b=tMK/ztLe+TuK1XLq+cQDvWeLiFnVjXOu79uwVapAvcRLx6h0rMTkm5Rv9S2nxDrQYNnT
	 1EROZzZgAL+yOmknFK7CUPzCg8h3xb/a4Jwr9BRT40BrrAcA71cY+0yowV/K2jmZS4npv
	 1FVKV44A48ZWpEGm1mBeOIXS5eH681ZRwxXA9SBhH3qsjKkiFKIODkwWfv2ZnHKl7eae8
	 TNx0Ne92zr5kKdK1pUrkG+lm4uQika2kseA+6vK/bJ6bTVl4NVxMIyUEIysXLWN1kCp2/
	 HztKYWxJnUQXOtkuklu4qv04Y02rrCCR6IB1PKdywHosVXbQVuPUHn7j9GpA02o44wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381309;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=fdAeljDbK0p7L5vxUCwIbnjrvICwoR/WwCSHJDN3Lss=;
	b=rRWyZtpsdPi0BWE+cm3gk1VvrsCfcTdADPQ0oNSVEM5F/+TuM7v70msdk+15x9FLAsFl
	 NdZq2UONglWlV5ydFjbvwxG9DptIYlsBN/cAXFEudbd13ZvEq7agiUmiwbCJb6NuM2jI6
	 cmcBoX1e+EuEICFi/p9QQmjKzqLK7Jcj2KZHsEO2dS20RqeZpxrfkVPnnf0BnAS2wKw58
	 v+V7v6r6b4N4/3rF7viz5vC+XyXB+mJXWoGktoJ0LL0PEKcZ54DssFbvaV/PjBeDMY5QA
	 ZRMXOK+2GzJk3q98788Uh5NlihFAcvZhVVdOoeWccCjhf+FV6hYGu9iidzbW/IeL7hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=NGPGhDCi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FDF3606A322;
	Wed, 16 Dec 2026 00:35:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=NGPGhDCi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BB9E1F00936;
	Wed, 16 Dec 2026 00:35:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381309;
	bh=fdAeljDbK0p7L5vxUCwIbnjrvICwoR/WwCSHJDN3Lss=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=NGPGhDCigWy66weg2n1aV4ySGj14K1ff/ZCqzd+MYjEsj63HR6B/Tvcx6i62vKMIz
	 jXwYGC3xr3+izlWyn5l+3gvhgE9vNQi/UMf1BJWYS31Kf+UqFmq7pOo3DQew0vvInM
	 k5Ea+x627AIkGklbc+Muse8Ncryrpv9O9wirMJY0=
Date: Tue, 15 Dec 2026 16:35:08 -0800
To: mm-commits@vger.kernel.org,tongweilin@linux.alibaba.com,
	stable@vger.kernel.org,leitao@debian.org,david@kernel.org,
	catalin.marinas@arm.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261203152515.2270778-3-catalin.marinas@arm.com>
References: <20261203152515.2270778-3-catalin.marinas@arm.com>
Subject: [merged mm-stable] mm-kmemleak-do-not-hex-dump-objects-once-free-tracking-has-stopped.patch removed from -mm tree
Message-Id: <20261216003509.0BB9E1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm: kmemleak: do not hex dump objects once free tracking has stopped
has been removed from the -mm tree.  Its filename was
     mm-kmemleak-do-not-hex-dump-objects-once-free-tracking-has-stopped.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Catalin Marinas <catalin.marinas@arm.com>
Subject: mm: kmemleak: do not hex dump objects once free tracking has stopped
Date: Thu, 03 Dec 2026 15:25:13 +0000

If kmemleak is disabled after reporting leaks, the metadata is kept so
that the report can still be read, but kmemleak_free_enabled is cleared.
kmemleak_free() then no longer clears OBJECT_ALLOCATED, which the report
checks under object->lock before hex dumping an object. Reading the
report can therefore hex dump memory that has been freed, or unmapped in
the case of vmalloc and percpu areas.

Skip the hex dump once kmemleak_free_enabled is cleared. The callers
hold scan_mutex, under which kmemleak_do_cleanup() clears the flag.

Link: https://patch.msgid.link/20261203152515.2270778-3-catalin.marinas@arm.com
Fixes: 74341703edca ("kmemleak: Report previously found leaks even after an error")
Signed-off-by: Catalin Marinas <catalin.marinas@arm.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Weilin Tong <tongweilin@linux.alibaba.com>
Cc: Breno Leitao <leitao@debian.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: <stable@vger.kernel.org>

 mm/kmemleak.c |    7 +++++++
 1 file changed, 7 insertions(+)

--- a/mm/kmemleak.c~mm-kmemleak-do-not-hex-dump-objects-once-free-tracking-has-stopped
+++ a/mm/kmemleak.c
@@ -312,6 +312,13 @@ static void hex_dump_object(struct seq_f
 	if (WARN_ON_ONCE(object->flags & OBJECT_PHYS))
 		return;
 
+	/*
+	 * Frees are no longer tracked, so the object may have been freed or
+	 * unmapped. The callers hold scan_mutex, under which the flag is cleared.
+	 */
+	if (!kmemleak_free_enabled)
+		return;
+
 	if (object->flags & OBJECT_PERCPU)
 		ptr = (const u8 *)this_cpu_ptr((void __percpu *)object->pointer);
 
_

Patches currently in -mm which might be from catalin.marinas@arm.com are


