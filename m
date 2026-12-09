Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795161;
	b=WnAJE1L+UZFj5C81EelXfocSeKGOJTV+WuHvAgd5u6oQFuS3X6leHot6MnaA0cPKSD0w
	 t6nj96KyZDXAK3PXLbl8BDRvrGk6UcYADb3OZAM8mCfbOjNU0RcFgKVwLe+gBpjytMY2U
	 x5ldH0/aJpnVOkvL/gfywXR/uBPfd7Ou0WeSj9AJ4hQWU0oruDSAf0o3eqGNbbrhVgRwy
	 DcoBF+jgKQU1kSWUDSfMSR4g39ocF88CegET5rsaT75vXKd7Lg8RYm5OxE2hiuhg2O9Kw
	 69iwe1W7dHRstDYQXjye6875JWjFxlgpVEtoVCoKzm0D+day4ofPnVDEBGrSyNR8Buw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795161;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=ssco/wZYga9Tl5fUGp1tI2Q146bz+3YFUVdrm1ZAlp4=;
	b=oRPZ0IKSSus4gA95QOwjziljoNDzj2iAgsZzmRJZqzb7RTRJwlUBJh9eVmC2sj0qZIR/
	 EkyX4nR7qhws/K18J0zwdtAE3iZwHQNWhsk0EeVbRP4OHLsbKdrQE7dDGGoVk16kFZbJW
	 oTB+pj8z2uDEil6DWougo8KyDiKh0FcLYuSU5FfvHX/PXImRam2H5nVs8hPXrD2ugpgz7
	 Sg53U2eDXbEggL8/R2FTuL8azea0W8nxkLsI5M03fm4Emia0NF36FvtxpbWcAL4AYWjh3
	 2wGuE72Zo7th4aZHi1R7kj2XgTPhVCjhoHRsxD0wHJo5SOSD2JA9A6HrlUQ00j2SpKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=NweBIUd2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C13F6606A32F
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:46:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=NweBIUd2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90DF71F0092B;
	Wed,  9 Dec 2026 05:46:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795161;
	bh=ssco/wZYga9Tl5fUGp1tI2Q146bz+3YFUVdrm1ZAlp4=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=NweBIUd2jH+GVB4l//FW2qfJdZlUxs3sDDXLmvQpa5rjbJhZuOcMME+7luFhJvMZO
	 cJtTTDYmZICOhrWVl5LKxJLCXT4RKQy271pDXLe7HovRXqi9H8afVUOLbAI9CqTiec
	 ipbzgdPsat1xAn5rodR1MuHO7d6qFxEGWHe7E7x8=
Date: Tue, 08 Dec 2026 21:46:01 -0800
To: mm-commits@vger.kernel.org,zhen.ni@easystack.cn,zenghui.yu@linux.dev,
	sj@kernel.org,ljs@kernel.org,sarthak.sharma@arm.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261109110139.216653-1-sarthak.sharma@arm.com>
References: <20261109110139.216653-1-sarthak.sharma@arm.com>
Subject: [merged mm-stable] tools-mm-add-page_owner_filter-to-gitignore.patch removed from -mm tree
Message-Id: <20261209054601.90DF71F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: tools/mm: add page_owner_filter to .gitignore
has been removed from the -mm tree.  Its filename was
     tools-mm-add-page_owner_filter-to-gitignore.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Sarthak Sharma <sarthak.sharma@arm.com>
Subject: tools/mm: add page_owner_filter to .gitignore
Date: Mon,  9 Nov 2026 16:31:39 +0530

Add the missing page_owner_filter to .gitignore in tools/mm.

Link: https://patch.msgid.link/20261109110139.216653-1-sarthak.sharma@arm.com
Signed-off-by: Sarthak Sharma <sarthak.sharma@arm.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: SJ Park <sj@kernel.org>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Zenghui Yu <zenghui.yu@linux.dev>
Cc: Zhen Ni <zhen.ni@easystack.cn>

 tools/mm/.gitignore |    1 +
 1 file changed, 1 insertion(+)

--- a/tools/mm/.gitignore~tools-mm-add-page_owner_filter-to-gitignore
+++ a/tools/mm/.gitignore
@@ -2,6 +2,7 @@
 slabinfo
 page-types
 page_owner_sort
+page_owner_filter
 thp_swap_allocator_test
 gup_bench
 memory-failure/hwpoison-panic
_

Patches currently in -mm which might be from sarthak.sharma@arm.com are


