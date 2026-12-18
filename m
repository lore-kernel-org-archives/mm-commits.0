Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574778;
	b=kWa26kBudCN8zKR6Q29M1zvmeiu4HsIop20jeWjMCY+aXVSAFZFQaT+CFISaau9rxbSt
	 FX5IpdO8ZwmrgpkYhZcytKT4dri/g9BS26PBINi003dxP2VCD4Y2UR6ZZEMdgqHiRfxZ8
	 6WOo0Vji3CG7he/WpS4Y6LZWcgOz9Uf+tOjYqqkM8rbUvhsaw1PXFTMvBb1ikiZNkzNkl
	 qewPLbC87B/umka5IiML6dqce5bQT9SAvcSiN+9mc85IZPpAjUGnShhriM9haxQRyb+ki
	 W5CARHqx0RZk/mR0biCA+4Oz4Kors34olOWnR+7POwQd3Nl6zh9IFRrNmSvsWyqZhHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574778;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=iFahS54u1qjz8G9EQtDxoASSV0F/Vf3EApz0EFFNXNA=;
	b=qMdFCJWKoZY8Nx6Nt1Ed/ZBN/ZlZpG4bBz6UGR950+0j0dXBn6pZuVJotR6j5j5UAC48
	 46eZpRBU48F+df4HdIhmEiamFjVurTvV/c64LEfkZeeaN4PIh9l1stR1NIHOmDuEcJnT3
	 dOc02CO+iH5dJJ9SYu3bn7MciAi4RuG2ACi6q2gMm51t9x/bQi5aa7XIGReK7+9YbUdGe
	 pWOiE3j65c+PyPDcMRRmDcKoMrWW6aq8KF5F1I0ts6HE307L/tNy+4FjLmvbLl6LPliAj
	 QRE4hRlI2KVdQCAS8iu9WHAp6yNvDkp+NSGV1dYTu9sfulWamYKdrEpMFjyY9gI+mRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=V69IIDek;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07445606A31D
	for <mm-commits@vger.kernel.org>; Fri, 18 Dec 2026 06:19:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=V69IIDek
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64F011F000D9;
	Fri, 18 Dec 2026 06:19:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797574777;
	bh=iFahS54u1qjz8G9EQtDxoASSV0F/Vf3EApz0EFFNXNA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=V69IIDekMestotlGFMSPABUZDftmXuxPv5kN9ldAwxVJ7/H+gF9qt2o3iER2i7uXU
	 Zucl7sbpSvM9xMKbgjTUrZgKJGocU2HRB6Ar9/eWVVO1sI4Uerdn9KA0N/TnupU2Sj
	 yBA5noUkwX3bR+xopvKnNugiWrf0SIfhVCiYSEKg=
Date: Thu, 17 Dec 2026 22:19:36 -0800
To: mm-commits@vger.kernel.org,sj@kernel.org,shakeel.butt@linux.dev,
	rientjes@google.com,david@kernel.org,mhocko@suse.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261217153404.454039-1-mhocko@kernel.org>
References: <20261217153404.454039-1-mhocko@kernel.org>
Subject: + oom-oom-patches-will-be-routed-through-a-git-tree.patch added to mm-hotfixes-unstable branch
Message-Id: <20261218061937.64F011F000D9@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: oom: oom patches will be routed through a git tree
has been added to the -mm mm-hotfixes-unstable branch.  Its filename is
     oom-oom-patches-will-be-routed-through-a-git-tree.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/oom-oom-patches-will-be-routed-through-a-git-tree.patch

This patch will later appear in the mm-hotfixes-unstable branch at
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
From: Michal Hocko <mhocko@suse.com>
Subject: oom: oom patches will be routed through a git tree
Date: Thu, 17 Dec 2026 16:34:04 +0100

related changes (those that are covered by "MEMORY MANAGEMENT - OOM
KILLER" entries) are maintained through a dedicated git branch in the
memch git tree (git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git
oom/for-next) PRs will then be routed through David's mm tree.

There are not that many changes to warrant a dedicated tree so this will
piggy back on the memcg tree I have access to already.

This is effective since 7.4 release cycle concludes.

Link: https://patch.msgid.link/20261217153404.454039-1-mhocko@kernel.org
Signed-off-by: Michal Hocko <mhocko@suse.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
Acked-by: SJ Park <sj@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: David Rientjes <rientjes@google.com>

 MAINTAINERS |    1 +
 1 file changed, 1 insertion(+)

--- a/MAINTAINERS~oom-oom-patches-will-be-routed-through-a-git-tree
+++ a/MAINTAINERS
@@ -17754,6 +17754,7 @@ M:	Michal Hocko <mhocko@suse.com>
 R:	David Rientjes <rientjes@google.com>
 R:	Shakeel Butt <shakeel.butt@linux.dev>
 L:	linux-mm@kvack.org
+T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git oom/for-next
 S:	Maintained
 F:	include/linux/oom.h
 F:	include/trace/events/oom.h
_

Patches currently in -mm which might be from mhocko@suse.com are

oom-oom-patches-will-be-routed-through-a-git-tree.patch

