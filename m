Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381343;
	b=tzFuHGwnST5dLUHKteQG5PjxT3hQY/euEKGSVWZwxn1OU0BHlzwLG1P8W2GP4PLU56Fk
	 6X1WAiZj8BNWxhqt0m8qo79ZLwn7EyKeRDKVG98/VjcZhYi+g1hAjowdqEj1DOqQ2F+OY
	 2plwbsHlK8vVZ9+4vtCavO2duCUUHaD0IMAUwFbn218meG03l3PKhN7AGFddu2GsrYZk8
	 bW50Oq7BVRA6wswDEp6GAG8tnBtEqu792fgor8bEhHkg9a19u1lOMuANiqJ5Izm3yZmKa
	 WTh1xbbrhB+rXxpUkUS3QLMEDygbk1uPSziw85iRZnUNVFlyFIen/+D5/CD0I+EyB6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381343;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=yTorFbMn6KuYTOM+tcuboQiLtpSz/fPH/E9WquHwSIQ=;
	b=dZM62/NCNtaogfUoa6Jx4poqto1G1OY2AYRz7N21/3hISXj1mIdg97mzf0qEipyhxGb5
	 Tp9le8hagZbYE/GmGLYKVknuNNGa98/8OEPA08QtE+O0M5aRVhqPH5IjTIHH19hCaVpZV
	 7un2CxqkBSAqVfg0VnjDdj8hjLPTgH9TVu9ONmr0qUEVPhYB5SJkJ7Bt2RKIVnjoqtDr8
	 Mwa1S91DdjaqJgAferjfNZJurgi4LTFo9g4b3R//uLRiL0LAzfF4zy/LiaxBiQCCUNExH
	 OiGgjduz7TrSSfeFIxmjgUAEgVWOz2qkEqZGWNLkpgor3nu0DvBGc01Y1LZa35nYHKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="q/9kqFYi";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1993606A31D
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:35:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=q/9kqFYi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B5D51F00936;
	Wed, 16 Dec 2026 00:35:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381343;
	bh=yTorFbMn6KuYTOM+tcuboQiLtpSz/fPH/E9WquHwSIQ=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=q/9kqFYiQKnRwY029WQ7VZT8EpmpcCXhn2JhvEckyyJUKaTgzEWFYSYhG3Ag0818m
	 kJG39niRt5seaVQodUFGjI2cyO6Hho0k6UESiZSqYwSD2a4eD1I+P+KmPlYTHEFk/o
	 C5s//v3OZhSvwBY1wHihM+36w0MlhrQdOXyhUYH8=
Date: Tue, 15 Dec 2026 16:35:43 -0800
To: mm-commits@vger.kernel.org,surenb@google.com,hao.ge@linux.dev,
	akpm@linux-foundation.org,abhishekbapat@google.com
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <64ce5ba6eedf0950c22d1416b794e83afbab8ea8.1793818636.git.abhishekbapat@google.com>
References: <64ce5ba6eedf0950c22d1416b794e83afbab8ea8.1793818636.git.abhishekbapat@google.com>
Subject: [merged mm-stable] alloc_tag-add-a-flags-field-to-allocinfo_filter.patch removed from -mm tree
Message-Id: <20261216003543.9B5D51F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: alloc_tag: add a flags field to allocinfo_filter
has been removed from the -mm tree.  Its filename was
     alloc_tag-add-a-flags-field-to-allocinfo_filter.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Abhishek Bapat <abhishekbapat@google.com>
Subject: alloc_tag: add a flags field to allocinfo_filter
Date: Wed, 04 Nov 2026 19:03:38 +0000

struct allocinfo_filter uses a whole __u64 to hold the single boolean
used by the accuracy filter. Adding another boolean criterion the same
way would grow struct allocinfo_get_at, which changes the
ALLOCINFO_IOC_GET_AT ioctl number and breaks the UAPI.

Add a `flags` field that shares storage with `inaccurate` through an
anonymous union, and use bit 0, ALLOCINFO_FILTER_FLAG_INACCURATE, for
the accuracy criterion. New boolean criteria can take the remaining
bits without changing the struct layout.

Keeping `inaccurate` in the union means userspace built against the
older API still compiles, and the values 0 and 1 keep their meaning.
Previously any non-zero value selected inaccurate tags; now only bit 0
is checked, so a value such as 2 selects accurate tags instead.

Link: https://patch.msgid.link/64ce5ba6eedf0950c22d1416b794e83afbab8ea8.1793818636.git.abhishekbapat@google.com
Signed-off-by: Abhishek Bapat <abhishekbapat@google.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Hao Ge <hao.ge@linux.dev>

 include/uapi/linux/alloc_tag.h |   16 ++++++++++++++--
 mm/alloc_tag.c                 |    2 +-
 2 files changed, 15 insertions(+), 3 deletions(-)

--- a/include/uapi/linux/alloc_tag.h~alloc_tag-add-a-flags-field-to-allocinfo_filter
+++ a/include/uapi/linux/alloc_tag.h
@@ -68,13 +68,25 @@ enum {
 #define ALLOCINFO_FILTER_MASKS \
 	((1 << (__ALLOCINFO_FILTER_LAST + 1)) - 1)
 
+#define ALLOCINFO_FILTER_FLAG_INACCURATE	(1ULL << 0)
+
 struct allocinfo_filter {
 	__u64 mask; /* bitmask of the filter fields used */
 	struct allocinfo_tag fields;
 	__u64 min_size;
 	__u64 max_size;
-	/* filter criteria only; see allocinfo_counter.accurate for actual accuracy */
-	__u64 inaccurate;
+	/*
+	 * Filter criteria only; see allocinfo_counter for the actual state.
+	 * Set ALLOCINFO_FILTER_FLAG_* bits in flags for the criteria selected
+	 * in mask. inaccurate is kept as an alias of flags so that userspace
+	 * built against the older API still compiles. Note that only
+	 * ALLOCINFO_FILTER_FLAG_INACCURATE is checked, so a non-zero value
+	 * with bit 0 clear no longer selects inaccurate tags.
+	 */
+	union {
+		__u64 inaccurate;
+		__u64 flags;
+	};
 };
 
 struct allocinfo_get_at {
--- a/mm/alloc_tag.c~alloc_tag-add-a-flags-field-to-allocinfo_filter
+++ a/mm/alloc_tag.c
@@ -306,7 +306,7 @@ static bool matches_filter(struct codeta
 
 	if (filter->mask & ALLOCINFO_FILTER_MASK_INACCURATE) {
 		inaccurate = alloc_tag_is_inaccurate(ct_to_alloc_tag(ct));
-		if (inaccurate != !!(filter->inaccurate))
+		if (inaccurate != !!(filter->flags & ALLOCINFO_FILTER_FLAG_INACCURATE))
 			return false;
 	}
 
_

Patches currently in -mm which might be from abhishekbapat@google.com are


