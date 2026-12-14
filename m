Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237747;
	b=vCYFuiWpDcsoLNvaACoNVNqtoKB8cQDCNKSZLiXkTWlT4ji3WyZ8xQu6UfV0yG6PK4u+
	 jnK8TwVeUbsfFvuTJWVnWGeJS3l4jtfDjFHPcX3SAfIsQS4q9+gesvOrLnt59MtJIU7Ub
	 bZFK+8q1r+KIzuZatTObvwHbv/PQxBOaf679mbfJafeU78nx2H6jTCvvktuDoY8G7nG7v
	 i41biZ4qIfVXlwG/Ruc1WhcqJexToV/zGUEDcZJiX0I+J6/uWpRXTP/GVcxAYlaW88iwO
	 Gfz7G+VahKb7yIXLlboIqyOIB3FL3U7YMJoG3SCO1b4mtZd2cF+yi1Ex5Jt68qjHTJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237747;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=VCM49EIbQ5S04JuvhJALgw0VX9ToXUCUujhrfxQmKuM=;
	b=0cWmH81iXEAV56YVIs+6CxFDoy+NfHsMULxf7elBVXKo2xsId8lxJ3qxQQ0glUd7TjhE
	 GVmGGWp2A8/k67nHfUWcHFCDv4vM2ANvKFRTACgxgRzDk+xcFzEcD1eRxxGtEvxmQl3k2
	 b0PvAMi9FT7LuLB0894GHP2NawpdHfSe9FHFviXCG+TJ57bYD7Pd8qHJUBY5DLaD5SBOz
	 s98WQ0yJUmEH0aSpRLKZvYCseT5gX+imprOdu/X12tAn1bMBMrwapFeARyIwslcFNtWPM
	 LX6CjgHDi/iURKzBmBChWa99XED+Ae4p8ZLWdt7piJJMWTD/qTXxg0T/KAx9wAyG70Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=yma82fUS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B642606A685
	for <mm-commits@vger.kernel.org>; Mon, 14 Dec 2026 08:42:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=yma82fUS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C86031F01570;
	Mon, 14 Dec 2026 08:42:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797237746;
	bh=VCM49EIbQ5S04JuvhJALgw0VX9ToXUCUujhrfxQmKuM=;
	h=Date:To:From:Subject;
	b=yma82fUSbz48rWvUVczeeIy4mokb0VM3ZrJXIOQi54k27y2W1Y3SypWb8/RVDJDSe
	 VeJ3viAoDC4+KPNW9F4mgB5f3Y+ae9iphuJmuZimf0LvInh3RvFdRGo6qnHMoczFBk
	 tM/r2hfluqrzwO71ohiohvEp02uwiQyRTVgAidCM=
Date: Mon, 14 Dec 2026 00:42:26 -0800
To: mm-commits@vger.kernel.org,shuah@kernel.org,rppt@kernel.org,
	peterx@redhat.com,panteleev_p@mcst.ru,ljs@kernel.org,kas@kernel.org,
	david@kernel.org,azpijr@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: + selftests-mm-test-uffdio_zeropage-on-a-uffd-wp-marker.patch added to mm-new branch
Message-Id: <20261214084226.C86031F01570@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: selftests/mm: test UFFDIO_ZEROPAGE on a uffd-wp marker
has been added to the -mm mm-new branch.  Its filename is
     selftests-mm-test-uffdio_zeropage-on-a-uffd-wp-marker.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/selftests-mm-test-uffdio_zeropage-on-a-uffd-wp-marker.patch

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
Subject: selftests/mm: test UFFDIO_ZEROPAGE on a uffd-wp marker
Date: Sat, 12 Dec 2026 01:25:00 -0800

Add wp-marker-zeropage to uffd-unit-tests.  On a range registered
MISSING|WP it write-protects an unpopulated page, which leaves a uffd-wp
marker, then resolves it with UFFDIO_ZEROPAGE as a monitor would for a
MISSING fault there.  The ioctl must succeed, the page must read as zero
and pagemap must still show it write-protected.

It runs on anonymous memory with UFFD_FEATURE_WP_UNPOPULATED.  Without
"userfaultfd: let UFFDIO_ZEROPAGE fill a uffd-wp marker" it fails with
-EEXIST.

Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Cc: Peter Xu <peterx@redhat.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Kiryl Shutsemau <kas@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Pavel V. Panteleev <panteleev_p@mcst.ru>
---
Testing (x86_64 KVM guest):

Without "userfaultfd: let UFFDIO_ZEROPAGE fill a uffd-wp marker":

  # failed reason: [UFFDIO_ZEROPAGE on a uffd-wp marker: -17]
  not ok 40 wp-marker-zeropage on anon

