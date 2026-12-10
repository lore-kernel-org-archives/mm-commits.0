Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942443;
	b=dP1tVaxtJ2Sk+LoameYjhgH0H1a/Qd1i3DrSpPe05C9GceOTYyUG97aMCXcyjBCy8HnW
	 o+3heoqM6zsseISZTjWtQV7ntHfkw8TeILqvNDgxnivz/rNB3c0/3vsobiVEbut0DR888
	 ZaEnYr9mNNPbTtGJo5wBx1Hi5TJ3MRUKz8jTpRV8q4/wr+9x2PSQ1ijkK3VwCt+aqkiyg
	 iUDPf2WsyFW6qxmII4c/OE9iZ8KWvZyS4bG+Mwm6wPTPqtxmQkptw6b9xNjuvMA/v8nJz
	 DMzFnq+3g7SjoeTcdrmy1AnjObY5tOew9hWPjCeIZkoGIKofuxxhBEga86G52trP4Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942443;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=5fu19CkeCmmrRPFCmQKnmY0TraQsAoy3R1vZKZpvs4o=;
	b=wjs2WuIokQYxGwV72I6Gg0O8c0//jRlf+o1GaCniN/0BsN+OJqVHmsQxY7OQNYAZpMpK
	 QTM9mPuWYiexQZsff0pVlT6XseYwbXXvqIhHTp9s8hdQc2fmrMrTcRfk/a83PeSjOU+Em
	 yY0PZy/504Q7Pi4s7sZcHWUPbl4AAy5d3e0ZRPSyI+n1HH3v+fBpMojI7bqBaIMnHFlsV
	 UZYVHI1St2BacUfj1CqCm8LBzjrtc2nWTygqE8LFNr2zeklA2YDo+3k9fbM5OvWrqYbZJ
	 biHFQR1vt1ElquymXdtqYcFwrwhJkGr8qQgtWo7fEG4LeqyLU/C89Xu99qAAFTNyG6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=wnjCG0Qw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B92F606A31D
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:40:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=wnjCG0Qw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8B3D1F0092B;
	Thu, 10 Dec 2026 22:40:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942442;
	bh=5fu19CkeCmmrRPFCmQKnmY0TraQsAoy3R1vZKZpvs4o=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=wnjCG0Qwb8zRKkNa2KzH/K3N68n99rKUgvPHicoql68t6dcVPOcYXl89NFEF2gJR4
	 ABkY0iGDKbnXiW3lI+7+MHYYujYIP0zTqjYoM9TQO884n718NKi/M1go0GA3r7Es25
	 AFT/fi5DoZ3qceEPkoQQi5npqTn/B/40bDzskg3s=
Date: Thu, 10 Dec 2026 14:40:42 -0800
To: mm-commits@vger.kernel.org,skhan@linuxfoundation.org,
	rdunlap@infradead.org,david@kernel.org,corbet@lwn.net,sj@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261124160124.93482-2-sj@kernel.org>
References: <20261124160124.93482-2-sj@kernel.org>
Subject: [merged mm-stable] maintainers-change-damon-scm-tree-to-mm-damongit.patch removed from -mm tree
Message-Id: <20261210224042.C8B3D1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: MAINTAINERS: change DAMON SCM tree to mm/damon.git
has been removed from the -mm tree.  Its filename was
     maintainers-change-damon-scm-tree-to-mm-damongit.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: SJ Park <sj@kernel.org>
Subject: MAINTAINERS: change DAMON SCM tree to mm/damon.git
Date: Tue, 24 Nov 2026 08:01:19 -0800

Patch series "mm/damon: update documents for mm-next onboarding".

Right after the 7.5-rc1 release, DAMON will onboard the mm-next transition
[1].  The major change is that it will use mm/damon.git [2] and
mm/linux.git [3] instead of sj/linux.git [4] and akpm/mm.git [5].

Update MAINTAINERS file to capture the change, via patch 1.  Further
update DAMON maintainer-profile document for the change, step by step, via
patches 2-4.


This patch (of 4):

Right after 7.5-rc1, DAMON will onboard the mm-next transition.  The
major change is that it will use mm/damon.git [2] as its SCM tree.
Update the DAMON subsystem SCM tree section on the MAINTAINERS file for
that.  Together, rename the section to have 'MEMORY MANAGEMENT - '
prefix, to be consistent with other mm components.  Because the name is
changed, move the section on the file to be alphabetically sorted.

