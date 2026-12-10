Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942413;
	b=1Re92w2+Lnl5ZxyOfb8XrvJQXxeBkLC8uPQU+DA/YShS221C7spjfzaforHuQG3vpjms
	 rCm2X3PKRR4I7Al39ZoWMxi3IO0kNMdnhJ7xZ/GL4CxxVMjUQ0xycHZhaGyD7C3RTF4cb
	 VpPQTT1iuJov1Vsp21+92ZGRliblL7Xk5l3t9CEi0GE/Hb204NweXqVutcvWcqdHcp+pe
	 MvlZZQwnYzY997bPVZ2IKtMN0/fJLFcXRXozqBaPcsGq7CYKaxLrmxBUKDPBpwNsEqEvZ
	 JKNIMNd556Q6Q+RZLgfdkW5hmE2Ys79agcvsp80UHDuu95+RboUBgY2LIkYAUgXTBlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942413;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=BkfU8ip3SJXodBo449Y35CzHcdNJhUyvji4n/THFuiA=;
	b=Q9IxO7+voAxcJDKF8j+7U5be3C/MpQ/OEoJ39LIlVHipOjM9aL5/HbWmpHKssLOGlame
	 VB0qjVKU0NDInF3n9NL2FfYuMD48DOjG9zHtB+0UzmUcaewT2hBOT4oZw9cqa/qxZSsEd
	 XMtadcWng3Ol6+n+BH3XkJZqIc+HpVxGl3VxjMGoFZFrxVZHGs+OGGqnUiRuuksCDCPss
	 A9BeJuUrtupRwZKmO/noeVjaukYtRSR287PAeTR9ic79bcATodp4QzvVH5pREmshSJ9YT
	 8x+u4MnuRetO3tU+wld455J8FMBgaGLhHC0y5+d91d2tz29BO+CVJz/WOMs5a9IClSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=PyqProYk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 137E7606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:40:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=PyqProYk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D131B1F00A04;
	Thu, 10 Dec 2026 22:40:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942412;
	bh=BkfU8ip3SJXodBo449Y35CzHcdNJhUyvji4n/THFuiA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=PyqProYkZ7b8WujVyKivHMsyF9ZZb3HBPOIueajSyeyyMCgVXDRpJW9y2sw8qHPyi
	 /No7HEeePyoY92G0D/QAVmELMQ8M7pLECyjPQqyaGsT7A66qBZqMDOTXSII9z4AdTg
	 0AfjLyA9bQ+xcYV04AVt4sJy9958yjFO8gCcLuU0=
Date: Thu, 10 Dec 2026 14:40:12 -0800
To: mm-commits@vger.kernel.org,urezki@gmail.com,azpijr@gmail.com,
	liuye@kylinos.cn,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261029-vmalloc_remap-v2-2-c4705cbf26c2@linux.dev>
References: <20261029-vmalloc_remap-v2-2-c4705cbf26c2@linux.dev>
Subject: [merged mm-stable] mm-vmalloc-reject-null-pages-in-remap_vmalloc_range_partial.patch removed from -mm tree
Message-Id: <20261210224012.D131B1F00A04@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/vmalloc: reject NULL pages in remap_vmalloc_range_partial
has been removed from the -mm tree.  Its filename was
     mm-vmalloc-reject-null-pages-in-remap_vmalloc_range_partial.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Ye Liu <liuye@kylinos.cn>
Subject: mm/vmalloc: reject NULL pages in remap_vmalloc_range_partial
Date: Thu, 29 Oct 2026 17:19:08 +0800

remap_vmalloc_range_partial() passes vmalloc_to_page()'s result to
vm_insert_page() unchecked, oopsing via page_folio() on a NULL page.
The NULL case cannot happen today because VM_USERMAP areas keep every
page mapped, but nothing enforces that invariant. Warn once and fail
the mapping with -EINVAL instead of oopsing if it is ever broken.

Link: https://patch.msgid.link/20261029-vmalloc_remap-v2-2-c4705cbf26c2@linux.dev
Signed-off-by: Ye Liu <liuye@kylinos.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Reviewed-by: Uladzislau Rezki (Sony) <urezki@gmail.com>

 mm/vmalloc.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/mm/vmalloc.c~mm-vmalloc-reject-null-pages-in-remap_vmalloc_range_partial
+++ a/mm/vmalloc.c
@@ -5053,6 +5053,9 @@ int remap_vmalloc_range_partial(struct v
 		struct page *page = vmalloc_to_page(kaddr);
 		int ret;
 
+		if (WARN_ON_ONCE(!page))
+			return -EINVAL;
+
 		ret = vm_insert_page(vma, uaddr, page);
 		if (ret)
 			return ret;
_

Patches currently in -mm which might be from liuye@kylinos.cn are


