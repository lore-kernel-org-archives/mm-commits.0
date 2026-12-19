Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797648443;
	b=JzJYN8g9TgF1zA/hvt4sQPPVD+tU22ZX/oZ6V46jH5E4MkV55+UaxFG3Qhw1VQLaP63l
	 /vwedXKv1zwKUWlHAubd8wboOjFHZVt6CERnBR7a21aCkITZdSXUEguAeSZBSUOpEqvwS
	 35zWeVcr+vNG9uHE3MRiSuK3JK/6nc/2ZjiuWe0Zl1toSaAc0G1sB0o/ePCbnswMoYWhV
	 iDQeTeLg8fh7C/6MoCRrc+pXxbkVcQT+MFRHiicdKxW+tc9eeOlHprMw33Zw9ZIMeBLnm
	 rHgTb7DiKf7ArZgXBEgcMGSy+XgsG6oTYYQXvLISDRFiMAzuPyJMmetlW2eo0YAaAZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797648443;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=tqgBVQsddJr1mKrqWtIBoTEwL7A2HGpGWzPgwAjMn2Q=;
	b=IjYrcIGKVVpRrkIwG8breXXgLAmF+WPqC0F2Ho+yJ7uLaW7R1LQvjDcq3uEkPF8TTRPP
	 +ICu8I3rTIqFb0SUOV2u5GhzGf75XB9+kg7brFXobLQvhYW6AGcbtwa7sdvOk3rbNBsjI
	 zNWl3UG4sa0T3U3zGBJtl47ym2jTKoudWFkqu5OAnHfZhxTKQicpvNHkVE4Q47zqT19s9
	 QYaveTdxz0njlQuYtRGOKt9e7oS+IoPlqb5Sp8X3qBMvvplnyVYzYfxu7Vgni98o8ycU/
	 PUly/YQk3MTg/A4tED+7pYfIjYWcpS3sH2GJj8Y2C9MKNLxIg8d/SipwTfRh/KgTTZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=0yciMfqP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71D10606A32F
	for <mm-commits@vger.kernel.org>; Sat, 19 Dec 2026 02:47:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=0yciMfqP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0669C1F000D9;
	Sat, 19 Dec 2026 02:47:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797648443;
	bh=tqgBVQsddJr1mKrqWtIBoTEwL7A2HGpGWzPgwAjMn2Q=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=0yciMfqPMtGvUy8zFzmG9Zjz7hZb5iQafZ4z4LSM7f+pFUxzSNFzrzQGy74cbs298
	 12bhqWFDDcAD8kfDEs6VE8uRi+yiAGEu/tIwqmxZRipgP/+8WVHfb9bMdVxPb5xdHh
	 bMr4siLnQnRJfAnvCeUbUTDK3nZjELodCSyNOrqE=
Date: Fri, 18 Dec 2026 18:47:22 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,shuah@kernel.org,
	rppt@kernel.org,osalvador@suse.de,muchun.song@linux.dev,mhocko@suse.com,
	lylin1023@gmail.com,liam@infradead.org,david@kernel.org,
	bxrrosbusiness@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261208173952.565813-1-bxrrosbusiness@gmail.com>
References: <20261208173952.565813-1-bxrrosbusiness@gmail.com>
Subject: + selftests-mm-dont-hardcode-mnt-huge-in-hugetlb-cgroup-tests-fix-2.patch added to mm-new branch
Message-Id: <20261219024723.0669C1F000D9@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: selftests/mm: remove the test cgroups when a hugetlb cgroup test exits early
has been added to the -mm mm-new branch.  Its filename is
     selftests-mm-dont-hardcode-mnt-huge-in-hugetlb-cgroup-tests-fix-2.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/selftests-mm-dont-hardcode-mnt-huge-in-hugetlb-cgroup-tests-fix-2.patch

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
Subject: selftests/mm: remove the test cgroups when a hugetlb cgroup test exits early
Date: Fri, 18 Dec 2026 17:25:00 -0800

After SIGINT or SIGTERM in the middle of a case or between cases,
charge_reserved_hugetlb.sh leaves the cgroup hugetlb_cgroup_test behind
and hugetlb_reparenting_test.sh leaves the cgroup a. 
hugetlb_reparenting_test.sh also leaves a when a command fails under set
-e.