Link: https://lore.kernel.org/20261124160124.93482-1-sj@kernel.org
Link: https://patch.msgid.link/20261124160124.93482-2-sj@kernel.org
Link: https://lore.kernel.org/bed81e01-7303-4957-bd7d-38e3a094e96f@kernel.org/ [1]
Link: https://git.kernel.org/pub/scm/linux/kernel/git/mm/damon.git/ [2]
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>

 MAINTAINERS |   36 +++++++++++++++++-------------------
 1 file changed, 17 insertions(+), 19 deletions(-)

--- a/MAINTAINERS~maintainers-change-damon-scm-tree-to-mm-damongit
+++ a/MAINTAINERS
@@ -7367,25 +7367,6 @@ S:	Maintained
 W:	https://docs.dasharo.com/
 F:	drivers/platform/x86/dasharo-acpi.c
 
-DAMON
-M:	SJ Park <sj@kernel.org>
-L:	damon@lists.linux.dev
-L:	linux-mm@kvack.org
-S:	Maintained
-W:	https://damonitor.github.io
-P:	Documentation/mm/damon/maintainer-profile.rst
-T:	git git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm
-T:	quilt git://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new
-T:	git git://git.kernel.org/pub/scm/linux/kernel/git/sj/linux.git damon/next
-F:	Documentation/ABI/testing/sysfs-kernel-mm-damon
-F:	Documentation/admin-guide/mm/damon/
-F:	Documentation/mm/damon/
-F:	include/linux/damon.h
-F:	include/trace/events/damon.h
-F:	mm/damon/
-F:	samples/damon/
-F:	tools/testing/selftests/damon/
-
 DAVICOM FAST ETHERNET (DMFE) NETWORK DRIVER
 L:	netdev@vger.kernel.org
 S:	Orphan
@@ -17557,6 +17538,23 @@ F:	mm/vmstat.c
 F:	scripts/gdb/linux/mm.py
 N:	include\/linux\/page[-_][a-zA-Z]*
 
+MEMORY MANAGEMENT - DAMON
+M:	SJ Park <sj@kernel.org>
+L:	damon@lists.linux.dev
+L:	linux-mm@kvack.org
+S:	Maintained
+W:	https://damonitor.github.io
+P:	Documentation/mm/damon/maintainer-profile.rst
+T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/damon.git for-next
+F:	Documentation/ABI/testing/sysfs-kernel-mm-damon
+F:	Documentation/admin-guide/mm/damon/
+F:	Documentation/mm/damon/
+F:	include/linux/damon.h
+F:	include/trace/events/damon.h
+F:	mm/damon/
+F:	samples/damon/
+F:	tools/testing/selftests/damon/
+
 MEMORY MANAGEMENT - EXECMEM
 M:	Andrew Morton <akpm@linux-foundation.org>
 M:	Mike Rapoport <rppt@kernel.org>
_

Patches currently in -mm which might be from sj@kernel.org are

mm-damon-core-use-pfns-covered-physical-addresses-for-eligible_mem_bp.patch
mm-damon-paddr-return-pfns-covered-address-from-damon_pa_phys_addr.patch
mm-damon-sysfs-define-damon_sysfs_cmd_name-type-and-array.patch
mm-damon-sysfs-use-damon_sysfs_cmd_names-in-state_store.patch
mm-damon-sysfs-use-damon_sysfs_cmd_names-in-state_show.patch
mm-damon-sysfs-remove-damon_sysfs_cmd_strs-and-nr_damon_sysfs_cmds.patch
mm-damon-kconfig-update-for-features-other-than-access-monitoring.patch
mm-damon-kconfig-clarify-kunit-scope-of-kunit-configs.patch
mm-damon-vaddr-advance-migration-attempt-in-folio-level-for-filter-out.patch
mm-damon-vaddr-use-damos-last_applied-for-migrate-action.patch
mm-damon-vaddr-implement-sz_filter_passed-for-migrate_hotcold-action.patch
mm-damon-sysfs-schemes-drop-redundant-and-racy-zero-target_value-check.patch
selftests-damon-damos_apply_interval-remove-unused-variables.patch
selftests-damon-remove-unused-imports-of-sys-and-time-modules.patch
mm-damon-update-file-intro-comments-to-call-damon-just-damon.patch
mm-damon-core-expose-damon_has_probe_weights.patch
mm-damon-ops-common-use-probe-hits-weighted-sum-in-damon_hot_score.patch
mm-damon-tests-core-kunit-drop-apply_scheme-internal-filter-tests.patch
mm-damon-core-apply-damos-core-filter-in-__damos_valid_target.patch
mm-damon-api-clarify-node_eligible_mem_bp-is-access-pattern-eligible.patch

