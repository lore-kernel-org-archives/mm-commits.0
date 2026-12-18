Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797626443;
	b=EwfqH/XvG8sVdzjh5j5JvdefdUZaUC4b9MZBh0IlgzmvDpo106ayX5T4WasUMZcxRWLO
	 GHyvU6JWBzODrlwDISQuOK12Q4t6Q9U3JfstKuPiRcNHGZ/0bih4aRTNY0v/zodjO3czF
	 NXhY8SQ7DSBuirO3VTyaLzD/b+OhdIX/qL77ELx3d2ONgndJhpWQP/M585jegb8qbavue
	 hbEev1l1BCLnacAtftDMTj0+4JSA7MNWV6gG4mvVp6JgCggBBuVdyN/bBsa39l9ptVuQk
	 xtNuriqZwTp+tRyxpPLapzaSGzAeRSRHY7Q79ZZsqocz2TAz5PKNkBiZHdyMtIDcm9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626443;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=+57y8h3FseclwEqirTTf0xUgwntfROnQLz1JASwgOAE=;
	b=eUB0RDin3dbyGi+GGbYfDz/ZxGcsIGOHGhsI0c8+6f7bokNHDw5J5BavXjU9JJX/4pJx
	 xh5SjwsC3fz70lu1ECS7twGEflQ5GK4b7n84xjZYLTBsndhu7+QIJ+eyYqjASerGEgoJm
	 6NQdGElE/J91RUS5ZK8Ali93bksz1M0BDXphMfLr//UT69iDgn8Upbw7FUlf9D++HeAFE
	 YpsENzIQQy1QKiiXbJRWdtjG5FaRxcsZDkNLZkiAE2x9JD+uBc/B/Ad09TRtpIi6BkVPX
	 Tfas6yewUWJP8/0LjRMpezxAoPgldM6Qbk2558deCyJE4JrAGTvr0Pvl7XuFbqnEo2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=IH1kb5Q5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55129606A338
	for <mm-commits@vger.kernel.org>; Fri, 18 Dec 2026 20:40:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=IH1kb5Q5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9ECA1F000D9;
	Fri, 18 Dec 2026 20:40:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797626442;
	bh=+57y8h3FseclwEqirTTf0xUgwntfROnQLz1JASwgOAE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=IH1kb5Q5miqmdl81ZpUKe6agh92v0csyIYA/IvcnJVFvIuOHbMLl7n7i+ZmxqBIKs
	 v4E/wKlnZjnDpI1BNbhFUlcO5gV2fXtagPRenJ1sL6/THHe0E+RzGAFLClAlXMLnPb
	 5MC3QdTUa5rn5EicJFIxTdol2pI+iwPgNE6Jfbr0=
Date: Fri, 18 Dec 2026 12:40:42 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,shuah@kernel.org,
	rppt@kernel.org,osalvador@suse.de,muchun.song@linux.dev,mhocko@suse.com,
	lylin1023@gmail.com,liam@infradead.org,david@kernel.org,
	bxrrosbusiness@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261208173952.565813-1-bxrrosbusiness@gmail.com>
References: <20261208173952.565813-1-bxrrosbusiness@gmail.com>
Subject: + selftests-mm-dont-hardcode-mnt-huge-in-hugetlb-cgroup-tests-fix.patch added to mm-new branch
Message-Id: <20261218204042.C9ECA1F000D9@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: selftests/mm: keep temporary hugetlb mountpoints until exit
has been added to the -mm mm-new branch.  Its filename is
     selftests-mm-dont-hardcode-mnt-huge-in-hugetlb-cgroup-tests-fix.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/selftests-mm-dont-hardcode-mnt-huge-in-hugetlb-cgroup-tests-fix.patch

This patch will later appear in the mm-new branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

Note, mm-new is a provisional staging ground for work-in-progress
patches, and acceptance into mm-new is a notification for others take
notice and to finish up reviews.  Please do not hesitate to respond to
review feedback and post updated versions to replace or incrementally
fixup patches in mm-new.

The mm-new branch of mm.git is not included in linux-next

If a few days of testing in mm-new is successful, the patch will me moved
into mm.git's mm-unstable branch, which is included in linux-next

