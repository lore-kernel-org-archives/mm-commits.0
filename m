Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794995;
	b=UzdevzHVAWgHcxXeZzE/UYlVp264++ttqFnBDdiC2FMVIhIj0pElOMD7qqzp8TA8f+ew
	 ZDMp3/8VVujmVajQqb8ttvQxgXx13gK/3GIKX1KUnJ858xljNDPYQUuUFW+iygvJ1wUj6
	 zTevlBNoDIOH5a9Sn6tgVdx7JDVpBo9ipPtx5qTo6OlOfMhQZPQ+eJRdFbz5sKP2Y1fAZ
	 dj6UEzxAXsGwmHzSQLoSMZff0ZYWJ3ebbe0TENDyYXNoS+tc0FMB7MtO/mqm4OpauHOug
	 CXCLQ1Q5XA7VZeBaHlt/zmyC/HIPXjV4rqJXS0oaaa70/MONVR9gNO5PbFohphbGeEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794995;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=ap9koyBAmVSUAZ+p4dyuTdp6Nr3gFcit6kRcL9jMTvw=;
	b=yWt9hI1h1tIwHqnCbePE2Hq0DUED29g6RQMmRwSXFrvnO1in8krTyI9NsihY6kVRbmvt
	 Xgg0Yn0HNBwZ9zxp9aQrKIIsft8AJJUdlyzz/g32SJDku8QXGxbmBkBPjMFcZMPrkIMM0
	 UFVe4PgwSc/3ZTrWpkppxvQzJO0yRcjaACbmbDxoaO9PFRuvwkfzPF3x5foSL4n2Bde/t
	 FOeC2YN5fZ5B9BC370V3JYOX8srUvXMO+tK7BaJHwmPNuTxVNroaf4Sl52WtMRWzcxfZh
	 YkgMgPYOjB/np33bFvo//unqvGpTVa5lILolvUrU3TWjwwTNGiPttQ178EMfHD1+84A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=KMy26h1r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CABFA606A33F
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:43:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=KMy26h1r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9059D1F00A04;
	Wed,  9 Dec 2026 05:43:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796794995;
	bh=ap9koyBAmVSUAZ+p4dyuTdp6Nr3gFcit6kRcL9jMTvw=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=KMy26h1rYm/zBJTs30y1hTcVWZM1vVq3szLJ98dAZ9CXzIleIRj4ijQxwjIczpVrP
	 JLe+UoDul2g3A7g//o+TPdo7EahkpZ37xtnuy6aF0yhfsefV9fUpH1KRZ2N5WZHrkc
	 rknNCNfwSm2iick3llIwUV/HPKc/PO9FGQFKGk04=
Date: Tue, 08 Dec 2026 21:43:15 -0800
To: mm-commits@vger.kernel.org,sjpark@amazon.de,sj@kernel.org,
	sieberf@amazon.com,shakeel.butt@linux.dev,ruanjinjie@huawei.com,
	manuelebnerli@mailbox.org,lienze@kylinos.cn,jm5905938@gmail.com,
	jaeyeon.lee.dev@gmail.com,foersleo@amazon.de,adrianhuang0701@gmail.com,
	sh@gentwo.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261102150757.93058-3-sj@kernel.org>
References: <20261102150757.93058-3-sj@kernel.org>
Subject: [merged mm-stable] mm-damon-ops-common-align-mmu-notifier-range-when-clearing-pte-young-bit.patch removed from -mm tree
Message-Id: <20261209054315.9059D1F00A04@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon/ops-common: align MMU notifier range when clearing PTE young bit
has been removed from the -mm tree.  Its filename was
     mm-damon-ops-common-align-mmu-notifier-range-when-clearing-pte-young-bit.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Shubhang Kaushik (Ampere)" <sh@gentwo.org>
Subject: mm/damon/ops-common: align MMU notifier range when clearing PTE young bit
Date: Mon, 02 Nov 2026 07:07:49 -0800

DAMON selects a byte-granular sampling address.  damon_ptep_mkold()
clears the young bit of the PTE covering that address, but passes the
unaligned range [addr, addr + PAGE_SIZE) to MMU notifiers.

For an unaligned address, that range extends into the following page.
KVM ages every guest page intersecting the notifier range, so it can age
a secondary mapping for the following page although DAMON cleared only
the sampled page's primary PTE.

Align the address before both the primary PTE operation and the
MMU notifier call so that they cover the same page.

Link: https://patch.msgid.link/20261102150757.93058-3-sj@kernel.org
Fixes: 3f49584b262c ("mm/damon: implement primitives for the virtual memory address spaces")
Signed-off-by: Shubhang Kaushik (Ampere) <sh@gentwo.org>
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Aveline Noir <jm5905938@gmail.com>
Tested-by: Aveline Noir <jm5905938@gmail.com>
Reviewed-by: SJ Park <sj@kernel.org>
Cc: Fernand Sieber <sieberf@amazon.com>
Cc: Leonard Foerster <foersleo@amazon.de>
Cc: SeongJae Park <sjpark@amazon.de>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Manuel Ebner <manuelebnerli@mailbox.org>
Cc: Enze Li <lienze@kylinos.cn>
Cc: Jaeyeon Lee <jaeyeon.lee.dev@gmail.com>
Cc: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: "Adrian Huang (Lenovo)" <adrianhuang0701@gmail.com>

 mm/damon/ops-common.c |    5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

--- a/mm/damon/ops-common.c~mm-damon-ops-common-align-mmu-notifier-range-when-clearing-pte-young-bit
+++ a/mm/damon/ops-common.c
@@ -64,6 +64,8 @@ void damon_ptep_mkold(pte_t *pte, struct
 	bool young = false;
 	unsigned long pfn;
 
+	addr = PAGE_ALIGN_DOWN(addr);
+
 	if (likely(pte_present(pteval)))
 		pfn = pte_pfn(pteval);
 	else
@@ -83,8 +85,7 @@ void damon_ptep_mkold(pte_t *pte, struct
 		 * Arch implementation of ptep_test_and_clear_young() may
 		 * require aligned @addr
 		 */
-		young |= ptep_test_and_clear_young(vma, PAGE_ALIGN_DOWN(addr),
-				pte);
+		young |= ptep_test_and_clear_young(vma, addr, pte);
 	young |= mmu_notifier_clear_young(vma->vm_mm, addr, addr + PAGE_SIZE);
 	if (young)
 		folio_set_young(folio);
_

Patches currently in -mm which might be from sh@gentwo.org are

mm-vmalloc-reject-overflowing-vm_map_ram-page-counts.patch
ipc-msg-fix-msg_qbytes-truncation-in-ipc_set.patch

