Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363785;
	b=NvXRG6hpm73gXb1ombzcTOB7wkcZzwcckd72XdD3wnCkEr//RU6ohH+Q06dxA4PYDszx
	 KUrnJ7Ij9c2RaKgbCNbDN9uu9+Amn6z8neiJM8Zkdi4jjsZugDX9GmzFL3k1Ut7vN4wyC
	 kDHNryDcfJqYenTrJZypTiUVdZOCk7i/ExcKN1cfPqmgVUASV1+ixBy4XuDzDDIy4Wl5p
	 g/YzZ9Yr7HWQMiClfizNaectyJpty5odOnN2Lw3OWFa+XjSTCZn11g18NoSMbSAs5yGDZ
	 KlViknm5jS8f5cl6ojkct2tI3o4iCwoc5jRyeT/j6NvR2I9uXgcTkn52VgC7iMcS3NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363785;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=qbrLCwpiM8yhbXZU/ZieoQ9zEyCW2RN/TkBdQEeuj2s=;
	b=yV/7WF0q/0sXScfAtDpqQ5y2QtDjgx1jCD/SQAjNdwUtqyCP8nAjwgoD8wwG9CesKSqb
	 skhB3yiGnxjYiUiOLrRjPwTRMEdoUY701W4rxmC+ap9XGF9TraZVhZVlYdU7tAGjUlEQU
	 CPEiN57bncQ8QjPRhvAglu4xuRWo0sSoV8eEi/6raDLbkBpoFW/YG83Wzoe6C/wWzeQZW
	 BLlr4egEm8ZPw+vW2hT4fOXTQgZCfwGutmWV21djsi0Q4W7P2F+ubo7yh4FaxKUot9JUf
	 UdtTTo3IOPD5ljBdgO4OwDwjGC4FTG48YQm8qWHpxGx1rm+75ObpqoYUZODUO+9g9tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="Zp/CfqGc";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAB84606A31D
	for <mm-commits@vger.kernel.org>; Tue, 15 Dec 2026 19:43:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Zp/CfqGc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C3AF1F00936;
	Tue, 15 Dec 2026 19:43:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797363785;
	bh=qbrLCwpiM8yhbXZU/ZieoQ9zEyCW2RN/TkBdQEeuj2s=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Zp/CfqGc3/PvQejt03SADi/3FcZPalu2iRwtIE9tP2GfkhIuR+2POt7743CDa+ajG
	 LauneKJgR9SIFIG82ZibP5L8hY5LBq3q6YcPEAEbO0JJ7lyRZxY6qTeIyzDCwT19BT
	 ahJMZ9rCmgYoaja263AZP6udh9Jp7SntLAPqyEHw=
Date: Tue, 15 Dec 2026 11:43:05 -0800
To: mm-commits@vger.kernel.org,willy@infradead.org,vbabka@kernel.org,
	surenb@google.com,skhan@linuxfoundation.org,sj@kernel.org,
	shakeel.butt@linux.dev,rppt@kernel.org,rdunlap@infradead.org,
	pfalcato@suse.de,mhocko@suse.com,ljs@kernel.org,liam@infradead.org,
	josef@toxicpanda.com,jglisse@redhat.com,jannh@google.com,hughd@google.com,
	felix.kuehling@amd.com,david@kernel.org,corbet@lwn.net,apopple@nvidia.com,
	alex.sierra@amd.com,mason@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261215-some-more-ai-fixes-v1-4-e6449ef993cc@kernel.org>
References: <20261215-some-more-ai-fixes-v1-4-e6449ef993cc@kernel.org>
Subject: + mm-madvise-stop-madv_guard_install-on-a-fatal-signal.patch added to mm-unstable branch
Message-Id: <20261215194305.9C3AF1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/madvise: stop MADV_GUARD_INSTALL on a fatal signal
has been added to the -mm mm-unstable branch.  Its filename is
     mm-madvise-stop-madv_guard_install-on-a-fatal-signal.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-madvise-stop-madv_guard_install-on-a-fatal-signal.patch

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
From: Chris Mason <mason@kernel.org>
Subject: mm/madvise: stop MADV_GUARD_INSTALL on a fatal signal
Date: Tue, 15 Dec 2026 15:47:38 +0000

madvise_guard_install() walks its whole range in one go, allocating a
PTE table for every empty PMD entry, and nothing in the walk checks for
a signal. A killed task therefore populates page tables for the entire
range before it can exit.

Bail out of the walk at each PMD entry if a fatal signal is pending.

[ljs@kernel.org: trim commit message]
Link: https://patch.msgid.link/20261215-some-more-ai-fixes-v1-4-e6449ef993cc@kernel.org
Fixes: 662df3e5c376 ("mm: madvise: implement lightweight guard page mechanism")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Pedro Falcato <pfalcato@suse.de>
Cc: Jann Horn <jannh@google.com>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Hugh Dickins <hughd@google.com>
Cc: Jérôme Glisse <jglisse@redhat.com>
Cc: Felix Kuehling <felix.kuehling@amd.com>
Cc: Alex Sierra <alex.sierra@amd.com>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: SJ Park <sj@kernel.org>
Cc: Josef Bacik <josef@toxicpanda.com>

 mm/madvise.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/mm/madvise.c~mm-madvise-stop-madv_guard_install-on-a-fatal-signal
+++ a/mm/madvise.c
@@ -1151,6 +1151,9 @@ static int guard_install_pmd_entry(pmd_t
 {
 	pmd_t pmdval = pmdp_get(pmd);
 
+	if (fatal_signal_pending(current))
+		return -EINTR;
+
 	/* If huge return >0 so we abort the operation + zap. */
 	return pmd_trans_huge(pmdval);
 }
_

Patches currently in -mm which might be from mason@kernel.org are

mm-cachestat-count-each-page-only-once.patch
mm-cachestat-restart-the-walk-after-each-entry.patch
percpu-queue-the-balance-work-on-an-unbound-workqueue.patch
mm-hmm-refuse-secretmem-vmas-in-hmm_range_fault.patch
mm-mglru-count-all-generations-as-evictable.patch
mm-mglru-test-pg_lru-before-taking-a-folio-reference.patch
mm-mglru-report-root-reclaim-to-memorypressure_level.patch
mm-hugetlb-fix-truncated-copy-result-in-uffdio_copy.patch
hugetlbfs-fix-deadlock-between-hole-punching-and-memory-failure.patch
hugetlbfs-recheck-the-vma-range-after-the-lock-wait.patch
mm-hugetlb-dont-zap-non-present-entries-when-unmapping-a-folio.patch
hugetlbfs-seal-shm_hugetlb-files-against-growth.patch
mm-hugetlb-unshare-pmds-of-a-split-vma-if-allocating-its-lock-fails.patch
mm-hugetlb_cgroup-track-in-use-folios-per-cgroup.patch
mm-hugetlb-resolve-protnone-faults-without-a-uffd-bit.patch
mm-execmem-make-sure-freed-memory-is-removed-from-busy_areas.patch
mm-make-mm_count-an-atomic_long_t.patch
mm-mglru-reparent-without-aging-the-parent-memcg.patch
mm-mglru-fix-a-potential-memory-leak-in-reset_bloom_filter.patch
mm-mlock-dont-mlock-zone_device-folios.patch
mm-madvise-stop-madv_guard_install-on-a-fatal-signal.patch

