Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796882152;
	b=K6d7tKT1+DZ5f6Vt9pvv5uEoSLI+aNzgUMHYaOcSrTa5Hx5BuVu6JJamlXyfeoTHzNrs
	 /VJgdsIT9dwtNIhZUe2pmweFYauxNOnWka+Rwoc8OpIi68WsO1G469hQszcVBtdRHMO2q
	 /Agh1P5xBfGtJYA9RArwe/q6oRp0MkJZt1I0c6O1tLubkkoXL3UMXU5MS7jlX51kUq893
	 XkmGqd61Cl4Eeu8LbVNcYTVuwjRHoRXPoDhNBfvVdpubLRtWc/qdLM6m/2dvuCLiq8r4z
	 rqz9JbAB06RmESorUrO2YyxiU4aKSxPpZIoakJKumUevaIkfp2er8526LRfnU03+OZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882152;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=WfES4tZk50z3YoIUTZAi7m8leeEuP3ycZEQecSY2S+s=;
	b=BSuk13J90rEU8VU1m4D+QTriyvaTUAGCjIsDM4/BRAjZkM05HAjTZhTtXCy/vHtnq6p8
	 YexOC+w4l0AJHpaCT63lYcsESuPCqZkn1h7Pls2lYhWY75W4iOnDGb5ABMSKF+PiQnYv1
	 VlT57cXabA+nhi1fALiPkZZ3q7F4VtscSU4mantJETfiPrliuTgGSAxKps5ojE0FqKbZF
	 Oy2fQa4+a7yHGHZl1eRhvpKOEtZ7w9Kud/Db54mjoN2K3ETX2LuHK3INR262YPqf8H21G
	 tabHshqiSeosfN0rGg2cuYbvRggp6DPJnJqKisxbCnDE2eWp9HFR4hKBM56zaiczMSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=WZn6nPue;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7499E606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 05:55:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=WZn6nPue
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE1771F00A04;
	Thu, 10 Dec 2026 05:55:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796882152;
	bh=WfES4tZk50z3YoIUTZAi7m8leeEuP3ycZEQecSY2S+s=;
	h=Date:To:From:Subject;
	b=WZn6nPueRYaoP2YfS0S0Ple+nF0K86V2tMeWnbRGYSZFesRgKuzsuddFic59yN9Ro
	 BvF59BISqxf2XKM+KoZxbC5xofVFIPwbUyHu6eUZsbiX9YEJp6+n70DNvgjGe6Ta5E
	 lQx8P5DN5oPaoteJ7W6nKab8fZeo/05gpRetJf6Q=
Date: Wed, 09 Dec 2026 21:55:51 -0800
To: mm-commits@vger.kernel.org,ritesh.list@gmail.com,npiggin@gmail.com,
	muchun.song@linux.dev,mpe@ellerman.id.au,maddy@linux.ibm.com,
	donettom@linux.ibm.com,chleroy@kernel.org,aneesh.kumar@linux.ibm.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: + powerpc-mm-radix-map-only-the-requested-vmemmap-range-with-base-pages.patch added to mm-unstable branch
Message-Id: <20261210055551.EE1771F00A04@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: powerpc/mm/radix: map only the requested vmemmap range with base pages
has been added to the -mm mm-unstable branch.  Its filename is
     powerpc-mm-radix-map-only-the-requested-vmemmap-range-with-base-pages.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/powerpc-mm-radix-map-only-the-requested-vmemmap-range-with-base-pages.patch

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
From: Andrew Morton <akpm@linux-foundation.org>
Subject: powerpc/mm/radix: map only the requested vmemmap range with base pages
Date: Wed, 09 Dec 2026 20:37:14 -0800

On powerpc64le (radix, 64K pages), a 1G-aligned device DAX namespace
failed to probe after a neighbouring fsdax namespace had its PMD_SIZE
vmemmap allocation fail, and kept failing after the fsdax namespace was
destroyed:

  WARNING: mm/sparse-vmemmap.c:268 at vmemmap_populate_basepages+0x42c/0x680, CPU#7: ndctl/470

