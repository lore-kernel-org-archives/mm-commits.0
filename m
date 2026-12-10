Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942322;
	b=fpCIOk8VZkv/J7xgKCNnCTzIv1m7WFMk/C4wcy+Mwo1UKbRc2mnpPFce5UlJucQFMPs0
	 09UhJRByOp8b5kIO1I4/7FoqJliTLRhdQWxtOQx3PSKLlA+lISO9ngxvSGDNWIb/+HGw1
	 kyWwoioO91BcZs5kxnTHbxCE78ZMbwSQOCFT7BYFYlnetSSr1vc8377fAj4cC6aFmoFrC
	 nfxxX1xHxYigUTuhY/5ALwK0cAsn44FDgsKopGKtrU4zq/wlqhGmWkIkNA6NXGCOzu2qn
	 +TcJpvy59Zz2YL8rBHR3z7rJVgo2z6i0Bn4JTE3v6SHyWRjdBeQxny/3GpoK9bgC05w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942322;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=FwgZbBwPTEYaRf0cEvApcwBMcdhYNGCIQ6xCF2O47V0=;
	b=3/9w6wcPEAXG+0sIgEGTXEgPpgQcsSVw6cCxvzf+rlZg65+n5IRnJSdUPzudgYwtLUc0
	 CyqGTNvvUzx2s64m+Nred2ItvmjFHxkW+24SMivEeSrP66w6zq6gApH5IfJn/6ZqNHukn
	 4LrlGuA9UDvsocBI9AcbBMxsj8Jh4jeRuoyROZzgJejHF1zmyr32XQkNAAT/auqxyCU6r
	 MkIZxijuuDSw0FmmwL5fFSSE6640dLykWy9AbLptbm1sh+B6+emS1/NF2C1jp8UchEQ50
	 4g7JxG/yJgYpA8Iq/D5ZSuDRGZE2sXgrllW7UF9KatUmiHr8AKkNBuqoYywpZQcOUGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=AEiNK1U5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A148606A31D;
	Thu, 10 Dec 2026 22:38:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=AEiNK1U5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA6551F0092B;
	Thu, 10 Dec 2026 22:38:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942321;
	bh=FwgZbBwPTEYaRf0cEvApcwBMcdhYNGCIQ6xCF2O47V0=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=AEiNK1U5vWyov2eaLwv0pjZ5oOjoCz5imnLV7NfoJpGAzcLELbzqTBZkr+kRfSE60
	 4zowmSJfZbDA57k5Q9OzpgUa5PBfylFBQtGijquNOqn0TQyB9gHkZB//J86QC5CVc5
	 uNDoi/McbrelZLgoSDSysefKbZL9xdSE0Y6MYi8g=
Date: Thu, 10 Dec 2026 14:38:41 -0800
To: mm-commits@vger.kernel.org,urezki@gmail.com,stable@vger.kernel.org,
	shubhang@os.amperecomputing.com,npiggin@gmail.com,dev.jain@arm.com,
	cl@gentwo.org,anshuman.khandual@arm.com,sh@gentwo.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261022-vmalloc-reject-overflow-v2-1-0db7a20c53f0@gentwo.org>
References: <20261022-vmalloc-reject-overflow-v2-1-0db7a20c53f0@gentwo.org>
Subject: [merged mm-stable] mm-vmalloc-reject-overflowing-vm_map_ram-page-counts.patch removed from -mm tree
Message-Id: <20261210223841.BA6551F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/vmalloc: reject overflowing vm_map_ram page counts
has been removed from the -mm tree.  Its filename was
     mm-vmalloc-reject-overflowing-vm_map_ram-page-counts.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Shubhang Kaushik (Ampere)" <sh@gentwo.org>
Subject: mm/vmalloc: reject overflowing vm_map_ram page counts
Date: Thu, 22 Oct 2026 23:43:47 -0700

vm_map_ram() accepts a page count and must either map that many pages or
fail.  It currently converts the count to a byte size with:

        (unsigned long)count << PAGE_SHIFT

On 32-bit kernels, this conversion overflows when count is greater than
ULONG_MAX >> PAGE_SHIFT.  vm_map_ram() then allocates and maps only the
wrapped byte size, but returns a non-NULL address to its caller.

For example, with 4 KiB pages, a count of 1048577 wraps to PAGE_SIZE. 
vm_map_ram() therefore returns a mapping containing one page instead of
the requested 1048577 pages.

If a caller uses the successful result as a mapping of all requested
pages, it can access beyond the allocated mapping.  Such an access can
fault.  If the accessed virtual address is occupied by another vmalloc
mapping, it can instead access and corrupt unrelated kernel memory.  In a
userspace-reachable call path, this can result in a failed operation, a
kernel oops or panic, or the effects of corrupted kernel data.

Return NULL before allocating or mapping anything when count * PAGE_SIZE
cannot be represented in an unsigned long.

Link: https://patch.msgid.link/20261022-vmalloc-reject-overflow-v2-1-0db7a20c53f0@gentwo.org
Fixes: db64fe02258f ("mm: rewrite vmap layer")
Signed-off-by: Shubhang Kaushik (Ampere) <sh@gentwo.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Dev Jain <dev.jain@arm.com>
Cc: Uladzislau Rezki (Sony) <urezki@gmail.com>
Cc: Nicholas Piggin <npiggin@gmail.com>
Cc: Shubhang Kaushik <shubhang@os.amperecomputing.com>
Cc: Christoph Lameter (Ampere) <cl@gentwo.org>
Cc: Anshuman Khandual <anshuman.khandual@arm.com>
Cc: <stable@vger.kernel.org>

 mm/vmalloc.c |    5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

--- a/mm/vmalloc.c~mm-vmalloc-reject-overflowing-vm_map_ram-page-counts
+++ a/mm/vmalloc.c
@@ -3155,10 +3155,13 @@ EXPORT_SYMBOL(vm_unmap_ram);
  */
 void *vm_map_ram(struct page **pages, unsigned int count, int node)
 {
-	unsigned long size = (unsigned long)count << PAGE_SHIFT;
+	unsigned long size;
 	unsigned long addr;
 	void *mem;
 
+	if (check_mul_overflow((unsigned long)count, PAGE_SIZE, &size))
+		return NULL;
+
 	if (likely(count <= VMAP_MAX_ALLOC)) {
 		mem = vb_alloc(size, GFP_KERNEL);
 		if (IS_ERR(mem))
_

Patches currently in -mm which might be from sh@gentwo.org are


