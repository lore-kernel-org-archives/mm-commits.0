Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798661805;
	b=htwgB74ZXRJfjxPtY6dZk/flI5W3KWjMuFwTvxzlbFxyRJdA0cvVrB6sYJIXQLbk4ASn
	 FXq75cp+vbDh/rH3/+yruGDYdOB8YNQoH6M8Xf7qr+09DfR5NyHHVQYUCfEG2Ng8T5eiP
	 hFJizH0UwTId6o+ydFgigVQqxpqRHyhNR8rr+u1qNxaWwlxOBsqGsLEYBqaiG45SE4MxW
	 lKiRsch4Ck57Ese54jnQuCDUk4iNgv+X0BfzG/zTprhdQgLbTr3ETX9iE0itFf2HS76U7
	 Lz9IrBs5G17Cey8nVlN8ICAozVfbi4PE8QiLoalexnZqHZISbEGrYW/osf0Xgk8nHCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661805;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=F/vkdg/qKikrM38MwwGlbRxUphBvQJCunORWPKFNQmo=;
	b=1sqD08kHrtZN8m3OwySy2zVyXYawIAVKJ+UzbApkuTAclW+k/afmyq/mfNgbw4aeeFsA
	 6hiytHSbHIdeWwpfqI8wk54IVo5/K07X7anlvB9fB1UdS3YRa6sd0SwJqsGAaM+NQgRgM
	 vdg7hyXfUSfw1JZdqkjJ4YkLbiJNV2+0kHfwwkaV/GbxU875ghxyxOEcqKuy7YLTTMIBX
	 VY7hmIHdwX744Cc7+w8pvjsJZObIgAjihVbn/kYUucsIRb9MhL2zIe1fs5lZS+ahioD58
	 4aErGXjJP8IscPsTMoGmHPp6tmNsKtW18Y2k+4ceNGkv4kARD4qUfMq52O4RDc1C/Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=AmxQ34Po;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 358C8606A69F;
	Wed, 30 Dec 2026 20:16:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=AmxQ34Po
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD3931F008B3;
	Wed, 30 Dec 2026 20:16:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798661804;
	bh=F/vkdg/qKikrM38MwwGlbRxUphBvQJCunORWPKFNQmo=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=AmxQ34Po6nt7KL/TY1ghQK964PmlfWeEgPbMwCAX0ni8Qp8056/gPpcS3cvbzg0mj
	 BN+rIo8xzJkS8i0tE9T7UjdQa9RjAF7fHoN3Dm7UtV+6f8wacoQ3DbV0aZX8KdYVOU
	 1wjgnWfBWWbfjzviXYQqg/eTp9EiDZwyTNxjUZdo=
Date: Wed, 30 Dec 2026 12:16:44 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,sj@kernel.org,
	set_pte_at@outlook.com,lienze@kylinos.cn,lianux.mm@gmail.com,
	jm5905938@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261130150729.88226-1-sj@kernel.org>
References: <20261130150729.88226-1-sj@kernel.org>
Subject: [merged damon.git] mm-damon-sysfs-skip-registration-if-damon-core-init-fails.patch removed from -mm tree
Message-Id: <20261230201644.CD3931F008B3@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon/sysfs: skip registration if DAMON core init fails
has been removed from the -mm tree.  Its filename was
     mm-damon-sysfs-skip-registration-if-damon-core-init-fails.patch

This patch was dropped because it was merged into damon.git

------------------------------------------------------
From: Aveline Noir <jm5905938@gmail.com>
Subject: mm/damon/sysfs: skip registration if DAMON core init fails
Date: Mon, 30 Nov 2026 07:07:28 -0800

DAMON sysfs registers its interface even if DAMON core initialization
fails.  If damon_init() fails to allocate damon_region_cache, starting a
kdamond with an initial region can pass a NULL cache to kmem_cache_alloc()
via damon_new_region().  As a result, NULL dereference can happen.  The
initialization failure is unlikely, but the consequence is quite bad.

Check damon_initialized() before creating the DAMON sysfs directory and
return -ENOMEM if the core is unavailable.

Link: https://patch.msgid.link/20261130150729.88226-1-sj@kernel.org
Fixes: a18709442869 ("mm/damon: improve damon_new_region strategy")
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: SJ Park <sj@kernel.org>
Tested-by: Enze Li <lienze@kylinos.cn>
Reviewed-by: Enze Li <lienze@kylinos.cn>
Cc: Lian Wang <lianux.mm@gmail.com>
Cc: Dawei Li <set_pte_at@outlook.com>
Cc: <stable@vger.kernel.org> # 6.1.x

 mm/damon/sysfs.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/mm/damon/sysfs.c~mm-damon-sysfs-skip-registration-if-damon-core-init-fails
+++ a/mm/damon/sysfs.c
@@ -3488,6 +3488,9 @@ static int __init damon_sysfs_init(void)
 	struct damon_sysfs_ui_dir *admin;
 	int err;
 
+	if (!damon_initialized())
+		return -ENOMEM;
+
 	damon_sysfs_root = kobject_create_and_add("damon", mm_kobj);
 	if (!damon_sysfs_root)
 		return -ENOMEM;
_

Patches currently in -mm which might be from jm5905938@gmail.com are

mm-damon-paddr-skip-non-lru-folios-as-a-whole-in-pageout.patch
mm-damon-core-skip-apply_probes-when-no-probes-are-installed.patch
selftests-damon-damos_quota-skip-the-last-sample-when-counting-exceeds.patch

