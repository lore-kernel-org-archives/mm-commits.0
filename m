Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946247;
	b=r4DeIB7iIn1hy4QuqIfpM/Nya0BqF2B4g6y2PTDxxzdXJrWnlB10pAjzmqygXGcXJrch
	 v90x/K1lXG7xYfrM0Lujp9LJZ8fHCizQIiUqqmMPCWbuaqpVFqQdeJ1Df/x63Q4SL3X/r
	 g10YNXVEUZtehzQZ4/Tmji9HYDJ1bLnXPFCHFJmu7q+bCGaSCv08lrAeEVdrzm2yeNk39
	 s1/RXmPLHfI/38xMhIEql1qT3EA7XT+Z1KFzFaHxPkqEvaEUsyrycCydc/q0kO76hOfdk
	 Vv15++RNfsolZ7lfCcJNdANM78fU7C72/Uo66kV4sEsrn/Xf+dirqZvctmInuhICjVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946247;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=ixlHdrhMHv2bXWWhWhUrPMi4+PNwsP9iFzAnw4n6qsw=;
	b=zp/N5+qL5uqGxzZUOx2yv7nhzcCEGCzU1++zHmbPky0Ap6QyJVnKBtVGuVm/7FW7r1hx
	 6LSgNz6+sRLGnF2jUxMKOg5NE+HlD36Yenik8fpK58Oz2K6LRWJ+o5sig8axM6+p+kqKd
	 mX2zlaI7eYfIbQivMiyAXZVEJmHnA8LnzHy3U1PbQcFUIytry+OfUYhEYvTiBtQeFFM3q
	 GTXxz3LGXnyUrP7+APuc4u51uitCdd06PCqJl4Tcx7ilSj9hZMvD9GiBG6EWHoQLGsoC2
	 KVzW+f25u4oJI7Hbu6uW1yz0l7VLACUQojJM+72NY5fW7guKR2uZurtIxh74o3gcO7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=1BuZsKDV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1C3F606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:44:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=1BuZsKDV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA3101F00A04;
	Thu, 10 Dec 2026 23:44:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946246;
	bh=ixlHdrhMHv2bXWWhWhUrPMi4+PNwsP9iFzAnw4n6qsw=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=1BuZsKDVO/xQulnRdtwWpVm0YoJOM5TqDp85T9L3xAstWL9+y/D25TUPgAjlvVTUU
	 sJzLXbPFwloKqjPE4ncfNQ92nbp9OvCXgPawxkkt4NpWfcrsIM9kK3D64AYwc8XcRw
	 RGJhfBNOq1EhxBiOaaN9qxMpgrmNhQUfgyP8zcQc=
Date: Thu, 10 Dec 2026 15:44:06 -0800
To: mm-commits@vger.kernel.org,ynorov@nvidia.com,vkoskiv@gmail.com,
	edumazet@kernel.org,mfo@igalia.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <c12aa3cbb154dde7dfc1cfe8c1b9e019@igalia.com>
References: <c12aa3cbb154dde7dfc1cfe8c1b9e019@igalia.com>
Subject: [merged mm-nonmm-stable] scripts-bloat-o-meter-describe-output-fields-in-help-text-fix-2.patch removed from -mm tree
Message-Id: <20261210234406.AA3101F00A04@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: scripts-bloat-o-meter-describe-output-fields-in-help-text-fix-2
has been removed from the -mm tree.  Its filename was
     scripts-bloat-o-meter-describe-output-fields-in-help-text-fix-2.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Mauricio Faria de Oliveira <mfo@igalia.com>
Subject: scripts-bloat-o-meter-describe-output-fields-in-help-text-fix-2
Date: Fri, 27 Nov 2026 11:33:52 -0300

further help tweaks

Link: https://patch.msgid.link/c12aa3cbb154dde7dfc1cfe8c1b9e019@igalia.com
Signed-off-by: Mauricio Faria de Oliveira <mfo@igalia.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Yury Norov <ynorov@nvidia.com>
Cc: Valtteri Koskivuori <vkoskiv@gmail.com>
Cc: Eric Dumazet <edumazet@kernel.org>

 scripts/bloat-o-meter |    9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

--- a/scripts/bloat-o-meter~scripts-bloat-o-meter-describe-output-fields-in-help-text-fix-2
+++ a/scripts/bloat-o-meter
@@ -25,13 +25,12 @@ fields:
 
   Symbol lines: symbol name, old size, new size, and size delta;
                 '-' means symbol added/removed;
-                '0' delta symbols not included.
+                '0' delta symbols (same size in both files) not included.
 
-  Before:       size of all symbols in old file.
-  After:        size of all symbols in new file.
+  Before:       size of symbols in old file.
+  After:        size of symbols in new file.
   chg:          percent change.
-
-  Symbols in both files with the same size are only counted in Before/After/chg.
+                '0' delta symbols (same size in both files) are included.
 """
 
 parser = argparse.ArgumentParser(description=description, formatter_class=RawTextHelpFormatter)
_

Patches currently in -mm which might be from mfo@igalia.com are

mm-page_owner-document-shell-usage-of-page_owner-filters.patch