Before you just go and hit "reply", please:
   a) Consider who else should be cc'ed
   b) Prefer to cc a suitable mailing list as well
   c) Ideally: find the original patch on the mailing list and do a
      reply-to-all to that, adding suitable additional cc's

*** Remember to use Documentation/process/submit-checklist.rst when testing your code ***

The -mm tree is included into linux-next via various
branches at git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm
and is updated there most days

------------------------------------------------------
From: Andrew Morton <akpm@linux-foundation.org>
Subject: selftests/mm: keep temporary hugetlb mountpoints until exit
Date: Fri, 18 Dec 2026 12:35:39 -0800

Keep the directories allocated by mktemp for the lifetime of both hugetlb
cgroup tests.  Unmount between cases without giving up the pathname or
recreating it.  Delete each directory only on exit, and make INT and TERM
exit so the scripts cannot resume after cleanup.

Initialize MNT before installing the reparenting test's exit trap so an
early exit cannot act on a value inherited from the environment.  Quote
huge_mnt when passing it to mount and umount so TMPDIR can contain
whitespace or glob characters.

Link: https://lore.kernel.org/r/20261208173952.565813-1-bxrrosbusiness@gmail.com
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-259304@kernel.org
Cc: David Hildenbrand <david@kernel.org>
Cc: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
Cc: Kurt Lin <lylin1023@gmail.com>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>

 tools/testing/selftests/mm/charge_reserved_hugetlb.sh  |   16 ++++------
 tools/testing/selftests/mm/hugetlb_reparenting_test.sh |   14 +++++---
 2 files changed, 15 insertions(+), 15 deletions(-)

--- a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh~selftests-mm-dont-hardcode-mnt-huge-in-hugetlb-cgroup-tests-fix
+++ a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
@@ -23,7 +23,9 @@ function exit_cleanup() {
   rmdir "$huge_mnt" 2>/dev/null || true
   echo "$nr_hugepgs" > /proc/sys/vm/nr_hugepages
 }
-trap exit_cleanup EXIT INT TERM
+trap exit_cleanup EXIT
+trap 'exit 130' INT
+trap 'exit 143' TERM
 
 fault_limit_file=limit_in_bytes
 reservation_limit_file=rsvd.limit_in_bytes
