Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797226017;
	b=Ul9hUcfWhmGogFlexhoTB73V6aZChI2xZh8lv1K3Osl36XWO0y7b846vlNnZxg3CX6lB
	 n6xfkTZYD+OBz3nqROIv+luhYY9ABtGnGGiqVPB9N7EX6LUvJ3oeBMrEXB8hoxEFZWP6q
	 /Moyu+qnys60I+bHny9DddoPUJrSyDg5U7KDBRSHCEla2Hjrhuuircx832spRq7a+/rnL
	 3h+Qy0lNWkEly64AbhdeJnC0x5F1JyU4sEM3uiYl7psJ+ZTDSNtz+8k/4bPUPORvcpwad
	 ekCSqkS32u8GHAJza3YkPL4IRAXbCSvX6u5inlUIrh45igmJ3+gKKkdT+fhRb9g6Fxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797226017;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=LWuc8Jia0A+OzoGoOeMH16snVU0GlkffXJmWPQfYKmE=;
	b=FtnpcjYLb6rC0Qj/dedVs8YolIOU+fxQk3oq2X2VDYvXSpQmAazum5C81hhcsw21QtlN
	 xX8gNrDH/2ZtIoV6uvhwefAwJqsdUftv7tdDVDdE70IvLOV7gOzyrE7sd6GxDUC0ML1m0
	 WeXT4U4qEuzrn/vF1frsAuxp9n1l69opUXV+BQuDsdp38lcbHke41U8veinGb1YszxwAL
	 3TKEJuvGqJcY4WT3c7o1iBXxAMsSQisbhviZ8QU6miRV3dKXlOsU6ICelPgxpIlcwHUQ+
	 auzV13OUomM1PuoMOpzpciwY/CqJ8hWI7f4mFeASTyN6G7GCpPQs72Ci7d6heDbwJpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=AFFxUPTB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 303BB606A31D
	for <mm-commits@vger.kernel.org>; Mon, 14 Dec 2026 05:26:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=AFFxUPTB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B922B1F00936;
	Mon, 14 Dec 2026 05:26:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797226016;
	bh=LWuc8Jia0A+OzoGoOeMH16snVU0GlkffXJmWPQfYKmE=;
	h=Date:To:From:Subject;
	b=AFFxUPTBJF/e/vnIRGZ3xDMdhSBVS37BfdZJtyBrwruj+C21RaXSPawA0IFM7Ye5t
	 3pUDftGJn3vBKZBbTMcf0Kn+sp9korQiI3AM6TyAsCOX87iEs8z/3xOddEWUPsYH5U
	 /afbHLHVgCCQ1U+jTewfD3F3jXf1J6cfKbf1Dz+M=
Date: Sun, 13 Dec 2026 21:26:56 -0800
To: mm-commits@vger.kernel.org,willy@infradead.org,nickolai@csail.mit.edu,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: + lib-test_xarray-fix-lockdep-splat-in-check_xa_root_offset.patch added to mm-new branch
Message-Id: <20261214052656.B922B1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: lib/test_xarray: fix lockdep splat in check_xa_root_offset()
has been added to the -mm mm-new branch.  Its filename is
     lib-test_xarray-fix-lockdep-splat-in-check_xa_root_offset.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/lib-test_xarray-fix-lockdep-splat-in-check_xa_root_offset.patch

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
Subject: lib/test_xarray: fix lockdep splat in check_xa_root_offset()
Date: Sun, 13 Dec 2026 18:31:00 -0800

Loading test_xarray.ko on a CONFIG_PROVE_LOCKING=y kernel gives

  INFO: trying to register non-static key.
  The code is fine but needs lockdep annotation, or maybe
  you didn't initialize this object before use?
  turning off the locking correctness validator.

at the first xa_store() in check_xa_root_offset(), and lockdep stays off
until the next boot.

check_xa_root_offset() puts its temporary XArray on the stack and
initializes it with DEFINE_XARRAY().  That is a static initializer, so
lockdep has a key for xa_lock only if the XArray is in static storage.
Make it static, like the other XArrays in this file.

Fixes: 684bfc92be9b ("lib/test_xarray: check the offset of new root nodes")
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Nickolai Zeldovich <nickolai@csail.mit.edu>
---
Tested on x86_64 with CONFIG_PROVE_LOCKING=y and CONFIG_KASAN=y: loading
test_xarray.ko without this patch gives the lockdep splat below; with it
there is no lockdep output, and the module passes "XArray: 158825714 of
158825714 tests passed" on two loads in a row.

The whole dump, x86_64, CONFIG_PROVE_LOCKING=y, insmod test_xarray.ko:

