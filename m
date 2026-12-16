Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381345;
	b=jPbB8t2OtBjuatQQ4oOpEisyGVft67ZuEburojqHh6Ipoy6qiytex6t7VbzBc1HbnhIR
	 doE7xOiTi4FnFcXovsvsaSv3u2CJKnGCwlcf3/LniHpfpBLP+4EVbZ3vPcTwCV5/FNoHM
	 z03D5Lfub4/O2XVetMpc0e8dQdS+Wsm8y0aagjn5czuEuvEhU/R46QJ/8Og/lKkIp/pwo
	 z6wg0Qg6NJr8KHNH6b8pb94MY90ZSx6dbPq7lEYf4pOk3q/IT0OWe9M+R+uYVAP8uMcHC
	 Ma+lXg43iBbAFIV8yBVCjhbggoq9wHxEnL7pWYS1T6JSUgOD9aep/xVmi+GHmLdvtEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381345;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=/zH1LddN5A9ZsDhwBGFSgI71A69I0MdZpR/rq0vhtrY=;
	b=Eiz/TKS9gxhtIKpcIZM1alI3tY4D6RJSZFCY8sv9LXxG0V/gqmgzs0Eqpbq1RJw8pD9q
	 2yTTJ4k9gqygeNX4SfSfItx1SZ8mziJwWOqk9lccJ3R4VmWNLXOQnPCxhzG8b1r1yZCCY
	 CwHb2SJc1WGDGI73cKX7W2sDnf6n3vOSfuh37e9d+Z1Wo8tEV1Kf3xDgCuIEZ6Onb1/ZG
	 f2T+fFoEJbC5BjHZEJS6lFSVE56k7sH9a0B8rFt8ewycvePQnvTWKSpmTdfCddj5diM8T
	 nLdjS/H+w4/piuubGBdB72lA4j79CvB4EdbSnY0nc2PPU6xA32SF5vDNpFzkCIErasg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=vtQOiB07;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A176606A31F
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:35:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=vtQOiB07
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C81FB1F00936;
	Wed, 16 Dec 2026 00:35:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381344;
	bh=/zH1LddN5A9ZsDhwBGFSgI71A69I0MdZpR/rq0vhtrY=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=vtQOiB07S1+W7DZJLtTFHJviZiU0khOKV/2J52MRfdmxSgFrlCh13jrJEjIgq8t2y
	 PG599FsIWJejPH5LAfv7LRolEpABWfZhI88ysIMJT4s0keI+jqDx7N22uXhDsZAMxX
	 uFUYlZTq22tAE7XcQuMoBaYHorPW2WqWJ1Zz6jtU=
Date: Tue, 15 Dec 2026 16:35:44 -0800
To: mm-commits@vger.kernel.org,surenb@google.com,hao.ge@linux.dev,
	akpm@linux-foundation.org,abhishekbapat@google.com
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <1cb54b7e6ffe2e7a0890815c3072d8a3819b48d9.1793818636.git.abhishekbapat@google.com>
References: <1cb54b7e6ffe2e7a0890815c3072d8a3819b48d9.1793818636.git.abhishekbapat@google.com>
Subject: [merged mm-stable] alloc_tag-extend-allocinfo_filter-to-support-tracing-queries.patch removed from -mm tree
Message-Id: <20261216003544.C81FB1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: alloc_tag: extend allocinfo_filter to support tracing queries
has been removed from the -mm tree.  Its filename was
     alloc_tag-extend-allocinfo_filter-to-support-tracing-queries.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Abhishek Bapat <abhishekbapat@google.com>
Subject: alloc_tag: extend allocinfo_filter to support tracing queries
Date: Wed, 04 Nov 2026 19:03:39 +0000

Extend the allocinfo filtering mechanism to allow users to filter tags
based on their trace state.

