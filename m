Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795007;
	b=j4ITYlUWs1L0n0b1BeocNGZ5LQ7yj4cmlt6J5FoqXwSHjyuOwNElZLcV8tlCOGvIpYm+
	 QmnicPwCSnL2N7EakuNM9xX+74xWeX/xSGrKmmx41BII2V4lkfNt5OYRzzOeXQmMKIMO0
	 aepuDFped8lV91LQwI+KKnszM709W7wk4lxgE+rSDFuUMCDQs1NQbJi1rg8Xlmyw2H/KK
	 44RP1BuvvsipU+RBGYaXAW92BiX1+jsQIf9dQ2wS+3fhD/2k5E4XsYPybuPQxyCBO+oZO
	 4d+706n40bITzxLyDnEvu05N6qmhDIBlctW04/R90pjSSuvG8win7M8I1b/ajUQ14fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795007;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=0N3MN2yc27VxSSNXU/UWo8xn0FPyEZ7YhJRzcoBBOgI=;
	b=zs7YMQh2IlwW/9z6TvoDZ/R131AX3CwOir5pIhM+tj0s1Nr28WGSvywA7cKJS2hx0e+l
	 VHU/p1pDbanie98jY/7bcqU5dSfmNAuuK/ifbCYMFsPxhIj9f1njiUTk12ijN3JDMavMt
	 hC1RHYJU6blSmqwuUgpj+AVtmAJohCkDGxfcjUK47eUGa9rpG69MjvX/GQwxw1XtNrXCv
	 2NdbLalTFOHmn7rEE425lK71UpLR17JJgN383aA6Gzj199l2rZf742dsZkbOGCeQrY5dF
	 wDy09HaXeXnwsrJdXFtDxTP56uSUikT7y02Jnlyis6weaIKN3F9mkJrL3ONAzI+fonQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=umdvklso;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C958606A320
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:43:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=umdvklso
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 563251F0092B;
	Wed,  9 Dec 2026 05:43:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795007;
	bh=0N3MN2yc27VxSSNXU/UWo8xn0FPyEZ7YhJRzcoBBOgI=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=umdvklsoL/QeZ+KppG8JXfA30cxWd3Hh1vQ2Ya1SVnvpI/ifO3Q40OvkSzdQHWEss
	 9M28kVCSEfPLMoUOoozPQQDRJ5EvyAHoVXqmwHBiYdqYhGRXY3qXsR9ec4sHhftDlN
	 +3TOqzZE8TwxTmTWbGjR/D0OMwNtPG48v0f2xuAY=
Date: Tue, 08 Dec 2026 21:43:26 -0800
To: mm-commits@vger.kernel.org,skhan@linuxfoundation.org,sj@kernel.org,
	rdunlap@infradead.org,corbet@lwn.net,adrianhuang0701@gmail.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261102152849.96057-2-sj@kernel.org>
References: <20261102152849.96057-2-sj@kernel.org>
Subject: [merged mm-stable] docs-admin-guide-mm-damon-fix-various-typos.patch removed from -mm tree
Message-Id: <20261209054327.563251F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: Docs/admin-guide/mm/damon: fix various typos
has been removed from the -mm tree.  Its filename was
     docs-admin-guide-mm-damon-fix-various-typos.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Adrian Huang (Lenovo)" <adrianhuang0701@gmail.com>
Subject: Docs/admin-guide/mm/damon: fix various typos
Date: Mon, 02 Nov 2026 07:28:45 -0800

Patch series "Docs/admin-guide/mm/damon: minor fixes", v2.

Docs/admin-guide/mm/damon: minor fixes

This small patch series fixes various typos, copy-paste mistakes, and an
incorrect command syntax in the DAMON documentation files.


This patch (of 3):

Fix several spelling mistakes found while reading the DAMON
documentation:
  * trusworthy -> trustworthy
  * DAMON_RCLAIM -> DAMON_RECLAIM
  * charget -> charge
  * hetmap -> heatmap
  * colun -> column
  * evelenth -> eleventh
  * idlee -> idle

