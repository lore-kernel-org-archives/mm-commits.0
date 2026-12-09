Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795035;
	b=tE6vodhKw3gM9DCm1/mlEatiyZ2LQgXmkcAg+Xpkvwn/Y494ns7Tnr7rMaqI8WSTvqwC
	 y2iGNK+QSkRgNA+0bwhW4ucSBD+InxEtA2RQJgk3KhYJrCI6jN2QPuFL9k3mb1TZ1SJPP
	 lZbbyFdkgUcskA52c2bW3FOjUS43BzX40dGVJVgrl5WuTUBSlS43VZP9F+3z4NlUPSTOE
	 ISHPczOfa8QFSQwT035i8XM7SQOtOYHsLXZM7zZX555j7S+M9A76arSVxIHy2hItfgwgw
	 ur2wOdRL3nqQNWbfqnnFrygv0prKFg5++C4sIFfBu86/bjJ5Lzj/L63rFR0EFJSnnuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795035;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=O2slS/1JGo9x3Z9FS848KNjsuKUhREZ32kVj7m895Fo=;
	b=HM691+6ThjlNl6tbAGuOr26zIeU73oBo+OdEyBvwT+FyRlNdxTSaVu1CBez8TdZwL/J3
	 ihAkMGdwyDvJME8BPde7U+GgXlLtyl1xrWHTPFxP1vFGFJj4AhRhE/5BFE8LYNgHdVvJq
	 QjS8IiXNR33Mx4YCDrU3qTmwjbhmqe6weYoiEh8O9uZwNPFrWAui3tutx3Rd2Qz94VBml
	 b2Z3QX7R5HzGHxDb/DUEtiKTVdfi/njEp5tewZPqzwUDLeDGS2Hmml4Mer1i6BwH4vrjK
	 e89AYR+GMBKU5g7lOGzCfXYkVFJ6F4M/JJZA41EWTIwbpO0iNgo7QR8AS5GqEmogLyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=fqhELSmt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B52D5606A333
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:43:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=fqhELSmt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 800C41F0092B;
	Wed,  9 Dec 2026 05:43:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795035;
	bh=O2slS/1JGo9x3Z9FS848KNjsuKUhREZ32kVj7m895Fo=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=fqhELSmtdtaxQFGPjm0KB3yM8o/xK5E+qbTksyVhzYsAImVi6bNuXbh5wdMxD9th6
	 H2C/4ktmTkWyGIL0F7CqvFEYUjCpMn43rFStYtenieyywqmW+kcY9i5Ds7uPTpuqlB
	 f/1c21FLql6kd0MV4lxyfUwLL3t6C6iM96k3thBc=
Date: Tue, 08 Dec 2026 21:43:55 -0800
To: mm-commits@vger.kernel.org,wujianyue000@gmail.com,
	shikemeng@huaweicloud.com,ryncsn@gmail.com,nphamcs@gmail.com,
	kasong@tencent.com,david@kernel.org,chrisl@kernel.org,baoquan.he@linux.dev,
	baohua@kernel.org,youngjun.park@lge.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261104-swap-hibernation-slots-v4-2-0ba9393609e1@tencent.com>
References: <20261104-swap-hibernation-slots-v4-2-0ba9393609e1@tencent.com>
Subject: [merged mm-stable] mm-swap-give-hibernation-swap-slots-their-own-swap-table-entry-type.patch removed from -mm tree
Message-Id: <20261209054355.800C41F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm, swap: give hibernation swap slots their own swap table entry type
has been removed from the -mm tree.  Its filename was
     mm-swap-give-hibernation-swap-slots-their-own-swap-table-entry-type.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Youngjun Park <youngjun.park@lge.com>
Subject: mm, swap: give hibernation swap slots their own swap table entry type
Date: Wed, 04 Nov 2026 00:25:46 +0800

swap_alloc_hibernation_slot() stores a fake shadow in the slot it hands
out.  An anon slot swapped out with no workingset shadow looks exactly the
same, so nothing in mm can tell the two apart.

Give hibernation slots their own type.  Bit 4 and every bit above it are
set, except the count field, which stays 0.  Bits 0 to 3 are taken by the
shadow, PFN, pointer and bad marks, so bit 4 is the first free one.  The
type holds no data, so the value alone says what it is.

The entry has no swap count.  Hibernation only allocates and frees a slot,
so a count would never change.  swap_free_hibernation_slot() frees the slot
directly, there is no count to put first.

The slot is no longer a shadow, so the previous patch keeps it out of the
swap cache.  The count field stays 0 as well, so code that reads the count
without checking the type sees an unused slot instead of one at
SWP_TB_COUNT_MAX, and a wrong put is caught by the existing underflow
check.

[kasong@tencent.com: renamed the layout entry to HIB and reworded its doc]
Link: https://patch.msgid.link/20261104-swap-hibernation-slots-v4-2-0ba9393609e1@tencent.com
Signed-off-by: Youngjun Park <youngjun.park@lge.com>
Signed-off-by: Kairui Song <kasong@tencent.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Kairui Song <kasong@tencent.com>
Link: https://lore.kernel.org/linux-mm/abp7aDgYLrxF3Me8@KASONG-MC4/
Acked-by: Kairui Song <kasong@tencent.com>
Reviewed-by: Nhat Pham <nphamcs@gmail.com>
Cc: Chris Li <chrisl@kernel.org>
Cc: Kemeng Shi <shikemeng@huaweicloud.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Barry Song <baohua@kernel.org>
Cc: Jianyue Wu <wujianyue000@gmail.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Kairui Song <ryncsn@gmail.com>

 mm/swap_table.h |   14 ++++++++++++++
 mm/swapfile.c   |   13 +++++++------
 2 files changed, 21 insertions(+), 6 deletions(-)

