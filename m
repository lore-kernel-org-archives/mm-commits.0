Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946277;
	b=CBFWaTG8RBAYdnWf+3JRg1m6p3dNc/qb3XLD9SGch1LGwehlK0Tjn6msvQT7Bsk6ljMU
	 4gGJ8jm7tRP2qWwb2rdzee2A8afh49XphwC3nbQG4IrVR/lH4LtixzaiijIX5toOV9rIR
	 OjTYcsRtZwcwIpnx1bjdoe/v0GDq+3lBAvLmeQ7titUJQib6rk2+vicje8xbWX2rorJT8
	 rd80yGXU7CAJBNX5gP3ouijQ4inzfOADhzde9tDP4cnF0LaGUotL3uLX0Xo/2rueTRizx
	 4gmjmoPQSwhyWVT/y4G+M6U599HDNAZzOi4Vh1ob4Zjje4lAMqlY3v2l1JxWv8rW2uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946277;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=DXqEhz8yg/sF+s3wqO5p7F2ld4VO6gzvg0VfeSKVlsU=;
	b=ykhBSmKPbGKEOj87I8hNlbeo7baEttnUxDL6gvvzVjgl+dJyQefLJ609HsDUvBcY97/A
	 8teQCduhXdJEtP7W1OMg3uH+CTTxL5r4R7Y2/doKBOtsDV+fwV3AyP2NQJpdlyoIWZy0e
	 LYWSy8upDxdP7tv9VH/TH1+u5PpCzKUzg5nYzMsv8rtjgIxkY9fjmY59K7MA/23rnyspY
	 3mPDhBgiJ+lADH5FMBidoVaYVCGBO+wloaTvnd804nyv09OEpEy+gqvtucH+qsh4htOo+
	 PUjKGoiWc1hY4l2Ps9HZrWaQWC3+mhLNOKCKrOaAKu2eAWswAsgJEmAIpuPzrt2aHvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=aNiUP9JC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B73C606A32D
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:44:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=aNiUP9JC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25BDB1F0092B;
	Thu, 10 Dec 2026 23:44:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946277;
	bh=DXqEhz8yg/sF+s3wqO5p7F2ld4VO6gzvg0VfeSKVlsU=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=aNiUP9JC8XnI0q2+ZT+EDz3adrKVmUD4Iohlr7Y9fer/dvXxv6ICizHAApqlcwZM2
	 i6tdvOotZRTpB1Bye1Tp9t+pb0/aum9NP90nMXTMEyc63Z8s8nHB7rDXcBXQvJdUiy
	 HxHegnOunesmx351RLt99f3r5bjOc7xGeoW+pD5Y=
Date: Thu, 10 Dec 2026 15:44:36 -0800
To: mm-commits@vger.kernel.org,jun930436@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261204174342.78390-1-jun930436@gmail.com>
References: <20261204174342.78390-1-jun930436@gmail.com>
Subject: [merged mm-nonmm-stable] lib-list_sort-drop-stale-reference-to-plug_ctx_cmp.patch removed from -mm tree
Message-Id: <20261210234437.25BDB1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: lib/list_sort: drop stale reference to plug_ctx_cmp()
has been removed from the -mm tree.  Its filename was
     lib-list_sort-drop-stale-reference-to-plug_ctx_cmp.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Jyun-An Chen <jun930436@gmail.com>
Subject: lib/list_sort: drop stale reference to plug_ctx_cmp()
Date: Sat,  5 Dec 2026 01:43:42 +0800

The kernel-doc of list_sort() names plug_ctx_cmp() in block/blk-mq.c as an
example of a comparison function that returns a boolean.  That function
had already been renamed to plug_rq_cmp() by commit 3110fc79606f ("blk-mq:
improve plug list sorting") when the comment was added in commit
043b3f7b6388 ("lib/list_sort: simplify and remove MAX_LIST_LENGTH_BITS"),
and plug_rq_cmp() was removed along with plug list sorting in commit
df87eb0fce8f ("block: get rid of plug list sorting").

The multi-word example that follows already shows the boolean style, so
drop the reference instead of pointing at another caller.

Link: https://patch.msgid.link/20261204174342.78390-1-jun930436@gmail.com
Signed-off-by: Jyun-An Chen <jun930436@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>

 lib/list_sort.c |    3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

--- a/lib/list_sort.c~lib-list_sort-drop-stale-reference-to-plug_ctx_cmp
+++ a/lib/list_sort.c
@@ -108,8 +108,7 @@ static void merge_final(void *priv, list
  * This is compatible with two styles of @cmp function:
  * - The traditional style which returns <0 / =0 / >0, or
  * - Returning a boolean 0/1.
- * The latter offers a chance to save a few cycles in the comparison
- * (which is used by e.g. plug_ctx_cmp() in block/blk-mq.c).
+ * The latter offers a chance to save a few cycles in the comparison.
  *
  * A good way to write a multi-word comparison is::
  *
_

Patches currently in -mm which might be from jun930436@gmail.com are


