Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795094;
	b=vXBq4K8limhBRGyOFIpK+hOpDXqqIT3/wtD6FuvwCdzTm/59i0Oz20rVmKsgTEH/i+02
	 06byHBx6Km3wgD6+w0bNhZZr/IoFlAa/wxoEC9iq5kSTyKmZm8S533Xk4lOhthPOPbZqV
	 Vjyk2CljcrdHrJ5eMrnw1wqwPcmkPQqyHDXSpxHSLYiZlgQDjsZAjHOd9oZTZ1z3zleH2
	 gl31jUJuzHdMkd8c539k5u9x7h2UedH6adURTrIivwFA36QLumzRrItTRXFX+JWkHLA5K
	 ArY4qe8GVqjHexbpTRkeeNlr99wk30rn2V+Dc35jLmGx5bAGMJ1ScpDS+zA4t+Xfo3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795094;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=WHmhFL4ZWlTY9E75ejM4+/4qDLyAmvBzcdBWGHKVZsw=;
	b=kOfWU3Rb7MMzb2DjjRV+d9Ee7j5NM83/x8cdit/+w5trLqFkoA+6gtG9AKPPF/SuJTqK
	 HrAi9tMKSByCoJiZI2XCv8YI8g7lAs0DMRsmv1PJ01Is6z6iK6ROc7UhjUM/p4xQbaN5Y
	 MEfT3rB9iM0eje7H4Poe61fAiaQNBNVicT0kUrBamjpohJHq/V2stjar/eaD0kaqYBea+
	 ecHB4o9WpgX7+xmE/lSUB1NKam/xFdLm0XpvSg8HuqhLkV7HUCEWfi/zyVzfuxq/7TtER
	 ZDyQ7qqM7/Z1W7q6U6oaMMFuy9hw0VX/jHJLm4Ucp1wiYTHH/jX4zCVVeF5zajm0QaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="o0/NMFgr";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CB15606A320;
	Wed,  9 Dec 2026 05:44:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=o0/NMFgr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8300A1F0092B;
	Wed,  9 Dec 2026 05:44:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795093;
	bh=WHmhFL4ZWlTY9E75ejM4+/4qDLyAmvBzcdBWGHKVZsw=;
	h=Date:To:From:Subject;
	b=o0/NMFgrPJCBi72m1iBSE8Vshy6r6iGVnhh8ccuFM4rbjTplBDH7rH4BUwJkQ4jjF
	 c4Wea5y3OfUW0yjTXgt8bAzVOQCILITka0Qw1oQlrjtc+12knasK3HmeST0ESFfKOp
	 ruVn04Qh7Y34vIue9nY1fk9TschHtL77hkLUtjXo=
Date: Tue, 08 Dec 2026 21:44:53 -0800
To: mm-commits@vger.kernel.org,tj@kernel.org,stable@vger.kernel.org,
	osalvador@suse.de,muchun.song@linux.dev,lihongfu@kylinos.cn,david@kernel.org,
	4ncienth@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: [merged mm-stable] mm-hugetlb_cgroup-prevent-use-after-free-during-cgroup-offlining.patch removed from -mm tree
Message-Id: <20261209054453.8300A1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/hugetlb_cgroup: prevent use-after-free during cgroup offlining
has been removed from the -mm tree.  Its filename was
     mm-hugetlb_cgroup-prevent-use-after-free-during-cgroup-offlining.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Daehyeon Ko <4ncienth@gmail.com>
Subject: mm/hugetlb_cgroup: prevent use-after-free during cgroup offlining
Date: Thu, 22 Oct 2026 11:21:46 +0900

A normal hugetlb charge obtains the current task's hugetlb cgroup with
css_tryget(), charges its page counter, and drops the CSS reference before
the folio is committed under hugetlb_lock.

The task can be migrated while the allocation is in progress.  If the old
CSS is then offlined, its final active-folio scan can finish before the
charge becomes visible.  The allocation can subsequently charge that dying
CSS and commit its pointer to the folio.  Once the CSS is freed, uncharging
the folio accesses the freed hugetlb_cgroup, including its page counter and
per-node usage.

Keep the reference acquired by the charge until commit or cancellation.  At
commit time, while holding hugetlb_lock, move an uncommitted charge out of
each dying CSS to the first live ancestor.  The hierarchical charge already
includes every ancestor, so moving it only requires canceling each dying
CSS's local count.

