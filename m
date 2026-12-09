Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837091;
	b=BTACZZFIEzH8SHzatrPe4oH2h6gsbr/zI8eyMDzcOemuEy4q1ox3t0o147AkWQJ2A1CQ
	 WZ6sSXxww1ICW+rFx7AMvaLs34HNlrgfsrrLzBPU06iJASFdJ6JymxBvcorr3WnEsjesY
	 w6i/NqLo6F1LJTVyopeSUQKFPEHqJtJNUYstDAXfYIsS7DwiK/91KqYAfLQdux0e3B0E7
	 SUjP4Ordce3t1A7/84v/Orsm9eaAfCV5J/Y5TsQLESZAT9O9iRxttcTvYEb7rwqZ7Svry
	 ZEZvrmyJvlEBXi6yMlRw+JGSQhMGvHw5+aFtpRtYdzW8zy/0hRhCHpZWUCOLDj3QPYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837091;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=EhF76/YrCbObPjM/3kkTDuI9wHtgObe8ZR9oORKLKFg=;
	b=zsYOqkN878NwhEJTHn7FfQG5oRtYsIqocYv7j2JD58PxuOt5HvTf2Z9XBphqK7u8n5yM
	 MXNbmx3sRnaoz50KKW4Gm3FCidgu+V1xiQb2tnYZjpSoVY1Fhmx9XgQiryR52BescMA86
	 Lt74yzuPLHEJP9bTDFSmyNFaEiCtLDOEMvRqPyq8Ndw+Q+SE5OJNlg0B25CUDamYGAC3P
	 H7TAxFwKD2FpqIwg1KwtM+o4t/gs8+yhBdWAbL1+bAQEVuoj7z8xV2MAJNnz9/mLh6uPu
	 KkukIklAiy3T31OSSzyHNkboG3P3zVUUrY2z9p9U5KplA3UJKXId6DeCrv63CP7u3gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=eu1rl9C4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BB08606A334
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:24:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=eu1rl9C4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4625B1F0092B;
	Wed,  9 Dec 2026 17:24:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796837091;
	bh=EhF76/YrCbObPjM/3kkTDuI9wHtgObe8ZR9oORKLKFg=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=eu1rl9C48eajAFpNUz567eVnOpsMjkmcJ6G9uPU7HQ5/DKN5lS+c3Y6ipuAY3rLdl
	 WjBV9wudHG2J/uYJbwUqID7q1KIMya/7jHhc3FgllaSAKznG21IY8dsbEsOUTbKi1U
	 Gg748qO0zkyNB8nfkhA+8GQlSkQ3fYErZw4Rqk00=
Date: Wed, 09 Dec 2026 09:24:50 -0800
To: mm-commits@vger.kernel.org,phillip@squashfs.org.uk,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261125014737.347231-24-phillip@squashfs.org.uk>
References: <20261125014737.347231-24-phillip@squashfs.org.uk>
Subject: [merged mm-nonmm-stable] squashfs-check-index-isnt-greater-than-s64_max-in-squashfs_read_data.patch removed from -mm tree
Message-Id: <20261209172451.4625B1F0092B@smtp.kernel.org>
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
Date: Wed, 25 Nov 2026 01:47:37 +0000

The previous commits in this patch-set now sanity check index before
squashfs_read_data() is called.  However, it is always wise to take
a belts and braces approach and sanity check at the lowest level to
trap any values that could slip through.

Link: https://patch.msgid.link/20261125014737.347231-24-phillip@squashfs.org.uk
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


