Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797626434;
	b=LJrr0U5/wAemkAhyG+4YDRvmI+SHD3iVoMMMH9h/j8VdFuNTGqtTtip4ofDaSmOuFM5m
	 oq005rmghpeMmilVkDuMx4WQoNXH693DRLs0X9B0F1UWwHOtPy45F1xOt4mJH9QPd0++A
	 +DEzBp35dkMZKiwI5k0PeGDopVfefCnO/JZHb4kHjSssI/QDLHNTH8iYCZuSiKHI54jrS
	 euGPzXwx3mQCNomDp93JYparxp4kFK/Pai8ze2URT4bg2OXCdPNf+wgtY4yPSqMKzFdVx
	 lrzmE3eCVKS60cDo39YlEZ6RIgP1zpORmO/ZBMdM6DUhXsNIoJV+lcZtV8i6aoUfO4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626434;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=jD1pNbNR0bAn6r0vJLSh9kFGtuPum/uK9JG9XOK2ptc=;
	b=TgMpeuwdE7lC2msjzwgbUHV2BLJwpC/4K+ZVlK7AJd/QikctAgebImTE/Xj926I7OVUi
	 G1BG3eWKB87qq+C8csnWiIN28LYToU82tuyrOCHO6S+HdYi5k/2jeSnJBAt/TwQ5qp5AH
	 agLt22JsWLj7NiXHTeGo0t1hrGUHtYr9pFjzvgpzVkqAgUEQsIzJHRa9MisDQIfmboMhK
	 heeNAYyAzTp2SZ4HjTkJogCfZPtEQtN+rKYri1pT/+LtxKVWWkmql8e9lOeLyeelEN8pX
	 nSGPFXAU17TgyHgmnka7ixgfEftrYsm2Y1u63DBTRCuhXYF+MDfxrgS+KUOfai+LRnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=uSCBSJc5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 055E5606A333
	for <mm-commits@vger.kernel.org>; Fri, 18 Dec 2026 20:40:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=uSCBSJc5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51E611F000D9;
	Fri, 18 Dec 2026 20:40:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797626433;
	bh=jD1pNbNR0bAn6r0vJLSh9kFGtuPum/uK9JG9XOK2ptc=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=uSCBSJc5jaI6Og/Q5614KYtZnTIdYHzQ8CkbLrsuFV0a4/T/pPbaXj+pvekQQiRq5
	 gl6QmhAqa2AQg9l9FkPaDUzl+dTEmNamvZfLCGsS4ob8+rSgqtU39i8+lYGSi8bS3D
	 CRg1WsnDRQ66tw/JhDojzn2VmAD9HwszGxm+VTK0=
Date: Fri, 18 Dec 2026 12:40:32 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,shuah@kernel.org,
	rppt@kernel.org,osalvador@suse.de,muchun.song@linux.dev,mhocko@suse.com,
	lylin1023@gmail.com,liam@infradead.org,david@kernel.org,
	bxrrosbusiness@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261208173952.565813-1-bxrrosbusiness@gmail.com>
References: <20261208173952.565813-1-bxrrosbusiness@gmail.com>
Subject: + selftests-mm-dont-hardcode-mnt-huge-in-hugetlb-cgroup-tests.patch added to mm-new branch
Message-Id: <20261218204033.51E611F000D9@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: selftests/mm: don't hardcode /mnt/huge in hugetlb cgroup tests
has been added to the -mm mm-new branch.  Its filename is
     selftests-mm-dont-hardcode-mnt-huge-in-hugetlb-cgroup-tests.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/selftests-mm-dont-hardcode-mnt-huge-in-hugetlb-cgroup-tests.patch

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
From: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
Subject: selftests/mm: don't hardcode /mnt/huge in hugetlb cgroup tests
Date: Tue, 08 Dec 2026 17:39:52 +0000

charge_reserved_hugetlb.sh and hugetlb_reparenting_test.sh mount
hugetlbfs on /mnt/huge, which they create first. When / is read-only,
as in a virtme-ng guest, mkdir fails and the tests fail:

  mkdir: cannot create directory '/mnt/huge': Read-only file system

Use a directory created with mktemp -d instead, as both scripts already
do for the cgroup mount point, and remove it on exit from the existing
trap, now moved into a function. Its commands can fail when nothing is
mounted, so ignore their errors, as charge_reserved_hugetlb.sh has
set -e enabled by then. Also use the variable in the one place of
hugetlb_reparenting_test.sh that still had /mnt/huge written out.

In charge_reserved_hugetlb.sh, only unmount when the directory is a
mount point, since it now exists before the first mount.

Link: https://patch.msgid.link/20261208173952.565813-1-bxrrosbusiness@gmail.com
Fixes: 29750f71a9b4 ("hugetlb_cgroup: add hugetlb_cgroup reservation tests")
Signed-off-by: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Tested-by: Kurt Lin <lylin1023@gmail.com>
  Link: https://lore.kernel.org/20261212185934.4042112-1-lylin1023@gmail.com
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: David Hildenbrand <david@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>

 tools/testing/selftests/mm/charge_reserved_hugetlb.sh  |   38 +++++-----
 tools/testing/selftests/mm/hugetlb_reparenting_test.sh |   11 ++
 2 files changed, 30 insertions(+), 19 deletions(-)

--- a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh~selftests-mm-dont-hardcode-mnt-huge-in-hugetlb-cgroup-tests
+++ a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
@@ -17,7 +17,13 @@ if ! command -v killall >/dev/null 2>&1;
 fi
 
 nr_hugepgs=$(cat /proc/sys/vm/nr_hugepages)
