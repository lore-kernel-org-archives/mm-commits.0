Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794972;
	b=43HEiDJkDlGhEcvaHbFpQ7TTtrxTliXDfLqbEIi29gEokU0CWEdygLZVdw1lUagozWmB
	 AvCLT0Sh8A57/xHSIErtP1t14W1/58ZTAy5Vkq4B0uVYrQbtGwhv8zKKHC4gT6spc3fjP
	 Rv93555C2+eHSKBmSPvzIVJBiYri3lV1a1OqZVMh5R8YtY5oweZk1Vxu24JAHrGcolu0m
	 wUbEbq+6BiPTexVOs6WFjVL41JcXp932Msk1Qc6aHepOfwUAbp4EMnlhLWoYftXeZDYvf
	 bo4F8Iz2U4LHWIdD5jrph8tG48102cw9MdhB2crij8n6srnxQeu6GyPnzYCXpRv2/uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794972;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Tu4sgG4dfdvbmtwZ4jW119ob/cEUMkFQxlcPrJ6zWRQ=;
	b=obec//eBmpnbHB57NujD7RqtVv97H7FPEaAwE5575kHSDCga1DVipIvcmVyA0QEloeCw
	 WuDcJssnAe2Jel0BGv/GZ1Es+P58tJYfgpTYtzo3N7vqqLKexZ2AvdD6fCrDPcmsTHxc8
	 s4e5xrrnIZk1NfHlU63zJ9kbglJ1MuZfpa4EMw+8wXJrFDUDDQen9fljndcsXVwvbBK04
	 f0v93tsp9+kqqsWkG2mjtLTf9ORHHl2Ylsg9X0xqc+Fimf3EO6xOCGUdu++b3/5zPrqVj
	 F3dfSx0YS1GDE72S3190owMWtgErFaAUR6qN2cZYKaaaxF2b/dNcqoGg49SZ/owuDhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=EJhOlQYa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4982A606A32D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:42:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=EJhOlQYa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 150781F00936;
	Wed,  9 Dec 2026 05:42:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796794972;
	bh=Tu4sgG4dfdvbmtwZ4jW119ob/cEUMkFQxlcPrJ6zWRQ=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=EJhOlQYaVSY/9Z3S0u5SQKfVLGuiVR4nfUszj0Hj6RfJYalhxdScQVFmRqjK5m0xa
	 6ukiLE977V2tmEYnYHvlH8jByEBjCGaEVQwuXuMJWdq7ZDyCQW9WHJnBI/g4afhqmk
	 6k0eyW0HqOai5BE6VDTdgUSpluHdvqZsSmSRhZlk=
Date: Tue, 08 Dec 2026 21:42:51 -0800
To: mm-commits@vger.kernel.org,sj@kernel.org,osalvador@suse.de,
	muchun.song@linux.dev,enze.li@gmx.com,david@kernel.org,lienze@kylinos.cn,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261005142040.675204-1-lienze@kylinos.cn>
References: <20261005142040.675204-1-lienze@kylinos.cn>
Subject: [merged mm-stable] mm-hugetlb_cma-remove-two-unused-include-files.patch removed from -mm tree
Message-Id: <20261209054252.150781F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/hugetlb_cma: remove two unused include files
has been removed from the -mm tree.  Its filename was
     mm-hugetlb_cma-remove-two-unused-include-files.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Enze Li <lienze@kylinos.cn>
Subject: mm/hugetlb_cma: remove two unused include files
Date: Mon, 05 Oct 2026 22:20:40 +0800

hugetlb_cma.c includes <linux/mm_inline.h> and <asm/setup.h> but never
uses anything from them, so they can be dropped.

Found with clang-tidy (misc-include-cleaner).  This holds regardless of
config: the file's only #ifdef is CONFIG_NUMA, and it only touches
memblock helpers, so removing these is safe on all arches.

Link: https://patch.msgid.link/20261005142040.675204-1-lienze@kylinos.cn
Signed-off-by: Enze Li <lienze@kylinos.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: SJ Park <sj@kernel.org>
Acked-by: Muchun Song <muchun.song@linux.dev>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: David Hildenbrand <david@kernel.org>
Cc: Enze Li <enze.li@gmx.com>

 mm/hugetlb_cma.c |    2 --
 1 file changed, 2 deletions(-)

--- a/mm/hugetlb_cma.c~mm-hugetlb_cma-remove-two-unused-include-files
+++ a/mm/hugetlb_cma.c
@@ -4,10 +4,8 @@
 #include <linux/cma.h>
 #include <linux/compiler.h>
 #include <linux/cpuset.h>
-#include <linux/mm_inline.h>
 
 #include <asm/page.h>
-#include <asm/setup.h>
 
 #include <linux/hugetlb.h>
 #include <linux/memblock.h>
_

Patches currently in -mm which might be from lienze@kylinos.cn are

docs-mm-damon-design-replace-same-to-with-same-as.patch
selftests-damon-sysfs_memcg_path_leak-use-common-check_dependencies.patch
mm-hugetlb-use-account_new_hugetlb_folio-in-add_hugetlb_folio.patch

