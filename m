Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796863047;
	b=mbEBgLkPaun6AvCvL7KeGjssA5zDlJleBrUXlWXnXZcPC3WkvRK4/A8UC60paFDrtOXO
	 o2VZnCCI0vHUaccrwMSsdj8qNBjNZ5DmNhIPW5EMcxYRO/KS3JWCCiCfzEj88ow9TkA1u
	 ZKlpcQVy6vyjShL4LEpntGvbY34tn7BmbgfCDPuirN+ZtM2TNen99tRUGr3GgxnQhk2s4
	 CbZ5LHGGAjuftsTY1Kf55ypaSe/mm3GBF+jldURPfjJZ8G/ykdnNt8tFjwReLJ6MiS79V
	 GgZLai2+AkuM/p6IddIi3x5JtcPvyhJX6HYQ9y0YXssQUHJdrSnR2goc/LL5Bop+pkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796863047;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=LwMNZEyN9gFt9pBNyWtxxiu289xml2FDbeEJSYg8saM=;
	b=p3qbajCbXzVPfU85dnqsFXvuGmFcmtYGGWLMkncPq9/Jd6kQGTpT9kPXwBrktI5aeMx1
	 IObwQ/RsbiKcTyn0UP45apw8W8BRf62Vv9H1THCbHHCc0A8LZGiGz22+FIJbq70t332PS
	 wlXVVaNPUWsdgmoCnHCTyF4wpxiU/6TQGMg8U+9n2H/zfOMCQo6LC4TxMx9s4joJ+yUsZ
	 tjTyOLQ5dqNB8zDELXhyZkhk6PkcIefprFIFAJ/SAPuLrFLBNu3Jg00s6C5qea18yh8m4
	 kiUUQE6E6rcYwXjnGgZeIHs5VW7o8b3yQsvNEXqdSoh/1G2cmdxfxehxfvjBKLBZSHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=EUOwAnsp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D582606A323;
	Thu, 10 Dec 2026 00:37:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=EUOwAnsp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 723851F0092B;
	Thu, 10 Dec 2026 00:37:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796863046;
	bh=LwMNZEyN9gFt9pBNyWtxxiu289xml2FDbeEJSYg8saM=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=EUOwAnsp3aBNq2iWBoo4NZA4Bs63ihK1ryXP+vpEz10CKE/cB2YmXqQKtMSb5dghg
	 wyUcqHccT6dhmymk9b7gypFc4weGDX9/+V+RYAq7KtTUNDNbAr81yXQQbEg/ENPtj6
	 opUenZc9MB+OwDH38EYDd/Z66CkeX0gN/ezZxb7A=
Date: Wed, 09 Dec 2026 16:37:25 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,phillip@squashfs.org.uk,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261209235049.821595-2-phillip@squashfs.org.uk>
References: <20261209235049.821595-2-phillip@squashfs.org.uk>
Subject: + squashfs-fix-regression-in-squashfs_copy_cache.patch added to mm-nonmm-unstable branch
Message-Id: <20261210003726.723851F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: Squashfs: fix regression in squashfs_copy_cache()
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     squashfs-fix-regression-in-squashfs_copy_cache.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/squashfs-fix-regression-in-squashfs_copy_cache.patch

This patch will later appear in the mm-nonmm-unstable branch at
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
From: Phillip Lougher <phillip@squashfs.org.uk>
Subject: Squashfs: fix regression in squashfs_copy_cache()
Date: Wed, 09 Dec 2026 23:50:27 +0000

Patch series "Squashfs: fix a lot of AI issues and AI style issues", v5.

This is the v5 patch-set taking into account AI driven feedback
(Sashiko and Claude Fable) from the previous v3 and v4 patch-sets.

The AI driven changes to this patch-set are as follows:

1. Sashiko on the v4 patch-set.

v4 issues:

https://sashiko.dev/#/patchset/20261125014737.347231-1-phillip%40squashfs.org.uk

1.1 Complaints about lack of Fixes: tags

Andrew Morton asked me to remove the Fixes: tags from all patches that
were not destined for stable.  Hence I removed them all from the
intermediary v4 patch-set as none were destined for stable.  This
patch-set has added a Fixes: tag for patch [01/23] which is intended
for stable.

1.2 SQUASHFS_INVALID_BLK being used as a no-xattrs sentinel.

The code has been updated to use an inode flag.

1.3 Incomplete sanity checking against squashfs_i(inode)->xattr_size

This has been rejected for the reasons that the Claude Fable AI later
raised.  There is no guarantee that Squashfs filesystems generated using
third-party implementations are 100% correct here, and more explict
checking may break these.