@@ -73,8 +75,7 @@ function cleanup() {
 
   if mountpoint -q "$huge_mnt"; then
     rm -rf "${huge_mnt:?}"/*
-    umount $huge_mnt || echo error
-    rmdir $huge_mnt
+    umount "$huge_mnt" || echo error
   fi
   if [[ -e $cgroup_path/hugetlb_cgroup_test ]]; then
     rmdir $cgroup_path/hugetlb_cgroup_test
@@ -304,8 +305,7 @@ function cleanup_hugetlb_memory() {
 
   if mountpoint -q "$huge_mnt"; then
     rm -rf "${huge_mnt:?}"/*
-    umount $huge_mnt
-    rmdir $huge_mnt
+    umount "$huge_mnt"
   fi
 }
 
@@ -332,8 +332,7 @@ function run_test() {
 
   setup_cgroup "hugetlb_cgroup_test" "$cgroup_limit" "$reservation_limit"
 
-  mkdir -p $huge_mnt
-  mount -t hugetlbfs -o pagesize=${MB}M none $huge_mnt
+  mount -t hugetlbfs -o pagesize=${MB}M none "$huge_mnt"
 
   write_hugetlbfs_and_get_usage "hugetlb_cgroup_test" "$size" "$populate" \
     "$write" "$huge_mnt/test" "$method" "$private" "$expect_failure" \
@@ -388,8 +387,7 @@ function run_multiple_cgroup_test() {
   setup_cgroup "hugetlb_cgroup_test1" "$cgroup_limit1" "$reservation_limit1"
   setup_cgroup "hugetlb_cgroup_test2" "$cgroup_limit2" "$reservation_limit2"
 
-  mkdir -p $huge_mnt
-  mount -t hugetlbfs -o pagesize=${MB}M none $huge_mnt
+  mount -t hugetlbfs -o pagesize=${MB}M none "$huge_mnt"
 
   write_hugetlbfs_and_get_usage "hugetlb_cgroup_test1" "$size1" \
     "$populate1" "$write1" "$huge_mnt/test1" "$method" "$private" \
--- a/tools/testing/selftests/mm/hugetlb_reparenting_test.sh~selftests-mm-dont-hardcode-mnt-huge-in-hugetlb-cgroup-tests-fix
+++ a/tools/testing/selftests/mm/hugetlb_reparenting_test.sh
@@ -12,12 +12,15 @@ if [[ $(id -u) -ne 0 ]]; then
 fi
 
 nr_hugepgs=$(cat /proc/sys/vm/nr_hugepages)
+MNT=$(mktemp -d) || exit 1
 function exit_cleanup() {
   umount "$MNT" 2>/dev/null || true
   rmdir "$MNT" 2>/dev/null || true
   echo "$nr_hugepgs" > /proc/sys/vm/nr_hugepages
 }
-trap exit_cleanup EXIT INT TERM
+trap exit_cleanup EXIT
+trap 'exit 130' INT
+trap 'exit 143' TERM
 
 usage_file=usage_in_bytes
 
@@ -53,7 +56,6 @@ else
     do_umount=1
   fi
 fi
-MNT=$(mktemp -d) || exit 1
 
 function get_machine_hugepage_size() {
   hpz=$(grep -i hugepagesize /proc/meminfo)
@@ -74,9 +76,10 @@ fi
 function cleanup() {
   echo cleanup
   set +e
-  rm -rf "$MNT"/* 2>/dev/null
-  umount "$MNT" 2>/dev/null
-  rmdir "$MNT" 2>/dev/null
+  if mountpoint -q "$MNT"; then
+    rm -rf "$MNT"/* 2>/dev/null
+    umount "$MNT" 2>/dev/null
+  fi
   rmdir "$CGROUP_ROOT"/a/b 2>/dev/null
   rmdir "$CGROUP_ROOT"/a 2>/dev/null
   rmdir "$CGROUP_ROOT"/test1 2>/dev/null
@@ -154,7 +157,6 @@ function setup() {
     echo 0 >$CGROUP_ROOT/a/b/cpuset.cpus
   fi
 
-  mkdir -p "$MNT"
   mount -t hugetlbfs none "$MNT"
 }
 
_

Patches currently in -mm which might be from akpm@linux-foundation.org are

userfaultfd-fix-lost-wakeup-after-uffdio_writeprotect-unprotect.patch
userfaultfd-dont-wait-on-a-missing-entry-for-a-write-protect-fault.patch
userfaultfd-dont-wait-on-a-missing-entry-for-an-rwp-fault.patch
userfaultfd-let-uffdio_zeropage-fill-a-uffd-wp-marker.patch
selftests-mm-test-uffdio_zeropage-on-a-uffd-wp-marker.patch
lib-test_xarray-fix-lockdep-splat-in-check_xa_root_offset.patch
mm-kasan-dont-ignore-allocation-failures-when-adding-the-zero-shadow.patch
mm-huge_memory-dont-try-order-1-splits-of-anonymous-folios-from-debugfs.patch
mm-huge_memory-dont-try-unsupported-splits-of-swap-cache-folios-from-debugfs.patch
mm-ksm-keep-a-full-migrated-ksm-folios-rmap_items-on-its-stable-node.patch
mm-ksm-keep-a-migrated-ksm-folios-rmap_items-when-the-chain-allocation-fails.patch
lib-test_hmm-dont-call-memremap_pages-under-mmap_lock.patch
lib-test_hmm-take-migration_lock-when-evicting-device-pages-on-close.patch
lib-test_hmm-fix-null-dereference-when-a-thp-migration-runs-out-of-device-pages.patch
selftests-mm-dont-hardcode-mnt-huge-in-hugetlb-cgroup-tests-fix.patch
afs-do-not-put-error-pointer-after-address-lookup-failure.patch
ipc-sem-scan-a-raised-semaphores-waiters-once-per-semop.patch
loongarch-avoid-elf32-relocation-overflow-in-debug-builds.patch
drivers-media-v4l2-core-v4l2-vp9c-reduce-inlining.patch

