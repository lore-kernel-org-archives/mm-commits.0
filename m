Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942403;
	b=fTOr56uw5bP2kV7ThI9MeJDVS63gXEajuzRbAyEhapq3W6z4TNXTXPKW4YUugBtDtEQT
	 2WeSqsKcGgMmvjukAx002UlbLwnXXXVLmaFZ+RaGJznqnVjyX7iJf0j7ftIuimgKBPCn3
	 g5iWjMU6F6rt39uhBEEsc8iJrnS5ZCYIOGUbWkIyUU1uK+U21Amy9TleVxNObpNmyNLbX
	 Ox4wFcHW2PQOLSPdz9ACMnR5r2FX3A2+RrReBUbIaVLJs7c14Z7HZduq3iObjbepvlbfn
	 mZuZChuiYBcMTwMCFklL9hi5tnCD8/D94Ibl03LOjB44bz4sOZL/SGQMFeVJWZw81DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942403;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Pxu7UXJ9/8hw782ByKbTrdCnnuoNDQYZTvbrNMj3q2g=;
	b=l79LARCABjJuAsB01jBCdH65boG6YgsyfwWXppYHBqCymml/B+/ubDiDT6fyePj3N0JZ
	 x8wQZSs640iWiwWhsEgAVIQy4izXJ0GKOs1EmywlBQYj4BglanitkxK03pF31u0JXDI6d
	 w6j3xh71yXL04HDotPI3A8u+xwvb3U+AaAdEIIP28l8mstfBGwJeIiJIyxrf53jihGAI9
	 kNO1CcBT1nAja1WGJnF367mWq9wCEZXp887xxNP6VOT8jh9TWx4RvcIuWVE9aTJdrmc+e
	 DDEAuzyLL2Hbhf7tMVnxZsvI7twp6Jm6XaEz/82o7FowheNDDpDBX+dU2s3XXwuZE0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ubp02jPq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7668E606A31D;
	Thu, 10 Dec 2026 22:40:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ubp02jPq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FFA31F00936;
	Thu, 10 Dec 2026 22:40:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942403;
	bh=Pxu7UXJ9/8hw782ByKbTrdCnnuoNDQYZTvbrNMj3q2g=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=ubp02jPqdYfCSY1rhAbH19/sSG7yaqPGNAxs290aSU/t8ADCr+R6r94IUrn/N8qGY
	 pTN5KWWzoAF/Xq3YDjH5u8AiJnHMVRgu6mOb0r8VSz1y183G9huUVNuHpzKXuLTxi7
	 JU7ZtVZQggqhrklPMi/D6ifQKhOB4+qAletK/K+A=
Date: Thu, 10 Dec 2026 14:40:02 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,surenb@google.com,
	stable@vger.kernel.org,shivankg@amd.com,pfalcato@suse.de,ljs@kernel.org,
	liam@infradead.org,jannh@google.com,david@kernel.org,andreas@gaisler.com,
	akpm@linux-foundation.org,stian@itx.no
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261013152106.1834364-1-stian@itx.no>
References: <20261013152106.1834364-1-stian@itx.no>
Subject: [merged mm-stable] fs-proc-task_mmu-fix-lost-maps-entries-above-263.patch removed from -mm tree
Message-Id: <20261210224003.3FFA31F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: fs/proc/task_mmu: fix lost maps entries above 2^63
has been removed from the -mm tree.  Its filename was
     fs-proc-task_mmu-fix-lost-maps-entries-above-263.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Stian Halseth <stian@itx.no>
Subject: fs/proc/task_mmu: fix lost maps entries above 2^63
Date: Tue, 13 Oct 2026 17:21:06 +0200

When a read of /proc/pid/{maps,smaps,numa_maps} resumes, m_start() rewinds
*ppos to priv->last_pos so that the vma which did not fit into the
previous buffer is shown again.

The last_addr > 0 test is intended to exclude the start of the file and
SENTINEL_VMA_GATE, but last_addr is a signed loff_t holding a vm_end.

On sparc64, shared libraries, anonymous memory and the stack can be mapped
above 0x8000000000000000.  The rewind then does not happen and a VMA entry
is lost at a read() boundary.  Tests found missing entries in
/proc/pid/{maps,smaps,numa_maps} at many read sizes.  The proc-maps-race
selftest failed four of its six tests.  Python's sys.remote_exec()
intermittently fails when it misses the libpython data mapping in maps.

Skip the rewind only for 0 and the two sentinels instead, with an
addr_is_sentinel() helper.

[akpm@linux-foundation.org: changelog edits, per Lorenzo]
  Link: https://lore.kernel.org/as5M1BSWcPDHjEWt@gremlin
Link: https://patch.msgid.link/20261013152106.1834364-1-stian@itx.no
Fixes: 5631da56c9a8 ("fs/proc/task_mmu: read proc/pid/maps under per-vma lock")
Signed-off-by: Stian Halseth <stian@itx.no>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Closes: https://github.com/sparclinux/issues/issues/111
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Acked-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Jann Horn <jannh@google.com>
Cc: Pedro Falcato <pfalcato@suse.de>
Cc: Andreas Larsson <andreas@gaisler.com>
Cc: "Garg, Shivank" <shivankg@amd.com>
Cc: <stable@vger.kernel.org>

 fs/proc/task_mmu.c |    7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

--- a/fs/proc/task_mmu.c~fs-proc-task_mmu-fix-lost-maps-entries-above-263
+++ a/fs/proc/task_mmu.c
@@ -32,6 +32,11 @@
 #define SENTINEL_VMA_END	-1
 #define SENTINEL_VMA_GATE	-2
 
+static bool addr_is_sentinel(loff_t addr)
+{
+	return addr == SENTINEL_VMA_END || addr == SENTINEL_VMA_GATE;
+}
+
 #define SEQ_PUT_DEC(str, val) \
 		seq_put_decimal_ull_width(m, str, (val) << (PAGE_SHIFT-10), 8)
 void task_mem(struct seq_file *m, struct mm_struct *mm)
@@ -264,7 +269,7 @@ static void *m_start(struct seq_file *m,
 	 * Reset current position if last_addr was set before
 	 * and it's not a sentinel.
 	 */
-	if (last_addr > 0)
+	if (last_addr && !addr_is_sentinel(last_addr))
 		*ppos = last_addr = priv->last_pos;
 	vma_rcu_iter_init(&priv->rvmi, mm, &priv->iter, (unsigned long)last_addr);
 	hold_task_mempolicy(priv);
_

Patches currently in -mm which might be from stian@itx.no are


