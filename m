Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797313614;
	b=Ti2HXDiqtN/hsGBOPYXAR2aKi6aGYsa51tupfFG/s+dMVZtXHF/thDT2YfP2OTsQ7ZtH
	 Ki8uE4DOlJYAIaRVZbzu/tr93cgI6cFE72wZENtY69H2Zd1sOY8QhFgTgVf7VC3+S0B0m
	 tzAkwG2rYFl0bVzeo485D7gZr8XjpwmbuPVBj97nSqeUxd56o76Ln7OY2NQIGhN78mwWQ
	 Fj13yd1gqmn8kaThKCjxwavOcH+k26Llfu+eWAuYFawFxrnuhQuquU3YafBf4+v6eleMe
	 Ry+//1Xi19LLxLF2WQmqeT+ZAxYMIc/vxnPzFQ1OM7fV5DbIx4OgZCJQTcREclHFliQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313614;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=0M0R/BHy/xutTR0y9LyQsyMRtb2TR9cZWpHFeLaulDc=;
	b=Kh2T/1u1qfHUT6kJsaU0dEToIj4CzlGMQI9ts11YfgOfhlFMb9MnLIz5FdbtWwaMNG4/
	 TbMHiCcsbzpO1s+QYsWGp/qI3gKt9R0js6ANLdt/SiF95eXtNForG6dp/RaZdiGSKt6hq
	 q4YKx0voVFJHo3ieLBtXPJqCkYFu0wbZV0oqT89N/WPxzkU2mbva7ZjGiRd38Bpr2NZlM
	 ojT6+s3O5AbmMsjnTT+w4XVaPaqKP2oivwXV7TRgw96bEn6HjaLWlMbWhXAxmWDFKsrFt
	 uRPgOVMQSnZqSjco6Z1btOlJfjQ0Fa7BBxwRXfa+Oeh7L0I1kAzcdr3leKCQYFjbm3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=EDkP0sgd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06B24606A31D
	for <mm-commits@vger.kernel.org>; Tue, 15 Dec 2026 05:46:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=EDkP0sgd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4C681F01564;
	Tue, 15 Dec 2026 05:46:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797313613;
	bh=0M0R/BHy/xutTR0y9LyQsyMRtb2TR9cZWpHFeLaulDc=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=EDkP0sgdFG5ciRwqraCGALyzGb782nEI1qr/tZ5QUQajJ7Tly9PxhNV1xHrU9k9aH
	 JNgSfAYMcqyaG5vrr63VtL/ZlmYMqvKrIDY2oleg1pKBDCqCdDOXJWxC+lNgUbFO0g
	 3gEUivgbyjBLdttFThcRGMDwTU7k0WKXwEGFtN04=
Date: Mon, 14 Dec 2026 21:46:53 -0800
To: mm-commits@vger.kernel.org,phillip@squashfs.org.uk,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261209235049.821595-24-phillip@squashfs.org.uk>
References: <20261209235049.821595-24-phillip@squashfs.org.uk>
Subject: [merged mm-nonmm-stable] squashfs-check-index-isnt-greater-than-s64_max-in-squashfs_read_data.patch removed from -mm tree
Message-Id: <20261215054653.C4C681F01564@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: Squashfs: check index isn't greater than S64_MAX in squashfs_read_data()
has been removed from the -mm tree.  Its filename was
     squashfs-check-index-isnt-greater-than-s64_max-in-squashfs_read_data.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Phillip Lougher <phillip@squashfs.org.uk>
Subject: Squashfs: check index isn't greater than S64_MAX in squashfs_read_data()
Date: Wed, 09 Dec 2026 23:50:49 +0000

The previous commits in this patch-set now sanity check index before
squashfs_read_data() is called.  However, it is always wise to take
a belts and braces approach and sanity check at the lowest level to
trap any values that could slip through.

Link: https://patch.msgid.link/20261209235049.821595-24-phillip@squashfs.org.uk
Signed-off-by: Phillip Lougher <phillip@squashfs.org.uk>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>

 fs/squashfs/block.c |    9 +++++++++
 1 file changed, 9 insertions(+)

--- a/fs/squashfs/block.c~squashfs-check-index-isnt-greater-than-s64_max-in-squashfs_read_data
+++ a/fs/squashfs/block.c
@@ -297,6 +297,15 @@ int squashfs_read_data(struct super_bloc
 	int res;
 	int offset;
 
+	/*
+	 * Reject index values greater than possible filesystem size (S64_MAX).
+	 * This also ensures the index variable doesn't overflow in the function.
+	 */
+	if (index > S64_MAX) {
+		res = -EIO;
+		goto out;
+	}
+
 	if (length) {
 		/*
 		 * Datablock.
_

Patches currently in -mm which might be from phillip@squashfs.org.uk are


