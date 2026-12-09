Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793384;
	b=eflZZsCEVmgqxPp7pygGVya+txptffxZppA44IrVWPUKtKYjjMUs2+F9Blk4fmNco23/
	 lZhSYiM8TB+Tl/7QHDsKdWho2Sn7GwYVIYOYtM+pLgtx0MOXXosRKP8A5m3YXwkNRcMFN
	 vgptC4lLCMXKRnN7Q0ZIqZDPH0/XpecVJdrLoozvBAWKP4ZFNsj1NUw/impbS0lNvbH/E
	 AJGYwOvNxd0kIsLz9b5ocIrBeRn6Z24pI0xW5DIQ9XkFtDj/X6vlPRdWjA8mkOX0R2tXx
	 rARyta0augr6hIZ1rJAfCx4y2i1eAYy3UA5ohePJ1BaFGYTXjMD1qnGnRKFNSUmOSqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793384;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=bQab54zG5HFduhz74sbPa9LSlf8AOtvz44Fq+50PWfI=;
	b=oMkuCqzusE0BMJiGO9e91y/nI6E6dEpMLYL+vyS3QCNNN2g7OXqw9YZy15HtTfYgyjYr
	 sVImUKZ+6A5nAYZm77hve8T3MhBk3tx+DWnjha4FswDXdOvcrYWfMUStLHwLgHEOECnTW
	 ZIBORLUk2Metpnd+iyp01II1KUDWPb/sT4m3lmQnkeWyS4ymKjcOgJsa2WCnkgvqTrF3G
	 RjChTs9xTw/RqNQSqwV6w1aVF28TET4DcFd1C5REsh7MxERN0izGXT1AK80Jaqn7Z5Twg
	 4jVlYe848bZMFNnCF2EnGetg//FX+NGOvJJN0fxC57+TrgX2YeVJtS88RRP5VmMBU2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=14Ealnh9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8FC9606A32F;
	Wed,  9 Dec 2026 05:16:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=14Ealnh9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E8031F00936;
	Wed,  9 Dec 2026 05:16:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796793384;
	bh=bQab54zG5HFduhz74sbPa9LSlf8AOtvz44Fq+50PWfI=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=14Ealnh9rjDvt9bDmDRXS5anxRPxPKEH2OlTWiMpwvGQ3bIe2b4hVyzZoORf66+LA
	 i+h9KtOTLx+jeCwIr38HBOOrcF+NbBGw99+i2mKdfNZ4n7SId4F4GUwuM9Ol5HdxcI
	 bRhwcqUinTyrMzwrcjtxSYCzdEL1s1JPlL2UjYOQ=
Date: Tue, 08 Dec 2026 21:16:23 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,sj@kernel.org,
	set_pte_at@outlook.com,lienze@kylinos.cn,lianux.mm@gmail.com,
	jm5905938@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261130150729.88226-1-sj@kernel.org>
References: <20261130150729.88226-1-sj@kernel.org>
Subject: [merged mm-hotfixes-stable] mm-damon-sysfs-skip-registration-if-damon-core-init-fails.patch removed from -mm tree
Message-Id: <20261209051624.1E8031F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon/sysfs: skip registration if DAMON core init fails
has been removed from the -mm tree.  Its filename was
     mm-damon-sysfs-skip-registration-if-damon-core-init-fails.patch

This patch was dropped because it was merged into the mm-hotfixes-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Aveline Noir <jm5905938@gmail.com>
Subject: mm/damon/sysfs: skip registration if DAMON core init fails
Date: Mon, 30 Nov 2026 07:07:28 -0800

DAMON sysfs registers its interface even if DAMON core initialization
fails.  If damon_init() fails to allocate damon_region_cache, starting a
kdamond with an initial region can pass a NULL cache to kmem_cache_alloc()
via damon_new_region().  As a result, NULL dereference can happen.  The
initialization failure is unlikely, but the consequence is quite bad.

Check damon_initialized() before creating the DAMON sysfs directory and
return -ENOMEM if the core is unavailable.

Link: https://patch.msgid.link/20261130150729.88226-1-sj@kernel.org
Fixes: a18709442869 ("mm/damon: improve damon_new_region strategy")
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: SJ Park <sj@kernel.org>
Tested-by: Enze Li <lienze@kylinos.cn>
Reviewed-by: Enze Li <lienze@kylinos.cn>
Cc: Lian Wang <lianux.mm@gmail.com>
Cc: Dawei Li <set_pte_at@outlook.com>
Cc: <stable@vger.kernel.org> # 6.1.x

 mm/damon/sysfs.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/mm/damon/sysfs.c~mm-damon-sysfs-skip-registration-if-damon-core-init-fails
+++ a/mm/damon/sysfs.c
@@ -3031,6 +3031,9 @@ static int __init damon_sysfs_init(void)
 	struct damon_sysfs_ui_dir *admin;
 	int err;
 
+	if (!damon_initialized())
+		return -ENOMEM;
+
 	damon_sysfs_root = kobject_create_and_add("damon", mm_kobj);
 	if (!damon_sysfs_root)
 		return -ENOMEM;
_

Patches currently in -mm which might be from jm5905938@gmail.com are

mm-damon-ops-common-align-mmu-notifier-range-when-clearing-pmd-young-bit.patch
mm-damon-stat-avoid-32-bit-overflow-in-idle-percentiles.patch
mm-damon-pvaddr-skip-folios-already-on-the-migration-target-node.patch
docs-admin-guide-mm-damon-start-fix-grammar.patch
docs-admin-guide-mm-damon-stat-fix-pronoun-agreement.patch
docs-admin-guide-mm-damon-usage-fix-grammar.patch
docs-admin-guide-mm-damon-lru_sort-fix-remaining-grammar.patch
docs-mm-damon-design-fix-grammar-and-typos.patch
docs-mm-damon-api-fix-verb-form.patch
docs-mm-damon-maintainer-profile-fix-subject-verb-agreement.patch
docs-mm-damon-monitoring_intervals_tuning_example-fix-grammar-and-typos.patch
mm-damon-paddr-add-kunit-tests-for-addr_unit-conversion.patch
mm-damon-paddr-skip-non-lru-folios-as-a-whole-in-pageout.patch
mm-damon-core-skip-apply_probes-when-no-probes-are-installed.patch
selftests-damon-damos_quota-skip-the-last-sample-when-counting-exceeds.patch
mm-hugetlb-serialize-subpool-release-with-folio-reserve-restoration.patch