-trap 'echo "$nr_hugepgs" > /proc/sys/vm/nr_hugepages' EXIT INT TERM
+huge_mnt=$(mktemp -d) || exit 1
+function exit_cleanup() {
+  umount "$huge_mnt" 2>/dev/null  || true
+  rmdir "$huge_mnt" 2>/dev/null || true
+  echo "$nr_hugepgs" > /proc/sys/vm/nr_hugepages
+}
+trap exit_cleanup EXIT INT TERM
 
 fault_limit_file=limit_in_bytes
 reservation_limit_file=rsvd.limit_in_bytes
@@ -65,10 +71,10 @@ function cleanup() {
     echo $$ >$cgroup_path/tasks
   fi
 
-  if [[ -e /mnt/huge ]]; then
-    rm -rf /mnt/huge/*
-    umount /mnt/huge || echo error
-    rmdir /mnt/huge
+  if mountpoint -q "$huge_mnt"; then
+    rm -rf "${huge_mnt:?}"/*
+    umount $huge_mnt || echo error
+    rmdir $huge_mnt
   fi
   if [[ -e $cgroup_path/hugetlb_cgroup_test ]]; then
     rmdir $cgroup_path/hugetlb_cgroup_test
@@ -296,10 +302,10 @@ function cleanup_hugetlb_memory() {
   fi
   set -e
 
-  if [[ -e /mnt/huge ]]; then
-    rm -rf /mnt/huge/*
-    umount /mnt/huge
-    rmdir /mnt/huge
+  if mountpoint -q "$huge_mnt"; then
+    rm -rf "${huge_mnt:?}"/*
+    umount $huge_mnt
+    rmdir $huge_mnt
   fi
 }
 
@@ -326,11 +332,11 @@ function run_test() {
 
   setup_cgroup "hugetlb_cgroup_test" "$cgroup_limit" "$reservation_limit"
 
-  mkdir -p /mnt/huge
-  mount -t hugetlbfs -o pagesize=${MB}M none /mnt/huge
+  mkdir -p $huge_mnt
+  mount -t hugetlbfs -o pagesize=${MB}M none $huge_mnt
 
   write_hugetlbfs_and_get_usage "hugetlb_cgroup_test" "$size" "$populate" \
-    "$write" "/mnt/huge/test" "$method" "$private" "$expect_failure" \
+    "$write" "$huge_mnt/test" "$method" "$private" "$expect_failure" \
     "$reserve"
 
   cleanup_hugetlb_memory "hugetlb_cgroup_test"
@@ -382,11 +388,11 @@ function run_multiple_cgroup_test() {
   setup_cgroup "hugetlb_cgroup_test1" "$cgroup_limit1" "$reservation_limit1"
   setup_cgroup "hugetlb_cgroup_test2" "$cgroup_limit2" "$reservation_limit2"
 
-  mkdir -p /mnt/huge
-  mount -t hugetlbfs -o pagesize=${MB}M none /mnt/huge
+  mkdir -p $huge_mnt
+  mount -t hugetlbfs -o pagesize=${MB}M none $huge_mnt
 
   write_hugetlbfs_and_get_usage "hugetlb_cgroup_test1" "$size1" \
-    "$populate1" "$write1" "/mnt/huge/test1" "$method" "$private" \
+    "$populate1" "$write1" "$huge_mnt/test1" "$method" "$private" \
     "$expect_failure" "$reserve"
 
   hugetlb_difference1=$hugetlb_difference
@@ -405,7 +411,7 @@ function run_multiple_cgroup_test() {
   local reservation_usage_before_second_write=$(cat $cgroup1_reservation_usage)
 
   write_hugetlbfs_and_get_usage "hugetlb_cgroup_test2" "$size2" \
-    "$populate2" "$write2" "/mnt/huge/test2" "$method" "$private" \
+    "$populate2" "$write2" "$huge_mnt/test2" "$method" "$private" \
     "$expect_failure" "$reserve"
 
   hugetlb_difference2=$hugetlb_difference
--- a/tools/testing/selftests/mm/hugetlb_reparenting_test.sh~selftests-mm-dont-hardcode-mnt-huge-in-hugetlb-cgroup-tests
+++ a/tools/testing/selftests/mm/hugetlb_reparenting_test.sh
@@ -12,7 +12,12 @@ if [[ $(id -u) -ne 0 ]]; then
 fi
 
 nr_hugepgs=$(cat /proc/sys/vm/nr_hugepages)
-trap 'echo "$nr_hugepgs" > /proc/sys/vm/nr_hugepages' EXIT INT TERM
+function exit_cleanup() {
+  umount "$MNT" 2>/dev/null || true
+  rmdir "$MNT" 2>/dev/null || true
+  echo "$nr_hugepgs" > /proc/sys/vm/nr_hugepages
+}
+trap exit_cleanup EXIT INT TERM
 
 usage_file=usage_in_bytes
 
@@ -48,7 +53,7 @@ else
     do_umount=1
   fi
 fi
-MNT='/mnt/huge'
+MNT=$(mktemp -d) || exit 1
 
 function get_machine_hugepage_size() {
   hpz=$(grep -i hugepagesize /proc/meminfo)
@@ -193,7 +198,7 @@ rmdir $CGROUP_ROOT/test1
 mkdir $CGROUP_ROOT/test1
 
 echo uncharge
-rm -rf /mnt/huge/*
+rm -rf "$MNT"/*
 
 cleanup
 
_

Patches currently in -mm which might be from bxrrosbusiness@gmail.com are

selftests-mm-dont-hardcode-mnt-huge-in-hugetlb-cgroup-tests.patch

