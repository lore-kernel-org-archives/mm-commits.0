Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795084;
	b=EiXb+xcsl8a2lIClMOSTy5z/EUwiLO1aPipqhkOylCEjmKyBiBAxQBtHJ8xJHI6XEwcS
	 0dtZzS0DiLdyueTz8zCpxHe8F9dKGBdrllnhmsAgdiNAQSvt87V2sAiTGuYegmn51Iw7Z
	 ANo8VBCVw0FjmBLGb/zaurhKjpnSRMEbGCcS1pYeazRj4CxQC4MmMT7rDvfAnNnIyysdR
	 kxjn5PkHzQ0zD+Dmk4MCLJTsuxeQkt1IlJmyMoJbwf+0RF3XwXhep0zkcVspkIe+UtMCX
	 2Oep4EGgqJjucIW4CGGLu9yLDi0YOP4NIt08BOZqpaUbY5qsAcyft2b0m5LAARgLlyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795084;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=ZRqSAN7mY5+z6VX89Pbpxdv/0q/IUKqhna5yvg2bMyw=;
	b=XinH4XkNZ83abNBynJ/3h4NkDIXEF4pETyv72+LrYhTtklHfHyVwYOFSAkvYr+zbBHoD
	 ganA54nSxgeN6lZzaaBi2YWLfPuxVAp0yulUM7zIMYg3MC6WVpbI+Fq0KN6d9Cs0Pr0+m
	 9ZfpyCxv9m1Hu7TmlXPaccwN58IjXHfCq6XfB98R3rEdhM6oXA9Meh4oXqZ6KJWn7ZyKZ
	 44MJ2l5BMvRCnB5UouTXqL/fla20jDamPvk+7wr6oRumBz3u14xfcsd8mVypXOKlNqtrc
	 CGzXBe7hyZCQU5j4NCadC6sV7J8hm9SgKwZdbj9jTVeHTCszzOLmPuJOjzp84G+z0HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Grq8uOY1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19E9B606A320
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:44:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Grq8uOY1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D92D61F00936;
	Wed,  9 Dec 2026 05:44:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795084;
	bh=ZRqSAN7mY5+z6VX89Pbpxdv/0q/IUKqhna5yvg2bMyw=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Grq8uOY1909+0o1HPLlXL+/HZC0KtvbfL5/7Bdk+Z5H9NYj6XRfEyOCnQ1uCRHc1S
	 cfh6Lgtm4hTqfuU+gu06aliseD7iGWSZt1fQnUf7AgvZ7YbNWdR1HxADv9EWvXCnn5
	 GoyzwbPEJ4sUQn8gvrPtuihLJx+zzKHwfElld3Wc=
Date: Tue, 08 Dec 2026 21:44:43 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,sarthak.sharma@arm.com,
	pfalcato@suse.de,osalvador@suse.de,muchun.song@linux.dev,ljs@kernel.org,
	liam@infradead.org,jannh@google.com,david@kernel.org,azpijr@gmail.com,
	akpm@linux-foundation.org,josef@toxicpanda.com
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261105-b4-mremap-pre-split-v3-2-f8789de76849@toxicpanda.com>
References: <20261105-b4-mremap-pre-split-v3-2-f8789de76849@toxicpanda.com>
Subject: [merged mm-stable] selftests-mm-test-a-partial-mremap-of-hugetlb-memory.patch removed from -mm tree
Message-Id: <20261209054443.D92D61F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/mm: test a partial mremap() of hugetlb memory
has been removed from the -mm tree.  Its filename was
     selftests-mm-test-a-partial-mremap-of-hugetlb-memory.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Josef Bacik <josef@toxicpanda.com>
Subject: selftests/mm: test a partial mremap() of hugetlb memory
Date: Thu, 05 Nov 2026 14:02:04 +0000

hugetlb-mremap only moves whole mappings, so it did not catch the
reservation leak of a partial move.

Map four private huge pages without touching them, move the second one,
unmap everything, and check that the number of reserved huge pages is back
where it was.