If the PMD_SIZE allocation for a vmemmap block fails,
radix__vmemmap_populate() falls back to base pages, starting from the
PMD-aligned address rather than start.  That maps vmemmap pages outside
the requested range.  A later hotplug overlapping that PMD finds PTEs
already present and hits the WARN.  The device DAX namespace then fails to
probe.  Skip addresses below start in the base page loop.

The rounding came with f5164797284d, before "mm: Generalize HVO vmemmap
population", which makes the left-over entries fatal.

Fixes: f5164797284d ("book3s64/radix : Optimize vmemmap start alignment")
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Donet Tom <donettom@linux.ibm.com>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>
Cc: Nicholas Piggin <npiggin@gmail.com>
Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Aneesh Kumar K.V <aneesh.kumar@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>

 arch/powerpc/mm/book3s64/radix_pgtable.c |    9 +++++++++
 1 file changed, 9 insertions(+)

--- a/arch/powerpc/mm/book3s64/radix_pgtable.c~powerpc-mm-radix-map-only-the-requested-vmemmap-range-with-base-pages
+++ a/arch/powerpc/mm/book3s64/radix_pgtable.c
@@ -1069,6 +1069,7 @@ int __meminit radix__vmemmap_populate(un
 	pmd_t *pmd;
 	pte_t *pte;
 	unsigned long pfn = page_to_pfn((struct page *)start);
+	unsigned long base_start = ALIGN_DOWN(start, PAGE_SIZE);
 
 	if (vmemmap_optimizable_order(pfn_to_section_compound_order(pfn)))
 		return vmemmap_populate_hugepages(start, end, node, NULL);
@@ -1149,6 +1150,14 @@ int __meminit radix__vmemmap_populate(un
 		}
 base_mapping:
 		/*
+		 * Base pages below the requested range would map the
+		 * vmemmap of other sections and would never be freed.
+		 */
+		if (addr < base_start) {
+			next = base_start;
+			continue;
+		}
+		/*
 		 * Not able allocate higher order memory to back memmap
 		 * or we found a pointer to pte page. Allocate base page
 		 * size vmemmap
_

Patches currently in -mm which might be from akpm@linux-foundation.org are

selftests-mm-check-that-fsync-reports-hard-poisoned-dirty-page-cache.patch
selftests-mm-memory-failure-truncate-poisoned-fuse-page-cache-before-teardown.patch
selftests-mm-memory-failure-skip-poisoned-dirty-page-cache-on-nilfs2.patch
selftest-mm-memory-failure-keep-page-cache-files-linked-until-cleanup.patch
selftests-mm-memory-failure-skip-hard-dirty-page-cache-test-on-cephfs.patch
selftests-mm-memory-failure-close-dirty-page-cache-files-before-unlinking-them.patch
selftests-mm-memory-failure-extend-page-cache-test-files-with-pwrite.patch
selftests-mm-memory-failure-write-the-whole-page-cache-test-file-for-omfs.patch
selftests-mm-memory-failure-accept-eio-from-close-after-poisoning-dirty-data.patch
selftests-mm-mlock2-tests-skip-overflow-tests-in-32-on-64-compat-mode.patch
lib-test_hmm-serialize-chunk-removal-with-migration.patch
mm-memory-failure-dont-leave-a-filtered-hugetlb-page-poisoned.patch
alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix-fix.patch
alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix.patch
mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target.patch
mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target-fix.patch
mm-hmm-refuse-secretmem-vmas-in-hmm_range_fault-fix.patch
mm-hugetlb-preserve-hpage_resv_unmapped-across-vma-splits-and-mremap-fix.patch
powerpc-mm-radix-map-only-the-requested-vmemmap-range-with-base-pages.patch
ocfs2-skip-network-flush-when-no-domain-handlers-are-registered.patch
selftests-ptrace-check-that-ptrace_set_syscall_info-rejects-invalid-error-values-fix.patch
lib-atomic64-separate-hashed-locks-by-smp-cache-line.patch
nvdimm-btt-separate-map-locks-by-smp-cache-line.patch
percpu_ref-replace-the-global-switch-lock-with-hashed-locks-fix.patch
lib-tests-add-kunit-test-for-nested-objpool-pushes-fix.patch
afs-do-not-put-error-pointer-after-address-lookup-failure.patch
drivers-media-v4l2-core-v4l2-vp9c-reduce-inlining.patch