and the run carries on to the end: 122 pass, 1 fail.  With it, 123 pass.
No other test changed.

 tools/testing/selftests/mm/uffd-unit-tests.c |   52 +++++++++++++++++
 1 file changed, 52 insertions(+)

--- a/tools/testing/selftests/mm/uffd-unit-tests.c~selftests-mm-test-uffdio_zeropage-on-a-uffd-wp-marker
+++ a/tools/testing/selftests/mm/uffd-unit-tests.c
@@ -404,6 +404,51 @@ static void uffd_wp_unpopulated_test(uff
 	uffd_test_pass();
 }
 
+/*
+ * A monitor resolves a MISSING fault on a uffd-wp marker with
+ * UFFDIO_ZEROPAGE.  If that fails with -EEXIST the fault is retried
+ * forever, so it must fill the page and keep the write protection.
+ */
+static void uffd_wp_marker_zeropage_test(uffd_global_test_opts_t *gopts,
+					 uffd_test_args_t *args)
+{
+	struct uffdio_zeropage zeropage = { 0 };
+	uint64_t value;
+	int pagemap_fd;
+
+	if (uffd_register(gopts->uffd, gopts->area_dst, gopts->page_size,
+			  true, true, false))
+		err("register failed");
+
+	pagemap_fd = pagemap_open();
+
+	wp_range(gopts->uffd, ptr_to_u64(gopts->area_dst), gopts->page_size, true);
+	value = pagemap_get_entry(pagemap_fd, gopts->area_dst);
+	pagemap_check_wp(value, true);
+
+	zeropage.range.start = ptr_to_u64(gopts->area_dst);
+	zeropage.range.len = gopts->page_size;
+	if (ioctl(gopts->uffd, UFFDIO_ZEROPAGE, &zeropage)) {
+		uffd_test_fail("UFFDIO_ZEROPAGE on a uffd-wp marker: %"PRId64,
+			       (int64_t)zeropage.zeropage);
+		goto out;
+	}
+
+	value = pagemap_get_entry(pagemap_fd, gopts->area_dst);
+	if (!(value & PM_UFFD_WP)) {
+		uffd_test_fail("uffd-wp bit lost");
+		goto out;
+	}
+	if (*(volatile char *)gopts->area_dst) {
+		uffd_test_fail("page is not zero");
+		goto out;
+	}
+
+	uffd_test_pass();
+out:
+	close(pagemap_fd);
+}
+
 struct wp_copy_args {
 	uffd_global_test_opts_t *gopts;
 	char *src;
@@ -2749,6 +2794,13 @@ uffd_test_case_t uffd_tests[] = {
 		.mem_targets = MEM_ANON,
 		.uffd_feature_required =
 		UFFD_FEATURE_PAGEFAULT_FLAG_WP | UFFD_FEATURE_WP_UNPOPULATED,
+	},
+	{
+		.name = "wp-marker-zeropage",
+		.uffd_fn = uffd_wp_marker_zeropage_test,
+		.mem_targets = MEM_ANON,
+		.uffd_feature_required =
+		UFFD_FEATURE_PAGEFAULT_FLAG_WP | UFFD_FEATURE_WP_UNPOPULATED,
 	},
 	{
 		.name = "wp-copy-reregister",
_

Patches currently in -mm which might be from akpm@linux-foundation.org are

mips-rename-unroll-to-avoid-clang-pragma-collision.patch
mm-zsmalloc-pin-the-module-once-its-movable_ops-are-registered.patch
powerpc-mm-radix-map-only-the-requested-vmemmap-range-with-base-pages.patch
userfaultfd-fix-lost-wakeup-after-uffdio_writeprotect-unprotect.patch
userfaultfd-dont-wait-on-a-missing-entry-for-a-write-protect-fault.patch
userfaultfd-dont-wait-on-a-missing-entry-for-an-rwp-fault.patch
userfaultfd-let-uffdio_zeropage-fill-a-uffd-wp-marker.patch
userfaultfd-let-uffdio_zeropage-fill-a-uffd-wp-marker-fix.patch
selftests-mm-test-uffdio_zeropage-on-a-uffd-wp-marker.patch
lib-test_xarray-fix-lockdep-splat-in-check_xa_root_offset.patch
afs-do-not-put-error-pointer-after-address-lookup-failure.patch
kernfs-clear-sb_posixacl-on-new-superblocks.patch
drivers-media-v4l2-core-v4l2-vp9c-reduce-inlining.patch

