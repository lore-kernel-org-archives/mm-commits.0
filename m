Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292643;
	b=hxEAMuNCKFPrYN77bLgQrMYKGQ+vqOuMbnLNPvYyLmHCW7KNig9jLQqvDoiekrp+cRyD
	 a7XSs7/3Eu9QujUzJIsVJVZ+oJ48V9ytQNcpRjQWoCgC/5l4NlA3HJNZE1nsViotP4/QB
	 xQvSoVSGt043TmcbY09AiD/xNjwNn0qffRJ66Ju7fLWfv+JH3vcEhoGxi1NaaE7nsNOG6
	 snUpPk1EDSiU2WPE/YsTT+Tm1/rdqmhePLx4J+bnv+Wwzxh8JKzoBWKqFuW2G8vKv8gSE
	 06IN1MWBmHoUafvf+SzhnYGHiQ6zQNFu6f+Up2Zw08fxAcCoK3yVGiWE68kQ/pyuiiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292643;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=c90vbDUEEs8sN7FXHuucn5mOfgwTbU90H5fuXszLmoc=;
	b=SZDzBnERKH9XF8JW8PfhioE1918iGf96Q2ELfnavdzTrSj11JkWIKz3aVNERDVVDduq5
	 0B2EkCwtQhKiN11mvwos9vjndIJ2lsmQ2R16PzD2tlsmnn10CoJuoEsgS1yZEIu30vRxb
	 l3d82ySMLcbvafZJ+KioD3TpjnbKA9JSfpW62uy99x289XGSW9avvHD3Q8vMLbGX0Uixh
	 4oDVUQ0D4e2mcMLIT3Ti5sYQCPTx6VxQoaqzrxCMUNs+zPSdF542TWa2b1tu7LAW5ETDZ
	 CKnUJbgKBFNNJDlmyFV3/zdbawPuySH5TuLZr7W5WMiJ9HLUzIKBJw9QC4PE1dZ/frA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Md6d3kCt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE155606A338
	for <mm-commits@vger.kernel.org>; Mon, 14 Dec 2026 23:57:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Md6d3kCt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 568C61F01564;
	Mon, 14 Dec 2026 23:57:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797292643;
	bh=c90vbDUEEs8sN7FXHuucn5mOfgwTbU90H5fuXszLmoc=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Md6d3kCtgtVrDThqEvSpk6wpHBDRC89JHANVJprRtaWqIWXLvpJIS4oXCCIIJ15M6
	 1jaH5meIRY0HtcY/n2TYAr0I582O+0vQ6lGWShrYwkrBycrS+UbN+avtpZ8Le1mU4E
	 UE9R6hqKUgB7oYd/JTbB3OqUmk7w2Zw3a15304V8=
Date: Mon, 14 Dec 2026 15:57:22 -0800
To: mm-commits@vger.kernel.org,yuzhao@google.com,yuanchu@google.com,
	weixugc@google.com,surenb@google.com,shakeel.butt@linux.dev,ryncsn@gmail.com,
	quic_charante@quicinc.com,qi.zheng@linux.dev,mhocko@kernel.org,
	ljs@kernel.org,lianux.mm@gmail.com,kasong@tencent.com,kaleshsingh@google.com,
	hannes@cmpxchg.org,david@kernel.org,baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,baohua@kernel.org,axelrasmussen@google.com,
	chenridong@xiaomi.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261211073611.3162162-1-ridong.chen@linux.dev>
References: <20261211073611.3162162-1-ridong.chen@linux.dev>
Subject: + mm-mglru-account-refaults-regardless-of-the-evicting-memcg.patch added to mm-unstable branch
Message-Id: <20261214235723.568C61F01564@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/mglru: account refaults regardless of the evicting memcg
has been added to the -mm mm-unstable branch.  Its filename is
     mm-mglru-account-refaults-regardless-of-the-evicting-memcg.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-mglru-account-refaults-regardless-of-the-evicting-memcg.patch

