Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797064592;
	b=mWGYG/bnBiqy+t4H0/cmdNDgm+LxRyeeoYKwvq9eVx6RMOUfhuZTqw0fGvx7rgEINogY
	 dEIlNF3evaJor8vAWYpdR4d8cfv6jylGG/vKGK5va5JyNebvT5g2+f4xdzW5x30xX+dpt
	 IB9x5N4I9VBmBPdBRpdV/D7eQJYDyHu96HTBFXc1SAPGVnNwWcJg/eHtJabTSpEae7QxX
	 W/0pXvvY+hrbcFLyo6tvkuugWLdK6K8XCaMFxdogQpLrOBfQ90RByRf8yUdEDiBNVgXWj
	 Nk3wf9XQlHY7BF5OjYdhB1mxWeIV+rwNxhQ7ol9G5xvKrh7AWQoFR5bcoJQ4nYmmr3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797064592;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=M0R6OYiifmE8y6j1Nnq5aQw4b8tjd/5/lbBHZaogTE4=;
	b=BH+Lr5XUoMVca3Wgi4kQma/tcYhs7ygT7polByB3cNA0WIl8GIfBigFpzKDPNcvG7SLA
	 ENsNt80gj/pLXyLX0hlOBzwtRuJUBJ6tz/kIXCFyy1xnsNIGx2vmGx8QVDnuSJW+jlVZK
	 KuN+mHdzWjGBWh7hS1rfZ/8d1VxpetRX8i2ORh7aYL2KwmvMs8raROMLW15uOlvpJDhfh
	 zVjSUTooUIBgmt1Suf/hw8LEL6u3qaKLHSpNvC16HDsUJXvBqTZVRNxP7LmM3Sb/vlE8d
	 G5av/Xh3LC073iDuTPyqgwvoOI7Lqi6u6y0jXI+oNT37Lf7MQxhUBqcpWVMRvI5L7qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=u4pgELT4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA462606A31D
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:36:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=u4pgELT4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AB951F00936;
	Sat, 12 Dec 2026 08:36:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797064592;
	bh=M0R6OYiifmE8y6j1Nnq5aQw4b8tjd/5/lbBHZaogTE4=;
	h=Date:To:From:Subject;
	b=u4pgELT4vcBFna2sGgY0ZnwnfnOdcoFnb1X1T9BbSp5dmuZkQR3c40c5MsK5mSMG+
	 Tc7z5s9fjmHEPSieGhlbI8rJDW9W5YaYcCtyvqamnizI89rp3FLTzSZ4L4LFfSEeIB
	 e3e+8UR1vH6p8e7RqA3/m45fCgl/zy6qiYifnGHY=
Date: Sat, 12 Dec 2026 00:36:31 -0800
To: mm-commits@vger.kernel.org,willy@infradead.org,viro@zeniv.linux.org.uk,
	tom.leiming@gmail.com,tj@kernel.org,shakeel.butt@linux.dev,
	roman.gushchin@linux.dev,qi.zheng@linux.dev,muchun.song@linux.dev,
	mhocko@kernel.org,ljs@kernel.org,jack@suse.cz,hch@lst.de,hannes@cmpxchg.org,
	gthelen@google.com,greg@kroah.com,david@kernel.org,chris@chrisdown.name,
	brauner@kernel.org,axboe@kernel.dk,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: [folded-merged] mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target-fix.patch removed from -mm tree
Message-Id: <20261212083632.3AB951F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target-fix
has been removed from the -mm tree.  Its filename was
     mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target-fix.patch

This patch was dropped because it was folded into mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target.patch

------------------------------------------------------
From: Andrew Morton <akpm@linux-foundation.org>
Subject: mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target-fix
Date: Sat Nov 28 07:00:09 PM PST 2026

update memcg_struct_check(), per Chris DOwn

Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Chris Down <chris@chrisdown.name>
Cc: Al Viro <viro@zeniv.linux.org.uk>
Cc: Christian Brauner (Amutable) <brauner@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>
Cc: David Hildenbrand <david@kernel.org>
Cc: Greg Kroah-Hartman <greg@kroah.com>
Cc: Greg Thelen <gthelen@google.com>
Cc: Jan Kara <jack@suse.cz>
Cc: Jens Axboe <axboe@kernel.dk>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Ming Lei <tom.leiming@gmail.com>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Tejun Heo <tj@kernel.org>

 mm/memcontrol.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/mm/memcontrol.c~mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target-fix
+++ a/mm/memcontrol.c
@@ -5923,6 +5923,8 @@ static void __init memcg_struct_check(vo
 	CACHELINE_ASSERT_GROUP_MEMBER(struct mem_cgroup, memcg_cold,
 				      peaks_lock);
 	CACHELINE_ASSERT_GROUP_MEMBER(struct mem_cgroup, memcg_cold,
+				      wb_wait_skip);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct mem_cgroup, memcg_cold,
 				      events_file);
 	CACHELINE_ASSERT_GROUP_MEMBER(struct mem_cgroup, memcg_cold,
 				      events_local_file);
_

Patches currently in -mm which might be from akpm@linux-foundation.org are

selftests-mm-mlock2-tests-skip-overflow-tests-in-32-on-64-compat-mode.patch
lib-test_hmm-serialize-chunk-removal-with-migration.patch
mm-memory-failure-dont-leave-a-filtered-hugetlb-page-poisoned.patch
alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix-fix.patch
alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix.patch
mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target.patch
powerpc-mm-radix-map-only-the-requested-vmemmap-range-with-base-pages.patch
userfaultfd-fix-lost-wakeup-after-uffdio_writeprotect-unprotect.patch
userfaultfd-dont-wait-on-a-missing-entry-for-a-write-protect-fault.patch
userfaultfd-dont-wait-on-a-missing-entry-for-an-rwp-fault.patch
userfaultfd-let-uffdio_zeropage-fill-a-uffd-wp-marker.patch
afs-do-not-put-error-pointer-after-address-lookup-failure.patch
drivers-media-v4l2-core-v4l2-vp9c-reduce-inlining.patch

