Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796771998;
	b=rqCL0Cw4Q2/mdHwu6xXr+xK/qI0AAoIhpXaVJvL7nzXWumXgUjOD7ohJFXYXYu6NWgQE
	 w2WIguLCRQgqrq4f+WulFNukvCbetLwoVyIDAVc+1ypJYFd3ggbdzjh/ywKE/23Q7H5a/
	 aK/2Vg5SH2GAZEi2tzW+uJW3xilWH7NgXwSUsFu/j6yfcL6JXIqeDccuKWehHM6tf0Gie
	 llbFqIdtJD2V9UwQoNu8Rw/sHANgLLm3XDisSZcpZzvO46GIHe9c0Vi1z0BDcfqmd9ks4
	 PX4YbWuc73YWJOXtgfF3cVuPhy4vOdIOM6sOX7pEbuI7BNI9osdHs6V8VcQF6XBDMeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771998;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=OlTZv9CQ7FfIHRUnf9uArC4O8+1CDVn5WwEoJV0HRww=;
	b=s6hZvKXwCueQscvyu+OVLeWZG0/LlkCEFPijSUWOnsVpsE05m78vSAL+ZuA4074Nxwix
	 NYw5kLg1Vd6dTh9nchGegT493VOhL/aPtNWSPEPyqZe0sggbMmX7Xibt/S/JnwYwWCunM
	 mAnGu75V0rFIRjldNPH09vA85niP7+BFXomnxtdB8j4vLWtjnooRpH6ToPPaFPYgBoSGy
	 if3qKopHvRYncCn0i+caJMbKSHHh24U0ikqHDQPHKjNocoQMX7CIpSDacCDu0EmdrWqPz
	 KsqBo+UFwv36uzNYkULa9WK4BB8EV2MYar6Bb1VfiKNE5KdXCyIZsZmsV5X1XoitMUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Eom6B5et;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46459606A31D
	for <mm-commits@vger.kernel.org>; Tue,  8 Dec 2026 23:19:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Eom6B5et
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8AF41F0092B;
	Tue,  8 Dec 2026 23:19:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796771997;
	bh=OlTZv9CQ7FfIHRUnf9uArC4O8+1CDVn5WwEoJV0HRww=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Eom6B5etF0CujzSBInsGRzfrVo3rVSuobcvLlMwXDmMwFTrPGp6nhDc+85ugcxKKz
	 0jnyvl+pYo9lcEuM8erqPyr05E51q6yNFX3pJaQuYdDNWWKwGllAFkRHOleIHf//YC
	 P4HRkkzcvUeMvzj3SzAd9QVQuT49LQVFM9I1ls5s=
Date: Tue, 08 Dec 2026 15:19:57 -0800
To: mm-commits@vger.kernel.org,shakeel.butt@linux.dev,
	roman.gushchin@linux.dev,nphamcs@gmail.com,muchun.song@linux.dev,
	mhocko@kernel.org,kasong@tencent.com,harry@kernel.org,hannes@cmpxchg.org,
	chrisl@kernel.org,yosry@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261208222554.1468689-2-yosry@kernel.org>
References: <20261208222554.1468689-2-yosry@kernel.org>
Subject: + mm-zswap-add-folio_memcg_zswap_writeback_enabled.patch added to mm-new branch
Message-Id: <20261208231957.C8AF41F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm: zswap: add folio_memcg_zswap_writeback_enabled()
has been added to the -mm mm-new branch.  Its filename is
     mm-zswap-add-folio_memcg_zswap_writeback_enabled.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-zswap-add-folio_memcg_zswap_writeback_enabled.patch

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
From: Yosry Ahmed <yosry@kernel.org>
Subject: mm: zswap: add folio_memcg_zswap_writeback_enabled()
Date: Tue, 08 Dec 2026 22:25:54 +0000

A couple of callers of memcg_zswap_writeback_enabled() hold the RCU read
lock only across the call just to pass in folio_memcg() safely, which
leads to annoying to read error paths.

Add a folio_*() helper that takes in a folio and takes care of holding
the RCU read lock.

No functional change intended.

Link: https://patch.msgid.link/20261208222554.1468689-2-yosry@kernel.org
Signed-off-by: Yosry Ahmed <yosry@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Nhat Pham <nphamcs@gmail.com>
Cc: Christopher Li <chrisl@kernel.org>
Cc: Kairui Song <kasong@tencent.com>

 include/linux/memcontrol.h |   11 +++++++++++
 mm/page_io.c               |    5 +----
 mm/zswap.c                 |    7 ++-----
 3 files changed, 14 insertions(+), 9 deletions(-)

--- a/include/linux/memcontrol.h~mm-zswap-add-folio_memcg_zswap_writeback_enabled
+++ a/include/linux/memcontrol.h
@@ -1955,6 +1955,12 @@ bool obj_cgroup_may_zswap(struct obj_cgr
 void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size);
 void obj_cgroup_uncharge_zswap(struct obj_cgroup *objcg, size_t size);
 bool memcg_zswap_writeback_enabled(const struct mem_cgroup *memcg);
+
+static inline bool folio_memcg_zswap_writeback_enabled(const struct folio *folio)
+{
+	guard(rcu)();
+	return memcg_zswap_writeback_enabled(folio_memcg(folio));
+}
 #else
 static inline bool obj_cgroup_may_zswap(struct obj_cgroup *objcg)
 {
@@ -1973,6 +1979,11 @@ static inline bool memcg_zswap_writeback
 	/* if zswap is disabled, do not block pages going to the swapping device */
 	return true;
 }
+
+static inline bool folio_memcg_zswap_writeback_enabled(const struct folio *folio)
+{
+	return true;
+}
 #endif
 
 
--- a/mm/page_io.c~mm-zswap-add-folio_memcg_zswap_writeback_enabled
+++ a/mm/page_io.c
@@ -251,13 +251,10 @@ int swap_writeout(struct swap_io_ctx *ct
 		goto out_unlock;
 	}
 
-	rcu_read_lock();
-	if (!memcg_zswap_writeback_enabled(folio_memcg(folio))) {
-		rcu_read_unlock();
+	if (!folio_memcg_zswap_writeback_enabled(folio)) {
 		folio_mark_dirty(folio);
 		return AOP_WRITEPAGE_ACTIVATE;
 	}
-	rcu_read_unlock();
 
 	__swap_writeout(ctx, folio);
 	return 0;
--- a/mm/zswap.c~mm-zswap-add-folio_memcg_zswap_writeback_enabled
+++ a/mm/zswap.c
@@ -937,12 +937,9 @@ static bool zswap_compress(struct folio
 	 * to the active LRU list in the case.
 	 */
 	if (comp_ret) {
-		rcu_read_lock();
-		if (!memcg_zswap_writeback_enabled(folio_memcg(folio))) {
-			rcu_read_unlock();
+		if (!folio_memcg_zswap_writeback_enabled(folio))
 			goto unlock;
-		}
-		rcu_read_unlock();
+
 		comp_ret = 0;
 		dlen = PAGE_SIZE;
 		dst = kmap_local_folio(folio, index * PAGE_SIZE);
_

Patches currently in -mm which might be from yosry@kernel.org are

mm-zswap-rename-mem_cgroup_zswap_writeback_enabled.patch
mm-zswap-add-folio_memcg_zswap_writeback_enabled.patch

