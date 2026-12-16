Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381605;
	b=YDA28oGn6potTSXkA8ZMhSBRbV7gOjVN7p05srgU8ohSgGraJiiAvdjQBBNSagYyh4hy
	 DR8U8sP9xyH2YkWFkfVEmdZgg5xRhv1quNAo4OJ01TjiKMv50LITi+Tg3CxBbYIMktpON
	 nnZ58L7z/NhTr2ZVaROo0ZKmQ7prUrhxmqY4bQXM8kUrMPFT94gw2IuLR0BCiOIwp3XG9
	 h09MNjF+bI7YlY2M84VfrmR6ViWH5iW9eMd4znMYftngPGUeib5I17AQQO29GSFJrIgyv
	 OVhSH8MzOLS3yt47dTCUTor/OEmlCw4XP9jIf7A7owiLW3LngdGIjmONBWPSYMWJbLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381605;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=P+L/41Gy+pu1sBmzfmEWXlt7QJclFwmhpG/rgsckRvU=;
	b=yeIsCpsV3Bc1rdJENYkgygjFQ9Cc05Q9Y3CMDGGAxuTdUOfiJnpq6r+MtgHerRL4tla8
	 B8tqOMexzQOos+0FgQ0yhqBdiTShdopetjKINDd4xZ8eKYOxusuo2SDRf5LUy5j3sFQln
	 HzvU6Gy59wk2hsd9GDHENuyyt7Rgt9AsTDF6+fA/Zjvzzc17iES9iCCJG4WUk/9Ckn4Bn
	 MuE3Fw+93oZ1ee7IXtT5hEOSwc3OwzyGuuflORWh+q49SL5tqhNF3HcHbUFGSOx2pmXXx
	 H0BXSSPfoH3QAzOjpm6+NRTXL6Zs7QHLx0fQOxxcjeieNFX9spqISxBfN5EQzrT3e7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=td+1Jhos;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19912606A322
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=td+1Jhos
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8AC61F00936;
	Wed, 16 Dec 2026 00:40:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381605;
	bh=P+L/41Gy+pu1sBmzfmEWXlt7QJclFwmhpG/rgsckRvU=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=td+1JhosQTReobXiuIOblTZIPDoktR7JU/mhrON/ODfX7BKpJNOxIVFIatRZiS6AW
	 qp4cMEf3XjH73N/rrzOfhOYD5PY8stDr84BaFiN8vzDbHF5aBNucsoozCOo+65a8m8
	 7ZZFk5ygbvvDW6JuVmahoHG9+uVK/6UiPB5uL8uU=
Date: Tue, 15 Dec 2026 16:40:04 -0800
To: mm-commits@vger.kernel.org,rppt@kernel.org,qi.zheng@linux.dev,
	osalvador@suse.de,lance.yang@linux.dev,david@kernel.org,
	songmuchun@bytedance.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261211094320.1731184-8-songmuchun@bytedance.com>
References: <20261211094320.1731184-8-songmuchun@bytedance.com>
Subject: [merged mm-stable] maintainers-add-vmemmap-optimization-reviewers.patch removed from -mm tree
Message-Id: <20261216004004.D8AC61F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: MAINTAINERS: add vmemmap optimization reviewers
has been removed from the -mm tree.  Its filename was
     maintainers-add-vmemmap-optimization-reviewers.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Muchun Song <songmuchun@bytedance.com>
Subject: MAINTAINERS: add vmemmap optimization reviewers
Date: Fri, 11 Dec 2026 17:43:20 +0800

Lance Yang and Qi Zheng have consistently and actively reviewed a
substantial portion of the vmemmap optimization work and have agreed to
help review future changes.

Add them as reviewers to MEMORY MANAGEMENT - MEMORY MAP, and annotate
their entries to make the intended vmemmap optimization scope explicit.

Link: https://patch.msgid.link/20261211094320.1731184-8-songmuchun@bytedance.com
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Acked-by: Lance Yang <lance.yang@linux.dev>
Acked-by: Qi Zheng <qi.zheng@linux.dev>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Oscar Salvador <osalvador@suse.de>

 MAINTAINERS |    2 ++
 1 file changed, 2 insertions(+)

--- a/MAINTAINERS~maintainers-add-vmemmap-optimization-reviewers
+++ a/MAINTAINERS
@@ -17614,6 +17614,8 @@ MEMORY MANAGEMENT - MEMORY MAP
 M:	Muchun Song <muchun.song@linux.dev>
 M:	Mike Rapoport <rppt@kernel.org>
 M:	David Hildenbrand <david@kernel.org>
+R:	Lance Yang <lance.yang@linux.dev> (VMEMMAP OPTIMIZATION)
+R:	Qi Zheng <qi.zheng@linux.dev> (VMEMMAP OPTIMIZATION)
 L:	linux-mm@kvack.org
 S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next
_

Patches currently in -mm which might be from songmuchun@bytedance.com are

mm-vmemmap-optimization-redefine-hvo-as-hugepage-vmemmap-optimization.patch
documentation-arch-powerpc-drop-the-vmemmap_deduprst-document.patch
documentation-mm-generalize-vmemmap-optimization-documentation.patch

