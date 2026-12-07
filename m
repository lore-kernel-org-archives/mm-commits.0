Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667375;
	b=FSVIZvLDg9tsYq/xcr0ezXQpuxvIZm2W5wXLa0g6dfcOFnDm2xD17E1T1G7q/TOc+rWH
	 Pw85Omw+MK//iCpE9HxsdhjLeauTw5/1GNGQOI/UCF14q+bVtI01sf2bo5uJO8G2c36Hf
	 coc+1zeicF0XUU3XY+y1Qgwg+1IUxnF+c8a7oS7HOZ12+z9DBfS73KcPiht+EHqOHMVRP
	 zjzsbReOrnIQmqoyjr57xXewO3VHrWpT9k+zZmqIGd5lZH6W7OTKVKL49vBfmuL8lURGb
	 UsM41NOPcdURWjLYydfO93hWWiywdIksg81a+engfEkJXEJXTwq63UE5kK8dva3PX0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667375;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=YgXsyxDKad9XJ2xImncuCyIOZrvqPJ/ENlHWWqbUwk4=;
	b=Dc6CL3RIzW4i2o8ht+hmE4+FMa3mb+n9LNWTSzoHJoJLCtx7Xbf2QbRerCkz57NtkPYd
	 54GqPNxw+LQCCg3EZ/eWmSCPOQ1VAUZvLJoZ6pgB0BIhqCGoNwAQUTXcyjOHEbxgK9C8i
	 smSBhovxcQR/eFOeZTzNjvevY35JtsdA2PvlNPL2dQZs6bt2fSMMHlVX3+MrgESAixutK
	 DhCIgUGDi9kerpNIFPyh5tntDGcwg5kWbJ9SohSBJRJ621TnuMPKimEZgK3SErwHpjVwL
	 vSImsCGfufSPTjOLj9H96jNE/fK3bnqx8eG3Pgw3tvmVXD5rBOpRPljIaYhUXBI3Jhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=nGU2O5IM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8644606A687
	for <mm-commits@vger.kernel.org>; Mon,  7 Dec 2026 18:16:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=nGU2O5IM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 514D81F00A06;
	Mon,  7 Dec 2026 18:16:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796667374;
	bh=YgXsyxDKad9XJ2xImncuCyIOZrvqPJ/ENlHWWqbUwk4=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=nGU2O5IMBCAJBsZOxAFeOXbMWXl3ReEhW7RcT/j8Jwbn4ZnWgY4Hv/Zf3CVo1onSu
	 zqAHd8CLNiQSj1/PPgZo/bVVddnW2++6DS1hSgA7wGOSpOh6v8WFBAVh6iYJ5L8jEv
	 M9bZdienyCjigMJOpDDo6d5DgHw4ukW9pLmczfXc=
Date: Mon, 07 Dec 2026 10:16:13 -0800
To: mm-commits@vger.kernel.org,shakeel.butt@linux.dev,
	roman.gushchin@linux.dev,hannes@cmpxchg.org,david@kernel.org,mhocko@suse.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261207140755.25489-1-mhocko@kernel.org>
References: <20261207140755.25489-1-mhocko@kernel.org>
Subject: + mm-memcg-memcg-is-tracking-changes-through-a-dedictated-git-tree.patch added to mm-hotfixes-unstable branch
Message-Id: <20261207181614.514D81F00A06@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm, memcg: memcg is tracking changes through a dedictated git tree
has been added to the -mm mm-hotfixes-unstable branch.  Its filename is
     mm-memcg-memcg-is-tracking-changes-through-a-dedictated-git-tree.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-memcg-memcg-is-tracking-changes-through-a-dedictated-git-tree.patch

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
@@ -6869,6 +6869,7 @@ R:	Muchun Song <muchun.song@linux.dev>
 R:	Harry Yoo <harry@kernel.org>
 L:	cgroups@vger.kernel.org
 L:	linux-mm@kvack.org
+T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git
 S:	Maintained
 F:	Documentation/admin-guide/cgroup-v1/memory.rst
 F:	include/linux/memcontrol.h
_

Patches currently in -mm which might be from mhocko@suse.com are

mm-memcg-memcg-is-tracking-changes-through-a-dedictated-git-tree.patch

