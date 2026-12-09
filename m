Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794924;
	b=muQ52Drdsb8fLukM61MmR6SRNGqNE0ETuaGl1NT4zaIXvNRwWV/ba9GJNiUXFSN8DPq6
	 LJKaq+uy68HejbMzRHRkFT1G4SUDzwz61+tUUkilsuW3ViV/omJM1cOJpNdZ/7CJ5BhD8
	 HOYyTnCo271ORg5v4RwNl2LZQsN2APXS5MogKyjB58E1u65p1Vv4sRerWpqrxVfDLHA0I
	 daXozmHETjzd1nRl8PLcL6/j2RZl2iDKR1lMwTC81qWkfve2rehHK3ONE8JkrO+Sg9gTt
	 lOorZD3DHcsW44V4jBhnQSxHjWGjhITuRRFMs6fJBy8X+FckOhL/WprLKHYexXH5HSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794924;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=9x3OzLAgUVjngQ45O44ENre90PeXsfH1L90PEWsqtBE=;
	b=Ku34BgHo8Yg+cet3XSvsLYOlDXBzBOr9tV/qhT4z24a5gnjr0HXudG3Ntcu4Hx29Jdgg
	 D2eKsi5bX3OKXCHe/x0GBsh2BUbCfi7BsF1/HqVS4WpCjhuxYYlHpoZIU1k2KWJNO37eJ
	 RFJ7FiJvFGTRKG4FvdPQy8z1jzSV8rWi2T+kvOL/W40dumd6C6/E+mKiePyn3JIikLy/l
	 7vbY5T2eJUA2RzZjXyWFg625yuaopoVuTp6FjPzRq+ad5aSwxhsB0UZVKcZtCEjC0ujPC
	 uDE/4g8cikZhNn2R4RSog1wiAsoA2K5I/eFPeRfYmi5oD451eNPt8Z4tGho/MxWDpyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=1axjxuiK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 415C4606A320
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:42:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=1axjxuiK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BD561F00936;
	Wed,  9 Dec 2026 05:42:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796794924;
	bh=9x3OzLAgUVjngQ45O44ENre90PeXsfH1L90PEWsqtBE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=1axjxuiKCB6oV3vykJhaj4O1XHpej7OnlylMpjqfJKJsc6axfuDTkDSIZAYg+AK0G
	 Lc3By6HnsZXvG9rmu1dCSdsCNzjY4EOZMG11cHvN3kp72vf7JlY/1Q+5fV0MoCQlw2
	 3884LMDnGGDmK0cb/qIrW1+3+Mvcq4gbRIC7kQxs=
Date: Tue, 08 Dec 2026 21:42:03 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,surenb@google.com,
	sshegde@linux.ibm.com,skhan@linuxfoundation.org,rppt@kernel.org,
	ritesh.list@gmail.com,rdunlap@infradead.org,qi.zheng@linux.dev,
	pavrampu@linux.ibm.com,osalvador@suse.de,npiggin@gmail.com,
	mpe@ellerman.id.au,mhocko@suse.com,maddy@linux.ibm.com,ljs@kernel.org,
	liam@infradead.org,lance.yang@linux.dev,david@kernel.org,corbet@lwn.net,
	chleroy@kernel.org,muchun.song@linux.dev,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261019090830.1917657-2-songmuchun@bytedance.com>
References: <20261019090830.1917657-2-songmuchun@bytedance.com>
Subject: [merged mm-stable] mm-sparse-vmemmap-map-shared-vmemmap-tail-pages-as-read-only.patch removed from -mm tree
Message-Id: <20261209054204.0BD561F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/sparse-vmemmap: map shared vmemmap tail pages as read-only
has been removed from the -mm tree.  Its filename was
     mm-sparse-vmemmap-map-shared-vmemmap-tail-pages-as-read-only.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Muchun Song <muchun.song@linux.dev>
Subject: mm/sparse-vmemmap: map shared vmemmap tail pages as read-only
Date: Mon, 19 Oct 2026 17:08:27 +0800

Patch series "mm: Enforce read-only shared vmemmap tail mappings", v1.

This series is split out from the earlier, larger series "mm: Generalize
HVO for HugeTLB and device DAX" [1]. While the parent series generalizes
vmemmap optimization across HugeTLB and device DAX, this subset addresses
a single, self-contained step: mapping shared vmemmap tail pages read-only
at population time.

After the previous HugeTLB and device DAX conversions, both can install
optimized shared-tail mappings during vmemmap population. These mappings
should be read-only because each shared tail vmemmap page backs metadata
for many tail pages. HugeTLB applies this protection in a later,
subsystem-specific pass, but device DAX currently lacks it.

This series moves the protection into the generic sparse-vmemmap and
powerpc radix population paths. This protects device DAX mappings and
makes the HugeTLB-specific vmemmap_wrprotect_hvo() pass redundant. With
that pass gone, the bootmem-only optimization wrapper has no distinct
work and is removed as well.

This is intended to be the fifth smaller step toward the broader HVO
generalization. The remaining HVO naming and enablement consolidation is
left for follow-up series.


This patch (of 4):

Both early HugeTLB HVO and device DAX use the common vmemmap population
path for shared tail mappings. Map these pages read-only so that illegal
writes fault instead of corrupting metadata shared by multiple tail
pages.

For early HugeTLB, this moves existing write protection into initial
population without changing the final mapping. Device DAX gains the same
protection.

Link: https://lore.kernel.org/all/20260513130542.35604-1-songmuchun@bytedance.com/ [1]
Link: https://lore.kernel.org/20261019090830.1917657-1-songmuchun@bytedance.com
Link: https://patch.msgid.link/20261019090830.1917657-2-songmuchun@bytedance.com
Signed-off-by: Muchun Song <muchun.song@linux.dev>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Tested-by: Pavithra Prakash <pavrampu@linux.ibm.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>
Cc: Nicholas Piggin <npiggin@gmail.com>
Cc: Christophe Leroy <chleroy@kernel.org>
Cc: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
Cc: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Qi Zheng <qi.zheng@linux.dev>

 Documentation/mm/vmemmap_dedup.rst |    3 +--
 mm/sparse-vmemmap.c                |    3 +++
 2 files changed, 4 insertions(+), 2 deletions(-)

--- a/Documentation/mm/vmemmap_dedup.rst~mm-sparse-vmemmap-map-shared-vmemmap-tail-pages-as-read-only
+++ a/Documentation/mm/vmemmap_dedup.rst
@@ -204,5 +204,4 @@ There's no remapping of vmemmap given th
 System RAM ranges initialized at boot. Thus the tail page deduplication
 happens at a later stage when we populate the sections.
 
-Deduplicated tail pages are not mapped read-only. The mapping layout is the same
-as HugeTLB.
+The mapping layout is the same as HugeTLB.
--- a/mm/sparse-vmemmap.c~mm-sparse-vmemmap-map-shared-vmemmap-tail-pages-as-read-only
+++ a/mm/sparse-vmemmap.c
@@ -295,6 +295,9 @@ static pte_t * __meminit vmemmap_pte_pop
 			return NULL;
 
 		entry = pfn_pte(PHYS_PFN(__pa(p)), PAGE_KERNEL);
+		/* Map the shared tail page as read-only to catch illegal writes. */
+		if (vmemmap_optimizable_pfn(pfn))
+			entry = pte_wrprotect(entry);
 		set_pte_at(&init_mm, addr, pte, entry);
 	} else if (WARN_ON_ONCE(vmemmap_optimizable_pfn(pfn)))
 		return NULL;
_

Patches currently in -mm which might be from muchun.song@linux.dev are


