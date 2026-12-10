Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942441;
	b=bjVyZgrV8UnwdvoGqgy4TGGHhxwr74JpOOHVMGM+ax8sMJYFJhPGiCHV31RDbYOOXiYU
	 G/9NBnSkUSu3P73I9lCfFqCnKmpr/jajA5IqisMTPSdjU24ge6lu1D9wPpoNijX3k6ZoT
	 8drvU0qcq75tVPdJgtBOpb5zMLC9UV2LJ9LyhUoe3Gc3eeCacPrhm1rZAbVxKPpQLFYCk
	 3ioA2MIRrf/Iy6KOI3SykiN1gXALz0Jvo4PmDFysMRb0hodKToWGqjX7pVZ5ftehKTmgP
	 WjIlT3dwMO/xdc+wbZAgueI3SvAWl13jcso8EgYoAIK0px/9oqvxX83FM7IWCjCv5gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942441;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=kP2QGJpjAGb9fqAtYMoGIJb7ivw8I3iZQaheWuvLGYU=;
	b=lPx/03FE9ntTtGYZe9MmWPaoDpu2pG7g0jSWvAHIhqV8gHVoA7mbsr/VVah+hFcbDnpa
	 D042xzI3mGQoP2frsQNHEcYtrBomKVdmIngJ2bsvkdYCbMof1OQOEdkGXZDifTpUip06+
	 qxJKvJ6aPuVpGDmvDTXRrtZ31ri/1um/cSz5a/cJbgJPlQlHghs1DLdHa/W0xgb77XCnH
	 70A/jgnBt/raeyTPXi6An3X8RwD2HeipMkl2BpCtrbOaZw7dKHu+/W9tGO62N/EMKa6hY
	 71NXI9VQxIrHe2K48xoG/32bGagSzCuEDU44SXhSVHDhuWjMH1k0wrVCqGjSP3OMqmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=WVOh1gvk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBE7B606A31D
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:40:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=WVOh1gvk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95A851F0092B;
	Thu, 10 Dec 2026 22:40:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942441;
	bh=kP2QGJpjAGb9fqAtYMoGIJb7ivw8I3iZQaheWuvLGYU=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=WVOh1gvkAF7NApdtb8erzd25tblV/x8bmhrcDw7RSwwdr2Z3GXmgUY+bwxI4AhQ+I
	 ym1AKpfg1waSOoSqBfFL6Ov/iLN8gkLRoHNyhtKnjgJV5sw7KowiM0kq1E3+pmBx1B
	 20ip3CliAXvXfkvZO2/eUThRcWdbfgbq58Y+6iww=
Date: Thu, 10 Dec 2026 14:40:41 -0800
To: mm-commits@vger.kernel.org,sj@kernel.org,mattathias.pinchover@uber.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261123151309.82675-7-sj@kernel.org>
References: <20261123151309.82675-7-sj@kernel.org>
Subject: [merged mm-stable] docs-abi-damon-update-for-sz_ops_filter_passed_last.patch removed from -mm tree
Message-Id: <20261210224041.95A851F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: Docs/ABI/damon: update for sz_ops_filter_passed_last
has been removed from the -mm tree.  Its filename was
     docs-abi-damon-update-for-sz_ops_filter_passed_last.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Mattathias Pinchover <mattathias.pinchover@uber.com>
Subject: Docs/ABI/damon: update for sz_ops_filter_passed_last
Date: Mon, 23 Nov 2026 07:13:07 -0800

Update DAMON ABI document for the newly added DAMOS stat file,
sz_ops_filter_passed_last.

Link: https://patch.msgid.link/20261123151309.82675-7-sj@kernel.org
Signed-off-by: Mattathias Pinchover <mattathias.pinchover@uber.com>
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: SJ Park <sj@kernel.org>

 Documentation/ABI/testing/sysfs-kernel-mm-damon |    7 +++++++
 1 file changed, 7 insertions(+)

--- a/Documentation/ABI/testing/sysfs-kernel-mm-damon~docs-abi-damon-update-for-sz_ops_filter_passed_last
+++ a/Documentation/ABI/testing/sysfs-kernel-mm-damon
@@ -623,6 +623,13 @@ Contact:	SJ Park <sj@kernel.org>
 Description:	Reading this file returns the total size of memory that passed
 		DAMON operations layer-handled filters of the scheme in bytes.
 
+What:		/sys/kernel/mm/damon/admin/kdamonds/<K>/contexts/<C>/schemes/<S>/stats/sz_ops_filter_passed_last
+Date:		Nov 2026
+Contact:	SJ Park <sj@kernel.org>
+Description:	Reading this file returns the size of memory that passed DAMON
+		operations layer-handled filters of the scheme in bytes, in the
+		last apply interval of the scheme.
+
 What:		/sys/kernel/mm/damon/admin/kdamonds/<K>/contexts/<C>/schemes/<S>/stats/qt_exceeds
 Date:		Mar 2022
 Contact:	SJ Park <sj@kernel.org>
_

Patches currently in -mm which might be from mattathias.pinchover@uber.com are


