Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794934;
	b=LEmON3b61cc6Dd3iceRYTozjOqeMdj/4yECudICPJiCTwUROtm/FXdKDlV/5YYI7ADbk
	 W9xRmYuIk05qj1CzDvA5PRpse1uqyPLJE6s6sfXzlPzeNxJsOxQcRhv0fvL9o5ykhNuwK
	 rpglPVZlpW+VXun3c8Fmu0XigSVIiHX6tfVJCMmEXGE+tl/u7M8tiuzbOATV6upcGHyEk
	 Tjd6N7doNOLPiL2GOc4WKpqGRN1KnIpyIoRekT5S34jKTpuuW02bt1RFAFz0tCyrJhCby
	 A8J+AvDRy3tPJdoFSe3ycx2XcuYRKQTKgiTKZ4+Kf6alse15A+1x9tuuSNmCNwvrivA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794934;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=RbmsTK3eARffaEepOm27PRHPYdso3+ehbDqG2NhbygA=;
	b=fqDFlbZRpaqJd3G5unKM2vm641IHcKBQ7S71OndMkK078aMLXXxaSAxUCTxowpw+ff+r
	 0I/VxfnaIL7Y2RL98bWd+sM/DlohNYKlStnG6T3tibPd/33gAlR1nt069o8z1WwUqh9Rm
	 9k2v6sgvfvHWNAqbOns37ZoRy+uHMYKZPk+pOYscxTJRla0JF2pPYfxgybPB3+fTKUIFf
	 YAShL4d2inngDmzZMlfg/cuf+iEWaSnkmQDee7CBWwF3oKGvK2LLpp6zd8xD1A7leUVn6
	 WX6iKjW+Puy+nOsfWn4+XKpTrWjSaMhjziEuX2hlAi7flXH4GJurUknI6CAJ69yKSDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=oG6zkVNa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B3B3606A333
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:42:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=oG6zkVNa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65AF41F0092B;
	Wed,  9 Dec 2026 05:42:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796794934;
	bh=RbmsTK3eARffaEepOm27PRHPYdso3+ehbDqG2NhbygA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=oG6zkVNa/zbVKWAIdgqaLW1LOAGWsz50aAX5p3GfPvgUQ0k232HbtYnoVvgEsnUSc
	 foSkHQELVWVeqn3qPDaMFVToa+v0rjg5TzEEtFzJeJV8ZGCzYmpp2RLQli+BC3+csQ
	 8gjasnX/I5qx4h4Yiqw+deL1gqPCClt1N3eBQeew=
Date: Tue, 08 Dec 2026 21:42:14 -0800
To: mm-commits@vger.kernel.org,osalvador@suse.de,muchun.song@linux.dev,
	david@kernel.org,danielmaraboo@gmail.com,corbet@lwn.net,lienze@kylinos.cn,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261026080856.76175-1-lienze@kylinos.cn>
References: <20261026080856.76175-1-lienze@kylinos.cn>
Subject: [merged mm-stable] docs-hugetlbpagerst-clarify-hugepages_total-in-hugetlbpagerst.patch removed from -mm tree
Message-Id: <20261209054214.65AF41F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: docs: hugetlbpage.rst: clarify HugePages_Total in hugetlbpage.rst
has been removed from the -mm tree.  Its filename was
     docs-hugetlbpagerst-clarify-hugepages_total-in-hugetlbpagerst.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Enze Li <lienze@kylinos.cn>
Subject: docs: hugetlbpage.rst: clarify HugePages_Total in hugetlbpage.rst
Date: Mon, 26 Oct 2026 16:08:56 +0800

"the size of the pool of huge pages" confused me, since it sounds like a
size in bytes.  It's actually the number of huge pages of the default size
in the pool, surplus pages included.  Reword it and point to
/sys/kernel/mm/hugepages for the other huge page sizes.

Link: https://patch.msgid.link/20261026080856.76175-1-lienze@kylinos.cn
Signed-off-by: Enze Li <lienze@kylinos.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Daniel Pereira <danielmaraboo@gmail.com>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: Muchun Song <muchun.song@linux.dev>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Jonathan Corbet <corbet@lwn.net>

 Documentation/admin-guide/mm/hugetlbpage.rst |    5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

--- a/Documentation/admin-guide/mm/hugetlbpage.rst~docs-hugetlbpagerst-clarify-hugepages_total-in-hugetlbpagerst
+++ a/Documentation/admin-guide/mm/hugetlbpage.rst
@@ -43,7 +43,10 @@ The output of ``cat /proc/meminfo`` will
 where:
 
 HugePages_Total
-	is the size of the pool of huge pages.
+	is the number of huge pages of the default size in the pool,
+	both persistent and surplus.  Counts for the other huge page
+	sizes are available in ``/sys/kernel/mm/hugepages`` (described
+	below).
 HugePages_Free
 	is the number of huge pages in the pool that are not yet
         allocated.
_

Patches currently in -mm which might be from lienze@kylinos.cn are

docs-mm-damon-design-replace-same-to-with-same-as.patch
selftests-damon-sysfs_memcg_path_leak-use-common-check_dependencies.patch
mm-hugetlb-use-account_new_hugetlb_folio-in-add_hugetlb_folio.patch