This orders commit against the offline active-folio scan: either the scan
runs after commit and reparents the folio, or commit observes the dying CSS
after the scan and selects a live ancestor.  The retained reference also
keeps the originally selected hugetlb_cgroup alive through this decision.
Reservation charges retain their existing CSS lifetime and are not
reparented.

On an unmodified v7.3 kernel with a 128-page 2 MiB pool, a
capability-free uid 1000 allocator racing administrator rmdir reproduced
KASAN writes to a freed hugetlb_cgroup in three of three boots.  Controller
disable reproduced the same fault.  With this change, 5,000 rmdir rounds
with over 1 million successful faults and 2,000 controller-disable rounds
with over 1.6 million successful faults completed without KASAN, LOCKDEP,
page-counter, or refcount reports.

AI-assisted source review was used to identify the race and to help draft
the reproducer and fix.  The interleaving and the resulting allocation,
free, and use-after-free stacks were verified with tracefs and KASAN.

Link: https://lore.kernel.org/20261022022146.506005-1-4ncienth@gmail.com
Link: https://lore.kernel.org/20261106060347.637480-1-4ncienth@gmail.com
Fixes: da1def55919f ("hugetlb/cgroup: add support for cgroup removal")
Signed-off-by: Daehyeon Ko <4ncienth@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Reviewed-by: Hongfu Li <lihongfu@kylinos.cn>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: David Hildenbrand <david@kernel.org>
Cc: Tejun Heo <tj@kernel.org>
Cc: <stable@vger.kernel.org>

 mm/hugetlb_cgroup.c |   34 ++++++++++++++++++++++++++--------
 1 file changed, 26 insertions(+), 8 deletions(-)

--- a/mm/hugetlb_cgroup.c~mm-hugetlb_cgroup-prevent-use-after-free-during-cgroup-offlining
+++ a/mm/hugetlb_cgroup.c
@@ -310,11 +310,10 @@ again:
 		css_put(&h_cg->css);
 		goto done;
 	}
-	/* Reservations take a reference to the css because they do not get
-	 * reparented.
+	/*
+	 * Hold the CSS reference until commit. Reservations keep it longer
+	 * because they are not reparented.
 	 */
-	if (!rsvd)
-		css_put(&h_cg->css);
 done:
 	*ptr = h_cg;
 	return ret;
@@ -337,9 +336,26 @@ static void __hugetlb_cgroup_commit_char
 					   struct hugetlb_cgroup *h_cg,
 					   struct folio *folio, bool rsvd)
 {
+	struct hugetlb_cgroup *charged_h_cg = h_cg;
+
 	if (hugetlb_cgroup_disabled() || !h_cg)
-		return;
+		goto out;
 	lockdep_assert_held(&hugetlb_lock);
+
+	/*
+	 * A task can be migrated after selecting h_cg. Once offlining starts,
+	 * redirect the uncommitted charge to a live ancestor. hugetlb_lock
+	 * serializes this decision with the offline scan, which reparents
+	 * earlier commits.
+	 */
+	if (!rsvd) {
+		while (css_is_dying(&h_cg->css)) {
+			page_counter_cancel(&h_cg->hugepage[idx], nr_pages);
+			/* The root CSS never dies. */
+			h_cg = parent_hugetlb_cgroup(h_cg);
+		}
+	}
+
 	__set_hugetlb_cgroup(folio, h_cg, rsvd);
 	if (!rsvd) {
 		unsigned long usage =
@@ -352,6 +368,9 @@ static void __hugetlb_cgroup_commit_char
 		WRITE_ONCE(h_cg->nodeinfo[folio_nid(folio)]->usage[idx],
 			   usage + nr_pages);
 	}
+out:
+	if (!rsvd && charged_h_cg)
+		css_put(&charged_h_cg->css);
 }
 
 void hugetlb_cgroup_commit_charge(int idx, unsigned long nr_pages,
@@ -419,15 +438,14 @@ static void __hugetlb_cgroup_uncharge_cg
 					     struct hugetlb_cgroup *h_cg,
 					     bool rsvd)
 {
-	if (hugetlb_cgroup_disabled() || !h_cg)
+	if (!h_cg)
 		return;
 
 	page_counter_uncharge(__hugetlb_cgroup_counter_from_cgroup(h_cg, idx,
 								   rsvd),
 			      nr_pages);
 
-	if (rsvd)
-		css_put(&h_cg->css);
+	css_put(&h_cg->css);
 }
 
 void hugetlb_cgroup_uncharge_cgroup(int idx, unsigned long nr_pages,
_

Patches currently in -mm which might be from 4ncienth@gmail.com are


