Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444871;
	b=fgo7omBkErDWliMgVe9FWKUojEbsJo/RFDUScA6E6JF5APXI8GgtDWXw0KhVCc0hec+B
	 nQ2oQOzmaSwaBn4FurgpDDms9Il7CO3I3MYnp4Or/w+UD2JiQFy9AeSU36ksenGaj/g41
	 ASaAQ5Pv13JPeix7rEBOBVqJLpgefxR/TKlfgkgwCRg5P7qF+Sf5DXtYRii0FnAS+qMBx
	 kPZziFj5rYg8ES4x2HY0o80ItyBaPvsCb1WDtrtBCYrewaHFeqeuRPzBxVIoQtFI0Y9Tj
	 SVJw3YBvVn/laDx1Wb55ehxaBEfe572tNdgcNR7JwNo15u7SBcioyIKZaoqLb7T4nzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444871;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=mppyhh5A505Aix/TvSmcwuVNjCSTv1k7Loq3gTyuFug=;
	b=XEuVra/z0vOpYbihZBvNWzbDUuZZLZY6w8v3gA9SBMh98s4ZuTWameDxT92v+OX9zRsS
	 a3BoA1F2haYAlMaRsTiyjxRNk9KS9CWnXgfjGfo7N7mBrrYa/4Kbf0DbNp0CKYFqjLyoH
	 CV8XhFgIU7EI+JmD8ssaBY50cW0jffrv7L1MmJiKycst2C8yXLo4HPNgFCGhMzcmRWwBG
	 JcLzPi2tBZd4L+KQJ7LLpEAP2jJ1dMBfifLERJiI+P6rnb4R9VmqNOzD4NMQZqgWteyvY
	 DBUF6as8r/UR67oOvMReURX7BHzXEZ/LRkwSnceb7ZWp8FN/zljkzr21eO/9fy68hcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=nQzPJg9f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4157606A320
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 18:14:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=nQzPJg9f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8365C1F00936;
	Wed, 16 Dec 2026 18:14:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797444871;
	bh=mppyhh5A505Aix/TvSmcwuVNjCSTv1k7Loq3gTyuFug=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=nQzPJg9fFI3EaGqnhsEy57OtifqdcUOhR/QxO26gxfxOJLbPRNy4ri2E/MVtb4Irq
	 ONgCCZghbLHNoqvpqinXvadOA+TU3BUKOh3Ig0fTmlZrGfSKypwVhcqHyX9hAau/3h
	 zkDPmaHmdRVXlc0yI4MLgO97vNZgzpfS85VfNZmk=
Date: Wed, 16 Dec 2026 10:14:31 -0800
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
Subject: [to-be-updated] mm-madvise-stop-madv_guard_install-on-a-fatal-signal.patch removed from -mm tree
Message-Id: <20261216181431.8365C1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/madvise: stop MADV_GUARD_INSTALL on a fatal signal
has been removed from the -mm tree.  Its filename was
     mm-madvise-stop-madv_guard_install-on-a-fatal-signal.patch

This patch was dropped because an updated version will be issued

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

mm-mglru-fix-a-potential-memory-leak-in-reset_bloom_filter.patch

