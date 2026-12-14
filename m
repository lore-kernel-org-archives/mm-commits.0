Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797206707;
	b=pjs+PXUvgLQHwM8tdL0jphxWm+O63xdKmvJMgu/+HgsOF4oT22iubkGh5qBFX7k8pi9L
	 +9hO5oi7eLqKVrSPa+KGP3XHJEXM6hmLDUjy4R+lZp8/G2A/bXnNrcni/lFwH8cdDszoy
	 1AoM4HLpPVW4ee/xwgwTs5Q3yDDcdrSiR6YLeUhETNPsDTzGsR/mocpuH6uu2fKFuOHAh
	 4A3D3ImSTzmOgCZnf3eACEV1BH3l0n8iD+1NHmKGYCJxr8/QxVZqSqYEZVvArPKqG4hMe
	 t34uYZ7QpihYc2/bUcipla74uMQP7H9sR8UhiJC4UfiAr7xVyt4EJtQJOa5E4FHa3NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206707;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=uWeNfp21ARMAqKaU7BvDNZE8Y7Hvf/DHUT2l2h2DYRg=;
	b=zEZ6O1BbPuwXrorp550UbeQ9GiOCe9dVn9+OY+zE0in1RdCCBNDlitm46mM3OlJB8jLP
	 BotrLt+mal1EweoYZVUu3U0qEAkojTLYCPYekkiN/uzZwlcxexiXSk6ync/RvWTOyVwDQ
	 o2geDlFeANd/0SQ16fuLwxXfehBHUHfs+liBu20fTT8waAG2PocuZ+YcYTSE6VrKI7w4m
	 cWr9LGVTUtMIF3NYmkrkyJ16ik/i7UZJXayLjHfFn4sSVmFxa2giY+8PmoIFTPkGGs+ec
	 ZZ9QsU4fjcXaTsRAscTGxZ+FV9begIXLBJJT/XJTGnHWrUZq2HWkTIT0n40xyJ45Eow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=pJUJoXkn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA0F5606A327
	for <mm-commits@vger.kernel.org>; Mon, 14 Dec 2026 00:05:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=pJUJoXkn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10D911F00936;
	Mon, 14 Dec 2026 00:05:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797206707;
	bh=uWeNfp21ARMAqKaU7BvDNZE8Y7Hvf/DHUT2l2h2DYRg=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=pJUJoXkn+RzIGtMlcfg7BO+z7f/BiUOtgs8624//Qm4a/0p6d99uo2TkogPfSrhif
	 TpYh35VJy/mky3duzxqwBIqo8rTbgNlMhfKt1QLcb1YXrdhbUKWw1M/VUSwLIhS/HX
	 +r69dZpz1FdGFe5uJIQjcIsFAi1KJsfitGHtv4KA=
Date: Sun, 13 Dec 2026 16:05:06 -0800
To: mm-commits@vger.kernel.org,youngjun.park@lge.com,vbabka@kernel.org,
	rppt@kernel.org,nphamcs@gmail.com,mhocko@suse.com,liam@infradead.org,
	kernel-dev@igalia.com,kasong@tencent.com,hanchuanhua802@gmail.com,
	david@kernel.org,chrisl@kernel.org,cascardo@igalia.com,baoquan.he@linux.dev,
	alex@ghiti.fr,baohua@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261213084417.36803-1-baohua@kernel.org>
References: <20261213084417.36803-1-baohua@kernel.org>
Subject: + tools-mm-thp_swap_allocator_test-also-print-swapin-counters.patch added to mm-new branch
Message-Id: <20261214000507.10D911F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: tools/mm/thp_swap_allocator_test: Also print swapin counters
has been added to the -mm mm-new branch.  Its filename is
     tools-mm-thp_swap_allocator_test-also-print-swapin-counters.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/tools-mm-thp_swap_allocator_test-also-print-swapin-counters.patch

This patch will later appear in the mm-new branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

Note, mm-new is a provisional staging ground for work-in-progress
patches, and acceptance into mm-new is a notification for others take
notice and to finish up reviews.  Please do not hesitate to respond to
review feedback and post updated versions to replace or incrementally
fixup patches in mm-new.

The mm-new branch of mm.git is not included in linux-next

If a few days of testing in mm-new is successful, the patch will me moved
into mm.git's mm-unstable branch, which is included in linux-next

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
From: "Barry Song (Xiaomi)" <baohua@kernel.org>
Subject: tools/mm/thp_swap_allocator_test: Also print swapin counters
Date: Sun, 13 Dec 2026 16:44:17 +0800

A major benefit of thp_swap_allocator_test is that it can generate swap
fragmentation in a very short time, whereas a real system might take an
hour or more to reach a similar state.  This makes it useful for quickly
investigating swap-related issues.

We recently encountered such an issue [1], and I used this tool to quickly
verify whether large folio swap-in could still succeed with THP_SWAP
disabled.

Print swap-in counters as well to help debug such issues.  To keep the
code compact, also simplify the existing swap-out accounting by removing
unnecessary intermediate variables.

Also explicitly check that the system page size is 4KB, since the test
assumes a 4KB base page size.

Link: https://patch.msgid.link/20261213084417.36803-1-baohua@kernel.org
Link: https://lore.kernel.org/all/20261212035142.88062-1-baohua@kernel.org/ [1]
Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Alexandre Ghiti <alex@ghiti.fr>
Cc: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Nhat Pham <nphamcs@gmail.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Christopher Li <chrisl@kernel.org>
Cc: Kairui Song <kasong@tencent.com>
Cc: <kernel-dev@igalia.com>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Chuanhua Han <hanchuanhua802@gmail.com>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Youngjun Park <youngjun.park@lge.com>

 tools/mm/thp_swap_allocator_test.c |   62 +++++++++++++++++++--------
 1 file changed, 44 insertions(+), 18 deletions(-)