This patch will later appear in the mm-unstable branch at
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
From: Ridong Chen <chenridong@xiaomi.com>
Subject: mm/mglru: account refaults regardless of the evicting memcg
Date: Fri, 11 Dec 2026 15:36:11 +0800

lru_gen_refault() only counts WORKINGSET_REFAULT when the lruvec decoded
from the shadow entry matches the lruvec of the refaulting folio.  When a
folio is evicted from one memcg and faulted back in from another, the
refault is dropped from the statistics entirely.  This happens whenever
file pages are shared between memcgs, and also when the evicting memcg has
been removed in the meantime: its private ID is gone, so the shadow
resolves to the root lruvec.

The classic LRU accounts the refault to the memcg that owns the folio now
and only uses the shadow's memcg for the activation decision.  Reading a
200M file in memcg A, reclaiming it, then reading it again from a sibling
memcg B gives:

                              workingset_refault_file
                           classic   MGLRU   MGLRU, patched
  A kept                    +48648      +0          +48643
  A removed                 +48648      +0          +48643
  read back in A            +48648  +48643          +48643

Userspace that watches refaults to detect thrashing, such as Android's
LMKD, does not see these refaults.

Account the refault to the folio's lruvec before looking at the shadow,
like workingset_refault() does.  The per-tier refault stats and the
workingset handling still require the lruvec the folio was evicted from,
since they feed that lruvec's PID controller together with its eviction
stats.

Link: https://patch.msgid.link/20261211073611.3162162-1-ridong.chen@linux.dev
Fixes: ac35a4902374 ("mm: multi-gen LRU: minimal implementation")
Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Kairui Song <kasong@tencent.com>
Reviewed-by: Lian Wang <lianux.mm@gmail.com>
Tested-by: Lian Wang <lianux.mm@gmail.com>
  Link: https://lore.kernel.org/20261214041540.81329-2-lianux.mm@gmail.com
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Barry Song <baohua@kernel.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Yuanchu Xie <yuanchu@google.com>
Cc: Wei Xu <weixugc@google.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Yu Zhao <yuzhao@google.com>
Cc: Kalesh Singh <kaleshsingh@google.com>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Charan Teja Kalla <quic_charante@quicinc.com>
Cc: Kairui Song <ryncsn@gmail.com>

 mm/workingset.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/mm/workingset.c~mm-mglru-account-refaults-regardless-of-the-evicting-memcg
+++ a/mm/workingset.c
@@ -307,12 +307,12 @@ static void lru_gen_refault(struct folio
 
 	rcu_read_lock();
 
+	mod_lruvec_state(folio_lruvec(folio), WORKINGSET_REFAULT_BASE + type, delta);
+
 	recent = lru_gen_test_recent(shadow, &lruvec, &token, &workingset, type);
 	if (lruvec != folio_lruvec(folio))
 		goto unlock;
 
-	mod_lruvec_state(lruvec, WORKINGSET_REFAULT_BASE + type, delta);
-
 	if (!recent)
 		goto unlock;
 
_

Patches currently in -mm which might be from chenridong@xiaomi.com are

mm-memcontrol-drop-unused-vmscan-tracepoint-include.patch
mm-vmscan-move-vmscan-tracepoints-to-a-local-header.patch
mm-vmscan-move-struct-scan_control-to-a-dedicated-header.patch
mm-vmscan-pass-scan_control-to-the-vmscan-tracepoints.patch
mm-mglru-add-tracepoint-for-scan_folios.patch
mm-mglru-add-lruvec_gen_size-helper.patch
mm-mglru-add-tracepoint-for-aging.patch
mm-mglru-pass-a-seq-range-to-lru_gen_add_folio.patch
mm-mglru-deactivate-anon-folios-into-the-oldest-generation.patch
mm-mglru-rename-the-generation-offset-in-lru_gen_folio_seq.patch
mm-mglru-skip-the-flags-cmpxchg-when-nothing-changes.patch
mm-mglru-prefetch-the-previous-folio-in-scan_folios.patch
mm-mglru-account-refaults-regardless-of-the-evicting-memcg.patch

