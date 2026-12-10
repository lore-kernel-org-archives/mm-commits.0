Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942440;
	b=ASmaqrZSyo7RZPmC5WBOkbrvhYvaA0dJO/aIy0Egsu5u8qE57lb/VjFlc4krdQ9gue0W
	 qr7xICGmY90JmV/2X+1rfU+Y0F2pG7p/JglYyDFo0YXuNLFPuLNUWXnOXVhA3tB8woX1Q
	 JtrcjyeaunXeAqTOl9Q4ry+V4o+QEkMliGVD6OPQOUE6sy8vyhr/bghkHToXLDXUcaPIb
	 CfEOWdwBVGd4r1mGe6CMdmCuGDDf06oUydcP+u4mHw2EvRDF5Qnz8OkSxXVNBxoc3U4s0
	 MOkhMSsi5Rxa2nSFnkFpmFy9oDEHtMiiWr4RTOk2WWM7G3hMsmQ4uv/CTM22S8xN3fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942440;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=uk3yDz4fvOYl+8T6Q8au0+AL9X5TjeiIS+UG6I99P+k=;
	b=fcfhUqhjJlRZ3h1h5z+OpDxg8RYOlEWTRT2VUZfGh5nsA9sZC8dztuCArk3oF8plAfxi
	 i2RhWr6xDVLKc6SBuiGkhD1fcDLe5srtXfjaOXAuA5O6BgEbhrET0zmMuXseZAJCX7Urr
	 sv3vEaYV8EQUJ6rILADMCqQ3qOndZzaVniMm9sIK2bxpfeinT3tCgaCOoinUeOQS2S2sa
	 6p/2VzFxFGUyj8aSui0O6c0odc2pgxKl2da60vzwFk96q4ncrLbfAuIPsBXWRpr0WTZJ8
	 svQm6b9cEKbYath9HTmt0ejQWWP2eFvc2CGyoeheqMEH7e+J/jfCHZOYV1B6eHVmJZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="yIlR/ao+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2558606A329
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:40:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=yIlR/ao+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D3B91F0092B;
	Thu, 10 Dec 2026 22:40:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942440;
	bh=uk3yDz4fvOYl+8T6Q8au0+AL9X5TjeiIS+UG6I99P+k=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=yIlR/ao+D0FxWuKbY0Cz5zRqQfcaSMHsWw74jtdpSfV1sLnXN2CP+H0ZnjV7S/0A/
	 rjhIrI82J8rFoJ5LxYYTcEOQfMoJCvnYhh0vzWkI9UAiEN+YU4Ihuj8o/8453My8JF
	 JiF3ebQ+i0QeX4kdNvtkt8sBHqSwXKgNHYF+UqmM=
Date: Thu, 10 Dec 2026 14:40:40 -0800
To: mm-commits@vger.kernel.org,skhan@linuxfoundation.org,sj@kernel.org,
	rdunlap@infradead.org,corbet@lwn.net,mattathias.pinchover@uber.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261123151309.82675-6-sj@kernel.org>
References: <20261123151309.82675-6-sj@kernel.org>
Subject: [merged mm-stable] docs-admin-guide-mm-damon-usage-update-for-sz_ops_filter_passed_last.patch removed from -mm tree
Message-Id: <20261210224040.6D3B91F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: Docs/admin-guide/mm/damon/usage: update for sz_ops_filter_passed_last
has been removed from the -mm tree.  Its filename was
     docs-admin-guide-mm-damon-usage-update-for-sz_ops_filter_passed_last.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Mattathias Pinchover <mattathias.pinchover@uber.com>
Subject: Docs/admin-guide/mm/damon/usage: update for sz_ops_filter_passed_last
Date: Mon, 23 Nov 2026 07:13:06 -0800

Update DAMON usage document for the newly added DAMOS stat file,
sz_ops_filter_passed_last.

Link: https://patch.msgid.link/20261123151309.82675-6-sj@kernel.org
Signed-off-by: Mattathias Pinchover <mattathias.pinchover@uber.com>
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: SJ Park <sj@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>

 Documentation/admin-guide/mm/damon/usage.rst |    9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

--- a/Documentation/admin-guide/mm/damon/usage.rst~docs-admin-guide-mm-damon-usage-update-for-sz_ops_filter_passed_last
+++ a/Documentation/admin-guide/mm/damon/usage.rst
@@ -105,7 +105,10 @@ comma (",").
     │ │ │ │ │ │ │ │ 0/type,matching,allow,memcg_path,addr_start,addr_end,damon_target_idx,min,max
     │ │ │ │ │ │ │ :ref:`dests <damon_sysfs_dests>`/nr_dests
     │ │ │ │ │ │ │ │ 0/id,weight
-    │ │ │ │ │ │ │ :ref:`stats <sysfs_schemes_stats>`/nr_tried,sz_tried,nr_applied,sz_applied,sz_ops_filter_passed,qt_exceeds,nr_snapshots,max_nr_snapshots
+    │ │ │ │ │ │ │ :ref:`stats <sysfs_schemes_stats>`/nr_tried,sz_tried,
+    │ │ │ │ │ │ │     nr_applied,sz_applied,sz_ops_filter_passed,
+    │ │ │ │ │ │ │     sz_ops_filter_passed_last,qt_exceeds,nr_snapshots,
+    │ │ │ │ │ │ │     max_nr_snapshots
     │ │ │ │ │ │ │ :ref:`tried_regions <sysfs_schemes_tried_regions>`/total_bytes
     │ │ │ │ │ │ │ │ 0/start,end,nr_accesses,age,sz_filter_passed
     │ │ │ │ │ │ │ │ │ probes
@@ -631,8 +634,8 @@ online analysis or tuning of the schemes
 
 The statistics can be retrieved by reading the files under ``stats`` directory
 (``nr_tried``, ``sz_tried``, ``nr_applied``, ``sz_applied``,
-``sz_ops_filter_passed``, ``qt_exceeds``, ``nr_snapshots`` and
-``max_nr_snapshots``), respectively.
+``sz_ops_filter_passed``, ``sz_ops_filter_passed_last``,
+``qt_exceeds``, ``nr_snapshots`` and ``max_nr_snapshots``), respectively.
 
 The files are not updated in real time by default.  Users should ask DAMON
 sysfs interface to periodically update those using ``refresh_ms``, or do a one
_

Patches currently in -mm which might be from mattathias.pinchover@uber.com are


