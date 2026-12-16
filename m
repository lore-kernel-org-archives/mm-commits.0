Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381625;
	b=ZWMYCw0f9XcCcWKyhOT1Bc+u3C7TgDfI6uzJop+auhdy6cauQjzf64tXpiErzbWrp7Jk
	 uZPa5/Pd+UXu+LAZDCihjvJ2QbPjNtZEhYy6CelQjqL/a5efuqbTPahZUGgKN/CD9TFK+
	 UbFdfdjoSrdgRhlKw7tvMeeO/hAmON0CmWyz88nQUr4PGwogGZNNCH8K8aTc3l7b97Vve
	 17UWrJ0F/rxg1eKaO/VJNCrNSOo436FUfzLKhKcJuQdd/lSf0Yxvq2SZAzqSXIWDuSuFJ
	 CmU8b5ef9oj/pnIoXbVHLv6PwiW1oJXaH0iDB0sm+xYfYgwLITM4p1VZXSxt/NXKaPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381625;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=AbkWCrk7g8b5DGqtE/hfNyKQN7zltGYDew9VnGNDleU=;
	b=xyZooYYZVUZTWyCC0htz7PUvgW1+KUC2cJWAZ9ysfXAAW4kutpo7FHhJ9iOGqenlMsSV
	 3JhCWMBjjQFtX3QwL4Eo2QnPTnYUACBDXb2cYKAXCgZjoYabbcs0GUcddN6AKAukJkPo8
	 4f2lPJvQlScxHbQ4IOD7kI7hg0ZW8KQRdlQVE2A0PsIZI2Y0shbH/URl3v4HobddgHPZp
	 Hu+Rrs4wMfHlhhTnD1zOOIbBuJ7zmQRfS6Aj60dmuCthp4oZ62JedNQv2hQqKxYudOQho
	 RP/iyiZq2Nd961SoVbc2c3mTI+i7ssgD/hVrGNPiJca6OS7eOd0yqTSlkyJMYsG5v3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=LX91aMnw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D0B9606A31D
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:40:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=LX91aMnw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CFEE1F01565;
	Wed, 16 Dec 2026 00:40:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381625;
	bh=AbkWCrk7g8b5DGqtE/hfNyKQN7zltGYDew9VnGNDleU=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=LX91aMnwS2hZ1MZjvAFqsty18EgIpLo/KpPvCnCwWIHCP3TnynMJGUi53WLgfnGTL
	 uZT5+bdlKk0sHo07cOuu5RcgJdCEXONH6pWS/btNajU66cDG2ld7STkzFW9XkDqWOU
	 Oo5Q1GDc5YjL2OuiMsecxVr31DXD8xZMiixGFZHU=
Date: Tue, 15 Dec 2026 16:40:24 -0800
To: mm-commits@vger.kernel.org,peterx@redhat.com,david@kernel.org,
	chris@chrisdown.name,rppt@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261214-weirdos-v1-1-699b26b65b3f@kernel.org>
References: <20261214-weirdos-v1-1-699b26b65b3f@kernel.org>
Subject: [merged mm-stable] maintainers-add-tree-for-execmem-secretmem-and-userfaultfd.patch removed from -mm tree
Message-Id: <20261216004025.2CFEE1F01565@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: MAINTAINERS: add tree for execmem, secretmem and userfaultfd
has been removed from the -mm tree.  Its filename was
     maintainers-add-tree-for-execmem-secretmem-and-userfaultfd.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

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
Reviewed-by: Chris Down <chris@chrisdown.name>
Cc: Peter Xu <peterx@redhat.com>

 MAINTAINERS |    3 +++
 1 file changed, 3 insertions(+)

--- a/MAINTAINERS~maintainers-add-tree-for-execmem-secretmem-and-userfaultfd
+++ a/MAINTAINERS
@@ -17559,6 +17559,7 @@ M:	Andrew Morton <akpm@linux-foundation.
 M:	Mike Rapoport <rppt@kernel.org>
 L:	linux-mm@kvack.org
 S:	Maintained
+T:	git https://git.kernel.org/pub/scm/linux/kernel/git/mm/weirdos.git
 F:	include/linux/execmem.h
 F:	mm/execmem.c
 
@@ -17839,6 +17840,7 @@ M:	Andrew Morton <akpm@linux-foundation.
 M:	Mike Rapoport <rppt@kernel.org>
 L:	linux-mm@kvack.org
 S:	Maintained
+T:	git https://git.kernel.org/pub/scm/linux/kernel/git/mm/weirdos.git
 F:	include/linux/secretmem.h
 F:	mm/secretmem.c
 
@@ -17949,6 +17951,7 @@ M:	Mike Rapoport <rppt@kernel.org>
 R:	Peter Xu <peterx@redhat.com>
 L:	linux-mm@kvack.org
 S:	Maintained
+T:	git https://git.kernel.org/pub/scm/linux/kernel/git/mm/weirdos.git
 F:	Documentation/admin-guide/mm/userfaultfd.rst
 F:	include/asm-generic/pgtable_uffd.h
 F:	include/linux/userfaultfd_k.h
_

Patches currently in -mm which might be from rppt@kernel.org are


