Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797642730;
	b=xf/xg3lqsAsoZHloWX8Cjsepxv+IE942XiV9lGN6PRh33wSTf8UJHBRZ2cJFf87zzJEs
	 0N28aFrRU3e4KuoOGbp+zQuruZRzuViY+IzJJIVMqZ8qU+N4CnOunVCYTmDP5pL5H3QbJ
	 xG/tNOmQcsNs7WSzmZcpqz2yuoc+MTTlTEmS8osUF86oCsj7YuEJbi0H5q9tcU3poM1Cm
	 DA/bxiVxweh5ZsweKSmNP4XUMilGxx9JcO2TW82dUD/V5YpPw44owE34DTd8G/9lHDjt3
	 QXGuvgd4pJJwb/xVPOjqP1su1mcKhZFg1vtPTLKNjzv3hNh+8BpW+JGCypv7UgFdyNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642730;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=x+NIzTwRrnqDw3yTM/f19LhzslAv6H+gd9MV1Z5fvTg=;
	b=tla3OFh8GAYr2xfdiz107oLaerF+FairzfHZ8HQHxU0La0hfyBKdJOe1K+G7nCATluVU
	 G6vukz63QRzJWXCTWvTft3qsI+7umnB1xIyw595svq7VVIF4PgASvqYR+wBMLNmenNvGL
	 58E0y2m4F7dA1iB8MKGiEZM1g8U1laHC1VFsjutlIL53yML6BxqDDLVVKlluwSTTY5v5/
	 3lywZWTuVdW7dNKXjL1lTrI1u4324TxOcX+z9GkTX5+3fQJKb8lVPy9Y8KE7YMm4fDF+o
	 kd2+C8x8/PPo386n4bfG8N3Gu8kIPxUPKlFiKoa5HOvrWJXbK1KUQ8XUBAIXIP8jfSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=dzB3oCzZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C765606A32D
	for <mm-commits@vger.kernel.org>; Sat, 19 Dec 2026 01:12:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=dzB3oCzZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 946551F000DB;
	Sat, 19 Dec 2026 01:12:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797642729;
	bh=x+NIzTwRrnqDw3yTM/f19LhzslAv6H+gd9MV1Z5fvTg=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=dzB3oCzZarc3eQcn5QXM4MfmZt55CID06kucXEdGHrxsSui2HI0BMLHhLWFgP60tW
	 sINFZrDHLCxtQK2BDyyC/p9OJesqmXBrIq8GCeFuMdTiQw7JzhdpXaIaAT0li59C1p
	 nh0oxnbSJFXYEgVB1pvax3rksbDSgmdQ1Rrjw95Y=
Date: Fri, 18 Dec 2026 17:12:09 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,joseph.qi@linux.alibaba.com,
	jlbec@evilplan.org,heming.zhao@suse.com,siddh.raman.pant@oracle.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <ec93e6c9b4736b5ed99edb5f9159568d80d91164.1797582668.git.siddh.raman.pant@oracle.com>
References: <ec93e6c9b4736b5ed99edb5f9159568d80d91164.1797582668.git.siddh.raman.pant@oracle.com>
Subject: + ocfs2-reject-xattr-names-that-overlap-the-header-or-entries.patch added to mm-nonmm-unstable branch
Message-Id: <20261219011209.946551F000DB@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: ocfs2: reject xattr names that overlap the header or entries
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     ocfs2-reject-xattr-names-that-overlap-the-header-or-entries.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/ocfs2-reject-xattr-names-that-overlap-the-header-or-entries.patch

This patch will later appear in the mm-nonmm-unstable branch at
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
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
Subject: ocfs2: reject xattr names that overlap the header or entries
Date: Fri, 18 Dec 2026 14:02:30 +0530

ocfs2_validate_xattr_entries_flat() checks where a name ends, but
allows it to start inside the header or the entry array. A lookup
can then return entry metadata as the xattr value.

Require the name to start after the entry array and before the end
of xattr storage.

Link: https://patch.msgid.link/ec93e6c9b4736b5ed99edb5f9159568d80d91164.1797582668.git.siddh.raman.pant@oracle.com
Fixes: cf1d6c763fbc ("ocfs2: Add extended attribute support")
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>
Cc: Heming Zhao <heming.zhao@suse.com>

 fs/ocfs2/xattr.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/fs/ocfs2/xattr.c~ocfs2-reject-xattr-names-that-overlap-the-header-or-entries
+++ a/fs/ocfs2/xattr.c
@@ -1128,7 +1128,8 @@ static int ocfs2_validate_xattr_entries_
 		if (ret)
 			return ret;
 
-		if (name_offset > nv_limit ||
+		if (name_offset < struct_size(xh, xh_entries, xattr_count) ||
+		    name_offset >= nv_limit ||
 		    xe->xe_name_len > nv_limit - name_offset)
 			return ocfs2_error(sb,
 					   "Invalid xattr in block %llu: entry %d name is out of bounds\n",
_

Patches currently in -mm which might be from siddh.raman.pant@oracle.com are

ocfs2-reject-local-xattrs-with-both-an-empty-name-and-an-empty-value.patch
ocfs2-reject-xattr-names-that-overlap-the-header-or-entries.patch
ocfs2-reject-xattr-bucket-entries-that-overlap-the-header.patch
ocfs2-check-the-layout-of-cached-xattr-blocks.patch
ocfs2-check-the-space-used-by-xattr-values-and-value-roots.patch
ocfs2-validate-the-extent-list-in-external-xattr-value-roots.patch
ocfs2-reject-invalid-short-external-xattr-values.patch
ocfs2-reject-misaligned-xattr-name-offsets.patch
ocfs2-reject-overlapping-entries-in-xattr-blocks.patch
ocfs2-copy-all-xattr-names-and-values-when-converting-a-block.patch
ocfs2-exclude-holes-from-the-xattr-buckets-name-value-length.patch
ocfs2-use-the-bucket-accessor-when-restoring-xattr-search.patch

