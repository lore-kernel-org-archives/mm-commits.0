Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794925;
	b=NHXKql+bKXfdAITQQjvKxBXFZ9K8Oed5Vb1eBHCoHHstJmS+IM7OFY3GHcCCTFW+bnhJ
	 NChV+cBeG24luWPow8buMsYAUB87+JjhnooXibYcrAApI/EYylg2m8pmwIQR75nEmrlU1
	 xqedEbfKgc+Yuh2CjKOmLNVDyPUH2a/uY7CVdks0nHtZxVAWpsWhGHKDcJJoSCyAJnOk3
	 ZIW1xaN+zhedgGe7BpUztOaand+M0WOGHBpWbu2Vr+y3NDmNUwvXZ8PSzqIREcVCvxc3k
	 8a27G9SwNxc/y88+4TWrru5iT6DlJzf3B+KaxgzrtlxRcw5woSniLRNVmdhPO+fXjEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794925;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=ZeNQC3xrBlICFrF1bX2lEnT14Aty50CXugAyyUOrzDc=;
	b=juGxjT2xjK5PsZkivcFhFnJ09piq38N7fIo50YCI12RDgKZsTPwLKxVHQaQNX9pHqsgN
	 VyMr6o7RgVI3PDGLCGR1IcAfxPU7tR447FNCp3A5Tfv+6PMJCPtkDJDYI6TQdgZ11DTlw
	 BNep3KPk8/og2G0XqZASIWedqNHFXPylCdwTJ57u5IGKndLTysvmh+l4K/XeI9QvC3kYD
	 +0kxbkSEqO8SPeW4GtLQTo+QqmOyW+VvGXD55VCX12O/JQ4Ld2z8QmHRtWArcaS+bKmN+
	 cizkCdZsaEsMgwwFny6x2jEdJgZApeQieNAJJ/h6RSI/p+xPWIghQ4eoTG/z2Uk2z6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="uhN/e6uk";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84D02606A320
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:42:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=uhN/e6uk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 528851F0092B;
	Wed,  9 Dec 2026 05:42:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796794925;
	bh=ZeNQC3xrBlICFrF1bX2lEnT14Aty50CXugAyyUOrzDc=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=uhN/e6ukQe+Z3JuLhp733M8wgN4yndTmBCF9rZlUgokCS1srv1Zs7I8XYalkiEsI1
	 yW6fqSidbHTMIHuJf38dQfZ/wqyurlFJR8Xw0pob1dpWM/e96tW9MnSlFxBE533AWX
	 It0Rb+k26uMppf9f0xSk36SncQheAQmJd0TfGMck=
Date: Tue, 08 Dec 2026 21:42:04 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,surenb@google.com,
	sshegde@linux.ibm.com,skhan@linuxfoundation.org,rppt@kernel.org,
	ritesh.list@gmail.com,rdunlap@infradead.org,qi.zheng@linux.dev,
	pavrampu@linux.ibm.com,osalvador@suse.de,npiggin@gmail.com,
	mpe@ellerman.id.au,mhocko@suse.com,maddy@linux.ibm.com,ljs@kernel.org,
	liam@infradead.org,lance.yang@linux.dev,david@kernel.org,corbet@lwn.net,
	chleroy@kernel.org,muchun.song@linux.dev,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261019090830.1917657-3-songmuchun@bytedance.com>
References: <20261019090830.1917657-3-songmuchun@bytedance.com>
Subject: [merged mm-stable] powerpc-mm-map-shared-vmemmap-tail-pages-as-read-only.patch removed from -mm tree
Message-Id: <20261209054205.528851F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: powerpc/mm: map shared vmemmap tail pages as read-only
has been removed from the -mm tree.  Its filename was
     powerpc-mm-map-shared-vmemmap-tail-pages-as-read-only.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Muchun Song <muchun.song@linux.dev>
Subject: powerpc/mm: map shared vmemmap tail pages as read-only
Date: Mon, 19 Oct 2026 17:08:28 +0800

PowerPC radix uses an architecture-specific vmemmap population path for
shared tail mappings, so it does not inherit the read-only protection added
to the common path.

Protect these mappings as well so illegal writes fault instead of
corrupting metadata shared by multiple tail pages.

Link: https://patch.msgid.link/20261019090830.1917657-3-songmuchun@bytedance.com
Signed-off-by: Muchun Song <muchun.song@linux.dev>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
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
Cc: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Qi Zheng <qi.zheng@linux.dev>

 arch/powerpc/mm/book3s64/radix_pgtable.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/arch/powerpc/mm/book3s64/radix_pgtable.c~powerpc-mm-map-shared-vmemmap-tail-pages-as-read-only
+++ a/arch/powerpc/mm/book3s64/radix_pgtable.c
@@ -1059,6 +1059,9 @@ static pte_t * __meminit radix__vmemmap_
 
 		VM_BUG_ON(!PAGE_ALIGNED(addr));
 		entry = pfn_pte(__pa(p) >> PAGE_SHIFT, PAGE_KERNEL);
+		/* Map the shared tail page as read-only to catch illegal writes. */
+		if (reuse)
+			entry = pte_wrprotect(entry);
 		set_pte_at(&init_mm, addr, pte, entry);
 		asm volatile("ptesync": : :"memory");
 	}
_

Patches currently in -mm which might be from muchun.song@linux.dev are