Link: https://lore.kernel.org/20261102152849.96057-1-sj@kernel.org
Link: https://patch.msgid.link/20261102152849.96057-2-sj@kernel.org
Signed-off-by: Adrian Huang (Lenovo) <adrianhuang0701@gmail.com>
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: SJ Park <sj@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Randy Dunlap <rdunlap@infradead.org>

 Documentation/admin-guide/mm/damon/reclaim.rst |    4 ++--
 Documentation/admin-guide/mm/damon/start.rst   |    6 +++---
 Documentation/admin-guide/mm/damon/stat.rst    |    2 +-
 3 files changed, 6 insertions(+), 6 deletions(-)

--- a/Documentation/admin-guide/mm/damon/reclaim.rst~docs-admin-guide-mm-damon-fix-various-typos
+++ a/Documentation/admin-guide/mm/damon/reclaim.rst
@@ -55,7 +55,7 @@ enabled
 
 Enable or disable DAMON_RECLAIM.
 
-You can enable DAMON_RCLAIM by setting the value of this parameter as ``Y``.
+You can enable DAMON_RECLAIM by setting the value of this parameter as ``Y``.
 Setting it as ``N`` disables DAMON_RECLAIM.  Note that DAMON_RECLAIM could do
 no real monitoring and reclamation due to the watermarks-based activation
 condition.  Refer to below descriptions for the watermarks parameter for this.
@@ -125,7 +125,7 @@ quota_reset_interval_ms
 
 The time/size quota charge reset interval in milliseconds.
 
-The charget reset interval for the quota of time (quota_ms) and size
+The charge reset interval for the quota of time (quota_ms) and size
 (quota_sz).  That is, DAMON_RECLAIM does not try reclamation for more than
 quota_ms milliseconds or quota_sz bytes within quota_reset_interval_ms
 milliseconds.
--- a/Documentation/admin-guide/mm/damon/start.rst~docs-admin-guide-mm-damon-fix-various-typos
+++ a/Documentation/admin-guide/mm/damon/start.rst
@@ -69,16 +69,16 @@ monitored access pattern of the process
 human readable format.
 
 The first line of the output shows the relative access temperature (hotness) of
-the regions in a single row hetmap format.  Each column on the heatmap
+the regions in a single row heatmap format.  Each column on the heatmap
 represents regions of same size on the monitored virtual address space.  The
-position of the colun on the row and the number on the column represents the
+position of the column on the row and the number on the column represents the
 relative location and access temperature of the region.  ``[...]`` means
 unmapped huge regions on the virtual address spaces.  The second line shows
 additional information for better understanding the heatmap.
 
 Each line of the output from the third line shows which virtual address range
 (``addr XX size XX``) of the process is how frequently (``access XX %``)
-accessed for how long time (``age XX``).  For example, the evelenth region of
+accessed for how long time (``age XX``).  For example, the eleventh region of
 ~9.5 MiB size is being most frequently accessed for last 3.7 seconds.  Finally,
 the fourth command stops DAMON.
 
--- a/Documentation/admin-guide/mm/damon/stat.rst~docs-admin-guide-mm-damon-fix-various-typos
+++ a/Documentation/admin-guide/mm/damon/stat.rst
@@ -81,7 +81,7 @@ Per-byte idle time (milliseconds) percen
 DAMON_STAT calculates how long each byte of the memory was not accessed until
 now (idle time), based on the current DAMON results snapshot.  For regions
 having access frequency (nr_accesses) larger than zero, how long the current
-access frequency level was kept multiplied by ``-1`` becomes the idlee time of
+access frequency level was kept multiplied by ``-1`` becomes the idle time of
 every byte of the region.  If a region has zero access frequency (nr_accesses),
 how long the region was keeping the zero access frequency (age) becomes the
 idle time of every byte of the region.  Then, DAMON_STAT exposes the
_

Patches currently in -mm which might be from adrianhuang0701@gmail.com are

fs-proc-task_mmu-avoid-spurious-seq_file-warning-on-interrupted-vma-lookup.patch

