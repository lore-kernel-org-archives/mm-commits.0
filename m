Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444869;
	b=WSn3UR+GezRV4Mc4IeMsMFFzhcZGPuUDPJFUFacwSlyMWM+L2ie502izx7J5P8AtUSgf
	 5DApVC8T2Q5yjgijLPNZESSRAzUgVokHIBijRtOU4EAuBypMZENw99cRnWuxU7wOPyR/c
	 Fni5Tf+YiyfvHO8FaO+kN7lC2SMsgUdDTRxrR5RVlksVzBW6vsQsRimSCx7jXmsIDYas3
	 O5Hfnvrfj2HhLeqdkAxXk9XbwdeEIvQc+3qToqX291x9CkhDLC8ukQ56LZy1sYI99y5nc
	 QqpQeamrAuhWKBQ7Mykn0JvsUUfh4+UwwDbqjVfa3zJOQ7j+rMBNcO3lvKb5oP+SgDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444869;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=h4aloqeTqe36t9Mc9ADutb5COFaWXyU56mgX2MiCzis=;
	b=Ws59CGfKiUpzFUr+UaYPE3A3BuDtDe1S7wMnYuHYDqkP3+eqPAEphNalhfzt9A8652qk
	 zgghqfQCitdreBMSxYWT+8vy/B4efN4pKgNlrsevCPHR11zwnVtmIoV2xg+fX0oxc7obW
	 Z0P/gj1jEK5ERuzkMADtJZKdiSczCgAmpTRSfyEjZK/G0Zg5VGtIx7ScKiTUFOe3VtFwo
	 W5VW18jJXhAFp3TgnZhClf8Mt+53one6nHdnenZboXi2Qv9ZwgvDp21QixXtfDFrMzYnn
	 2mlgegj6Hw8uD1TdZtWJXZVgyxzsU3DKpVBfAfyrVJeMWMnKkzPyC9fJgFnQP0wo/ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=YMRiGRCZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57A35606A33D
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 18:14:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=YMRiGRCZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B3711F00936;
	Wed, 16 Dec 2026 18:14:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797444869;
	bh=h4aloqeTqe36t9Mc9ADutb5COFaWXyU56mgX2MiCzis=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=YMRiGRCZgrJ59W/nlJVhRWHnHLuiADgnMIhmXMJjqJSaBmqtXhOrU/1Kmqh3Bv5+E
	 eqIQ8IBhxZdKm6G9tPefW8ku0WAfbHLw8cnJdEq968lKv58eUKdtZ0Rrq7D2azFUpk
	 H3Yqna38Fklq31OW+pi5RmlUjqoWWkep2IddHjyI=
Date: Wed, 16 Dec 2026 10:14:28 -0800
To: mm-commits@vger.kernel.org,willy@infradead.org,vbabka@kernel.org,
	surenb@google.com,skhan@linuxfoundation.org,sj@kernel.org,
	shakeel.butt@linux.dev,rppt@kernel.org,rdunlap@infradead.org,
	pfalcato@suse.de,mhocko@suse.com,ljs@kernel.org,liam@infradead.org,
	josef@toxicpanda.com,jglisse@redhat.com,jannh@google.com,hughd@google.com,
	felix.kuehling@amd.com,david@kernel.org,corbet@lwn.net,apopple@nvidia.com,
	alex.sierra@amd.com,mason@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261215-some-more-ai-fixes-v1-2-e6449ef993cc@kernel.org>
References: <20261215-some-more-ai-fixes-v1-2-e6449ef993cc@kernel.org>
Subject: [to-be-updated] mm-mlock-dont-mlock-zone_device-folios.patch removed from -mm tree
Message-Id: <20261216181429.0B3711F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/mlock: don't mlock ZONE_DEVICE folios
has been removed from the -mm tree.  Its filename was
     mm-mlock-dont-mlock-zone_device-folios.patch

This patch was dropped because an updated version will be issued

------------------------------------------------------
From: Chris Mason <mason@kernel.org>
Subject: mm/mlock: don't mlock ZONE_DEVICE folios
Date: Tue, 15 Dec 2026 15:47:36 +0000

mlock_pte_range() skips device-private entries and ZONE_DEVICE folios
for both mlock() and munlock(), but mlock_vma_folio() only checks
VMA_LOCKED_BIT.

So when a folio in an mlocked VMA is migrated to device memory,
remove_migration_pte() mlocks the device folio via rmap and nothing ever
munlocks it, leaving NR_MLOCK too high.

Fix this by skipping ZONE_DEVICE folios in mlock_vma_folio() too.

[ljs@kernel.org: drop documentation change, trim commit message]
Link: https://patch.msgid.link/20261215-some-more-ai-fixes-v1-2-e6449ef993cc@kernel.org
Fixes: a5430dda8a3a ("mm/migrate: support un-addressable ZONE_DEVICE page in migration")
Fixes: 3218f8712d6b ("mm: handling Non-LRU pages returned by vm_normal_pages")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: Alistair Popple <apopple@nvidia.com>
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
Cc: SJ Park <sj@kernel.org>
Cc: Josef Bacik <josef@toxicpanda.com>

 mm/internal.h |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/mm/internal.h~mm-mlock-dont-mlock-zone_device-folios
+++ a/mm/internal.h
@@ -1019,7 +1019,8 @@ void mlock_folio(struct folio *folio);
 static inline void mlock_vma_folio(struct folio *folio,
 				struct vm_area_struct *vma)
 {
-	if (vma_test(vma, VMA_LOCKED_BIT))
+	/* As with mlock_pte_range(), ZONE_DEVICE folios are never mlocked. */
+	if (vma_test(vma, VMA_LOCKED_BIT) && !folio_is_zone_device(folio))
 		mlock_folio(folio);
 }
 
_

Patches currently in -mm which might be from mason@kernel.org are

mm-mglru-fix-a-potential-memory-leak-in-reset_bloom_filter.patch
mm-madvise-stop-madv_guard_install-on-a-fatal-signal.patch

