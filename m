Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942354;
	b=saE0voFUG1zl/XExwbxISvizSSNEHyEV3HqJZl+SzGzrH3X+FBL9I4kvLslk6tlHXvGm
	 /R68F8xvD5K+ITkLWqxFj0Vf0AL/PWdTVacMlqOIuZu7ZwVZZ9MAWKn4ufX0PYfgkmbVK
	 ItL/lUwACpQQXWPwDF8ffWceQAgav+MZvEfoBKMI8TiCR8dbbxVxFz/VVaMv/vN709HSO
	 zZLmc24uLQoL5WXvzz9r8JP2GqRwKjQ4gZH/ynqsV7U3bN9nxXEfHeCpZgmNrywjMkyC1
	 ZBeHHaIFlmBQPC6o6gkQTFmdPDEWNJHrJ1i0AFgAgPL+s/ta8JNqDiiZhNB7l52SLUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942354;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=gGq9uwxshyA8Rhm5f8dQZoR0PKE/H+h62jQznAiws+w=;
	b=oK90MY7ErO1WeH6O2/2Mmnt7FkS1B/RiDmCHn/u+nsWuABsTn3/u4HgxGIGvej/PE9vw
	 d6R0qanpiimvlQW2BpYcfKWaJgILTNE98dsAc83JlpJSSg+j4tIhBLP/Hvo35mmwDoKcW
	 rfldUaeqW+coMurR1n6ZtJTZCi0LgS+br9nf/FJrkTiRi+iAUj6kOqtWGHdO9THV5OTN7
	 xPpusm5zFpNJm3O1SWDGtqYZUBLvSs6vJfzQYprN1T5cwMTJv1pPasIT/NijrXC947a74
	 Y5slSc01vBU7r7S7Wam3fCxgBR01V08/eF7kyUuUC54186jD9CFBkeGAxt5gbzDyvcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=n71UmciY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B08C606A32E
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:39:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=n71UmciY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 087291F00936;
	Thu, 10 Dec 2026 22:39:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942354;
	bh=gGq9uwxshyA8Rhm5f8dQZoR0PKE/H+h62jQznAiws+w=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=n71UmciYTcPQYP94gmwf+p/SuOYgGvG0WDLrqtly1nitdl1JLybDxhW/PLG6S/unL
	 fMqp/qclbvRIFw4OjaIOBL3wbK1qIeBE182wmmdHAGB13nuFxy5E0eV771LKop3kiC
	 rmUqIh7BtTsJfUpJqk8dH1LpCfHmYzAg+zYVuHxc=
Date: Thu, 10 Dec 2026 14:39:13 -0800
To: mm-commits@vger.kernel.org,rppt@kernel.org,osalvador@suse.de,
	muchun.song@linux.dev,david@kernel.org,jthoughton@google.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261116221557.3128331-1-jthoughton@google.com>
References: <20261116221557.3128331-1-jthoughton@google.com>
Subject: [merged mm-stable] hugetlb-dont-restore-vmemmap-of-non-hvoed-folios-on-bulk-restore-error.patch removed from -mm tree
Message-Id: <20261210223914.087291F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: hugetlb: don't restore vmemmap of non-HVOed folios on bulk restore error
has been removed from the -mm tree.  Its filename was
     hugetlb-dont-restore-vmemmap-of-non-hvoed-folios-on-bulk-restore-error.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: James Houghton <jthoughton@google.com>
Subject: hugetlb: don't restore vmemmap of non-HVOed folios on bulk restore error
Date: Mon, 16 Nov 2026 22:15:57 +0000

When hugetlb_vmemmap_restore_folios() fails, it stops processing the list,
so folio_list may still contain folios that were never vmemmap optimized,
e.g.  because HVO failed when they were allocated.  Their hugetlb flag has
already been cleared by remove_hugetlb_folio().

If no folios could be restored, bulk_vmemmap_restore_error() then calls
hugetlb_vmemmap_restore_folio() on every folio left on folio_list,
including those, which trips the !folio_test_hugetlb() check in
__hugetlb_vmemmap_restore_folio():

  page dumped because: VM_WARN_ON_ONCE_FOLIO(!folio_test_hugetlb(folio))
  WARNING: mm/hugetlb_vmemmap.c:503 at __hugetlb_vmemmap_restore_folio+0x270/0x300
  ...
   __hugetlb_vmemmap_restore_folio+0x270/0x300 (P)
   hugetlb_vmemmap_restore_folio+0x1c/0x30
   update_and_free_pages_bulk+0x2c0/0x368
   __nr_hugepages_store_common+0x2e8/0x3f0

Otherwise this is benign: the restore is a no-op returning success for
non-optimized folios, which are then freed as intended.

Skip the restore for folios that are not vmemmap optimized; they can be
freed right away.

This is very unlikely to happen without fault injection, as it requires
both HVO and a subsequent vmemmap restore to fail.

Link: https://patch.msgid.link/20261116221557.3128331-1-jthoughton@google.com
Fixes: cfb8c75099db ("hugetlb: perform vmemmap restoration on a list of pages")
Signed-off-by: James Houghton <jthoughton@google.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: David Hildenbrand <david@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>

 mm/hugetlb.c |   29 ++++++++++++++++++-----------
 1 file changed, 18 insertions(+), 11 deletions(-)

--- a/mm/hugetlb.c~hugetlb-dont-restore-vmemmap-of-non-hvoed-folios-on-bulk-restore-error
+++ a/mm/hugetlb.c
@@ -1635,21 +1635,28 @@ static void bulk_vmemmap_restore_error(s
 		 * If are able to restore vmemmap and free one hugetlb page, we
 		 * quit processing the list to retry the bulk operation.
 		 */
-		list_for_each_entry_safe(folio, t_folio, folio_list, lru)
-			if (hugetlb_vmemmap_restore_folio(h, folio)) {
-				list_del(&folio->lru);
-				spin_lock_irq(&hugetlb_lock);
-				add_hugetlb_folio(h, folio, true);
-				spin_unlock_irq(&hugetlb_lock);
-			} else {
-				list_del(&folio->lru);
+		list_for_each_entry_safe(folio, t_folio, folio_list, lru) {
+			list_del(&folio->lru);
+			/*
+			 * remove_hugetlb_folio() already cleared the hugetlb flag
+			 * for folios whose vmemmap was not optimized, so they can
+			 * be freed without restoring vmemmap.
+			 */
+			if (folio_test_hugetlb(folio)) {
+				if (hugetlb_vmemmap_restore_folio(h, folio)) {
+					spin_lock_irq(&hugetlb_lock);
+					add_hugetlb_folio(h, folio, true);
+					spin_unlock_irq(&hugetlb_lock);
+					continue;
+				}
 				spin_lock_irq(&hugetlb_lock);
 				__folio_clear_hugetlb(folio);
 				spin_unlock_irq(&hugetlb_lock);
-				update_and_free_hugetlb_folio(h, folio, false);
-				cond_resched();
-				break;
 			}
+			update_and_free_hugetlb_folio(h, folio, false);
+			cond_resched();
+			break;
+		}
 	}
 }
 
_

Patches currently in -mm which might be from jthoughton@google.com are

mm-maccess-check-nmi_uaccess_okay-in-user-nofault-helpers.patch

