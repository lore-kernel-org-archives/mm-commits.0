Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794997;
	b=mwmzRxqWYbGJUPfczACrtE/aO3tAT+CjrSvnLwcfjIWbd2A4exXjyzJ1IzdZ2ieqd719
	 FC0BLpYO7zPJ+bOjdiSHFlPu2a3FydnUfReg9TpoiXwVyIFm3DbCoLeyDaVzkauwMzAhn
	 KJtiKGCXP4gC9l9vNzgWIlW/hcCBBXA0PiO3q2bBWO06DEWG17tXTwMpxhv65BZeJ7Eaq
	 iJ7G/nftsFR/MjnEHBi+0ZGUA5nNe7x+VM6ki+KE5ODBuOaefoqi8pR2zExcckllAJJO8
	 tvd84inaALv5A2FUlf22v+kARbdVpKFylLq1r6cCHxm08K2Tn7IUiilRlHCD9F69H0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794997;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=XYC3xOGjIl82njrzcrZyvZ8KU3jJbG0LWMGnecKdpbg=;
	b=X5HJqHuqHeBAiZRKjNycpDLOFeqTTiP1VO1PEPWa714YSI+aiOEZRYLFCZJGDq0iwXPj
	 9ER2NwQVyTXDbequKLSfEK9Bz3Z/PWyF+MJjrM9GfXduruNvEuJy1Qqkxla5YMxrUlHRh
	 Z5Tx5E82yS18ltV0O9wPJeSYcR/2EiDyPheQ++n4YZBYB3fH7cHzbGieuBQwgQ9P1GUI1
	 rJliYAAy66qm/xGuksm/U8xY1yLG0Y2/eZR4xlJpXMEmSGZL+ErCjQJhx5npm7gQcrARg
	 QVlZrV1X506dL+CRiIVWylynrF99gtnRQpcSV0Th9vvTq5qwk74lKgzompg4FpxP1uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ILBwPfN5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ACE0606A32D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:43:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ILBwPfN5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7E231F0092B;
	Wed,  9 Dec 2026 05:43:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796794997;
	bh=XYC3xOGjIl82njrzcrZyvZ8KU3jJbG0LWMGnecKdpbg=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=ILBwPfN5O16IqQko60ezdiPeZX4Y0xz2udWNGWINWaYkTZYwA4lQtjcdWpgIOwWX8
	 +IykJPYYQyBYk22tLE6YYKmjSgFNNGjce+/CwMq64r8OvQ7VxRGF57wbchYaNArKjo
	 TrZixgnKDO/sQ9eAI5SwccbJP3YCd+un6CFWTviU=
Date: Tue, 08 Dec 2026 21:43:16 -0800
To: mm-commits@vger.kernel.org,sjpark@amazon.de,sj@kernel.org,
	sieberf@amazon.com,sh@gentwo.org,shakeel.butt@linux.dev,
	ruanjinjie@huawei.com,manuelebnerli@mailbox.org,lienze@kylinos.cn,
	jaeyeon.lee.dev@gmail.com,foersleo@amazon.de,adrianhuang0701@gmail.com,
	jm5905938@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261102150757.93058-4-sj@kernel.org>
References: <20261102150757.93058-4-sj@kernel.org>
Subject: [merged mm-stable] mm-damon-ops-common-align-mmu-notifier-range-when-clearing-pmd-young-bit.patch removed from -mm tree
Message-Id: <20261209054316.D7E231F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon/ops-common: align MMU notifier range when clearing PMD young bit
has been removed from the -mm tree.  Its filename was
     mm-damon-ops-common-align-mmu-notifier-range-when-clearing-pmd-young-bit.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Aveline Noir <jm5905938@gmail.com>
Subject: mm/damon/ops-common: align MMU notifier range when clearing PMD young bit
Date: Mon, 02 Nov 2026 07:07:50 -0800

damon_pmdp_mkold() clears the young bit of a PMD but notifies
[addr, addr + HPAGE_PMD_SIZE), where addr can be an unaligned sampling
address. This can miss part of the sampled huge page and age secondary
mappings in the next one.

Align addr to HPAGE_PMD_MASK so both operations cover the same huge page.

Link: https://patch.msgid.link/20261102150757.93058-4-sj@kernel.org
Fixes: 3f49584b262c ("mm/damon: implement primitives for the virtual memory address spaces")
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: SJ Park <sj@kernel.org>
Cc: Shubhang Kaushik (Ampere) <sh@gentwo.org>
Cc: Fernand Sieber <sieberf@amazon.com>
Cc: Leonard Foerster <foersleo@amazon.de>
Cc: SeongJae Park <sjpark@amazon.de>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Manuel Ebner <manuelebnerli@mailbox.org>
Cc: Enze Li <lienze@kylinos.cn>
Cc: Jaeyeon Lee <jaeyeon.lee.dev@gmail.com>
Cc: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: "Adrian Huang (Lenovo)" <adrianhuang0701@gmail.com>

 mm/damon/ops-common.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/mm/damon/ops-common.c~mm-damon-ops-common-align-mmu-notifier-range-when-clearing-pmd-young-bit
+++ a/mm/damon/ops-common.c
@@ -102,6 +102,8 @@ void damon_pmdp_mkold(pmd_t *pmd, struct
 	bool young = false;
 	unsigned long pfn;
 
+	addr &= HPAGE_PMD_MASK;
+
 	if (likely(pmd_present(pmdval)))
 		pfn = pmd_pfn(pmdval);
 	else
_

Patches currently in -mm which might be from jm5905938@gmail.com are

mm-damon-paddr-add-kunit-tests-for-addr_unit-conversion.patch
mm-damon-paddr-skip-non-lru-folios-as-a-whole-in-pageout.patch
mm-damon-core-skip-apply_probes-when-no-probes-are-installed.patch
selftests-damon-damos_quota-skip-the-last-sample-when-counting-exceeds.patch
mm-hugetlb-serialize-subpool-release-with-folio-reserve-restoration.patch