2. Claude Fable on the v3 patch-set

2.1 Tightening of fragment index table sanity check to not allow padding

Due to the previously mentioned reasons that filesystems generated using
third-party implementations may not be 100% correct, the tightening of
the sanity check has been removed.

2.2  Rejection of full size compressed blocks

If a block compresses to be equal to the uncompressed size there isn't
any data saving using the compressed data.  But again filesystems
generated using third-party implementations may not be 100% correct,
and so this sanity check has been removed.

2.3 Removal of checking every index entry with its neighbour if a cache
    is used

Extra commit message comments added to patches [19/23] - [21/23]
describing why this is now unnecessary. This is:

When a 4 page cache is used, the index table is not fully scanned for
correctness. This is because there are now sanity checks within the
code which do the same thing, and the fact that memory is limited to a
maximum of four pages make it unnecessary.  Previously, the scan of the
index table was part of the mount time checks to ensure malicious
alteration of the table entry count within the super-block couldn't on
its own force the code to make a large memory allocation, because the
entire index on disk also had to match the table entry count, which is
much more difficult to achieve.

2.4 Move regression fix patch

Regression fix patch [22/23] has been moved to [01/23], and it is now
independent of the other patches.

2.5 [01/23] squashfs_compressed_size() isn't a pure conversion of
    SQUASHFS_COMPRESSED_SIZE()

The conversion of the SQUASHFS_COMPRESSED_SIZE macro also removes some
obsolete code which was used only by Squashfs v1.x filesystems.

A commit message comment has been added.

2.6 [10/23]'s reproducer says fragment_table_start is at offset 72

Reproducer comment fixed.

2.7 [20/23] has "Read fragment indexes into memory" in the xattr code.

Comment fixed.

2.8 Patches [19/23], [20/23], [21/23] Introduce variables of the same
    name holding different values

Variables renamed to avoid confusion, for example
msblk->lookup_table_start renamed to msblk->lookup_blocks_start.

3. Additional changes

3.1 Patch [15/23]

Add commit comment that the reproducer needs a 64-bit architecture using
4K pages to create the exploit.

3.2 Patch [16/23]

Rewrite reproducer so that it doesn't rely on the removed sanity check
to produce the exploit.

3.3 Patches [19/23], [20/23], [21/23]

New functions renamed to avoid confusion, for example
squashfs_inode_lookup_start() renamed to squashfs_get_lookup_block().

4. Patch-set description

This large patch-set is inspired by the recent spate of AI generated
code reports.  Four of the patches directly fix AI reported issues, and
the rest have been found manually by a read-through and testing of the
code.

In all cases (except patches 2 - 9, 19 - 21) the patches deal with
over-sights relating to variable overflow, arithmetic overflow, variable
signedness or just lack of sanity checking of data read from disk.
These can cause the code to fail, and which could be used as a potential
exploit.

Patches 19, 20, and 21 fix potential excessive memory use exploits.  The
code in question was written in the early days when Squashfs filesystems
were small, but with very large filesystems it could try to allocate
memory in excess of 4 MiB, and up to 64 MiB.

The patches can be broken down as follows:

Patch 1 is a fix for a regression introduced in folio conversion.  It
is independent of the other patches, and it is targetted for stable.

Patches 2 - 6 are preparatory patches.  They convert old fashioned
#define macros into inline functions.  These being typed make widths and
signedness explicit, and allow additional checking to be added in later
patches.

Patch 8 fixes an incorrect offset value in TRACE statements in
squashfs_read_inode().  This was new to the v2 patch-set.

Patch 9 was new to the v3 patch-set.  The patch is an attempt to stop
Sashiko from getting stuck in logical contradictions when some
sanity checks are introduced later.

Patches 10 - 18 fix various issues relating to variable overflow,
arithmetic overflow and add additional sanity checking to prevent these
issues from occurring.

Patches 19 - 21 remove the excessive allocation of memory by introducing
caches, which limit the maximum usage to 4 pages.

Patch 22 was new to the v2 patch-set.  It deals with some issues Sashiko
reported in the original patch-set.

Patch 23 was also new to the v2 patch-set.  It adds an additional belts
and braces sanity check.

Patches 10 - 22 have reproducers which show how the existing code faults
can be exploited, in some cases which can allow a Squashfs filesystem
to be tampered with to make files readable by unprivileged users.


This patch (of 23):

In a recent commit updating the code to use folios, the bytes variable
was changed from signed to unsigned in squashfs_copy_cache().

The bytes variable is used in a loop where PAGE_SIZE bytes are
subtracted from it each time around the loop, and where the loop
terminates once bytes is less than or equal to zero.

