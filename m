Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292509;
	b=pfpyRzXv2wjvmrGyBs7SJqVd1tbhZF9ohq6MlYwgoNL0oxYfZT4tFwrAWr6FNJNXb5yd
	 fbdN9+iSWvBDb4BQuY79exNfBjW1mQPyLwGg2D71HVti1xMjVaXxQUTVUEvI+Ue4E5JXE
	 Q+eqC7iz8xW1LkRSJPzDcC5bZY1S22w1MHVXYd7His+Yqw6Nwmay9vIvVEgBuChZLsDaZ
	 gMTJva3kpHsYPVLOfDMxWkBlXtAhneJfYocqpvk2glzVMJlhJRFZ/k6z9xApgmiRaFAMA
	 lLGFPBmW1z5MgcZ3P5UC3vnP2thhrD5IIV4ag9C0zkMR+lsjn+toCWbq6ClMhheEGmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292509;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Z7kEiVOpDPdytR7TnhhjPq6kouSrRFBgqa0cSJIuePs=;
	b=x6+4tC4cwwFeze5oIO2h7okvhSpG3xXimKy3ROwYQ3YYtZ4MnT4Cp62/2uJ0ja59WiP1
	 jtdeeXECZzLfBLUFKgkWo/ufECEV5mnKajG93EsmJex+V05UuyNHIXTwXuOJJ6wKLh6wZ
	 sKz2keOgZMix8riCVJiX/SAQtRBfbjJWaSlpCz+Wfow0qlgqdn66m5h6tmJT2tKz8fdfO
	 b/1YKGHNdG4YCkYr5KwiafxuYK+YY5yJqJfLAdUa2P4gp8tMZDQBvFUbgHe6dtFZ3PrpU
	 LFOiCCEv4UxgLFQSyLeh9t5meCJ8phFBjvQjHm/Am45b9oo4PTeW5+gi/c44e+NgPlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=do4fXdb9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29D73606A31D
	for <mm-commits@vger.kernel.org>; Mon, 14 Dec 2026 23:55:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=do4fXdb9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4C281F00936;
	Mon, 14 Dec 2026 23:55:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797292508;
	bh=Z7kEiVOpDPdytR7TnhhjPq6kouSrRFBgqa0cSJIuePs=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=do4fXdb9LOf4Q5m+92NLDYcCGJBPjPDPa4ri7mFolN5WkxAJ833NVnt65XfOflXId
	 o2TazOSSuzQeBu+R+maywcLnmPEtgGlFy0T12JVZe8AOGZdytzGU21tUmpDyaFIpp2
	 vTydx0yDIqRx/SFe0uWfnIVNf1aMD2nv9HtA08vY=
Date: Mon, 14 Dec 2026 15:55:08 -0800
To: mm-commits@vger.kernel.org,zhuhu@kylinos.cn,tj@kernel.org,
	shakeel.butt@linux.dev,roman@kernel.org,roman.gushchin@linux.dev,
	muchun.song@linux.dev,mkoutny@suse.com,mhocko@suse.com,mhocko@kernel.org,
	hui.zhu@linux.dev,harry@kernel.org,hannes@cmpxchg.org,chris@chrisdown.name,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <801e4a5faf956d31f851f91f11804f0f85534c93.1797189982.git.chris@chrisdown.name>
References: <801e4a5faf956d31f851f91f11804f0f85534c93.1797189982.git.chris@chrisdown.name>
Subject: + memcg-mark-the-css_dying-read-in-memcg_is_dying-as-a-data-race.patch added to mm-unstable branch
Message-Id: <20261214235508.A4C281F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: memcg: mark the CSS_DYING read in memcg_is_dying() as a data race
has been added to the -mm mm-unstable branch.  Its filename is
     memcg-mark-the-css_dying-read-in-memcg_is_dying-as-a-data-race.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/memcg-mark-the-css_dying-read-in-memcg_is_dying-as-a-data-race.patch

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
From: Chris Down <chris@chrisdown.name>
Subject: memcg: mark the CSS_DYING read in memcg_is_dying() as a data race
Date: Sun, 13 Dec 2026 20:26:52 +0100

While working on another patch series I found that freeing memory
charged to a memcg while it goes offline can

    BUG: KCSAN: data-race in css_killed_work_fn / mod_memcg_state.part.0

    write to 0xffff8ab1c029df4c of 4 bytes by task 87 on cpu 0:
     css_killed_work_fn+0x76/0x320
     process_one_work+0x59c/0xc50

    read to 0xffff8ab1c029df4c of 4 bytes by task 161 on cpu 1:
     mod_memcg_state.part.0+0x66/0x460
     uncharge_batch+0x17d/0x2d0
     __mem_cgroup_uncharge+0x64/0x90
     __folio_put+0x12f/0x220
     anon_pipe_put_page+0x15e/0x170
     anon_pipe_read+0x2b6/0x6c0

    value changed: 0x00000012 -> 0x00000014

get_non_dying_memcg_start() and __lruvec_get_live() check it under
rcu_read_lock(), and CSS_DYING is set at least a grace period before the
memcg is reparented, so that doesn't matter.

Other callers only use it to stop retrying a limit write, reclaim, etc
once the cgroup is being removed so it doesn't matter.

Link: https://patch.msgid.link/801e4a5faf956d31f851f91f11804f0f85534c93.1797189982.git.chris@chrisdown.name
Signed-off-by: Chris Down <chris@chrisdown.name>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Roman Gushchin <roman@kernel.org>
Reviewed-by: Hui Zhu <zhuhu@kylinos.cn>
Acked-by: Michal Hocko <mhocko@suse.com>
Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Harry Yoo <harry@kernel.org>
Cc: Tejun Heo <tj@kernel.org>
Cc: Michal Koutný <mkoutny@suse.com>
Cc: Hui Zhu <hui.zhu@linux.dev>

 include/linux/memcontrol.h |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/include/linux/memcontrol.h~memcg-mark-the-css_dying-read-in-memcg_is_dying-as-a-data-race
+++ a/include/linux/memcontrol.h
@@ -571,7 +571,8 @@ static inline bool mem_cgroup_disabled(v
 
 static inline bool memcg_is_dying(struct mem_cgroup *memcg)
 {
-	return memcg ? css_is_dying(&memcg->css) : false;
+	/* lockless, callers must be able to cope with seeing CSS_DYING late */
+	return memcg ? data_race(css_is_dying(&memcg->css)) : false;
 }
 
 static inline void mem_cgroup_protection(const struct mem_cgroup *root,
_

Patches currently in -mm which might be from chris@chrisdown.name are

memcg-mark-the-css_dying-read-in-memcg_is_dying-as-a-data-race.patch

