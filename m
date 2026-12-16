Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381325;
	b=0rGcdYk2do7SR+A7wDw5HCgnGMo5cRnTN9X5JuDqyFJwfxLYwqHR9wTpVzVuJ5jl608a
	 MpyowXwUhmkq0aMNvcsi83cGs6SKJP9KASYHabecpx4n8PW/m0Wvs7wFSqGoas2pXuZf3
	 0rlwF2H/eiRCQRKG2dr4ybxiliR+6sMb3eFxI5yoFb5KOuOM9XpPiMSy9vRpWgiddJlmc
	 jQpPTl6UK9QuGMam6TdX8+bclNmG7sy3rL8bCp1HIXpZm/EEYXtKxQlfaZbQq+irw3cdg
	 grIrXRZCzx5LO5+iYmrtZNNVepz8U7UI2OV3XvkVTj7fUHFW/sh07bwSK4Srt7eYqgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381325;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=R4Q572PHg17eXQiuNLaX0SflFmEHjQukIqxJ5yGWmN4=;
	b=cAWVlVhhR+HcAGxCX/KyHWJKKQ7JtbsMJfMlvIERDLOcrKPfxYhX+aV+D5w4DprvAjxy
	 w9MQ7as3r/3BcFhz4s0fMHVZsU0FjNyMp9wpKzrpTEv51xPWMUgE30hgfBlw/R0k/zUVl
	 5tIpIZ8chs9AzNJlAF0ES2/gJpImTf2plvjylviCTmnJD/JLHKdW7luizEfYGEZKRtYL4
	 gQvDjBhPnm+UZudneHU08MGaOzaZfFSgQvDuMolIqwSuA2xU9jAixYxm7o8OdWcda82Cb
	 5KH1c/IDlnupbr+w9gvlhXk98HWAeS1IhGw5B2bhHxntm5ip/u2lDiwzi8QO7H3lYjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ipE6wYPU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5414B606A322;
	Wed, 16 Dec 2026 00:35:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ipE6wYPU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B0641F01566;
	Wed, 16 Dec 2026 00:35:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381325;
	bh=R4Q572PHg17eXQiuNLaX0SflFmEHjQukIqxJ5yGWmN4=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=ipE6wYPU9ehyHp9a1gtZ+7MXh1xab3ePLhH0ckYZ8B16sBc0zGzrvpxfNwyBy5SZR
	 Y70ZF9SiNtomHTmNfXDjUIEGykYb/YrbPreeE+hqYHCXV8vHtNEsCqkpdEdwFlM+QU
	 JCvpNaQrcnf/V+jZpGIxNia9UpwiFpSNeXkPyXfk=
Date: Tue, 15 Dec 2026 16:35:24 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,yu-cheng.yu@intel.com,
	ying.huang@linux.alibaba.com,willy@infradead.org,vbabka@kernel.org,
	usama.arif@linux.dev,tj@kernel.org,surenb@google.com,stable@vger.kernel.org,
	shakeel.butt@linux.dev,rppt@kernel.org,rientjes@google.com,
	rick.p.edgecombe@intel.com,pfalcato@suse.de,peng.fan@nxp.com,
	nphamcs@gmail.com,mhocko@suse.com,matthew.brost@intel.com,mason@kernel.org,
	liam@infradead.org,kasong@tencent.com,kas@kernel.org,joshua.hahnjy@gmail.com,
	jglisse@redhat.com,jbacik@fb.com,jannh@google.com,jack@suse.cz,
	hannes@cmpxchg.org,gourry@gourry.net,dennis@kernel.org,david@kernel.org,
	dave.hansen@linux.intel.com,cl@gentwo.org,chris@chrisdown.name,
	byungchul@sk.com,broonie@kernel.org,bp@alien8.de,balbirs@nvidia.com,
	apopple@nvidia.com,ljs@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261113-mason-migrate-et-al-fixes-v2-12-50a2ed382b61@kernel.org>
References: <20261113-mason-migrate-et-al-fixes-v2-12-50a2ed382b61@kernel.org>
Subject: [merged mm-stable] percpu-search-the-whole-reserved-chunk.patch removed from -mm tree
Message-Id: <20261216003525.0B0641F01566@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: percpu: search the whole reserved chunk
has been removed from the -mm tree.  Its filename was
     percpu-search-the-whole-reserved-chunk.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Subject: percpu: search the whole reserved chunk