The effect of the change in signedness is bytes no longer becomes
negative when it is not a multiple of PAGE_SIZE, and the loop does not
terminate when it should do, and instead folios are created and filled
after file EOF.

These beyond EOF folios are not visible to user-space and hence this is
a silent regression.

This commit fixes the code to only subtract the minimum of bytes or
PAGE_SIZE, and which ensures the variable does not underflow.

Link: https://lore.kernel.org/20261209235049.821595-1-phillip@squashfs.org.uk
Link: https://patch.msgid.link/20261209235049.821595-2-phillip@squashfs.org.uk
Fixes: 5641371fd0b3 ("squashfs; convert squashfs_copy_cache() to take a folio")
Signed-off-by: Phillip Lougher <phillip@squashfs.org.uk>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: <stable@vger.kernel.org>

 fs/squashfs/file.c |   10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

--- a/fs/squashfs/file.c~squashfs-fix-regression-in-squashfs_copy_cache
+++ a/fs/squashfs/file.c
@@ -398,6 +398,7 @@ void squashfs_copy_cache(struct folio *f
 	struct squashfs_sb_info *msblk = inode->i_sb->s_fs_info;
 	int i, mask = (1 << (msblk->block_log - PAGE_SHIFT)) - 1;
 	int start_index = folio->index & ~mask, end_index = start_index | mask;
+	size_t avail;
 
 	/*
 	 * Loop copying datablock into pages.  As the datablock likely covers
@@ -405,12 +406,13 @@ void squashfs_copy_cache(struct folio *f
 	 * grab the pages from the page cache, except for the page that we've
 	 * been called to fill.
 	 */
-	for (i = start_index; i <= end_index && bytes > 0; i++,
-			bytes -= PAGE_SIZE, offset += PAGE_SIZE) {
+	for (i = start_index; i <= end_index && bytes; i++,
+			bytes -= avail, offset += avail) {
 		struct folio *push_folio;
-		size_t avail = buffer ? min(bytes, PAGE_SIZE) : 0;
 		bool updated = false;
 
+		avail = min(bytes, PAGE_SIZE);
+
 		TRACE("bytes %zu, i %d, available_bytes %zu\n", bytes, i, avail);
 
 		push_folio = (i == folio->index) ? folio :
@@ -424,7 +426,7 @@ void squashfs_copy_cache(struct folio *f
 		if (folio_test_uptodate(push_folio))
 			goto skip_folio;
 
-		updated = squashfs_fill_page(push_folio, buffer, offset, avail);
+		updated = squashfs_fill_page(push_folio, buffer, offset, buffer ? avail : 0);
 skip_folio:
 		folio_end_read(push_folio, updated);
 		if (i != folio->index)
_

Patches currently in -mm which might be from phillip@squashfs.org.uk are

squashfs-fix-regression-in-squashfs_copy_cache.patch
squashfs-convert-squashfs_compressed_-to-inline-functions.patch
squashfs-convert-squashfs_inode_-and-squashfs_mkinode-to-inline-functions.patch
squashfs-convert-squashfs_fragment_-to-inline-functions.patch
squashfs-convert-squashfs_lookup_-to-inline-functions.patch
squashfs-convert-squashfs_id_-to-inline-functions.patch
squashfs-convert-squashfs_xattr_-to-inline-functions.patch
squashfs-fix-offset-in-squashfs_read_inode-trace-statements.patch
squashfs-dont-compute-start-or-alloc-memory-on-empty-directory-or-index.patch
squashfs-fix-fragment-bytes-overflow-on-32-bit-architectures.patch
squashfs-fix-fragment-index-table-length-too-large-exploit.patch
squashfs-sanity-check-inode-metadata-block-location.patch
squashfs-sanity-check-directory-metadata-block-location.patch
squashfs-widen-xattr-count-variables-and-add-sanity-check.patch
squashfs-very-large-files-can-exceed-an-int-or-size_t.patch
squashfs-add-more-sanity-checking-to-squashfs_block_size.patch
squashfs-sanity-check-fragment-block-location-and-range.patch
squashfs-sanity-check-block-list-sizes-and-range.patch
squashfs-dont-store-large-export-table-indexes-in-memory.patch
squashfs-dont-store-large-fragment-table-indexes-in-memory.patch
squashfs-dont-store-large-xattr-id-table-indexes-in-memory.patch
squashfs-fix-variables-in-directory-code-and-add-more-sanity-checks.patch
squashfs-check-index-isnt-greater-than-s64_max-in-squashfs_read_data.patch