[  464.663696] INFO: trying to register non-static key.
[  464.664648] The code is fine but needs lockdep annotation, or maybe
[  464.665772] you didn't initialize this object before use?
[  464.666749] turning off the locking correctness validator.
[  464.667744] CPU: 1 UID: 0 PID: 602 Comm: insmod Not tainted 7.4.0-rc6-g1fda7e888059-dirty #1 PREEMPT(full)
[  464.669474] Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
[  464.671132] Call Trace:
[  464.671595]  <TASK>
[  464.672001]  dump_stack_lvl+0x66/0xa0
[  464.672695]  register_lock_class+0x6b6/0x7a0
[  464.673481]  __lock_acquire+0xa0/0x1b20
[  464.674189]  ? lock_release+0x143/0x2b0
[  464.674901]  lock_acquire+0x1a5/0x330
[  464.675577]  ? xa_store+0x1b/0x50
[  464.676197]  _raw_spin_lock+0x33/0x40
[  464.676880]  ? xa_store+0x1b/0x50
[  464.677496]  xa_store+0x1b/0x50
[  464.678085]  ? __pfx_init_module+0x10/0x10 [test_xarray]
[  464.679057]  check_xa_root_offset.constprop.0+0x9d/0x5c0 [test_xarray]
[  464.680235]  ? __pfx_check_xa_root_offset.constprop.0+0x10/0x10 [test_xarray]
[  464.681525]  ? __pfx_check_xa_shrink.constprop.0+0x10/0x10 [test_xarray]
[  464.682739]  ? _raw_spin_unlock+0x2d/0x50
[  464.683469]  ? __pfx_init_module+0x10/0x10 [test_xarray]
[  464.684431]  ? __pfx_init_module+0x10/0x10 [test_xarray]
[  464.685394]  xarray_checks+0x22/0x100 [test_xarray]
[  464.686284]  do_one_initcall+0xce/0x450
[  464.686992]  ? __pfx_do_one_initcall+0x10/0x10
[  464.687807]  ? __kmalloc_cache_noprof+0x2b5/0x610
[  464.688665]  ? do_init_module+0x98/0x860
[  464.689380]  ? kasan_unpoison+0x27/0x60
[  464.690088]  do_init_module+0x281/0x860
[  464.690795]  ? __pfx_do_init_module+0x10/0x10
[  464.691588]  ? load_module+0x5b9f/0x73d0
[  464.692307]  ? kfree+0x27f/0x5c0
[  464.692911]  load_module+0x58b7/0x73d0
[  464.693599]  ? __pfx_load_module+0x10/0x10
[  464.694354]  ? security_file_permission+0x2e/0x40
[  464.695214]  ? kernel_read_file+0x3ff/0x8f0
[  464.695991]  init_module_from_file+0x15b/0x180
[  464.696872]  ? __pfx_init_module_from_file+0x10/0x10
[  464.697776]  ? __lock_acquire+0xfb7/0x1b20
[  464.698521]  ? idempotent_init_module+0x5e9/0x770
[  464.699379]  ? lock_release+0x143/0x2b0
[  464.700083]  ? lockdep_init_map_type+0x5c/0x250
[  464.700911]  ? do_raw_spin_unlock+0x58/0x220
[  464.701665]  idempotent_init_module+0x22d/0x770
[  464.702386]  ? cred_has_capability.isra.0+0x138/0x240
[  464.703192]  ? __pfx_idempotent_init_module+0x10/0x10
[  464.704004]  ? __pfx_cred_has_capability.isra.0+0x10/0x10
[  464.704864]  __x64_sys_finit_module+0xbf/0x120
[  464.705572]  ? do_syscall_64+0xa0/0x650
[  464.706193]  do_syscall_64+0x10b/0x650
[  464.706803]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[  464.707605] RIP: 0033:0x7f00b7f1a439
[  464.708191] Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 8b 0d a7 69 0d 00 f7 d8 64 89 01 48
[  464.711072] RSP: 002b:00007ffc991b2248 EFLAGS: 00000246 ORIG_RAX: 0000000000000139
[  464.712255] RAX: ffffffffffffffda RBX: 000055564b008490 RCX: 00007f00b7f1a439
[  464.713378] RDX: 0000000000000000 RSI: 000055563fd9b32b RDI: 0000000000000003
[  464.714496] RBP: 0000000000000000 R08: 0000000000000000 R09: 00007f00b7ff85c0
[  464.715619] R10: 0000000000000000 R11: 0000000000000246 R12: 000055563fd9b32b
[  464.716746] R13: 0000000000000000 R14: 000055564b007400 R15: 0000000000000003
[  464.717867]  </TASK>
[  481.866453] XArray: 158825714 of 158825714 tests passed

 lib/test_xarray.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/lib/test_xarray.c~lib-test_xarray-fix-lockdep-splat-in-check_xa_root_offset
+++ a/lib/test_xarray.c
@@ -372,7 +372,7 @@ static noinline void check_xa_shrink(str
 
 static noinline void check_xa_root_offset(struct xarray *xa)
 {
-	DEFINE_XARRAY(tmp);
+	static DEFINE_XARRAY(tmp);
 	struct xa_node *node;
 
 	/* Free two nodes with non-zero offsets so the slab can reuse them */
_

Patches currently in -mm which might be from akpm@linux-foundation.org are

mips-rename-unroll-to-avoid-clang-pragma-collision.patch
mm-zsmalloc-pin-the-module-once-its-movable_ops-are-registered.patch
powerpc-mm-radix-map-only-the-requested-vmemmap-range-with-base-pages.patch
userfaultfd-fix-lost-wakeup-after-uffdio_writeprotect-unprotect.patch
userfaultfd-dont-wait-on-a-missing-entry-for-a-write-protect-fault.patch
userfaultfd-dont-wait-on-a-missing-entry-for-an-rwp-fault.patch
selftests-mm-test-uffdio_zeropage-on-a-uffd-wp-marker.patch
userfaultfd-let-uffdio_zeropage-fill-a-uffd-wp-marker.patch
radix-tree-test-suite-check-that-xarray-nodes-are-unlinked-before-they-are-freed.patch
lib-test_xarray-fix-lockdep-splat-in-check_xa_root_offset.patch
ipc-sem-recheck-access-of-sleeping-semops-after-ipc_set-fix.patch
afs-do-not-put-error-pointer-after-address-lookup-failure.patch
kernfs-clear-sb_posixacl-on-new-superblocks.patch
drivers-media-v4l2-core-v4l2-vp9c-reduce-inlining.patch

