Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795039;
	b=rcx4ZlGChprwTx7FZ8GlBOvOGhlbcx5+zF+20sNf6kaKtGDtiN23x1peRfDKFBTtsD2v
	 3Zc69K/nrftA8Jy6lB5cQWBVDjfnyirf7WusEaOQSdcJVFIRBC2jAgGVzFErCgGkLlmm2
	 tiE8MbPHT328R7ifhI9LoBuU8rqfOBbAN0HY4ia/pBhhtzu8TR6NpKMkDkyWvzWpI6U6D
	 0NM9d+YF+rEOL039v9MOmzxUIb5b0frlHxd4anHSMkx04m3NICsUPOGBiEcYU9RgYDNSl
	 MADgIMsFVpmxPJBmZWhHFQO+/jWolkT7AValxU3rr7p4PsyaJ0qw9v8rO0g84nLmbwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795039;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=6mA3Ro7Ow9cP/PllDCb77cMCS5fkE2DJ64OfTUWTzbk=;
	b=g2UWD+/89DY46kwepa7ls6VeceSTF0me/2FO8m91OrpFX4+af5RthSIgaMpttqfcDcSQ
	 R3GRB+5Seoerrua9TbBafyaxkZDfT9eTAns8707ChENsacbILRpLuEaFtRQNI8TrhQk5D
	 c/21Or60r35jmKVLUSL2sXvTXZOmu+3tq8Vq+A3ySnrJwWSVq+s9xgsAn8pSB3G2O85bO
	 Zhsl754YnAiualmxgJGU83nkPjwH9GPUkq/mAMyiGjTW/x/JYLoBu1z4PiOeXvYMRNp7L
	 uVN07WARsb655fkeMc4+xYEngNvEsEeGromMcYzAi61NCb8ziNoLqkmyUf2TwFPgGjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=RlJlCuMU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50AF5606A335
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:43:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=RlJlCuMU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 171841F0092B;
	Wed,  9 Dec 2026 05:43:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795039;
	bh=6mA3Ro7Ow9cP/PllDCb77cMCS5fkE2DJ64OfTUWTzbk=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=RlJlCuMUoKU4QSZj/1GEJ2kwCL2h6ZT+a/JH3P0Sj6oUrL9yYLWhOH26lCGk5h931
	 tZyIvbkDX453TVlQpCEC1KSxCKO29ASxNaAqhJy7nNaRC7ApnFbIg1gQpa2zPB/bvL
	 YEqctV7BwKip6OO+AboorqVmmc7PtScUaJRWMwb0=
Date: Tue, 08 Dec 2026 21:43:58 -0800
To: mm-commits@vger.kernel.org,yi1.lai@intel.com,willy@infradead.org,
	vbabka@kernel.org,usama.arif@linux.dev,pfalcato@suse.de,paulmck@kernel.org,
	lkp@intel.com,ljs@kernel.org,liam@infradead.org,jannh@google.com,
	david@kernel.org,surenb@google.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261104015447.363602-1-surenb@google.com>
References: <20261104015447.363602-1-surenb@google.com>
Subject: [merged mm-stable] selftests-proc-use-rss-in-proc-pid-smaps_rollup-tearing-tests.patch removed from -mm tree
Message-Id: <20261209054359.171841F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/proc: use RSS in /proc/pid/smaps_rollup tearing tests
has been removed from the -mm tree.  Its filename was
     selftests-proc-use-rss-in-proc-pid-smaps_rollup-tearing-tests.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Suren Baghdasaryan <surenb@google.com>
Subject: selftests/proc: use RSS in /proc/pid/smaps_rollup tearing tests
Date: Tue,  3 Nov 2026 17:54:46 -0800

Pss metrics can be affected by map count even if VMA tree stays unchanged,
therefore tests checking VMA tree integrity can't use them. Use Rss instead
and pre-populate the VMAs so that Rss changes if a VMA gets skipped or
double-counted.

To ensure all test VMAs are populated with anonymous pages, remain
mergeable across VMA operations, and do not have their Rss changed by
memory reclaim:

