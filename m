Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793388;
	b=se2NiiO0MVtyblXokvcJz1/Nj0q4HVcSUe3LgjKXxcjO1zoKiwH/2pcUb3xM09KOtOZp
	 jBWWHDhWC+D/T2lqsXju/KH9eX69hEsic62+Vizdfn8gelXq39wbqfPKn2o+zDyEDvjC/
	 DrJ/H+fR2IXCKQ1pgOD489x9Wv2TdLaJLlcXukngw9w/PWoKDSM0nAzjCp1jKoqZwTQ7F
	 RnBGeXBlFBPPGTKJgWw83jx8fsdmIbFjqia2o+eZKhh8CAzR0oqORYCuiJ7Vsn5l58eHr
	 l5DLnKfrlwTkzhznr/DsmwWROxVm+MPk+qZ6qQLji8BZK8z1MH8giGqzJWf48thpXnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793388;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=uEaze46MNB5DCoArtw2ECHzOe/B4M04zrhvfOAH1KFU=;
	b=o1+CYVomqpjSFfoRe83yKgzF3vp3mLzmyF7SskKdC0Z8QGSvG2imZ7009uOESvwWTJsc
	 mqy99z1mhQKVbiduyXc2yK/WKR3XfG7+IUh2ztaQiAr9ZqR1WNeVwsa/Dn9qRppXEVd6+
	 LVmtZwDdC3VYt8J3Ls6mzUHtl6qLOPWQAAA4lXapYnvYBNtZyuempqz4uaE+4y9uKXB/r
	 9odpuLkrky/+Cxvq+DVHHvdX3uyZbzecFty2oHfZyVygqjKNrCPEOW5tBzmNLTs3HoKXC
	 QWqw1RWM4dmzFiqysmMYIqM16yZxWq9CAfXfgWpeQ5qP6G5CI3ZT5VhIvIsyOznp5Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Z2nDuXVE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81095606A32D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:16:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Z2nDuXVE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 072B31F0092B;
	Wed,  9 Dec 2026 05:16:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796793388;
	bh=uEaze46MNB5DCoArtw2ECHzOe/B4M04zrhvfOAH1KFU=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Z2nDuXVEcY64iAXKOby/jn/c8bL9FJBJzCcg5opGRuaupCFuTDvnrcfEua9pXG6pN
	 Phcbs3ze8q14vX/BBkqhSxkh7OqZ05++m6nmZajcPqqruv0T2SmEXpg22Ar2hb4lub
	 oFt0xZnxE26OrHETFu44cJ+XeOuIuS/vVx7NbOCg=
Date: Tue, 08 Dec 2026 21:16:27 -0800
To: mm-commits@vger.kernel.org,shakeel.butt@linux.dev,
	roman.gushchin@linux.dev,hannes@cmpxchg.org,david@kernel.org,mhocko@suse.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261207140755.25489-1-mhocko@kernel.org>
References: <20261207140755.25489-1-mhocko@kernel.org>
Subject: [merged mm-hotfixes-stable] mm-memcg-memcg-is-tracking-changes-through-a-dedictated-git-tree.patch removed from -mm tree
Message-Id: <20261209051628.072B31F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm, memcg: memcg is tracking changes through a dedictated git tree
has been removed from the -mm tree.  Its filename was
     mm-memcg-memcg-is-tracking-changes-through-a-dedictated-git-tree.patch

This patch was dropped because it was merged into the mm-hotfixes-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Michal Hocko <mhocko@suse.com>
Subject: mm, memcg: memcg is tracking changes through a dedictated git tree
Date: Mon,  7 Dec 2026 15:07:55 +0100

memcg related changes (those that are covered by "CONTROL GROUP - MEMORY
RESOURCE CONTROLLER (MEMCG)" MAINTAINERS entries) are maintained through a
dedicated git (git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git)
tree.  PRs will then be routed through David's mm tree.

This is effective since 7.4 release cycle concludes.

Link: https://patch.msgid.link/20261207140755.25489-1-mhocko@kernel.org
Signed-off-by: Michal Hocko <mhocko@suse.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>

 MAINTAINERS |    1 +
 1 file changed, 1 insertion(+)

--- a/MAINTAINERS~mm-memcg-memcg-is-tracking-changes-through-a-dedictated-git-tree
+++ a/MAINTAINERS
@@ -6870,6 +6870,7 @@ R:	Muchun Song <muchun.song@linux.dev>
 R:	Harry Yoo <harry@kernel.org>
 L:	cgroups@vger.kernel.org
 L:	linux-mm@kvack.org
+T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git
 S:	Maintained
 F:	Documentation/admin-guide/cgroup-v1/memory.rst
 F:	include/linux/memcontrol.h
_

Patches currently in -mm which might be from mhocko@suse.com are


