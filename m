Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065581;
	b=gkIuUdaIHfJP2SjNn9HyYKJ+73Yzh6c4ABNYq1qIs6IF8fqW9ft0rAlg9cej8Ct5wTiu
	 dT5QJQ35RIB49dGLVYJ9FGKi8nlx5hgNHJ3IW49No3ysNkbmWfS4TTeH2jERkSz0EHP4a
	 pRw0qz619m4m1HQadinwYndHkr5fbR0Mi3T62JJltZ3yJ31E87uFZv4HbYvXTg1PY/rkB
	 7R0UV92B7oNDbAsyCj5EUrE3PVqaYEbDYbwAl32/PK+WGU38WjcLr8BPT56jEZ/4tfk6V
	 Vu8W/JOsWkoFTz2LYnMv9zm86cwlDVOvnxGSGq+nqJL5KvfoD9gW7ZygHkulX7mHEmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065581;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=xfd9ebPK4HgyvoyoSHbUvT7aIlh2h91bsN8EZTwCqtU=;
	b=pFXRBj428Zz92dgPEdNsQ9Axv0PsufqHC/fIS2RhP1/GNLmgIM6EGl5YX+rB41bdlugq
	 HUiupXB1kq3VSBMSdCQy94cIpAWy5+Zb/iK66hKtPzHHcc/kiFSWAWDGniKHslgNLehzP
	 HzeZZqh5cdbr+OoEroM2skt1VIIhsmYZZQpjT1pPtKTJiVZsXaa6fzyfF4ERQZC3byEve
	 Q4ZmY/+/t5ydfAUWBnsYRI5fwl7n9QPiOddzZJ8F4VbZQBvmmXhSebyhnWGnoXwfVDgCc
	 JBxhizLxhEdqulG5TZVEht4xy7kwHZ0+hgOkRdH/RnvxTrbi2PRrgUezoaZ14+qWwbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=pHClvvOO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB948606A31D
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:53:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=pHClvvOO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9285A1F00936;
	Sat, 12 Dec 2026 08:53:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065581;
	bh=xfd9ebPK4HgyvoyoSHbUvT7aIlh2h91bsN8EZTwCqtU=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=pHClvvOOY13+W56sHZIt+21Syi2kfOWjCOb1np9mxpJEDpXN83ndNdQFpf+ZN1YER
	 QJ6lPxGzMDvh+2xxds/iRN0xn2EFm22zRy+txJ3WQtsWP+r6cjgopUhjNpx0Z/JO1b
	 ZtyKD8Cw+m05wCR7xY7iA7Wk7BvUVCuietFx6Rfg=
Date: Sat, 12 Dec 2026 00:53:01 -0800
To: mm-commits@vger.kernel.org,sj@kernel.org,shuah@kernel.org,
	arijit.desai@crusoe.ai,lienze@kylinos.cn,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261203153215.733163-2-sj@kernel.org>
References: <20261203153215.733163-2-sj@kernel.org>
Subject: [merged mm-stable] selftests-damon-sysfs_memcg_path_leak-use-common-check_dependencies.patch removed from -mm tree
Message-Id: <20261212085301.9285A1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/damon/sysfs_memcg_path_leak: use common check_dependencies()
has been removed from the -mm tree.  Its filename was
     selftests-damon-sysfs_memcg_path_leak-use-common-check_dependencies.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Enze Li <lienze@kylinos.cn>
Subject: selftests/damon/sysfs_memcg_path_leak: use common check_dependencies()
Date: Thu, 03 Dec 2026 07:32:13 -0800

Patch series "mm/damon: cleanup memcg_path_leak selftest and fix
DAMON_RECLAIM age_ms".

Cleanup sysfs_memcg_path_leak to consistently use check_dependencies()
helper, via patch 1.  Fixup DAMON_RECLAIM age_ms parameter to use age_ms
DAMOS filter to properly work in the intervals auto-tuning mode.

This is a batched reposting of separately posted and reviewed patches
for being merged into the mm.git.  Refer to changelog on each patch for
changes that were made before this reposting.


This patch (of 2):

The sysfs_memcg_path_leak test is the only DAMON selftest shell script
that does not source _common.sh.  Instead it open-codes the root
permission check that check_dependencies() already provides.

Source _common.sh and call check_dependencies() to drop the duplicate.

Link: https://lore.kernel.org/20261203153215.733163-1-sj@kernel.org
Link: https://patch.msgid.link/20261203153215.733163-2-sj@kernel.org
Signed-off-by: Enze Li <lienze@kylinos.cn>
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: SJ Park <sj@kernel.org>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Arijit Desai <arijit.desai@crusoe.ai>

 tools/testing/selftests/damon/sysfs_memcg_path_leak.sh |    8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

--- a/tools/testing/selftests/damon/sysfs_memcg_path_leak.sh~selftests-damon-sysfs_memcg_path_leak-use-common-check_dependencies
+++ a/tools/testing/selftests/damon/sysfs_memcg_path_leak.sh
@@ -1,14 +1,12 @@
 #!/bin/bash
 # SPDX-License-Identifier: GPL-2.0
 
+source _common.sh
+
 # Kselftest framework requirement - SKIP code is 4.
 ksft_skip=4
 
-if [ $EUID -ne 0 ]
-then
-	echo "Run as root"
-	exit $ksft_skip
-fi
+check_dependencies
 
 damon_sysfs="/sys/kernel/mm/damon/admin"
 if [ ! -d "$damon_sysfs" ]
_

Patches currently in -mm which might be from lienze@kylinos.cn are

mm-hugetlb-use-account_new_hugetlb_folio-in-add_hugetlb_folio.patch