- Map and populate VMAs as writable so that MAP_POPULATE faults in
  anonymous pages rather than the shared zero page, which is not
  accounted in Rss. After mapping, toggle PROT_WRITE using mprotect()
  to make odd mappings read-only and prevent adjacent VMAs from merging.
  This is preferable to toggling PROT_EXEC as it keeps adjacent VMAs
  distinct regardless of READ_IMPLIES_EXEC. Supporting READ_IMPLIES_EXEC
  is important since it is set by default on pre-ARMv6 CPUs.

- Use mprotect() instead of mmap(..., MAP_FIXED) in split_vma() and
  merge_vma() so the first page of the split VMA stays resident.
  mprotect(..., PROT_NONE) splits the VMA without unmapping the first
  page (pte_present() remains true for PAGE_NONE PTEs), and
  mprotect(..., self->mod_info->prot) merges it back. Both parts of the
  split VMA retain their non-zero Rss.

- Lock all present pages in the child so memory pressure cannot reclaim
  pages and alter Rss during the test.

Exclude smaps_rollup checks from test_maps_tearing_from_remap since
mremap(..., MREMAP_DONTUNMAP) moves the last page of the VMA at
next_addr, changing Rss.

Introduce a vma_setup test stage, used by test_maps_tearing_from_remap
to munlock() next_addr once before remapping, so that
mremap(..., MREMAP_DONTUNMAP) does not split the VMA at next_addr.
Use mmap(..., MAP_FIXED) in patch_vma() to restore the whole three-page
destination after remapping, rather than replacing only its middle page
and relying on the remaining anonymous VMAs to merge.

Handle mlockall() failure and skip the tests in case locking violates
locked memory allowance.

Link: https://patch.msgid.link/20261104015447.363602-1-surenb@google.com
Fixes: ca5480fb53fa ("selftests/proc: add /proc/pid/smaps_rollup tearing tests")
Signed-off-by: Suren Baghdasaryan <surenb@google.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: kernel test robot <yi1.lai@intel.com>
Closes: https://lore.kernel.org/oe-lkp/202610271934.fd287c3f-lkp@intel.com
Acked-by: Liam R. Howlett (Google) <liam@infradead.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Jann Horn <jannh@google.com>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Paul E. McKenney <paulmck@kernel.org>
Cc: Pedro Falcato <pfalcato@suse.de>
Cc: Usama Arif <usama.arif@linux.dev>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: <lkp@intel.com>

 tools/testing/selftests/proc/proc-maps-race.c |   86 ++++++++++------
 1 file changed, 58 insertions(+), 28 deletions(-)

