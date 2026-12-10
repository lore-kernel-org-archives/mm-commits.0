Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946224;
	b=jv1KokKQodaDkD+jLmxBS5xqDZdoRGVWDNi6nDT83PcjRp68MQRPROXttnnETVyBJ97u
	 GDaXJAYp0kEqKXWHITnoV/yGwDPo2h0+eo8I1xy6SDVLLVWGjN7WoG09OGNzFZq/DI0vn
	 o92b7KryEWVnd6xeUug9TFCd/Bo+efD7vzspsnd+/pXiF8u3qMGytQHyCAaL3CIq2lJMp
	 jxKqGYcjidGQ0NcJlTALqN37PpX/uyhJJ22GhLFDiR6ocVtOIX/sbw2iEnMxpTQZm8pD4
	 T7Men6piyHCFJQkeyUj2z0tc/wR/pIlKUO7Q4fks4KN6R4zhcoOBp8B2g5y1GRypL+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946224;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=YHS3XbaTPD/1IOw635JHyK0Ow0s04zSEqO1J5wo0m2c=;
	b=Xd4DJxtsgMxY4OaXeXwLMgPQR8zN1bcZQPSjlMDU2Una3qRzzWbSQRajHJns7GjgcqsB
	 LjOPLp0gRMPwcMbR6f9W2bjhwOAFE3ePyEHmd+quAuoyIiO8VVUNDe+4JcXqE4uKDROUo
	 TmwHlG90UWU9InSYHTgyXO7iL+gb5/1/wT+cUjOz2SekbDkyJWikrELRdq0hI06gbAqUW
	 I3apYDyp+qtFfyRg53BNpm9v2+2G4Sfiv6Lh+MQjzeBFCnPvTA6+tGAQkHLi86QlcLRwk
	 VMwNbXFZvEtprCxeHdgCRKYDJjCtDbGYvMzb40in7rmb8fx0Qy0LKLJ46q3a3vS/ntA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=r30HN5FO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E83B606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:43:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=r30HN5FO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F0A51F00936;
	Thu, 10 Dec 2026 23:43:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946224;
	bh=YHS3XbaTPD/1IOw635JHyK0Ow0s04zSEqO1J5wo0m2c=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=r30HN5FOYUU0dHhACIkI6PNpa/Ud7vl7hrN2bYYfaFRay1E7TLxogHekglb4OizY8
	 0mpzyZPRzVFrkbXWRlLJ2qMctzxITxtNy7j6UHLeVTKoKnPCj4O4vVyI9wWb7N5dA4
	 ramGF64ihfP1vvdsFAJNO/oKOeXR+NRzYDu6R3zQ=
Date: Thu, 10 Dec 2026 15:43:43 -0800
To: mm-commits@vger.kernel.org,youngjun.park@lge.com,willy@infradead.org,
	vbabka@kernel.org,shikemeng@huaweicloud.com,senozhatsky@chromium.org,
	pfalcato@suse.de,nphamcs@gmail.com,minchan@kernel.org,ljs@kernel.org,
	liam@infradead.org,kasong@tencent.com,jannh@google.com,jack@suse.cz,
	dev.jain@arm.com,chrisl@kernel.org,baoquan.he@linux.dev,baohua@kernel.org,
	shivankg@amd.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261117-unused-sym-mm-v2-4-2f845e94dd50@amd.com>
References: <20261117-unused-sym-mm-v2-4-2f845e94dd50@amd.com>
Subject: [merged mm-nonmm-stable] mm-zsmalloc-remove-unused-zpdesc_lock.patch removed from -mm tree
Message-Id: <20261210234344.0F0A51F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/zsmalloc: remove unused zpdesc_lock()
has been removed from the -mm tree.  Its filename was
     mm-zsmalloc-remove-unused-zpdesc_lock.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Shivank Garg <shivankg@amd.com>
Subject: mm/zsmalloc: remove unused zpdesc_lock()
Date: Tue, 17 Nov 2026 07:16:51 +0000

It was added in commit c1b3bb73d55e ("mm/zsmalloc: use zpdesc in
trylock_zspage()/lock_zspage()") but has never had a caller.

Link: https://patch.msgid.link/20261117-unused-sym-mm-v2-4-2f845e94dd50@amd.com
Signed-off-by: Shivank Garg <shivankg@amd.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Dev Jain <dev.jain@arm.com>
Reviewed-by: Barry Song <baohua@kernel.org>
Reviewed-by: Sergey Senozhatsky <senozhatsky@chromium.org>
Reviewed-by: Nhat Pham <nphamcs@gmail.com>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Jan Kara <jack@suse.cz>
Cc: Christopher Li <chrisl@kernel.org>
Cc: Kairui Song <kasong@tencent.com>
Cc: Kemeng Shi <shikemeng@huaweicloud.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Youngjun Park <youngjun.park@lge.com>
Cc: Minchan Kim <minchan@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Jann Horn <jannh@google.com>
Cc: Pedro Falcato <pfalcato@suse.de>

 mm/zpdesc.h |    5 -----
 1 file changed, 5 deletions(-)

--- a/mm/zpdesc.h~mm-zsmalloc-remove-unused-zpdesc_lock
+++ a/mm/zpdesc.h
@@ -107,11 +107,6 @@ static_assert(sizeof(struct zpdesc) <= s
 	const struct page *:		(const struct zpdesc *)(p),	\
 	struct page *:			(struct zpdesc *)(p)))
 
-static inline void zpdesc_lock(struct zpdesc *zpdesc)
-{
-	folio_lock(zpdesc_folio(zpdesc));
-}
-
 static inline bool zpdesc_trylock(struct zpdesc *zpdesc)
 {
 	return folio_trylock(zpdesc_folio(zpdesc));
_

Patches currently in -mm which might be from shivankg@amd.com are


