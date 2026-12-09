Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794989;
	b=juqbxTy+EjZ+9A8MdADmRLms5ki9M4lDkBBv9sMyg5/7Obmuy/fqws6mRKP01F6hg5xY
	 GgVpnSsndz29LeBwf+yS3+vLEvFMUyXOxR0hRdpuEO+DISbNDJMFutGef9dTodw46HRiC
	 rfGnZoz0MRWexobPN4lgK9pzIF66UnWXJw72XPgtCA7kbJSoPHl1fnsfo+8eFOQnvUM5C
	 SrbTEdBUHfGg8E0fEp945Wzyb6S0eg9HSf9cY0g1KxsLFWdJnN0/JzreqWe+pHfVinq4c
	 I5xliOeTElucz4WcSkCLqb4zErHievYvheE8Oxz8LItdGxM/SiagSdSlOkGu5a+ls+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794989;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=X5gmZ92G2xXruCbDxS24dhV+//XKo44HvUTEcey48Ak=;
	b=yo+vq1R+2/qdro1vN61BB3jqZO+SSuhXaSYZme2Zia6BSWb/0AkMn6fTCGY8QjPnQ6kg
	 iSfDiRD2zzBgg1UYp9Hw/6NoiAWJZObCUeR7SHaxaedntNq8y+bF8CxtrAnINPEMR15fB
	 wynnjhCwSt7+4SZ/RtEgIxyuMSBLXy5oG/jQZWnCujbMy7pNc00TmeU8yG5DC6umQVtxg
	 wqwCcyT2FZgbAHkCJVh7N7rZGkVfARUIUhqo6U/dTNlRNpaH4rbX4zoaU2DOdkFxmPJxY
	 PNwNhkKbKH4jrhJR2hTQMVopzRs6uaNyK+748zKv/hHmUDnoV9T2wsgtdBP7/ttbx4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=0+uY9AYV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49168606A32D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:43:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=0+uY9AYV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12C461F00936;
	Wed,  9 Dec 2026 05:43:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796794989;
	bh=X5gmZ92G2xXruCbDxS24dhV+//XKo44HvUTEcey48Ak=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=0+uY9AYVMTQhEL40bQYyX+q32SQpdPcG1/tGD5ffcUzF4m+pOYvZ6TFkGoQqTciCm
	 mlTBj32dyIbADKj+hr7cVoW7dhf2gIc+L+ZnqhpZyInpk0JteDrU3VCH4iSqtNontU
	 CWq6tdYwMpFZ0l8ZvRzWIQBZ+20mZgZARfbeg6Bs=
Date: Tue, 08 Dec 2026 21:43:08 -0800
To: mm-commits@vger.kernel.org,ryan.roberts@arm.com,david@kernel.org,
	baolin.wang@linux.alibaba.com,tongweilin@linux.alibaba.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261027074904.3328878-4-tongweilin@linux.alibaba.com>
References: <20261027074904.3328878-4-tongweilin@linux.alibaba.com>
Subject: [merged mm-stable] tools-mm-thpmaps-fix-missing-mapping-names.patch removed from -mm tree
Message-Id: <20261209054309.12C461F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: tools/mm/thpmaps: fix missing mapping names
has been removed from the -mm tree.  Its filename was
     tools-mm-thpmaps-fix-missing-mapping-names.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Weilin Tong <tongweilin@linux.alibaba.com>
Subject: tools/mm/thpmaps: fix missing mapping names
Date: Tue, 27 Oct 2026 15:49:04 +0800

VMAList splits smaps lines on whitespace and only keeps the mapping
name when there are exactly six fields. Names containing whitespace,
including paths with a (deleted) suffix, are therefore lost.

Limit splitting to the five fixed fields and preserve the remaining
name.

Link: https://patch.msgid.link/20261027074904.3328878-4-tongweilin@linux.alibaba.com
Fixes: 2444172cfde4 ("tools/mm: add thpmaps script to dump THP usage info")
Signed-off-by: Weilin Tong <tongweilin@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Cc: Ryan Roberts <ryan.roberts@arm.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>

 tools/mm/thpmaps |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/tools/mm/thpmaps~tools-mm-thpmaps-fix-missing-mapping-names
+++ a/tools/mm/thpmaps
@@ -198,7 +198,7 @@ class VMAList:
         self.vmas = []
         with open(f'/proc/{pid}/smaps', 'r') as file:
             for line in file:
-                elements = line.split()
+                elements = line.rstrip('\n').split(maxsplit=5)
                 if '-' in elements[0]:
                     start, end = map(lambda x: int(x, 16), elements[0].split('-'))
                     major, minor = map(lambda x: int(x, 16), elements[3].split(':'))
_

Patches currently in -mm which might be from tongweilin@linux.alibaba.com are