--- a/tools/testing/selftests/proc/proc-maps-race.c~selftests-proc-use-rss-in-proc-pid-smaps_rollup-tearing-tests
+++ a/tools/testing/selftests/proc/proc-maps-race.c
@@ -174,10 +174,12 @@ typedef bool (*vma_mod_result_check_op)(
 					struct line_content *restored_first_line);
 
 struct vma_modifier_info {
+	int mlock_error;
 	int vma_count;
 	void *addr;
 	int prot;
 	void *next_addr;
+	vma_modifier_op vma_setup;
 	vma_modifier_op vma_modify;
 	vma_modifier_op vma_restore;
 	vma_mod_result_check_op vma_mod_check;
@@ -528,13 +530,10 @@ static bool compare_smaps_rollup(FIXTURE
 		struct smaps_rollup_stats *actual)
 {
 	/*
-	 * Clean/dirty metrics might change but Pss-related ones
-	 * should stay constant.
+	 * Clean/dirty metrics might change. Pss depends on map count and might
+	 * change as well. Rss should stay constant.
 	 */
-	if (cmp_smaps_rollup_stat(expected, actual, Pss) &&
-	    cmp_smaps_rollup_stat(expected, actual, Pss_Anon) &&
-	    cmp_smaps_rollup_stat(expected, actual, Pss_File) &&
-	    cmp_smaps_rollup_stat(expected, actual, Pss_Shmem))
+	if (cmp_smaps_rollup_stat(expected, actual, Rss))
 		return true;
 
 	print_smaps_rollup_stats("Expected stats:", self, expected);
@@ -637,14 +636,13 @@ static bool query_addr_at(int maps_fd, v
 static inline bool split_vma(FIXTURE_DATA(proc_maps_race) *self)
 {
 	/* PROT_NONE differs from both readable neighbors. */
-	return mmap(self->mod_info->addr, self->page_size, PROT_NONE,
-		    MAP_PRIVATE | MAP_ANONYMOUS | MAP_FIXED, -1, 0) != MAP_FAILED;
+	return mprotect(self->mod_info->addr, self->page_size, PROT_NONE) == 0;
 }
 
 static inline bool merge_vma(FIXTURE_DATA(proc_maps_race) *self)
 {
-	return mmap(self->mod_info->addr, self->page_size, self->mod_info->prot,
-		    MAP_PRIVATE | MAP_ANONYMOUS | MAP_FIXED, -1, 0) != MAP_FAILED;
+	return mprotect(self->mod_info->addr, self->page_size,
+			self->mod_info->prot) == 0;
 }
 
 static inline bool check_split_result(struct line_content *mod_last_line,
@@ -679,6 +677,12 @@ static inline bool check_shrink_result(s
 	       strcmp(mod_first_line->text, restored_first_line->text) == 0;
 }
 
+static inline bool setup_remap_vma(FIXTURE_DATA(proc_maps_race) *self)
+{
+	/* Unlock next_addr so MREMAP_DONTUNMAP does not split it. */
+	return munlock(self->mod_info->next_addr, self->page_size * 3) == 0;
+}
+
 static inline bool remap_vma(FIXTURE_DATA(proc_maps_race) *self)
 {
 	/*
@@ -694,8 +698,10 @@ static inline bool remap_vma(FIXTURE_DAT
 
 static inline bool patch_vma(FIXTURE_DATA(proc_maps_race) *self)
 {
-	return mprotect(self->mod_info->addr + self->page_size, self->page_size,
-			self->mod_info->prot) == 0;
+	/* Replace all three pieces without relying on anon_vma merging. */
+	return mmap(self->mod_info->addr, self->page_size * 3,
+		    self->mod_info->prot,
+		    MAP_PRIVATE | MAP_ANONYMOUS | MAP_FIXED, -1, 0) != MAP_FAILED;
 }
 
 static inline bool check_remap_result(struct line_content *mod_last_line,
@@ -754,15 +760,30 @@ FIXTURE_SETUP(proc_maps_race)
 	self->pid = fork();
 	if (!self->pid) {
 		/* Child process modifying the address space */
-		int prot = PROT_READ | PROT_WRITE;
 		int i;
 
 		for (i = 0; i < mod_info->vma_count; i++) {
-			mod_info->child_mapped_addr[i] = mmap(NULL, self->page_size * 3, prot,
-					MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+			mod_info->child_mapped_addr[i] = mmap(NULL, self->page_size * 3,
+					PROT_READ | PROT_WRITE,
+					MAP_PRIVATE | MAP_ANONYMOUS | MAP_POPULATE, -1, 0);
 			ASSERT_NE(mod_info->child_mapped_addr[i], MAP_FAILED);
-			/* change protection in adjacent maps to prevent merging */
-			prot ^= PROT_WRITE;
+			/*
+			 * Populate writable to get anonymous pages, then alternate
+			 * write permission even with READ_IMPLIES_EXEC enabled.
+			 */
+			if (i % 2)
+				ASSERT_EQ(mprotect(mod_info->child_mapped_addr[i],
+						   self->page_size * 3, PROT_READ), 0);
+		}
+		/*
+		 * Lock all present pages in memory so memory reclaim cannot
+		 * change RSS during the test, and use MCL_ONFAULT so
+		 * mremap() expansion does not populate new pages.
+		 */
+		if (mlockall(MCL_CURRENT | MCL_FUTURE | MCL_ONFAULT)) {
+			mod_info->mlock_error = errno;
+			signal_state(mod_info, CHILD_READY);
+			_exit(0);
 		}
 		signal_state(mod_info, CHILD_READY);
 		wait_for_state(mod_info, PARENT_READY);
@@ -772,6 +793,8 @@ FIXTURE_SETUP(proc_maps_race)
 			if (mod_info->exit)
 				break;
 
+			if (mod_info->vma_setup)
+				ASSERT_TRUE(mod_info->vma_setup(self));
 			ASSERT_TRUE(mod_info->vma_modify(self));
 			signal_state(mod_info, SETUP_MAPS_MODIFIED);
 			wait_for_state(mod_info, SETUP_RESTORE_MAPS);
@@ -790,6 +813,21 @@ FIXTURE_SETUP(proc_maps_race)
 		exit(0);
 	}
 
+	/* Check setup before opening proc files: the child may have exited. */
+	wait_for_state(mod_info, CHILD_READY);
+	if (mod_info->mlock_error) {
+		int error = mod_info->mlock_error;
+		int status;
+
+		ASSERT_EQ(waitpid(self->pid, &status, 0), self->pid);
+		pthread_cond_destroy(&mod_info->sync_cond);
+		pthread_mutex_destroy(&mod_info->sync_lock);
+		munmap(mod_info, self->shared_mem_size);
+		if (error == ENOMEM || error == EPERM || error == EAGAIN)
+			SKIP(return, "Cannot lock test mappings: %s", strerror(error));
+		ASSERT_EQ(error, 0);
+	}
+
 	switch (self->maps_file) {
 	case MAPS:
 		sprintf(fname, "/proc/%d/maps", self->pid);
@@ -806,9 +844,6 @@ FIXTURE_SETUP(proc_maps_race)
 	self->maps_fd = open(fname, O_RDONLY);
 	ASSERT_NE(self->maps_fd, -1);
 
-	/* Wait for the child to map the VMAs */
-	wait_for_state(mod_info, CHILD_READY);
-
 	/* Read first two pages */
 	self->page1.data = malloc(self->page_size);
 	ASSERT_NE(self->page1.data, NULL);
@@ -882,6 +917,7 @@ TEST_F(proc_maps_race, test_maps_tearing
 	/* re-read the file to avoid using stale data from previous test */
 	ASSERT_TRUE(read_boundary_lines(self, &self->last_line, &self->first_line));
 
+	mod_info->vma_setup = NULL;
 	mod_info->vma_modify = split_vma;
 	mod_info->vma_restore = merge_vma;
 	mod_info->vma_mod_check = check_split_result;
@@ -984,6 +1020,7 @@ TEST_F(proc_maps_race, test_maps_tearing
 	/* re-read the file to avoid using stale data from previous test */
 	ASSERT_TRUE(read_boundary_lines(self, &self->last_line, &self->first_line));
 
+	mod_info->vma_setup = NULL;
 	mod_info->vma_modify = shrink_vma;
 	mod_info->vma_restore = expand_vma;
 	mod_info->vma_mod_check = check_shrink_result;
@@ -1066,13 +1103,13 @@ TEST_F(proc_maps_race, test_maps_tearing
 	struct line_content remapped_first_line;
 	struct line_content restored_last_line;
 	struct line_content restored_first_line;
-	struct smaps_rollup_stats orig_stats;
 
 	wait_for_state(mod_info, SETUP_READY);
 
 	/* re-read the file to avoid using stale data from previous test */
 	ASSERT_TRUE(read_boundary_lines(self, &self->last_line, &self->first_line));
 
+	mod_info->vma_setup = setup_remap_vma;
 	mod_info->vma_modify = remap_vma;
 	mod_info->vma_restore = patch_vma;
 	mod_info->vma_mod_check = check_remap_result;
@@ -1080,8 +1117,6 @@ TEST_F(proc_maps_race, test_maps_tearing
 	report_test_start("Tearing from remap", self->verbose);
 	ASSERT_TRUE(capture_mod_pattern(self, &remapped_last_line, &remapped_first_line,
 					&restored_last_line, &restored_first_line));
-	if (self->maps_file == SMAPS)
-		ASSERT_TRUE(parse_smaps_rollup(self, &orig_stats));
 
 	/* Now start concurrent modifications for self->duration_sec */
 	signal_state(mod_info, TEST_READY);
@@ -1134,11 +1169,6 @@ TEST_F(proc_maps_race, test_maps_tearing
 				     vma_end - vma_start == self->page_size * 3) ||
 				    (vma_start == self->last_line.start_addr + self->page_size &&
 				     vma_end - vma_start == self->page_size));
-		} else {
-			struct smaps_rollup_stats stats;
-
-			ASSERT_TRUE(parse_smaps_rollup(self, &stats));
-			ASSERT_TRUE(compare_smaps_rollup(self, &orig_stats, &stats));
 		}
 		clock_gettime(CLOCK_MONOTONIC_COARSE, &end_ts);
 		end_test_iteration(&end_ts, self->verbose);
_

Patches currently in -mm which might be from surenb@google.com are


