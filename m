Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065526;
	b=0afO6zEAPP21SbgA5Ecjw54NwNOLjfNwEsrfYkyJ8hJZ5PmTjJhywGKPjk+Wy2P0vBFu
	 HYuO7OF3m7tFakMno7lKK2dbIIPy6DR6Qqbx9AqdjSnBktcL2avFjMHnZUees5mM9IYqw
	 Yw3EoGOvOgmL1XeFv+4g0H8ncn4Dp/bWGYqPVxyMxkrpxFhY6hLP/WeagVH0jqLIqP97i
	 lv8qa38+mWPzpzBxW6a5Hs/8DUoHzdyeJYG0ANo57arQgGGjZ39kNYQ8qf5Phpky+g4l9
	 RCUOaN/ILucaLzkEeRROnWjkZeKmfSHfiQJX/QiKGPb8yIQcm2FO9D2sPnm1ta8oxvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065526;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=oCCPLH3EhSMkr5hKIQ3qbBsAqgpTqrxGMORJ1RIWMSo=;
	b=Fn1t9ENtZPY+jtWsurm71v3uh0wozIb0Z+FsiXfnyXhuwYB9EzIRvNknD00gqwosYq2w
	 sYn/JeI0ViBCGkue8D3bbkHUNXVlPZAb6fylmSn15BjZ84PR856oJpqus+YFM/gLk3HAy
	 KYZybee6HDF5VlLfHmEQUZN2640iEfkNCX+rVbMe/jvkR9WiuQpfYoT+btpfo/MeP8paS
	 WnIKdmIB2soiaUyP2EuXDCF5iYcqQALUp9o9/+9osvO8+7WnyGDj1WAk3lDQTpQImwIPI
	 LEmdd+3QaQBun14QpDdwtDoBM+gcNBpLJnid+qgcGJsTk5T/uDzALJoIRktb/dBzS5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=kvWfyi3r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2138A606A32D;
	Sat, 12 Dec 2026 08:52:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=kvWfyi3r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E27E71F00936;
	Sat, 12 Dec 2026 08:52:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065526;
	bh=oCCPLH3EhSMkr5hKIQ3qbBsAqgpTqrxGMORJ1RIWMSo=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=kvWfyi3r17ATdBHgtL03/lo5hiFLG/j7Vw6mMLiQ7cueCJuGbjgluq05lYJwkSatO
	 /WPxb+uqPqNdtgxMMqH2LS3Tg/KkcSL3c80vqM36WhQbqxp+fTx5bnBo22rF481rko
	 IoeE4ktADIyTUHTa4qphsPCrd9riy/0w0z2JJkOY=
Date: Sat, 12 Dec 2026 00:52:05 -0800
To: mm-commits@vger.kernel.org,yuanchu@google.com,weixugc@google.com,
	stable@vger.kernel.org,shakeel.butt@linux.dev,qi.zheng@linux.dev,
	mhocko@kernel.org,ljs@kernel.org,kasong@tencent.com,harry@kernel.org,
	hannes@cmpxchg.org,david@kernel.org,baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,baohua@kernel.org,axelrasmussen@google.com,
	zhuhui@kylinos.cn,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261125113518.1207280-1-hui.zhu@linux.dev>
References: <20261125113518.1207280-1-hui.zhu@linux.dev>
Subject: [merged mm-stable] mm-mglru-reset-the-mm-iteration-cursor-in-try_to_inc_max_seq_nowalk.patch removed from -mm tree
Message-Id: <20261212085205.E27E71F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm: mglru: reset the mm iteration cursor in try_to_inc_max_seq_nowalk()
has been removed from the -mm tree.  Its filename was
     mm-mglru-reset-the-mm-iteration-cursor-in-try_to_inc_max_seq_nowalk.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Hui Zhu <zhuhui@kylinos.cn>
Subject: mm: mglru: reset the mm iteration cursor in try_to_inc_max_seq_nowalk()
Date: Wed, 25 Nov 2026 19:35:18 +0800

try_to_inc_max_seq_nowalk() advances mm_state->seq without walking the
mm_list, but unlike iterate_mm_list_nowalk() it leaves head and tail
alone.  If it races with an ongoing page table walk, the cursor is left in
the middle of the fifo.

The next walker reads that as "this generation already started": it skips
reset_bloom_filter() and resumes after the cursor.  The mm it visits are
the ones the aborted walk never reached, so they have no bits in the
filter being read and walk_pmd_range() descends into none of their PMDs. 
Those mm miss a generation of accessed-bit harvesting, so their aging is
less accurate and hot folios can be under-promoted.  Eviction can still
detect their references via rmap and lru_gen_look_around(), so this
weakens aging rather than guaranteeing reclaim and refault.

Reset head and tail with the seq increment, as iterate_mm_list_nowalk()
does.  It is safe: get_next_mm() holds an mmgrab() reference and a
concurrent walker bails out at "walk->seq <= mm_state->seq" before
touching head again.

Only reachable from memcg_reparent_objcgs() -> max_lru_gen_memcg(); not a
memory safety issue, since lru_gen_del_mm() repoints head and tail under
mm_list->lock.

Link: https://patch.msgid.link/20261125113518.1207280-1-hui.zhu@linux.dev
Fixes: f304652609ea ("mm: vmscan: prepare for reparenting MGLRU folios")
Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Baoquan He <baoquan.he@linux.dev>
Reviewed-by: Barry Song <baohua@kernel.org>
Cc: Kairui Song <kasong@tencent.com>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Yuanchu Xie <yuanchu@google.com>
Cc: Wei Xu <weixugc@google.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Harry Yoo <harry@kernel.org>
Cc: <stable@vger.kernel.org>

 mm/vmscan.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/mm/vmscan.c~mm-mglru-reset-the-mm-iteration-cursor-in-try_to_inc_max_seq_nowalk
+++ a/mm/vmscan.c
@@ -4644,6 +4644,8 @@ static void try_to_inc_max_seq_nowalk(st
 		spin_lock(&mm_list->lock);
 		VM_WARN_ON_ONCE(mm_state->seq + 1 < max_seq);
 		if (max_seq > mm_state->seq) {
+			mm_state->head = NULL;
+			mm_state->tail = NULL;
 			WRITE_ONCE(mm_state->seq, mm_state->seq + 1);
 			success = true;
 		}
_

Patches currently in -mm which might be from zhuhui@kylinos.cn are

revert-mm-memcg-skip-the-rcu-lock-when-the-memcg-is-not-dying.patch

