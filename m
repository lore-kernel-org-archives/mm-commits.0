Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381551;
	b=a1fXj0bKqIuV6mMhAsd8eeQ98Ljwb/DcRkT17A4nIuX2G46Bk6+hCHkdGeUx9cD+75X7
	 RwfnBE3FqE5mKnylKfsXOps9EjkXXcizV/iHBiz7VHmf4gpOZ8/lCvLHFExoEA8MWalHZ
	 7uAFgKqmx5bv8w/WbI7pfxIdrL+hgP4c6MrU/bI7p9jHu+hJLjdoebWNdbg5/JrH9jGnr
	 6z1n9KhxxXZYZ2FOsCQzwAwLWIpz393ev/IaPx0q2xDpBEGqgnYayrRF6U8x1lGJkMhLc
	 62VNZjVrCSUFJzbmBKAarhVeMzPKIGHZkV0WOuS19/XH9u9EGTuSiyRtBpDD71I5rzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381551;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=52QUDDIxxbxBsKKKj6QyjQNC6h0K1U9t9XYtk2co8yY=;
	b=QMohJjlSs6mM+9StNF9JKuQdG680hX4kZyEEBBRoYDUGSendDBeT88cUjfdf42/uzauP
	 M4UJNc77m++rt7xD1dwATAAe+3gCAifDVh+ZxoilMkRtnR54GloXi+OyqrBx5XJaCz0BZ
	 1KNZPMwHmW2Hmb7eYHnIma5go3Hq5e3PqIPgf5hmAgOKeuIIY1wir8/uxYi4GOsmLczsF
	 w3qAHiSSEztR4qdrRoV9vy/BxMe28TCLMBbtqzvBimI6V3dgUQt/TcmCCooqZW7nDCk5G
	 MPt5KxLPEkG+bIMSIXiE7vUS/gTbqSwDGSXveZQrdjB7wO5dRWVP5NVMM4rwlBA8NRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=xCfs4NON;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51FBB606A31F
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:39:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=xCfs4NON
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20E6F1F00936;
	Wed, 16 Dec 2026 00:39:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381551;
	bh=52QUDDIxxbxBsKKKj6QyjQNC6h0K1U9t9XYtk2co8yY=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=xCfs4NON2YU5IK/GHkiwYDx++mnpF3PWFCRBBYzuP58vPbRnQLvIlUKBIaGHFGnyN
	 mJPR6wd5h9okBeiGS5FCEofRNp3mXamg7GBczzI23ePfHuJSnIcZxkkANwvj7F6nRl
	 vCe0Yq/8Yl2FZnT8vT9/mcZumAbcxgq2NYSnd0Ks=
Date: Tue, 15 Dec 2026 16:39:10 -0800
To: mm-commits@vger.kernel.org,yuanchu@google.com,weixugc@google.com,
	vbabka@kernel.org,surenb@google.com,shakeel.butt@linux.dev,rppt@kernel.org,
	ridong.chen@linux.dev,qi.zheng@linux.dev,paulmck@kernel.org,mhocko@suse.com,
	ljs@kernel.org,liam@infradead.org,kasong@tencent.com,hannes@cmpxchg.org,
	david@kernel.org,baoquan.he@linux.dev,baolin.wang@linux.alibaba.com,
	baohua@kernel.org,axelrasmussen@google.com,max.kellermann@ionos.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261123135200.4086519-5-max.kellermann@ionos.com>
References: <20261123135200.4086519-5-max.kellermann@ionos.com>
Subject: [merged mm-stable] mm-mglru-avoid-redundant-rotations-of-young-memcgs.patch removed from -mm tree
Message-Id: <20261216003911.20E6F1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/mglru: avoid redundant rotations of young memcgs
has been removed from the -mm tree.  Its filename was
     mm-mglru-avoid-redundant-rotations-of-young-memcgs.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Max Kellermann <max.kellermann@ionos.com>
Subject: mm/mglru: avoid redundant rotations of young memcgs
Date: Mon, 23 Nov 2026 14:51:59 +0100

Concurrent reclaimers can request promotion after another reclaimer has
already moved a memcg into the young generation.  Requeueing it into a
random bin again adds list mutations without advancing the old-generation
scan.

Therefore, skip `MEMCG_LRU_YOUNG` when the memcg is already in the default
segment of the current young generation.

In my micro benchmark, this increases the request rate by 36% and reduces
the average duration of each write request by 27%.

Link: https://patch.msgid.link/20261123135200.4086519-5-max.kellermann@ionos.com
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Barry Song <baohua@kernel.org>
Cc: Kairui Song <kasong@tencent.com>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Yuanchu Xie <yuanchu@google.com>
Cc: Wei Xu <weixugc@google.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: "Paul E. McKenney" <paulmck@kernel.org>
Cc: Ridong Chen <ridong.chen@linux.dev>

 mm/vmscan.c |    9 +++++++++
 1 file changed, 9 insertions(+)

--- a/mm/vmscan.c~mm-mglru-avoid-redundant-rotations-of-young-memcgs
+++ a/mm/vmscan.c
@@ -4775,6 +4775,14 @@ static void lru_gen_rotate_memcg(struct
 	else
 		VM_WARN_ON_ONCE(true);
 
+	if (op == MEMCG_LRU_YOUNG && old == new && lruvec->lrugen.seg == seg)
+		/*
+		 * This memcg is already in the young generation and
+		 * reshuffling it again cannot help the scan of the
+		 * old generation.
+		 */
+		goto unlock;
+
 	WRITE_ONCE(lruvec->lrugen.seg, seg);
 	WRITE_ONCE(lruvec->lrugen.gen, new);
 
@@ -4787,6 +4795,7 @@ static void lru_gen_rotate_memcg(struct
 	if (!pgdat->memcg_lru.nr_memcgs[old] && old == get_memcg_gen(pgdat->memcg_lru.seq))
 		WRITE_ONCE(pgdat->memcg_lru.seq, pgdat->memcg_lru.seq + 1);
 
+unlock:
 	spin_unlock_irqrestore(&pgdat->memcg_lru.lock, flags);
 }
 
_

Patches currently in -mm which might be from max.kellermann@ionos.com are


