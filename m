Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065508;
	b=NanI0H0lQDrei+pXMChhCpBw9wc2ShzW7QX/wPu7RlekVg4BPcX3y+kCbjr72EmaTX4I
	 84vqw99COyYZiDikHOPWGOZU/CffBg9Zp55FbAkHkcM0oeaUEEgfU/AbVAd7aZBzDfa08
	 +HbPP60YyWWSjWLE+95tQ311bRReP61tMUMBkWHRQ1TMDwIpBaVHlHUsXww+42sSt8lWH
	 r+dj6xBRsQ1Df+V8GeFFY1W2RR656ZSGkhaBCh+XiclR9d4PwPtOJGJ4YUKfWW4qHV1Mj
	 uOSXZgoQrCr2XQGy610waJpKEBvL83e12kgGxsNofPxwixddI1gNd/iCIKCHLbiIOQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065508;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=bDOoxim+8N1y0lxN6TtRDh9uJ77ClVS6VCNcehx/ioQ=;
	b=JmO3bQcY/lICZstjJ/Q4OX3r+w1CwfUvpx8dRWsEGALDiWTcj+eXlFKm1USdksC6Pne4
	 nmL4oi7/9vmtvJcqSp4KEjaZDPDgja1GzjyZhGBp7eIsbnFlc67Z7FbalhIr+TZbuXLMM
	 n+4pfOZOePUO9N3rhmOye2XBb0UcxvOfksKxGLeodQ7kCVDre14tJaSriN1kZgfQ7loJK
	 7TO3ZwK878tWpQOBlOfGKRsjovA2Bofg7tV6if3Ndcsc4FPGxQLyhW9UgD55f9rCRrI+B
	 l9TOtsorhYMMUlsiziVbDXC5418lE7Tan+0Zo11UptzN27Tok+vqo94u2YMI+kDsp7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=wn6Ge2ax;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43CF1606A686
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:51:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=wn6Ge2ax
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB6C71F00936;
	Sat, 12 Dec 2026 08:51:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065507;
	bh=bDOoxim+8N1y0lxN6TtRDh9uJ77ClVS6VCNcehx/ioQ=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=wn6Ge2ax4cHcMNbB++2vwjF/KX3H9fWSI6TzK6fcPfIzgIhHlhJJG8wDxJypAA8rw
	 cLB1L5rKps90Tdyq73Aucz/DHMQZA3eK4X5ZVS0u43/Vz0oBFLEHFm6cqozzl6Ct0Z
	 WvGgdpa/2HbKNcTcyZ0w+aVIcnEiGELHZt2qk00Y=
Date: Sat, 12 Dec 2026 00:51:47 -0800
To: mm-commits@vger.kernel.org,lienze@kylinos.cn,lianux.mm@gmail.com,
	jm5905938@gmail.com,enze.li@linux.dev,sj@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261129190152.89889-5-sj@kernel.org>
References: <20261129190152.89889-5-sj@kernel.org>
Subject: [merged mm-stable] mm-damon-sysfs-remove-damon_sysfs_cmd_strs-and-nr_damon_sysfs_cmds.patch removed from -mm tree
Message-Id: <20261212085147.CB6C71F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon/sysfs: remove damon_sysfs_cmd_strs and NR_DAMON_SYSFS_CMDS
has been removed from the -mm tree.  Its filename was
     mm-damon-sysfs-remove-damon_sysfs_cmd_strs-and-nr_damon_sysfs_cmds.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: SJ Park <sj@kernel.org>
Subject: mm/damon/sysfs: remove damon_sysfs_cmd_strs and NR_DAMON_SYSFS_CMDS
Date: Sun, 29 Nov 2026 11:01:51 -0800

Remove damon_sysfs_cmd_strs and NR_DAMON_SYSFS_CMDS, which are not being
used.

Link: https://patch.msgid.link/20261129190152.89889-5-sj@kernel.org
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Enze Li <lienze@kylinos.cn>
Reviewed-by: Lian Wang <lianux.mm@gmail.com>
Cc: Aveline Noir <jm5905938@gmail.com>
Cc: Enze Li <enze.li@linux.dev>

 mm/damon/sysfs.c |   18 ------------------
 1 file changed, 18 deletions(-)

--- a/mm/damon/sysfs.c~mm-damon-sysfs-remove-damon_sysfs_cmd_strs-and-nr_damon_sysfs_cmds
+++ a/mm/damon/sysfs.c
@@ -2234,24 +2234,6 @@ enum damon_sysfs_cmd {
 	 * intervals.
 	 */
 	DAMON_SYSFS_CMD_UPDATE_TUNED_INTERVALS,
-	/*
-	 * @NR_DAMON_SYSFS_CMDS: Total number of DAMON sysfs commands.
-	 */
-	NR_DAMON_SYSFS_CMDS,
-};
-
-/* Should match with enum damon_sysfs_cmd */
-static const char * const damon_sysfs_cmd_strs[] = {
-	"on",
-	"off",
-	"commit",
-	"commit_schemes_quota_goals",
-	"update_schemes_stats",
-	"update_schemes_tried_bytes",
-	"update_schemes_tried_regions",
-	"clear_schemes_tried_regions",
-	"update_schemes_effective_quotas",
-	"update_tuned_intervals",
 };
 
 struct damon_sysfs_cmd_name {
_

Patches currently in -mm which might be from sj@kernel.org are

mm-damon-core-use-pfns-covered-physical-addresses-for-eligible_mem_bp.patch
mm-damon-paddr-return-pfns-covered-address-from-damon_pa_phys_addr.patch

