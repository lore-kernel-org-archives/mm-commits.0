Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795022;
	b=hVoYeBL7mQ0jfh3gqyhjA/W1lM8arr3OFXNKCcESSEX9cmFLtkUxCXuryfiHDJYao6tT
	 HDU7fd6pMmZx6D2UR01MCFAZsjEWIdSTY90TOq2ArzrSxPQbvLX8HLmIS19ZbSJuBoSLd
	 ZrQivbENVuu5vFjGxGKao/p51OVXVO8+DXL85su0+lomIuN/5SmpZmESezt9nBorOTTzJ
	 z4nJWlP0s5Tjbl/m0zwqsBkZZwQ9d1u2P4zHMKEEPttK6nsxvwyeNnMbhIWHfYb2HKnpp
	 IDoNVKoP9Q4nR0DS/BLHy0Po2gntilcDz/ZtTPJ31R+3uxMday/aNnodigM+brZg/kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795022;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=rtKQtwoM7PxbZJDqr87O7JiHK1XqM1wbZw3ME5pggNg=;
	b=jOMLKWYiJC3okeglNALe6R4HZPSmGjFwHI+PR7hZxLJFgJSxt3rDx1puXOwi0R6yNHuH
	 ZddRimdjoRO3hR3+kuOeG3x6x+yDFshuqyAu+An/Q14pFXwMca4kxepRQmlxxpGUQ/0XV
	 jSGm8ewAl99kZvOx//zHwQJ+7jtgErNsKsGvArfsKgt5qAOVq47wre/qSdmdx2hVjwTfb
	 hhZ0crM6aqsCfvXfA4pZWwTrMpIowLrNLAGnvis43ArUCKv0Vcq0JpyCN6YMT4YFMJoVC
	 ySc6GJnXGIj0lZTv07iWv4a3hTOZHx+lFPDP9MnkPnrwSfYFTOuKRrO/IvT7w2dmlgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=0eBAjbzy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91CA6606A320
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:43:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=0eBAjbzy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AFB11F0092B;
	Wed,  9 Dec 2026 05:43:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795022;
	bh=rtKQtwoM7PxbZJDqr87O7JiHK1XqM1wbZw3ME5pggNg=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=0eBAjbzyzHAlNEwHI7plJZ8/EXtXZKCSL/jUwhdeLsVrmBJIeVQmPe7eBx2qmZCKF
	 5EKrwACqNWMp8p/gUBmHDHk8UrJkhTli5ICmcy9uRTT9SVn/NjLK+Ed8pgvbVNvR1k
	 U3A3mo6rN9itPeeM+kaFlepRo+qer0eHd6f8l7o8=
Date: Tue, 08 Dec 2026 21:43:41 -0800
To: mm-commits@vger.kernel.org,skhan@linuxfoundation.org,sj@kernel.org,
	rdunlap@infradead.org,manuelebnerli@mailbox.org,corbet@lwn.net,
	jm5905938@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261103005940.91432-2-sj@kernel.org>
References: <20261103005940.91432-2-sj@kernel.org>
Subject: [merged mm-stable] docs-admin-guide-mm-damon-start-fix-grammar.patch removed from -mm tree
Message-Id: <20261209054342.5AFB11F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: Docs/admin-guide/mm/damon/start: fix grammar
has been removed from the -mm tree.  Its filename was
     docs-admin-guide-mm-damon-start-fix-grammar.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Aveline Noir <jm5905938@gmail.com>
Subject: Docs/admin-guide/mm/damon/start: fix grammar
Date: Mon, 02 Nov 2026 16:59:31 -0800

Patch series "Docs: damon: fix grammar and typos", v2.

I was reading the DAMON docs and kept running into small grammar
mistakes and typos, so here is a series that tries to clean them up.
There is one patch per document, and nothing beyond grammar was
changed :)

Some fixes pushed lines over 80 columns, so those paragraphs are
rewrapped.  Patch 4 picks up what I think was left in lru_sort.rst
after Manuel's recent fix.


