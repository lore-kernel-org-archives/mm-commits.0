Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797298043;
	b=fQYlR9ISzVrjPYfL38/D9oPwTN4UtCkumNCWvC0nVLyqZ8Q+YNrYfHEcIfKPHHuAlw0w
	 EurzFC39E1bCEeqTp6a35gvcdW2xxvqcux8A05Yjdmo2JwwpjobT1jFnBmRXoqps96m3b
	 QOHpDtGMyx9G8uysMpqgvtQlC8XkdNc82lR2Uj7I3dhynPJkNq3sgb7vTYi+NfnkPOslZ
	 H3pi+im7pIHv8klO095rlSC1RSgOGIrrCHoVQUbOdMcPHMpyCpREA9sjNF6JkyLimtkYm
	 ldA2I6uSbBKog0v38+F2Yt9UyUbtCHCvVU6PFQz0wjV0l3OCXKnSpMZCfNkQinz8W1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797298043;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=5nTYmbPZNnkKbkwh+vCUcAyJIoO4J2QUtzqJAgVR/9U=;
	b=NyGSpcbqDVQm4fvM3hH0r6HKgAGS9KOOnj2qGYoyraT8+P+Gf7AXaheq1RwX4kkZyNxD
	 /j742E1oDZ1TYjUfGU5/1EGw3yF05Y+RdZ3c6phrMYtIkKcnNJ2II+/FLnXzPN0ciJiYe
	 5Wf8rl63xgCrV9kS2RHy3IdmlwPYpQa2hxKJC76aM0FDvc4vD9LjnyLV3W4lwsdkBlEhM
	 LTVa/hdOgBUqQvfO4TfX5rxjyGCW9n+SyGqLItaR+7sY8zau2H+Z/+8DD40jnkm+WD9eu
	 QqWXxkrKA0owtoaKb+8TMHWTbHiPtC4pS3STV81lX92i4k9uqrHnIxWa6HTLl7Z762g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="a/T70nWX";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 352D8606A31D
	for <mm-commits@vger.kernel.org>; Tue, 15 Dec 2026 01:27:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=a/T70nWX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9251C1F00936;
	Tue, 15 Dec 2026 01:27:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797298042;
	bh=5nTYmbPZNnkKbkwh+vCUcAyJIoO4J2QUtzqJAgVR/9U=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=a/T70nWXv6PsLO2lKfdInnYOkN3D1fta1d1JSdD8/CW+hzOdYs41q9FzPEXL//U3x
	 uvdjTspJxnp9sEgrA5lXZHnazcorfvp1dLAuwTQJ33JD0mU4nQ8SbqKAGOlZYrX/0C
	 xSsKFDRj6q2JpI5UrovSYG7d/k2RJD8c7YI/WOFg=
Date: Mon, 14 Dec 2026 17:27:22 -0800
To: mm-commits@vger.kernel.org,peterx@redhat.com,david@kernel.org,
	rppt@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261214-weirdos-v1-1-699b26b65b3f@kernel.org>
References: <20261214-weirdos-v1-1-699b26b65b3f@kernel.org>
Subject: + maintainers-add-tree-for-execmem-secretmem-and-userfaultfd.patch added to mm-unstable branch
Message-Id: <20261215012722.9251C1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: MAINTAINERS: add tree for execmem, secretmem and userfaultfd
has been added to the -mm mm-unstable branch.  Its filename is
     maintainers-add-tree-for-execmem-secretmem-and-userfaultfd.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/maintainers-add-tree-for-execmem-secretmem-and-userfaultfd.patch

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
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Subject: MAINTAINERS: add tree for execmem, secretmem and userfaultfd
Date: Mon, 14 Dec 2026 14:27:25 +0200

I'm going to start picking patches for these components.  They really
don't belong to memblock or anywhere else for that matter, but having a
separate tree per each is too much.

Let's put them all in a special tree in the mm/ namespace.

Link: https://patch.msgid.link/20261214-weirdos-v1-1-699b26b65b3f@kernel.org
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: David Hildenbrand <david@kernel.org>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Cc: Peter Xu <peterx@redhat.com>

 MAINTAINERS |    3 +++
 1 file changed, 3 insertions(+)

--- a/MAINTAINERS~maintainers-add-tree-for-execmem-secretmem-and-userfaultfd
+++ a/MAINTAINERS
@@ -17561,6 +17561,7 @@ M:	Andrew Morton <akpm@linux-foundation.
 M:	Mike Rapoport <rppt@kernel.org>
 L:	linux-mm@kvack.org
 S:	Maintained
+T:	git https://git.kernel.org/pub/scm/linux/kernel/git/mm/weirdos.git
 F:	include/linux/execmem.h
 F:	mm/execmem.c
 
@@ -17842,6 +17843,7 @@ M:	Andrew Morton <akpm@linux-foundation.
 M:	Mike Rapoport <rppt@kernel.org>
 L:	linux-mm@kvack.org
 S:	Maintained
+T:	git https://git.kernel.org/pub/scm/linux/kernel/git/mm/weirdos.git
 F:	include/linux/secretmem.h
 F:	mm/secretmem.c
 
@@ -17952,6 +17954,7 @@ M:	Mike Rapoport <rppt@kernel.org>
 R:	Peter Xu <peterx@redhat.com>
 L:	linux-mm@kvack.org
 S:	Maintained
+T:	git https://git.kernel.org/pub/scm/linux/kernel/git/mm/weirdos.git
 F:	Documentation/admin-guide/mm/userfaultfd.rst
 F:	include/asm-generic/pgtable_uffd.h
 F:	include/linux/userfaultfd_k.h
_

Patches currently in -mm which might be from rppt@kernel.org are

userfaultfd-keep-clean-thps-clean-in-uffdio_move.patch
userfaultfd-move-write-protected-holes-like-holes-in-uffdio_move.patch
maintainers-add-tree-for-execmem-secretmem-and-userfaultfd.patch

