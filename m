Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797756230;
	b=Dx2gZTagf1ow9Rk+UIAO/8KGVIv/QdgdZctNMWXE05gMEjz03j5MZ32gLmHCsxaFhEIV
	 fXwk+5R/2fnwRsVBoPPjsHsWWCxuT5uMvTmvapub/EcYj53xQVA8Ralxnv4CkkCEISFbT
	 CF/804nc14lDMOz8YHsXHvxvi5n3YOCb6ZHNtmUslMCqP3lZF8g2fv7TQYZ/mInPhtToM
	 rR8o8Al468jvCurUfsbbpA0mmO+uUJ7Ud+rUgjfP0mXi28vx6p4dnQhVUJVWOGsDCVq4u
	 8c2+1WnRitF6LWaWM1G9HBte8WtnslWmF2Yga9F6ktPW2CVWv27NPAxO9C8VxNhGUyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797756230;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=wU+PluCHPi3F3Hvt2cbtdUzvNOOvnTibxN3k8B9iDQE=;
	b=zyI0N/+3OTPxrAzhQErzPS34s88l/9k5WApx2B2B314AlmOR6mEC8f/a7djP6ViysOHY
	 MNem0Cw0sp5MauaDp4Tqx7dvDVYtEaL4f8RcxslHcfUY4JqfWXN4fnvuDxSmtoKh74ceZ
	 ycsmhR5TSrSL2cHhqQTeKaMg+knDHwdGl/Oz7RyyotABXwH07dDbIGsG8ynZ6qSnfJbwI
	 viFqRHyBiMuXSMBzqe+AnAINp4fJZ01QpxTWdlgrKaHt769EZGQyotfPBWa0Soc9fwrBf
	 hWzq9U3oJapdaug9SpuutzSEzp5ULZ7F59R1IoHlW13AnnInZAZ2EApFQPTKfvXWjeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=cKXKbCcU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD600606A31A;
	Sun, 20 Dec 2026 08:43:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=cKXKbCcU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 262B41F000D9;
	Sun, 20 Dec 2026 08:43:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797756229;
	bh=wU+PluCHPi3F3Hvt2cbtdUzvNOOvnTibxN3k8B9iDQE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=cKXKbCcUFY2WgohZQGAQPJagsF+fySHNpKVDyyd/eUgbBRpb3JN0V139w/V7JujJT
	 s7ms2iJk09KjNm1tt/Ov4aGSomwO5JaZ+dp2k4zgWr1/qD4OoqDqryLUCxNhPFMtM5
	 aiDyVUb/k+fCbLlgXHTxrFwsqAvFtoxTW2RIOM9U=
Date: Sun, 20 Dec 2026 00:43:48 -0800
To: mm-commits@vger.kernel.org,youngjun.park@lge.com,stable@vger.kernel.org,
	shikemeng@huaweicloud.com,rafael@kernel.org,pavel@kernel.org,
	nphamcs@gmail.com,kasong@tencent.com,chrisl@kernel.org,baoquan.he@linux.dev,
	baohua@kernel.org,akpm@linux-foundation.org,wujianyue000@gmail.com
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261220064108.9457-1-wujianyue000@gmail.com>
References: <20261220064108.9457-1-wujianyue000@gmail.com>
Subject: + mm-swap-skip-swap-areas-without-a-block-device-for-hibernation.patch added to mm-hotfixes-unstable branch
Message-Id: <20261220084349.262B41F000D9@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/swap: skip swap areas without a block device for hibernation
has been added to the -mm mm-hotfixes-unstable branch.  Its filename is
     mm-swap-skip-swap-areas-without-a-block-device-for-hibernation.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-swap-skip-swap-areas-without-a-block-device-for-hibernation.patch

This patch will later appear in the mm-hotfixes-unstable branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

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
From: Jianyue Wu <wujianyue000@gmail.com>
Subject: mm/swap: skip swap areas without a block device for hibernation
Date: Sun, 20 Dec 2026 14:41:06 +0800

Attempting to hibernate a system with an active swapfile on a network
filesystem (such as NFS or SMB) crashes the kernel with a NULL pointer
dereference.

Network-backed swapfiles have no underlying block device, so
claim_swapfile() leaves sis->bdev as NULL.  Both find_first_swap() and
__find_hibernation_swap_type() dereference sis->bdev->bd_dev for every
SWP_WRITEOK swap area.  With an active NFSv4 swapfile on an unpatched
kernel, automatic hibernation crashes in find_first_swap() and
SNAPSHOT_SET_SWAP_AREA crashes in __find_hibernation_swap_type() when the
NFS swapfile precedes a valid block swap device:

  BUG: kernel NULL pointer dereference, address: 0000000000000034
  RIP: 0010:find_first_swap+0x64/0x80

  BUG: kernel NULL pointer dereference, address: 0000000000000034
  RIP: 0010:__find_hibernation_swap_type.part.0+0x2e/0x70

Skip active swap areas with sis->bdev == NULL in both lookup helpers. 
Regular swapfiles on block-backed filesystems remain eligible because
their sis->bdev is non-NULL.

Verified with an in-kernel loopback NFSv4 swapfile:
- NFS swapfile only: automatic test_resume returns -ENODEV without oops.
- NFS swapfile before /dev/vda: SNAPSHOT_SET_SWAP_AREA succeeds on
  /dev/vda, and automatic test_resume skips the NFS swapfile and completes
  snapshot write and restore on /dev/vda.

Link: https://patch.msgid.link/20261220064108.9457-1-wujianyue000@gmail.com
Fixes: 21bd900572f3 ("mm: split swap_type_of")
Signed-off-by: Jianyue Wu <wujianyue000@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Christopher Li <chrisl@kernel.org>
Cc: Kairui Song <kasong@tencent.com>
Cc: Kemeng Shi <shikemeng@huaweicloud.com>
Cc: Nhat Pham <nphamcs@gmail.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Barry Song <baohua@kernel.org>
Cc: Youngjun Park <youngjun.park@lge.com>
Cc: Rafael J. Wysocki <rafael@kernel.org>
Cc: Pavel Machek <pavel@kernel.org>
Cc: <stable@vger.kernel.org>

 mm/swapfile.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/mm/swapfile.c~mm-swap-skip-swap-areas-without-a-block-device-for-hibernation
+++ a/mm/swapfile.c
@@ -2308,7 +2308,7 @@ static int __find_hibernation_swap_type(
 	for (type = 0; type < nr_swapfiles; type++) {
 		struct swap_info_struct *sis = swap_info[type];
 
-		if (!(sis->flags & SWP_WRITEOK))
+		if (!(sis->flags & SWP_WRITEOK) || !sis->bdev)
 			continue;
 
 		if (device == sis->bdev->bd_dev) {
@@ -2495,7 +2495,7 @@ int find_first_swap(dev_t *device)
 	for (type = 0; type < nr_swapfiles; type++) {
 		struct swap_info_struct *sis = swap_info[type];
 
-		if (!(sis->flags & SWP_WRITEOK))
+		if (!(sis->flags & SWP_WRITEOK) || !sis->bdev)
 			continue;
 		*device = sis->bdev->bd_dev;
 		spin_unlock(&swap_lock);
_

Patches currently in -mm which might be from wujianyue000@gmail.com are

mm-swap-skip-swap-areas-without-a-block-device-for-hibernation.patch