This patch (of 8):

Fix a few grammar slips in the getting-started guide, like "make DAMON
monitors" and a region "that has not accessed".

"The line of the commands" used to be "The first two lines".  With only
one masim line left, I make it "The first line".

Link: https://lore.kernel.org/20261103005940.91432-1-sj@kernel.org
Link: https://patch.msgid.link/20261103005940.91432-2-sj@kernel.org
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Manuel Ebner <manuelebnerli@mailbox.org>
Reviewed-by: Manuel Ebner <manuelebnerli@mailbox.org>
Reviewed-by: SJ Park <sj@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Randy Dunlap <rdunlap@infradead.org>

 Documentation/admin-guide/mm/damon/start.rst |   16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

--- a/Documentation/admin-guide/mm/damon/start.rst~docs-admin-guide-mm-damon-start-fix-grammar
+++ a/Documentation/admin-guide/mm/damon/start.rst
@@ -63,7 +63,7 @@ the execution. ::
 
 The first command of the above example downloads and builds an artificial
 memory access generator program called ``masim``.  The second command asks DAMO
-to start the program via the given command and make DAMON monitors the newly
+to start the program via the given command and make DAMON monitor the newly
 started process.  The third command retrieves the current snapshot of the
 monitored access pattern of the process from DAMON and shows the pattern in a
 human readable format.
@@ -71,16 +71,16 @@ human readable format.
 The first line of the output shows the relative access temperature (hotness) of
 the regions in a single row heatmap format.  Each column on the heatmap
 represents regions of same size on the monitored virtual address space.  The
-position of the column on the row and the number on the column represents the
+position of the column on the row and the number on the column represent the
 relative location and access temperature of the region.  ``[...]`` means
 unmapped huge regions on the virtual address spaces.  The second line shows
 additional information for better understanding the heatmap.
 
 Each line of the output from the third line shows which virtual address range
 (``addr XX size XX``) of the process is how frequently (``access XX %``)
-accessed for how long time (``age XX``).  For example, the eleventh region of
-~9.5 MiB size is being most frequently accessed for last 3.7 seconds.  Finally,
-the fourth command stops DAMON.
+accessed for how long (``age XX``).  For example, the eleventh region of
+~9.5 MiB size is being most frequently accessed for the last 3.7 seconds.
+Finally, the fourth command stops DAMON.
 
 Note that DAMON can monitor not only virtual address spaces but multiple types
 of address spaces including the physical address space.
@@ -95,7 +95,7 @@ monitoring results to a file. ::
     $ ./masim ./configs/zigzag.cfg &
     $ sudo damo record -o damon.data $(pidof masim)
 
-The line of the commands run the artificial memory access
+The first line of the commands runs the artificial memory access
 generator program again.  The generator will repeatedly
 access two 100 MiB sized memory regions one by one.  You can substitute this
 with your real workload.  The last line asks ``damo`` to record the access
@@ -170,8 +170,8 @@ set size has chronologically changed.::
 Data Access Pattern Aware Memory Management
 ===========================================
 
-Below command makes every memory region of size >=4K that has not accessed for
->=60 seconds in your workload to be swapped out. ::
+Below command makes every memory region of size >=4K that has not been accessed
+for >=60 seconds in your workload to be swapped out. ::
 
     $ sudo damo start --damos_access_rate 0 0 --damos_sz_region 4K max \
                       --damos_age 60s max --damos_action pageout \
_

Patches currently in -mm which might be from jm5905938@gmail.com are

mm-damon-paddr-add-kunit-tests-for-addr_unit-conversion.patch
mm-damon-paddr-skip-non-lru-folios-as-a-whole-in-pageout.patch
mm-damon-core-skip-apply_probes-when-no-probes-are-installed.patch
selftests-damon-damos_quota-skip-the-last-sample-when-counting-exceeds.patch
mm-hugetlb-serialize-subpool-release-with-folio-reserve-restoration.patch

