Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795098;
	b=0TeSPT7n+Ff2p2Qkb94uNpBlbVVfo0TqjdU/Wtt/lwEzT5iGSICWO75rCF+mUi/DLFJv
	 JFa3jsDaLPVWheCX528g/nQaTBJYxQH1+/oKgYI8gxc1CL4DAISG+wNbTpfcwkVkYKnF/
	 5KpJie9TNKn/2CfvoCfhhCfXmLwb+zPLco1zmECw3nlMaH2bJUbY3sYfkksSRSPfivryG
	 BlG9X+IhlR9Nttyp/z6/GppQG3sgQLMekNCKSjjcDjewGEFrezQ+m+xRiiFD6PZqb60sP
	 YgnHK9GljqlrsTs8y2+9eQi4j7vGIh8Vjzk1MDY/aYElJ9Hc0Gzth7YAK8nIXfSSpew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795098;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=4eFOK5STiiM8yWF+EQPSN/5/mynYwlAaIvZgiNi7Ps4=;
	b=0EKhnV/8+JH/i3t2jRVbC2ZoiXmq4H2vXnkP7eNMRGimCY280KqL9wSmlrVaW+I4SFnm
	 Rzd0MGfjfu5kaIqSk3K0ArCffaiGLOgRmugSpZey6e56+GXbNemIo1wy974xnoCAsbcK8
	 WtDX5rQrJeAmf1x9tLymIB6tDFbbQ7sqCg4Ig7pyBp79KqyB+jbBE8/jBppSensHmRKrf
	 ivrvV3WoaTtmswpCPEn4cRUc9Awy7jYpu6QM4sttdin1Pf1qpMAHu9/1GYnRyyqnTrhFW
	 B4D5gKj6uU+OPv54nElxYpCTbA/3zSd7HakdhowbOj4D2Nqckbc+kWJFiefuhH6T12Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=CG980HUc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B764606A330
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:44:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=CG980HUc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6560C1F0092B;
	Wed,  9 Dec 2026 05:44:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795098;
	bh=4eFOK5STiiM8yWF+EQPSN/5/mynYwlAaIvZgiNi7Ps4=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=CG980HUcHhNVXVQEKfW5nR7ovA27ql0owonTBsW8ikA8GFV6tY8KX6qXZ9k986u54
	 tQEJ9qS8cfvGJIr9YPYRPE0Mx64ZNclc+zPFk4tUSgXULNhqMeZwNxygvF61iLGL03
	 Orboz6jIWKitmVPNd5XJ5bnrqIJgmUdUMvyqrvSo=
Date: Tue, 08 Dec 2026 21:44:58 -0800
To: mm-commits@vger.kernel.org,sshegde@linux.ibm.com,songmuchun@bytedance.com,
	rppt@kernel.org,ritesh.list@gmail.com,qi.zheng@linux.dev,osalvador@suse.de,
	npiggin@gmail.com,mpe@ellerman.id.au,maddy@linux.ibm.com,
	lance.yang@linux.dev,kernel@xen0n.name,david@kernel.org,chleroy@kernel.org,
	chenhuacai@kernel.org,muchun.song@linux.dev,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261107043122.25650-4-songmuchun@bytedance.com>
References: <20261107043122.25650-4-songmuchun@bytedance.com>
Subject: [merged mm-stable] loongarch-mm-disable-device-dax-vmemmap-optimization.patch removed from -mm tree
Message-Id: <20261209054458.6560C1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: loongarch/mm: disable device DAX vmemmap optimization
has been removed from the -mm tree.  Its filename was
     loongarch-mm-disable-device-dax-vmemmap-optimization.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Muchun Song <muchun.song@linux.dev>
Subject: loongarch/mm: disable device DAX vmemmap optimization
Date: Sat, 07 Nov 2026 12:31:20 +0800

LoongArch selects ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP but not
ARCH_WANT_OPTIMIZE_DAX_VMEMMAP. Its vmemmap_free() implementation is also
empty, so it cannot tear down optimized Device DAX mappings.

A later change removes the generic Device DAX architecture gate and lets
vmemmap_populate() decide whether a section can use optimization. Clear the
section compound order in the LoongArch path so Device DAX keeps using
unoptimized mappings.

This does not affect HugeTLB HVO: LoongArch does not support gigantic
pages, so HugeTLB does not use section-based vmemmap optimization there.

Link: https://patch.msgid.link/20261107043122.25650-4-songmuchun@bytedance.com
Signed-off-by: Muchun Song <muchun.song@linux.dev>
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Cc: David Hildenbrand <david@kernel.org>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Michael Ellerman <mpe@ellerman.id.au>
Cc: Nicholas Piggin <npiggin@gmail.com>
Cc: Christophe Leroy <chleroy@kernel.org>
Cc: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
Cc: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Huacai Chen <chenhuacai@kernel.org>
Cc: WANG Xuerui <kernel@xen0n.name>

 arch/loongarch/mm/init.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/arch/loongarch/mm/init.c~loongarch-mm-disable-device-dax-vmemmap-optimization
+++ a/arch/loongarch/mm/init.c
@@ -15,6 +15,7 @@
 #include <linux/memblock.h>
 #include <linux/memremap.h>
 #include <linux/mm.h>
+#include <linux/vmemmap-optimization.h>
 #include <linux/mman.h>
 #include <linux/highmem.h>
 #include <linux/swap.h>
@@ -143,6 +144,7 @@ void __meminit vmemmap_set_pmd(pmd_t *pm
 int __meminit vmemmap_populate(unsigned long start, unsigned long end,
 			       int node, struct vmem_altmap *altmap)
 {
+	section_vmemmap_optimization_disable(start, end);
 #if CONFIG_PGTABLE_LEVELS == 2
 	return vmemmap_populate_basepages(start, end, node, NULL);
 #else
_

Patches currently in -mm which might be from muchun.song@linux.dev are