The exit trap unmounts hugetlbfs and removes the mount point, but it does
not run the cleanup() which removes the cgroups.  Call cleanup() from the
trap.  A cgroup cannot be removed while a task is in it, so first wait for
write_to_hugetlbfs to finish, after sending it SIGINT in
charge_reserved_hugetlb.sh, where it can be sleeping.

cleanup() is defined after the script has worked out its cgroup root, so
the trap only calls it once it exists and cannot act on a cgroup_path or
CGROUP_ROOT taken from the environment.

Link: https://lore.kernel.org/r/20261208173952.565813-1-bxrrosbusiness@gmail.com
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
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
---
Tested on x86_64 with cgroup v2, each script with and without this change.

SIGINT and SIGTERM were sent to the script and to its process group,
before cleanup() is defined, in the middle of a case and between cases.
Without the change a test cgroup was left in 16 of 24 runs.  With it
nothing was left in any run which ended.  Three runs with a writer which
had been made to sleep were cut off after 25 seconds, while the trap was
still waiting for that writer.

A command failing under set -e in the middle of a case:
hugetlb_reparenting_test.sh left a without the change and nothing with it.

The exit statuses are unchanged: 130, 143, 1, 4 for the skip and 0.  A
normal run prints the same output.  A cgroup_path or CGROUP_ROOT in the
environment which named a directory holding a, test1 and
hugetlb_cgroup_test was left alone.  shellcheck reports nothing on the
added lines.

The trap now waits for a write_to_hugetlbfs which is still running.
hugetlb_reparenting_test.sh does not signal it, so there a SIGINT is only
acted on once the writer has finished: after 33 seconds with a writer
made to sleep for 30.  The real writer ends within seconds.  A writer
which ignores SIGINT holds up the exit of charge_reserved_hugetlb.sh with
or without this change.

Not tested with cgroup v1.

 tools/testing/selftests/mm/charge_reserved_hugetlb.sh  |    8 ++++++++
 tools/testing/selftests/mm/hugetlb_reparenting_test.sh |    4 ++++
 2 files changed, 12 insertions(+)

--- a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh~selftests-mm-dont-hardcode-mnt-huge-in-hugetlb-cgroup-tests-fix-2
+++ a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
@@ -19,6 +19,14 @@ fi
 nr_hugepgs=$(cat /proc/sys/vm/nr_hugepages)
 huge_mnt=$(mktemp -d) || exit 1
 function exit_cleanup() {
+  set +e
+  # cleanup() is not defined until cgroup_path has been set.
+  if declare -F cleanup >/dev/null; then
+    # A cgroup cannot be removed while a task is still in it.
+    killall -2 write_to_hugetlbfs 2>/dev/null
+    wait
+    cleanup >/dev/null 2>&1
+  fi
   umount "$huge_mnt" 2>/dev/null  || true
   rmdir "$huge_mnt" 2>/dev/null || true
   echo "$nr_hugepgs" > /proc/sys/vm/nr_hugepages
--- a/tools/testing/selftests/mm/hugetlb_reparenting_test.sh~selftests-mm-dont-hardcode-mnt-huge-in-hugetlb-cgroup-tests-fix-2
+++ a/tools/testing/selftests/mm/hugetlb_reparenting_test.sh
@@ -14,6 +14,10 @@ fi
 nr_hugepgs=$(cat /proc/sys/vm/nr_hugepages)
 MNT=$(mktemp -d) || exit 1
 function exit_cleanup() {
+  # A cgroup cannot be removed while a task is still in it.
+  wait
+  # cleanup() is not defined until CGROUP_ROOT has been set.
+  declare -F cleanup >/dev/null && cleanup >/dev/null
   umount "$MNT" 2>/dev/null || true
   rmdir "$MNT" 2>/dev/null || true
   echo "$nr_hugepgs" > /proc/sys/vm/nr_hugepages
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
selftests-mm-dont-hardcode-mnt-huge-in-hugetlb-cgroup-tests-fix-2.patch
afs-do-not-put-error-pointer-after-address-lookup-failure.patch
ipc-sem-scan-a-raised-semaphores-waiters-once-per-semop.patch
loongarch-avoid-elf32-relocation-overflow-in-debug-builds.patch
drivers-media-v4l2-core-v4l2-vp9c-reduce-inlining.patch