--- a/tools/mm/thp_swap_allocator_test.c~tools-mm-thp_swap_allocator_test-also-print-swapin-counters
+++ a/tools/mm/thp_swap_allocator_test.c
@@ -44,6 +44,8 @@
 	"/sys/kernel/mm/transparent_hugepage/hugepages-64kB/stats/swpout"
 #define SWPOUT_FALLBACK_PATH \
 	"/sys/kernel/mm/transparent_hugepage/hugepages-64kB/stats/swpout_fallback"
+#define SWPIN_PATH \
+	"/sys/kernel/mm/transparent_hugepage/hugepages-64kB/stats/swpin"
 
 static void *aligned_alloc_mem(size_t size, size_t alignment)
 {
@@ -116,12 +118,39 @@ static unsigned long read_stat(const cha
 	return value;
 }
 
+static unsigned long read_vmstat(const char *stat)
+{
+	char name[128];
+	unsigned long value, ret = 0;
+	FILE *file = fopen("/proc/vmstat", "r");
+
+	if (!file) {
+		perror("fopen");
+		return 0;
+	}
+
+	while (fscanf(file, "%127s %lu", name, &value) == 2) {
+		if (!strcmp(name, stat)) {
+			ret = value;
+			break;
+		}
+	}
+
+	fclose(file);
+	return ret;
+}
+
 int main(int argc, char *argv[])
 {
 	int use_small_folio = 0, aligned_swapin = 0;
 	void *mem1 = NULL, *mem2 = NULL;
 	int i;
 
+	if (sysconf(_SC_PAGESIZE) != ALIGNMENT_SMALLFOLIO) {
+		fprintf(stderr, "Only 4KB page size is supported\n");
+		return EXIT_FAILURE;
+	}
+
 	for (i = 1; i < argc; ++i) {
 		if (strcmp(argv[i], "-s") == 0)
 			use_small_folio = 1;
@@ -167,16 +196,14 @@ int main(int argc, char *argv[])
 
 	/* iterations with newly created mTHP, swap-in, and swap-out */
 	for (i = 0; i < 100; ++i) {
-		unsigned long initial_swpout;
-		unsigned long initial_swpout_fallback;
-		unsigned long final_swpout;
-		unsigned long final_swpout_fallback;
-		unsigned long swpout_inc;
-		unsigned long swpout_fallback_inc;
+		unsigned long swpout, swpout_fallback, swpin, pswpin;
+		long swpin_4k;
 		double fallback_percentage;
 
-		initial_swpout = read_stat(SWPOUT_PATH);
-		initial_swpout_fallback = read_stat(SWPOUT_FALLBACK_PATH);
+		swpout = read_stat(SWPOUT_PATH);
+		swpout_fallback = read_stat(SWPOUT_FALLBACK_PATH);
+		swpin = read_stat(SWPIN_PATH);
+		pswpin = read_vmstat("pswpin");
 
 		/*
 		 * The following setup creates a 1:1 ratio of mTHP to small folios
@@ -213,17 +240,16 @@ int main(int argc, char *argv[])
 			}
 		}
 
-		final_swpout = read_stat(SWPOUT_PATH);
-		final_swpout_fallback = read_stat(SWPOUT_FALLBACK_PATH);
-
-		swpout_inc = final_swpout - initial_swpout;
-		swpout_fallback_inc = final_swpout_fallback - initial_swpout_fallback;
-
-		fallback_percentage = (double)swpout_fallback_inc /
-			(swpout_fallback_inc + swpout_inc) * 100;
+		swpout = read_stat(SWPOUT_PATH) - swpout;
+		swpout_fallback = read_stat(SWPOUT_FALLBACK_PATH) - swpout_fallback;
+		swpin = read_stat(SWPIN_PATH) - swpin;
+		pswpin = read_vmstat("pswpin") - pswpin;
+		/* Estimate 4KB swap-ins assuming no other mTHP sizes are used */
+		swpin_4k = (long)pswpin - (long)swpin * (MTHP_FOLIO_SIZE / ALIGNMENT_SMALLFOLIO);
+		fallback_percentage = (double)swpout_fallback / (swpout_fallback + swpout) * 100;
 
-		printf("Iteration %d: swpout inc: %lu, swpout fallback inc: %lu, Fallback percentage: %.2f%%\n",
-				i + 1, swpout_inc, swpout_fallback_inc, fallback_percentage);
+		printf("Iter %d: swpout(64K) %lu, fallback %lu (%.2f%%), swpin(64K/4K) %lu/%ld\n",
+		       i + 1, swpout, swpout_fallback, fallback_percentage, swpin, swpin_4k);
 	}
 
 	free(mem1);
_

Patches currently in -mm which might be from baohua@kernel.org are

mm-mglru-avoid-placing-rejected-folios-below-populated-gen.patch
mm-mglru-run-aging-when-one-type-is-drained.patch
mm-mglru-run-aging-when-one-type-is-drained-fix.patch
mm-mglru-restrict-eviction-accounting-to-eligible-zones.patch
mm-mglru-reduce-lru-lock-contention-by-shrinking-folio-batches-in-inc_min_seq.patch
mm-mglru-make-swappiness=1-file-reclaim-more-aggressive.patch
mm-mglru-fix-the-outdated-can_swap-field-of-the-aging-command-fix.patch
mm-swap-remove-unused-swap_entry_order.patch
tools-mm-thp_swap_allocator_test-also-print-swapin-counters.patch

