Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444870;
	b=J7M1dEDTwbYLFwa/XwHZhtROYoYECvyiJ6H/L+7eLw9UXs4CNXbY/Vrvu3Uf+2xDPgvk
	 hGS9HiXc2XsShDZzKhgkVj5JbSSjLEJMUB98NcPGHBg7Yer68lUIsvXtxSIw41OKdDdgi
	 5xj6rfGF/2wMfBgj38XPpIrRs71bGdm+4nP6HkOkhkM5XE6v/9Wutgqopa8DvlzpxPa6d
	 OxuPJ4VbH78NHFgoHCADlmqNh4Jg/9SW1FN4SiaCW+qUKWZmcfzxQSXJp6mS55d+TvoDw
	 gxcixya/K9h5zea5W9yoXmP05WiwNt1bKaRoMSgqWZd//T4Ul/P+BBVvSJ1PmLAmmbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444870;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=/JgWMgSnWa2J2bskD0aY1i5rN3R2uP3V0pPnk6c944Q=;
	b=pWUH85L6cdORYc5xz+AQlzDkvMngLWGV3UEkdRTVTyI2gZteZ94TitAXZQR1HmDStRr1
	 pELhDSt3zXi7hMNycSXXpkW3rnJxNRU3DSO3ME6zYm+TKQjpbw3fRq6bn25Q5Jl+tvYEE
	 eFLSFf7jogv7i1F+18kVc4GcbjXg7WofibmhTMXH4j7/++U5uej3SSF8XTjxXXaPOZ4Aa
	 4s3fmwcvdB47cOdkvgDHDnNKJF4jSPFQd1rC+GHWos271cW/fmCaFclKHuHtaf+DtvixF
	 Qa0RQ/V1JsY1V3ocHOYAihSpFTPIMlpegW0JRH41Sl1ZbSnCJ4NDjqoei+qfdsUJURg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=utFELxxS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E3FF606A333
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 18:14:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=utFELxxS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4527D1F00936;
	Wed, 16 Dec 2026 18:14:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797444870;
	bh=/JgWMgSnWa2J2bskD0aY1i5rN3R2uP3V0pPnk6c944Q=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=utFELxxSutrI+hOO5+L2Hin0n6DNd15HuVB90M+dr61NddosZPOtzbJnIMzz0u8pg
	 G3uP8uWAivM6vt+vqF6PxagnNxrApeey8wC94GJOXbWJQNqvuCQI6TQJpoZFQHZx6I
	 G7UpTQ+AYfIXwxoI8K19sQ7Hk8herrVXNaN4nfU0=
Date: Wed, 16 Dec 2026 10:14:29 -0800
To: mm-commits@vger.kernel.org,willy@infradead.org,vbabka@kernel.org,
	surenb@google.com,skhan@linuxfoundation.org,sj@kernel.org,
	shakeel.butt@linux.dev,rppt@kernel.org,rdunlap@infradead.org,
	pfalcato@suse.de,mhocko@suse.com,mason@kernel.org,liam@infradead.org,
	josef@toxicpanda.com,jglisse@redhat.com,jannh@google.com,hughd@google.com,
	felix.kuehling@amd.com,david@kernel.org,corbet@lwn.net,apopple@nvidia.com,
	alex.sierra@amd.com,ljs@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261215-some-more-ai-fixes-v1-3-e6449ef993cc@kernel.org>
References: <20261215-some-more-ai-fixes-v1-3-e6449ef993cc@kernel.org>
Subject: [to-be-updated] mm-madvise-dont-hold-zapped-pages-over-a-uffd-wait.patch removed from -mm tree
Message-Id: <20261216181430.4527D1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/madvise: don't hold zapped pages over a uffd wait
has been removed from the -mm tree.  Its filename was
     mm-madvise-dont-hold-zapped-pages-over-a-uffd-wait.patch

This patch was dropped because an updated version will be issued

------------------------------------------------------
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Subject: mm/madvise: don't hold zapped pages over a uffd wait
Date: Tue, 15 Dec 2026 15:47:37 +0000

madvise() opens one mmu_gather for the whole call, so pages zapped from
earlier VMAs can still be batched in it when MADV_DONTNEED or MADV_FREE
reaches a VMA whose userfaultfd has UFFD_FEATURE_EVENT_REMOVE set.

userfaultfd_remove() then drops the mmap lock and sleeps until the
monitor reads the event, and until then those pages are not freed.

Flush the gather before calling userfaultfd_remove() on a uffd-armed VMA.

Link: https://patch.msgid.link/20261215-some-more-ai-fixes-v1-3-e6449ef993cc@kernel.org
Fixes: 43c4cfde7e37 ("mm/madvise: batch tlb flushes for MADV_DONTNEED[_LOCKED]")
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Chris Mason <mason@kernel.org>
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

 mm/madvise.c |    4 ++++
 1 file changed, 4 insertions(+)

--- a/mm/madvise.c~mm-madvise-dont-hold-zapped-pages-over-a-uffd-wait
+++ a/mm/madvise.c
@@ -967,6 +967,10 @@ static long madvise_dontneed_free(struct
 	if (range->start == range->end)
 		return 0;
 
+	/* Don't hold on to zapped pages while waiting on the uffd monitor. */
+	if (userfaultfd_armed(madv_behavior->vma))
+		tlb_flush_mmu(madv_behavior->tlb);
+
 	if (!userfaultfd_remove(madv_behavior->vma, range->start, range->end)) {
 		struct vm_area_struct *vma;
 
_

Patches currently in -mm which might be from ljs@kernel.org are

mm-mincore-use-correct-swap-entry-for-large-swapped-out-shmem-folios.patch