--- a/mm/swapfile.c~mm-swap-give-hibernation-swap-slots-their-own-swap-table-entry-type
+++ a/mm/swapfile.c
@@ -990,7 +990,7 @@ static bool __swap_cluster_alloc_entries
 	 * upon folio unmap.
 	 *
 	 * Else, it's a exclusive order 0 allocation for hibernation.
-	 * The slot starts with count == 1 and never increases.
+	 * The slot carries no swap count and is freed by offset.
 	 */
 	if (likely(folio)) {
 		order = folio_order(folio);
@@ -1002,8 +1002,8 @@ static bool __swap_cluster_alloc_entries
 		order = 0;
 		nr_pages = 1;
 		swap_cluster_assert_empty(ci, ci_off, 1, false);
-		/* Fake shadow placeholder with no flag, hibernation does not use the zeromap */
-		__swap_table_set(ci, ci_off, __swp_tb_mk_count(shadow_to_swp_tb(NULL, 0), 1));
+		/* Exclusively owned by hibernation, must never enter the swap cache */
+		__swap_table_set(ci, ci_off, SWP_TB_HIB);
 	} else {
 		/* Allocation without folio is only possible with hibernation */
 		WARN_ON_ONCE(1);
@@ -2009,9 +2009,11 @@ void __swap_cluster_free_entries(struct
 		old_tb = __swap_table_get(ci, ci_off);
 		/*
 		 * Freeing is done after release of the last swap count
-		 * ref, or after swap cache is dropped
+		 * ref, or after swap cache is dropped. A hibernation slot
+		 * has no count and is freed directly by its owner.
 		 */
-		VM_WARN_ON(!swp_tb_is_shadow(old_tb) || __swp_tb_get_count(old_tb) > 1);
+		VM_WARN_ON(!swp_tb_is_hibernation(old_tb) &&
+			   (!swp_tb_is_shadow(old_tb) || __swp_tb_get_count(old_tb) > 1));
 
 		/* Resetting the slot to NULL also clears the inline flags. */
 		__swap_table_set(ci, ci_off, null_to_swp_tb());
@@ -2281,7 +2283,6 @@ void swap_free_hibernation_slot(swp_entr
 	pgoff_t offset = swp_offset(entry);
 
 	ci = swap_cluster_lock(si, offset);
-	__swap_cluster_put_entry(ci, offset % SWAPFILE_CLUSTER);
 	/*
 	 * A slot with a folio in the swap cache is freed when the folio
 	 * leaves the cache, the same rule swap_put_entries_cluster() follows.
--- a/mm/swap_table.h~mm-swap-give-hibernation-swap-slots-their-own-swap-table-entry-type
+++ a/mm/swap_table.h
@@ -30,6 +30,7 @@ struct swap_memcg_table {
  * PFN:      |SWAP_COUNT|Z|------ PFN -------|10| - Cached slot
  * Pointer:  |----------- Pointer ----------|100| - (Unused)
  * Bad:      |------------- 1 -------------|1000| - Bad slot
+ * HIB:      |    0     |------- 1 -------|10000| - Hibernation slot
  *
  * COUNT is `SWP_TB_COUNT_BITS` long, Z is the `SWP_TB_ZERO_FLAG` bit,
  * and together they form the `SWP_TB_FLAGS_BITS` wide flags field.
@@ -54,6 +55,11 @@ struct swap_memcg_table {
  *   aligned pointers.
  *
  * - Bad: Swap slot is reserved, protects swap header or holes on swap devices.
+ *
+ * - HIB: Swap slot is reserved by hibernation for the suspend image. It is a
+ *   special pin, like the swap cache pin: the allocator treats the non-NULL
+ *   entry as in use, but the slot is never duplicated and never enters the
+ *   swap cache. The count stays 0, so a stray put trips the underflow check.
  */
 
 /* NULL Entry, all 0 */
@@ -81,6 +87,9 @@ struct swap_memcg_table {
 /* Bad slot: ends with 0b1000 and rests of bits are all 1 */
 #define SWP_TB_BAD		((~0UL) << 3)
 
+/* Hibernation slot: ends with 0b10000, no count, rests of bits are all 1 */
+#define SWP_TB_HIB		(((~0UL) << 4) & ~SWP_TB_COUNT_MASK)
+
 /* Macro for shadow offset calculation */
 #define SWAP_COUNT_SHIFT	SWP_TB_FLAGS_BITS
 
@@ -166,6 +175,11 @@ static inline bool swp_tb_is_bad(unsigne
 	return swp_tb == SWP_TB_BAD;
 }
 
+static inline bool swp_tb_is_hibernation(unsigned long swp_tb)
+{
+	return swp_tb == SWP_TB_HIB;
+}
+
 static inline bool swp_tb_is_countable(unsigned long swp_tb)
 {
 	return (swp_tb_is_shadow(swp_tb) || swp_tb_is_folio(swp_tb) ||
_

Patches currently in -mm which might be from youngjun.park@lge.com are


