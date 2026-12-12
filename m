Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065605;
	b=NI4KfjAHZ1BBgDIO1bA25xF6Jnhs8e2gOh6Ky1l6aAsMUpYtJ1UBKSul5lX6bHubIe7O
	 mrClLtg+GQcoxVF+8+/mfW9o9r+PkAs8ytAdVd0GawIDEJAeU4HphAVuz42jNBGMeCYuh
	 HtoSzImVhLO/5rBetN+2Z5rnVoJ3Taco/rT6f1ZzmHWAwWDDEAjxMiPcJ9t/YAvY0fkD3
	 NG/chDnoBpR2gzkJsD/xbTqHZ/cx64ncQfHFSbByY4hjN4Qu8WJ8+K47+vO4qOGLabgON
	 2gmEbbD3tvh/1uRhdoShQw7kIq25AVMEUu+uBp8J2QDVUSEHfbhN9h/Ek7hNqdCyczQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065605;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=EQ3fRZTmqL5wcP7Q2lXLgo7TSiH60G2Pi/CQ3Lggh30=;
	b=CYX7bDeKrYHwisT90A3zpCIMLN6OHyjXZ/skW/3Chv5IYxM5ZbR76wPPZbQLeDlKGV1z
	 Ia7NjyH23985ewX0cIo4GZK92OqmWwPTzRIVqE5WXNez51HhljEKP+PxL3xOXPjk5huwT
	 pZql6j43iIqImCa/ONlZBBI++T9mfB/YS3jhGqrBDuWl2haIrdSl+tRIo27C1nJURTfDJ
	 lgV2t0w91ViWtiZ/2HQmd533hYW61IC/RlkDiVumUFo1hwlJ3yVBW4ybr/QX5ykf/+q9/
	 AeqOgGAMawHYe2ALaSlkyPSyGSNC/j8yGDpXUGgURrZT535DQqeXP51RToCMfKD0eGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=2s+YlrQa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50C8D606A681
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:53:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=2s+YlrQa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D2AD1F01570;
	Sat, 12 Dec 2026 08:53:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065605;
	bh=EQ3fRZTmqL5wcP7Q2lXLgo7TSiH60G2Pi/CQ3Lggh30=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=2s+YlrQaeR2qMobOXEpuraiWmRCGEmapBHblJxVZNRJImMZ9lBTTQRHRDDdwQv1Di
	 MV3a3dQtAOaPy2R1qxVE+Gc5fazJIodkivuuxrVWM7URKHw2q9vzVacS+0Ekr1CGFm
	 WK2crZ3B5LQqqqrj8TFllWV3oh/CvNl4obQmKXuw=
Date: Sat, 12 Dec 2026 00:53:24 -0800
To: mm-commits@vger.kernel.org,sj@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261204234637.93274-4-sj@kernel.org>
References: <20261204234637.93274-4-sj@kernel.org>
Subject: [merged mm-stable] mm-damon-api-clarify-node_eligible_mem_bp-is-access-pattern-eligible.patch removed from -mm tree
Message-Id: <20261212085325.1D2AD1F01570@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon/api: clarify node_eligible_mem_bp is access pattern-eligible
has been removed from the -mm tree.  Its filename was
     mm-damon-api-clarify-node_eligible_mem_bp-is-access-pattern-eligible.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: SJ Park <sj@kernel.org>
Subject: mm/damon/api: clarify node_eligible_mem_bp is access pattern-eligible
Date: Fri, 04 Dec 2026 15:46:35 -0800

The node_eligible_mem_bp is for memory that is eligible by the
damos_access_pattern.  It doesn't count DAMOS core filters.  Its name
and the kernel-doc comment are not quite clear about that.  Update the
kernel-doc to make it clearer.

Link: https://patch.msgid.link/20261204234637.93274-4-sj@kernel.org
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>

 include/linux/damon.h |    5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

--- a/include/linux/damon.h~mm-damon-api-clarify-node_eligible_mem_bp-is-access-pattern-eligible
+++ a/include/linux/damon.h
@@ -149,8 +149,9 @@ enum damos_action {
  * @DAMOS_QUOTA_NODE_MEMCG_FREE_BP:	MemFree ratio of a node for a cgroup.
  * @DAMOS_QUOTA_ACTIVE_MEM_BP:		Active to total LRU memory ratio.
  * @DAMOS_QUOTA_INACTIVE_MEM_BP:	Inactive to total LRU memory ratio.
- * @DAMOS_QUOTA_NODE_ELIGIBLE_MEM_BP:	Scheme-eligible memory ratio of a
- *					node in basis points (0-10000).
+ * @DAMOS_QUOTA_NODE_ELIGIBLE_MEM_BP:	Scheme access pattern-eligible memory
+ *					ratio of a node in basis points
+ *					(0-10000).
  * @DAMOS_QUOTA_HUGEPAGE_MEM_BP:	Huge page to total used memory ratio.
  */
 enum damos_quota_goal_metric {
_

Patches currently in -mm which might be from sj@kernel.org are

mm-damon-core-use-pfns-covered-physical-addresses-for-eligible_mem_bp.patch
mm-damon-paddr-return-pfns-covered-address-from-damon_pa_phys_addr.patch

