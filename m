Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798424944;
	b=q/V7Bonm0fqsbjIaVpFxuPiBQXBulKQCIB7pVuuBrHTtti7Q3Lp6bgUDdG0CnNTHH4NQ
	 MZ1ViMSSqF/ZWBGONs7FUvz4/tSdRelNC99mK0wVL4nmf3AXpm5Lv5dnjbgXycAPdlSYU
	 eXES4jDfr4j4WxmMGiHHchWPakPF75arYkNWwGLQoC3qKsyo8r/nJXvZi/038gmrR9tvk
	 qkRORjHmJS8Ng9GEvjNPmCKfEPSF+fdd+C4epYHZJYtkaf411oIjNEN7ellJASbUvWujQ
	 rYFkvBNxMqolx9X9MZGE9MwP5ivG+s4FNExzt/KOmX2C2iGZ0e9cXrqlCPsvkziXjkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798424944;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=bGYiCBvxRJrdyvBTR281ooV7VfweAGkwuoZm4b6cxO0=;
	b=rhQqlVesc4sUVB5xuZpTy5BgPmk5Tk2ETKXSSQ/dLVXlQ6l4Joi6357Hvnlz6KcrrmFk
	 7kSwlL55ai93H9bA8ruCha7hNBBQDGOHZx3m1u2cof6oR9VMb2sFDijWY/eXle9xgUPuF
	 LCSq0tSAF8KndhUEdCI6jRMJCKyW0MClLkAM47gERr9Qh9msfkrrDjdmn6R0QcNKJ2lLf
	 XGWdbdoecaK9iJRjDq1E49GmqPReJWsFfZWX6mrLAWnYcSgh01STbhL0jrnyYaehlIxc9
	 zWHlt5uyukq2YwCcXFmW1o+qJQKP6/av/N5TFGcFfO4Y5OhG+lTkMJ56/lbytuZ+qeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=iT6mvyQA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C7E3606A31F;
	Mon, 28 Dec 2026 02:29:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=iT6mvyQA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C1311F000D9;
	Mon, 28 Dec 2026 02:29:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798424944;
	bh=bGYiCBvxRJrdyvBTR281ooV7VfweAGkwuoZm4b6cxO0=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=iT6mvyQAb80cTIt7xwiI2+SiAqqwQf2SxCZCja0dwikeTazfwuGz7g+BbjZxeqLGa
	 YeWivEjjpDOT5SImR0LBye1mi5FGSt28/ieSvdla5memfl4r9hxHKg3YyqtlwENWgS
	 WqxFkNPkxDkdPfT6ODJGgWDlWdHAgPNp0O6J57Ok=
Date: Sun, 27 Dec 2026 18:29:03 -0800
To: mm-commits@vger.kernel.org,youngjun.park@lge.com,stable@vger.kernel.org,
	ryncsn@gmail.com,nphamcs@gmail.com,kunwu.chan@linux.dev,kunwu.chan@gmail.com,
	kasong@tencent.com,chrisl@kernel.org,baoquan.he@linux.dev,baohua@kernel.org,
	lianux.mm@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261220142710.2727-1-lianux.mm@gmail.com>
References: <20261220142710.2727-1-lianux.mm@gmail.com>
Subject: + mm-swap-mask-the-off-list-bit-when-checking-whether-swap-is-full.patch added to mm-new branch
Message-Id: <20261228022904.0C1311F000D9@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/swap: mask the off-list bit when checking whether swap is full
has been added to the -mm mm-new branch.  Its filename is
     mm-swap-mask-the-off-list-bit-when-checking-whether-swap-is-full.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-swap-mask-the-off-list-bit-when-checking-whether-swap-is-full.patch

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
From: Lian Wang <lianux.mm@gmail.com>
Subject: mm/swap: mask the off-list bit when checking whether swap is full
Date: Sun, 20 Dec 2026 22:26:52 +0800

If try_to_unuse() fails before freeing any slots on a full swap
device, swapoff calls reinsert_swap_info() while the device is
still full.

add_to_avail_list() clears SWAP_USAGE_OFFLIST_BIT with
atomic_long_fetch_and_relaxed(), which returns the old value with
the bit still set. Comparing that value directly with si->pages
puts the full device back on the available list, so subsequent
allocations can keep trying a device with no free slots.

Mask the state bit when comparing the page count. Keep the existing
cmpxchg so that a concurrent free can still make the device available.

Link: https://patch.msgid.link/20261220142710.2727-1-lianux.mm@gmail.com
Link: https://lore.kernel.org/all/f53b388e1bcf6840457fe5041e989a3c0d0cc4df@linux.dev/
Fixes: b228386cf237 ("mm, swap: clean up plist removal and adding")
Signed-off-by: Lian Wang <lianux.mm@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Chris Li <chrisl@kernel.org>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Reviewed-by: Barry Song <baohua@kernel.org>
Acked-by: Kairui Song <kasong@tencent.com>
Reviewed-by: Youngjun Park <youngjun.park@lge.com>
Cc: Nhat Pham <nphamcs@gmail.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Kunwu Chan <kunwu.chan@linux.dev>
Cc: Kairui Song <ryncsn@gmail.com>
Cc: <stable@vger.kernel.org>

 mm/swapfile.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/mm/swapfile.c~mm-swap-mask-the-off-list-bit-when-checking-whether-swap-is-full
+++ a/mm/swapfile.c
@@ -1326,7 +1326,7 @@ static void add_to_avail_list(struct swa
 	 * that updater happen to be here, just skip adding.
 	 */
 	pages = si->pages;
-	if (val == pages) {
+	if ((val & SWAP_USAGE_COUNTER_MASK) == pages) {
 		/* Just like the cmpxchg in del_from_avail_list */
 		if (atomic_long_try_cmpxchg(&si->inuse_pages, &pages,
 					    pages | SWAP_USAGE_OFFLIST_BIT))
_

Patches currently in -mm which might be from lianux.mm@gmail.com are

mm-swap-mask-the-off-list-bit-when-checking-whether-swap-is-full.patch