Link: https://patch.msgid.link/20261105-b4-mremap-pre-split-v3-2-f8789de76849@toxicpanda.com
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
  https://lore.kernel.org/20261105185943.3d6f4b34fbdbba8599bc7360@linux-foundation.org
Cc: Liam R. Howlett <liam@infradead.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Jann Horn <jannh@google.com>
Cc: Pedro Falcato <pfalcato@suse.de>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Sarthak Sharma <sarthak.sharma@arm.com>

 tools/testing/selftests/mm/hugetlb-mremap.c |   52 +++++++++++++++++-
 1 file changed, 50 insertions(+), 2 deletions(-)

--- a/tools/testing/selftests/mm/hugetlb-mremap.c~selftests-mm-test-a-partial-mremap-of-hugetlb-memory
+++ a/tools/testing/selftests/mm/hugetlb-mremap.c
@@ -100,6 +100,51 @@ static void register_region_with_uffd(ch
 	ksft_print_msg("Registered memory at address %p with userfaultfd\n", addr);
 }
 
+/*
+ * Move one page out of the middle of a private mapping that has not been
+ * touched, so that every page of it still holds its reservation.  Once all of
+ * it is unmapped, all of the reservations have to be back in the pool.
+ */
+static void test_partial_move(unsigned long hugepage_size)
+{
+	const int flags = MAP_PRIVATE | MAP_ANONYMOUS | MAP_HUGETLB;
+	const int prot = PROT_READ | PROT_WRITE;
+	const unsigned long nr = 4;
+	unsigned long resv = hugetlb_nr_resv_pages(hugepage_size);
+	unsigned long resv_after;
+	char *src, *dst, *addr;
+
+	/* The pages of the test before this one can still be in use. */
+	if (!hugetlb_setup_default(resv + nr + 1)) {
+		ksft_test_result_skip("Partial move: not enough free huge pages\n");
+		return;
+	}
+
+	src = mmap(NULL, nr * hugepage_size, prot, flags, -1, 0);
+	if (src == MAP_FAILED)
+		ksft_exit_fail_msg("mmap src: %s\n", strerror(errno));
+
+	/* The destination has to be hugetlb-backed, mremap() replaces it. */
+	dst = mmap(NULL, hugepage_size, prot, flags, -1, 0);
+	if (dst == MAP_FAILED)
+		ksft_exit_fail_msg("mmap dst: %s\n", strerror(errno));
+
+	addr = mremap(src + hugepage_size, hugepage_size, hugepage_size,
+		      MREMAP_MAYMOVE | MREMAP_FIXED, dst);
+	if (addr == MAP_FAILED)
+		ksft_exit_fail_msg("partial mremap: %s\n", strerror(errno));
+
+	munmap(addr, hugepage_size);
+	munmap(src, nr * hugepage_size);
+
+	resv_after = hugetlb_nr_resv_pages(hugepage_size);
+	if (resv_after != resv)
+		ksft_print_msg("Reserved huge pages: %lu before, %lu after\n",
+			       resv, resv_after);
+	ksft_test_result(resv_after == resv,
+			 "Partial move returns all reservations\n");
+}
+
 int main(int argc, char *argv[])
 {
 	unsigned long hugepage_size;
@@ -107,7 +152,7 @@ int main(int argc, char *argv[])
 	size_t length = 0;
 
 	ksft_print_header();
-	ksft_set_plan(1);
+	ksft_set_plan(2);
 
 	if (argc >= 2 && !strcmp(argv[1], "-h"))
 		ksft_exit_fail_msg("Usage: %s [length_in_MB]\n", argv[0]);
@@ -175,5 +220,8 @@ int main(int argc, char *argv[])
 	close(fd);
 
 	ksft_test_result(!ret, "Read same data\n");
-	ksft_exit(!ret);
+
+	test_partial_move(hugepage_size);
+
+	ksft_finished();
 }
_

Patches currently in -mm which might be from josef@toxicpanda.com are

mm-hugetlb-keep-surplus-folios-when-the-pool-shrinks.patch

