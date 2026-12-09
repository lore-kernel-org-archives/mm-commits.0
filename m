Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795087;
	b=ZFO1ptM9wOz1P721WsSN2LxeInAhNbJ8yeq27XDSaFus1Bla03cjXea6YChy/rCckpn+
	 1l28D4N4OeowQBq1F+FfgE+PSE4eyFB8RlEmpiH7YiUH+CPuE4YiIIkg/ROQljz7BRd4D
	 1vSKolgpIkdNl7Oqs/iVbezIxiDN08QmUguZRjW3iB9hmFjhxM0fLRpjU3yQS/IapB0TY
	 N6FtDqRy5pXVJdiO3vO+UGlrmIDdQJspcJ7hzGXQPv00zSPIZPwagAhjzhS1IDOjOYiwl
	 OOVqQcCFY6HCs75o8MyRr8gFE89actO2UfbNrZSi9pigK0IndgwJOr65VOymwLkcukQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795087;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=wSEeMVu3jOnNjTSP7B1T9cp4N1ABknme4lGdG1Sa+cg=;
	b=sfehrHC6wzT5MtaQ+yv3Q2HGjmZbh5k1ZyLxRsNEJdrL8LC8kcXv6OM2okqHXHDaWiFB
	 SxeK5fWW00j7cuu1xVOSuIZ82FO8LmRRLV6GEsrfCfk2z2GBpHo8rNJpebruWSl5ostPN
	 R4pTUnoFgv4yfOhrMzrmDSirwC8lFJD3yjVgL0mx+rfWRVeia4HGTJa8f/dNadZoCU+XC
	 GI+bcsYZHsThh1khff1qPbjBhOEkfe6yxMR4ENqdpMDufXkg4EnwvBWinWbHh1rj9p7jW
	 iZLPlY/gxg53yc/cGj8PSjYevNS7SbzObgBHYHRgS+P/f9RIRdPPEALImbkCnJ7U2iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=vg8ltY4c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8DAB606A320
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:44:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=vg8ltY4c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 732631F00936;
	Wed,  9 Dec 2026 05:44:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795087;
	bh=wSEeMVu3jOnNjTSP7B1T9cp4N1ABknme4lGdG1Sa+cg=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=vg8ltY4cXDOYtu8dVUrKirDCRbONlt3W69DvUxMsf42xVa8Djk1Rb93Z5WkKXIVet
	 VNKX8iOLB8ChWBg3/hPWD4trYZ5sdrgzU87XjnezfuSSpcYzgwiF5SusgIM8ZPHL2o
	 2nBG1bxmIJdvUTb4EmnBWGQxWDJoVsZv7TpuFjJk=
Date: Tue, 08 Dec 2026 21:44:47 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,sarthak.sharma@arm.com,
	pfalcato@suse.de,osalvador@suse.de,muchun.song@linux.dev,ljs@kernel.org,
	liam@infradead.org,jannh@google.com,david@kernel.org,azpijr@gmail.com,
	akpm@linux-foundation.org,josef@toxicpanda.com
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261105-b4-mremap-pre-split-v3-5-f8789de76849@toxicpanda.com>
References: <20261105-b4-mremap-pre-split-v3-5-f8789de76849@toxicpanda.com>
Subject: [merged mm-stable] selftests-mm-test-mremap-with-an-old-size-of-0.patch removed from -mm tree
Message-Id: <20261209054447.732631F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/mm: test mremap() with an old size of 0
has been removed from the -mm tree.  Its filename was
     selftests-mm-test-mremap-with-an-old-size-of-0.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Josef Bacik <josef@toxicpanda.com>
Subject: selftests/mm: test mremap() with an old size of 0
Date: Thu, 05 Nov 2026 14:02:07 +0000

mremap() with an old size of 0 duplicates a shared mapping, and
mremap_test has no case for it.

Duplicate a shared anonymous mapping, once from its start and once from
the middle.  Check that the source and the duplicate are mapped by one VMA
each and that they show the same pages.

Link: https://patch.msgid.link/20261105-b4-mremap-pre-split-v3-5-f8789de76849@toxicpanda.com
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

 tools/testing/selftests/mm/mremap_test.c |   51 ++++++++++++++++++++-
 1 file changed, 50 insertions(+), 1 deletion(-)

--- a/tools/testing/selftests/mm/mremap_test.c~selftests-mm-test-mremap-with-an-old-size-of-0
+++ a/tools/testing/selftests/mm/mremap_test.c
@@ -604,6 +604,53 @@ out:
 				      inplace ? " [inplace]" : "");
 }
 
+/*
+ * An old size of 0 duplicates a shared mapping: the pages show up at a second
+ * address, and the mapping they were taken from stays as it is.
+ */
+static void mremap_duplicate_shared(FILE *maps_fp, unsigned long page_size,
+				    unsigned long offset)
+{
+	char *test_name = "mremap duplicate shared mapping";
+	const size_t size = 3 * page_size;
+	const size_t dup_size = size - offset;
+	char *dup = MAP_FAILED;
+	bool success = false;
+	char *ptr;
+
+	ptr = mmap(NULL, size, PROT_READ | PROT_WRITE,
+		   MAP_SHARED | MAP_ANON, -1, 0);
+	if (ptr == MAP_FAILED) {
+		ksft_perror("mmap");
+		goto out;
+	}
+	memset(ptr, 'a', size);
+
+	dup = mremap(ptr + offset, 0, dup_size, MREMAP_MAYMOVE);
+	if (dup == MAP_FAILED) {
+		ksft_perror("mremap");
+		goto out_unmap;
+	}
+
+	/* Both are mapped, each by a single VMA. */
+	if (!is_ptr_mapped(maps_fp, ptr, size) ||
+	    !is_ptr_mapped(maps_fp, dup, dup_size))
+		goto out_unmap;
+
+	/* They show the same pages. */
+	ptr[offset] = 'b';
+	dup[dup_size - 1] = 'c';
+	success = dup[0] == 'b' && ptr[size - 1] == 'c' && ptr[0] != 'c';
+
+out_unmap:
+	if (dup != MAP_FAILED)
+		munmap(dup, dup_size);
+	munmap(ptr, size);
+out:
+	ksft_test_result(success, "%s%s\n", test_name,
+			 offset ? " [from the middle]" : "");
+}
+
 static void mremap_move_multiple_vmas_split(unsigned int pattern_seed,
 					    unsigned long page_size,
 					    bool dont_unmap)
@@ -1249,7 +1296,7 @@ int main(int argc, char **argv)
 	char *rand_addr;
 	size_t rand_size;
 	int num_expand_tests = 2;
-	int num_misc_tests = 9;
+	int num_misc_tests = 11;
 	struct test test_cases[MAX_TEST] = {};
 	struct test perf_test_cases[MAX_PERF_TEST];
 	int page_size;
@@ -1386,6 +1433,8 @@ int main(int argc, char **argv)
 	mremap_move_multiple_vmas_split(pattern_seed, page_size, /* dontunmap= */ false);
 	mremap_move_multiple_vmas_split(pattern_seed, page_size, /* dontunmap= */ true);
 	mremap_move_multi_invalid_vmas(maps_fp, page_size);
+	mremap_duplicate_shared(maps_fp, page_size, 0);
+	mremap_duplicate_shared(maps_fp, page_size, page_size);
 
 	fclose(maps_fp);
 
_

Patches currently in -mm which might be from josef@toxicpanda.com are

mm-hugetlb-keep-surplus-folios-when-the-pool-shrinks.patch

