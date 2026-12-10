Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946220;
	b=tuF1a1yXN/s2hbiwItOLaIxNz6oYlD3xUgkoJa8bmapTOZ1iJY02zQWpoAcUdxDrmEBj
	 ncqbUVbTjiF7OxAw5TMTwNLOtpej2mnmj7fis8pOSghIUSwHMSf6Uev+nBCSozuGvJbMT
	 edIsYMz97fv/RNJEh0i/m1SixbYPs2lpmyy0I2x8HlxuNXs3O8xPZsMWurlIabjPZ3qhj
	 2Re7/NIiPSCt582mKYotrK4nGBsH9FOdyWAegZ+oGs2tSy2UJLlM1OZPOq2eKCHuxG0Fd
	 zFnmJUJCbrq1i4n7VAGOn8ZjhWEE0dcG/QXthOh6c50N6dSrYhev5lHeolNNNT+xMLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946220;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=kAuKpd08ygd+frOO9v3iH2Ys0M0I/z9hKIv0eX9HUFs=;
	b=sQq9JMgmbL0K9HqeX9EcfUbc6aZgevBJo3FvQd7CqG2o90cMFZmD3FqdmeYXCRi9eS1+
	 1SacQzt+21FZfhLBFwap3bj907Ra3s9bLmZJJm2X1pjT1LZbuxmeAQrlFmQDGSDDQF7ln
	 S4TRNPcv8XWJ+/BlsFFzTiDktDTRTDitQ3rJdWA8hAmrS5glxO56JrWv6bUTxeCI+CYjT
	 QuEH2MdcHBqVjxgh6t+R7Tzt/TpI1MoHzyagEAuiQGrKdEXEc/vpYGvjWExEzkdfc0Pm4
	 GGp1BZb0/GivwOV6pNUq+nNMphESPxlHxdPno7xCDRqy15ojA2nDwngMMNqKD8lATRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=aYJhQovF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1634606A325
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:43:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=aYJhQovF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EBEC1F0092B;
	Thu, 10 Dec 2026 23:43:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946220;
	bh=kAuKpd08ygd+frOO9v3iH2Ys0M0I/z9hKIv0eX9HUFs=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=aYJhQovFEim1Rb0/CyBbO05XQEFo0S1mldFCJOlG/uhkUacEgv4I/em8DCxtUGC3E
	 vPfJ3yk36H2c2bUU2HqsnbJgAEOYKtBOK8e8nwL7fEVz3jxFq7NKopFtKXzsxYOypQ
	 Zq8ShkH4vRAcGQbHWcPLyEgtZXq06qOznWXXbyv4=
Date: Thu, 10 Dec 2026 15:43:40 -0800
To: mm-commits@vger.kernel.org,youngjun.park@lge.com,willy@infradead.org,
	vbabka@kernel.org,shikemeng@huaweicloud.com,senozhatsky@chromium.org,
	pfalcato@suse.de,nphamcs@gmail.com,minchan@kernel.org,ljs@kernel.org,
	liam@infradead.org,kasong@tencent.com,jannh@google.com,jack@suse.cz,
	dev.jain@arm.com,chrisl@kernel.org,baoquan.he@linux.dev,baohua@kernel.org,
	shivankg@amd.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261117-unused-sym-mm-v2-1-2f845e94dd50@amd.com>
References: <20261117-unused-sym-mm-v2-1-2f845e94dd50@amd.com>
Subject: [merged mm-nonmm-stable] mm-remove-unused-helpers-from-pagemaph.patch removed from -mm tree
Message-Id: <20261210234340.8EBEC1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm: remove unused helpers from pagemap.h
has been removed from the -mm tree.  Its filename was
     mm-remove-unused-helpers-from-pagemaph.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Shivank Garg <shivankg@amd.com>
Subject: mm: remove unused helpers from pagemap.h
Date: Tue, 17 Nov 2026 07:16:48 +0000

Patch series "mm: remove unused functions", v2.

This series removes five functions and one variable in mm that have no
users left anywhere in the tree. I found them with the kunused scripts
[1], which I wrote with LLM's help. The v1 cover letter [2] has more
details on the scripts and how LLM was used.


This patch (of 5):

invalidate_remote_inode() lost its last user in commit d73065e60dcc
("afs: Use alternative invalidation to using launder_folio").
mapping_clear_release_always() has no callers.

Link: https://lore.kernel.org/20261117-unused-sym-mm-v2-0-2f845e94dd50@amd.com
Link: https://patch.msgid.link/20261117-unused-sym-mm-v2-1-2f845e94dd50@amd.com
Link: https://github.com/AMDESE/linux-mm/tree/shivank/kunused [1]
Link: https://lore.kernel.org/r/20261026-unused-sym-v1-0-82ca2dceabe1@amd.com [2]
Signed-off-by: Shivank Garg <shivankg@amd.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Barry Song <baohua@kernel.org>
Reviewed-by: Dev Jain <dev.jain@arm.com>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Jan Kara <jack@suse.cz>
Cc: Christopher Li <chrisl@kernel.org>
Cc: Kairui Song <kasong@tencent.com>
Cc: Kemeng Shi <shikemeng@huaweicloud.com>
Cc: Nhat Pham <nphamcs@gmail.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Youngjun Park <youngjun.park@lge.com>
Cc: Minchan Kim <minchan@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Jann Horn <jannh@google.com>
Cc: Pedro Falcato <pfalcato@suse.de>

 include/linux/pagemap.h |   11 -----------
 1 file changed, 11 deletions(-)

--- a/include/linux/pagemap.h~mm-remove-unused-helpers-from-pagemaph
+++ a/include/linux/pagemap.h
@@ -20,12 +20,6 @@ struct folio_batch;
 unsigned long invalidate_mapping_pages(struct address_space *mapping,
 					pgoff_t start, pgoff_t end);
 
-static inline void invalidate_remote_inode(struct inode *inode)
-{
-	if (S_ISREG(inode->i_mode) || S_ISDIR(inode->i_mode) ||
-	    S_ISLNK(inode->i_mode))
-		invalidate_mapping_pages(inode->i_mapping, 0, -1);
-}
 int invalidate_inode_pages2(struct address_space *mapping);
 int invalidate_inode_pages2_range(struct address_space *mapping,
 		pgoff_t start, pgoff_t end);
@@ -298,11 +292,6 @@ static inline void mapping_set_release_a
 	set_bit(AS_RELEASE_ALWAYS, &mapping->flags);
 }
 
-static inline void mapping_clear_release_always(struct address_space *mapping)
-{
-	clear_bit(AS_RELEASE_ALWAYS, &mapping->flags);
-}
-
 static inline bool mapping_stable_writes(const struct address_space *mapping)
 {
 	return test_bit(AS_STABLE_WRITES, &mapping->flags);
_

Patches currently in -mm which might be from shivankg@amd.com are