Link: https://patch.msgid.link/1cb54b7e6ffe2e7a0890815c3072d8a3819b48d9.1793818636.git.abhishekbapat@google.com
Signed-off-by: Abhishek Bapat <abhishekbapat@google.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Suren Baghdasaryan <surenb@google.com>
Acked-by: Hao Ge <hao.ge@linux.dev>
Tested-by: Andrew Morton <akpm@linux-foundation.org>

 include/uapi/linux/alloc_tag.h |    8 ++++++--
 mm/alloc_tag.c                 |    8 ++++++++
 2 files changed, 14 insertions(+), 2 deletions(-)

--- a/include/uapi/linux/alloc_tag.h~alloc_tag-extend-allocinfo_filter-to-support-tracing-queries
+++ a/include/uapi/linux/alloc_tag.h
@@ -38,7 +38,8 @@ struct allocinfo_counter {
 	__u64 bytes;
 	__u64 calls;
 	__u8 accurate;
-	__u8 pad[7];
+	__u8 trace_on;
+	__u8 pad[6];
 } __attribute__((aligned(8)));
 
 struct allocinfo_tag_data {
@@ -54,7 +55,8 @@ enum {
 	ALLOCINFO_FILTER_INACCURATE,
 	ALLOCINFO_FILTER_MIN_SIZE,
 	ALLOCINFO_FILTER_MAX_SIZE,
-	__ALLOCINFO_FILTER_LAST = ALLOCINFO_FILTER_MAX_SIZE
+	ALLOCINFO_FILTER_TRACE_ON,
+	__ALLOCINFO_FILTER_LAST = ALLOCINFO_FILTER_TRACE_ON
 };
 
 #define ALLOCINFO_FILTER_MASK_MODNAME		(1 << ALLOCINFO_FILTER_MODNAME)
@@ -64,11 +66,13 @@ enum {
 #define ALLOCINFO_FILTER_MASK_INACCURATE	(1 << ALLOCINFO_FILTER_INACCURATE)
 #define ALLOCINFO_FILTER_MASK_MIN_SIZE		(1 << ALLOCINFO_FILTER_MIN_SIZE)
 #define ALLOCINFO_FILTER_MASK_MAX_SIZE		(1 << ALLOCINFO_FILTER_MAX_SIZE)
+#define ALLOCINFO_FILTER_MASK_TRACE_ON		(1 << ALLOCINFO_FILTER_TRACE_ON)
 
 #define ALLOCINFO_FILTER_MASKS \
 	((1 << (__ALLOCINFO_FILTER_LAST + 1)) - 1)
 
 #define ALLOCINFO_FILTER_FLAG_INACCURATE	(1ULL << 0)
+#define ALLOCINFO_FILTER_FLAG_TRACE_ON		(1ULL << 1)
 
 struct allocinfo_filter {
 	__u64 mask; /* bitmask of the filter fields used */
--- a/mm/alloc_tag.c~alloc_tag-extend-allocinfo_filter-to-support-tracing-queries
+++ a/mm/alloc_tag.c
@@ -250,6 +250,7 @@ static void allocinfo_to_params(struct c
 	data->counter.bytes = counters->bytes;
 	data->counter.calls = counters->calls;
 	data->counter.accurate = !alloc_tag_is_inaccurate(ct_to_alloc_tag(ct));
+	data->counter.trace_on = alloc_tag_is_traced(ct_to_alloc_tag(ct));
 }
 
 /*
@@ -323,6 +324,13 @@ static bool matches_filter(struct codeta
 			return false;
 	}
 
+	if (filter->mask & ALLOCINFO_FILTER_MASK_TRACE_ON) {
+		bool tracing = alloc_tag_is_traced(ct_to_alloc_tag(ct));
+
+		if (tracing != !!(filter->flags & ALLOCINFO_FILTER_FLAG_TRACE_ON))
+			return false;
+	}
+
 	return true;
 }
 
_

Patches currently in -mm which might be from abhishekbapat@google.com are


