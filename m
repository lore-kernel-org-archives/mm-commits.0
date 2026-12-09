Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795075;
	b=3z8vLYFB7qzQOz8KZ86kU4jtB67h4at9VWI3hddpzSoDOt5Z4axDPMeTFbonve1O+lea
	 KKrbc/eQ1H3PuiDz7fRtRZ/CdONtIZfAkhoS0Uw34PmepIjHRT5gi+4QIBj/nictg73aZ
	 FnEAedO1OXX6+aYKd/XRmeKffv5VjvHW0yCLu8gpPLRQCWi4LMfXAh44pPpVNdxJxgdVP
	 xVSV/a9RMoPUJd0DXhgFwz0MoLLyD33IM1KhH5n9mR5V1g5pR8fyAKTvQ9rt+1T+s6taG
	 PHQ5KlxVIzo7somKKp3YjIjAzxkd5SySX6G29tuaWqMBvF2eHmzOSUjt+0OnVFsAKNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795075;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=rJpWeutuBHg8zEHIImY4/1jFHL2SfNF6TH804tDf+2Q=;
	b=RLJuepfnemC0gL0pt7raL6NVnQqFd/RQytbxKybt8YG0xNv8R4aByrjq49q85gwVCCFj
	 5cRQpmKcC4kjsas0l9cWn5WpN/ehCFXNvzkw1QnIVcspJxJk87hx1vB4OJ47EyK3d3ElT
	 hr8iUzS9vOg+v69UmeQ2mCxSKrziZfhCGoy/53jImZ4LzNLWIahnVOp89iCx99M48nCCA
	 JqnWaVYyFJRKYnqqXw2R/R1LLCjkw8TwyqxODJ3ViwZakApPqNiUiW7OH5W0tD0hLTr1T
	 KYodoqDt4Tr9MCIguLpeCfRaBkkOWjTu69TZBSNeeJ8Mwp5//MjIbVNq1WSArp0iL3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=EXu6OAe+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FE26606A32D;
	Wed,  9 Dec 2026 05:44:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=EXu6OAe+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 097BD1F0092B;
	Wed,  9 Dec 2026 05:44:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795075;
	bh=rJpWeutuBHg8zEHIImY4/1jFHL2SfNF6TH804tDf+2Q=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=EXu6OAe+RYKgBskEAbUfRT7ym3yvT3TM5IHMAYS5LUymFXN5SWV2HwNLDBsJpa0bw
	 6GmsuNphx5VJcnSOWwl7Y5pcLr4nqvbkrxkbieHD5C/i1MVwUQMCaeh24zzQ9Xf/Ju
	 5O99TzUdJKfwjCR6rPtJrFZx7RWwGiTIqyhbDDkc=
Date: Tue, 08 Dec 2026 21:44:34 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,surenb@google.com,
	stable@vger.kernel.org,shuah@kernel.org,rppt@kernel.org,peterx@redhat.com,
	osalvador@suse.de,muchun.song@linux.dev,mhocko@suse.com,ljs@kernel.org,
	liam@infradead.org,david@kernel.org,azpijr@gmail.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261103102840.68903-2-azpijr@gmail.com>
References: <20261103102840.68903-2-azpijr@gmail.com>
Subject: [merged mm-stable] mm-userfaultfd-recheck-wp-registration-in-the-hugetlb-uffdio_copy-retry.patch removed from -mm tree
Message-Id: <20261209054435.097BD1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/userfaultfd: recheck WP registration in the hugetlb UFFDIO_COPY retry
has been removed from the -mm tree.  Its filename was
     mm-userfaultfd-recheck-wp-registration-in-the-hugetlb-uffdio_copy-retry.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: mm/userfaultfd: recheck WP registration in the hugetlb UFFDIO_COPY retry
Date: Tue, 03 Nov 2026 11:28:35 +0100

Patch series "mm/userfaultfd: recheck WP registration in the hugetlb
UFFDIO_COPY retry", v3.

The urgent fixes made hugetlb_fault() tolerate uffd bits left in VMAs
that are no longer registered for them, and asked for follow-ups that
remove the sources [1]. This is one: a hugetlb UFFDIO_COPY_MODE_WP copy
that has to fault in its source page doesn't recheck the WP registration
before retrying, so re-registering the range without WP in that window
leaves a uffd-wp PTE behind.

Patch 1 adds the missing check. Patch 2 adds a uffd-unit-tests case for
it, which fails on hugetlb without patch 1.

The other source 6/10 of [1] mentions, UFFDIO_COPY in MODE_WP racing
with UFFDIO_UNREGISTER [2], is closed by "mm/userfaultfd: write-lock the
VMA before waking waiters when unregistering" [3].


This patch (of 2):

mfill_atomic_hugetlb() drops its locks to copy the source page with page
faults enabled and then looks the VMA up again. The retry doesn't check
that the VMA is still registered for WP, so if the range is re-registered
without WP in that window, a UFFDIO_COPY_MODE_WP copy installs a uffd-wp
PTE in a VMA without VM_UFFD_WP.

Recheck VM_UFFD_WP for UFFDIO_COPY_MODE_WP copies after looking the VMA
up again, and fail with -EINVAL if it is gone.

Link: https://lore.kernel.org/20261103102840.68903-1-azpijr@gmail.com
Link: https://patch.msgid.link/20261103102840.68903-2-azpijr@gmail.com
Link: https://lore.kernel.org/20261015-urgent_fixes-v1-0-42796911043b@kernel.org [1]
Link: https://lore.kernel.org/20261015-urgent_fixes-v1-6-42796911043b@kernel.org [2]
Link: https://lore.kernel.org/20261031-fixes_core-v3-23-d6437171ecc3@kernel.org [3] (in linux-next)
Link: https://lore.kernel.org/sashiko-outbox-194303@kernel.org [4]
Fixes: 6041c6917903 ("mm/hugetlb: take care of UFFDIO_COPY_MODE_WP")
Signed-off-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Peter Xu <peterx@redhat.com>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: <stable@vger.kernel.org>

 mm/userfaultfd.c |    4 ++++
 1 file changed, 4 insertions(+)

--- a/mm/userfaultfd.c~mm-userfaultfd-recheck-wp-registration-in-the-hugetlb-uffdio_copy-retry
+++ a/mm/userfaultfd.c
@@ -814,6 +814,10 @@ retry:
 		if (vma_hpagesize != vma_kernel_pagesize(dst_vma))
 			goto out_unlock_vma;
 
+		/* The range may have been re-registered without WP meanwhile. */
+		if ((flags & MFILL_ATOMIC_WP) && !(dst_vma->vm_flags & VM_UFFD_WP))
+			goto out_unlock_vma;
+
 		/*
 		 * If memory mappings are changing because of non-cooperative
 		 * operation (e.g. mremap) running in parallel, bail out and
_

Patches currently in -mm which might be from azpijr@gmail.com are

documentation-userfaultfd-document-rwp-behavior-when-the-pte-is-dropped.patch
mm-mlock-make-a-zero-length-request-a-no-op-whatever-the-alignment.patch
mm-mlock-reject-ranges-that-cannot-be-represented.patch
selftests-mm-test-mlock-and-munlock-range-normalisation.patch