Date: Fri, 13 Nov 2026 21:45:30 +0000

Loading a module with static percpu data can fail with -ENOMEM even
though the reserved chunk has a free area that fits the data.

pcpu_find_block_fit() does not scan the allocation bitmap, rather it
tests the request against hints, starting with the contig_hint of the
chunk, which describes its largest free area. If that area is too small
once aligned, the search gives up even if a smaller free area fits.

Consider:

    request:      256 bytes, aligned to 256 bytes
    contig_hint:  260 bytes, starts 4 bytes after a 256-byte boundary,
                  so 8 bytes remain after alignment
    also free:    256 bytes, starts on a 256-byte boundary

Ordinarily this is fine as the allocator moves on to the next chunk or
creates a new one, but the static percpu data of modules can only come
from the reserved chunk.

Fix this by searching the allocation bitmap of the reserved chunk
directly rather than using hints.

Link: https://patch.msgid.link/20261113-mason-migrate-et-al-fixes-v2-12-50a2ed382b61@kernel.org
Fixes: 13f966373f92 ("percpu: skip chunks if the alloc does not fit in the contig hint")
Fixes: b4c2116cfae6 ("percpu: update pcpu_find_block_fit to use an iterator")
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Chris Mason <mason@kernel.org>
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Chris Down <chris@chrisdown.name>
Cc: David Hildenbrand <david@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: David Rientjes <rientjes@google.com>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Jann Horn <jannh@google.com>
Cc: Pedro Falcato <pfalcato@suse.de>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Jan Kara <jack@suse.cz>
Cc: Nhat Pham <nphamcs@gmail.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Zi Yan <ziy@nvidia.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Byungchul Park <byungchul@sk.com>
Cc: Ying Huang <ying.huang@linux.alibaba.com>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: Usama Arif <usama.arif@linux.dev>
Cc: Kairui Song <kasong@tencent.com>
Cc: Balbir Singh <balbirs@nvidia.com>
Cc: Jérôme Glisse <jglisse@redhat.com>
Cc: Kiryl Shutsemau <kas@kernel.org>
Cc: Yu, Yu-cheng <yu-cheng.yu@intel.com>
Cc: Dave Hansen <dave.hansen@linux.intel.com>
Cc: Dennis Zhou <dennis@kernel.org>
Cc: Tejun Heo <tj@kernel.org>
Cc: Christoph Lameter <cl@gentwo.org>
Cc: Peng Fan <peng.fan@nxp.com>
Cc: Josef Bacik <jbacik@fb.com>
Cc: Borislav Petkov <bp@alien8.de>
Cc: Mark Brown <broonie@kernel.org>
Cc: Rick Edgecombe <rick.p.edgecombe@intel.com>
Cc: <stable@vger.kernel.org>

 mm/percpu.c |    7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

--- a/mm/percpu.c~percpu-search-the-whole-reserved-chunk
+++ a/mm/percpu.c
@@ -1775,8 +1775,11 @@ void __percpu *pcpu_alloc_noprof(size_t
 	if (reserved && pcpu_reserved_chunk) {
 		chunk = pcpu_reserved_chunk;
 
-		off = pcpu_find_block_fit(chunk, bits, bit_align, is_atomic);
-		if (off < 0) {
+		/* No other chunk to fall back on, so don't rely on hints. */
+		off = bitmap_find_next_zero_area(chunk->alloc_map,
+						 pcpu_chunk_map_bits(chunk), 0,
+						 bits, bit_align - 1);
+		if (off >= pcpu_chunk_map_bits(chunk)) {
 			err = "alloc from reserved chunk failed";
 			goto fail_unlock;
 		}
_

Patches currently in -mm which might be from ljs@kernel.org are

mm-mlock-cap-mlock_count-at-1-for-batched-mlocks.patch
mm-madvise-dont-hold-zapped-pages-over-a-uffd-wait.patch
mm-mincore-use-correct-swap-entry-for-large-swapped-out-shmem-folios.patch

