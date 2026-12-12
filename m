Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065599;
	b=d/UXH6sokNBnQwDkud7miwPJd7rWgsCwVz9cQh9fL1F0pEWR79EuykgXPhy1XMYBKpLv
	 iL/l+9XHKIOUB9js4aC+TNeP501hyv7ZohTh/ftArcNHyoa3THxNiD3+InX4n4ITosul7
	 KKH8y8VmvSi0pT0bbvOVp5/mzsKGG3URiL7ltvcv4wsDlwosuzGeuCo3tbqXucAAkw92T
	 t/Uh2WnC3rgA3Rlzl4c0kFdXuQoQo2Ix5ZbTf/26GPsOzlSbl+19HqUItXXdEQNA2KZ8I
	 VPElklad6t4PgQfCheJE2cHG86KmjQLrGRmPNlmzLJN74hbyhSL8lswPXSknOy+TvWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065599;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=9JJqrGzO1xFIFN05/+gMIY7I/R3irGkQFxZtK5g/YjQ=;
	b=yQkO0jpPbSBMHQ25278U6Ggk/9CKNLxDnkOflg45OufIXyKUupEk+yP2urKAxcpA0BTv
	 rsVyyxmT+GHhNvZN0BGDu0cZeuddVYmQvMlTdqV/QhMAAbFkQwXAvsxcAjJ+wD3MrE4s2
	 cBUUhPC3nE5PxKVpDfjm5jXnsZ6F+m2CCwxzdd0DX8lDGRMqYi9BIff2RytV7Vj+iH75E
	 si8+KOluPJGJ3wrFkG/PpXBKCj8iPTBDwvj32pTB5EjXwo0poVF20pFfE2XOYsSVCyrPk
	 9GP4bQtjxFMJsPDJMCcbH/e2ISlZHcQgx3ueQ4YTWHpx+gVNNZ+sHeojLT99Eqg5WEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=W28jLDT3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2822D606A31A;
	Sat, 12 Dec 2026 08:53:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=W28jLDT3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5A631F01562;
	Sat, 12 Dec 2026 08:53:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065598;
	bh=9JJqrGzO1xFIFN05/+gMIY7I/R3irGkQFxZtK5g/YjQ=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=W28jLDT3XhCzPj6l+kK8mZZK5g4tcYYpJccvqOv5kLgM+B/gS0ck1+Lf1bVNgQXHw
	 FbbPUOlSU4AlihMBNzdvKLalXck9eDDONVkRXm2/SfS2jp1pibWb6eR9FYmpbcuTHR
	 JPe0kboLsmRG0HBC1wMqrwCvVG3+wBolDMibtH54=
Date: Sat, 12 Dec 2026 00:53:18 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,osalvador@suse.de,
	muchun.song@linux.dev,davidlohr@hp.com,david@kernel.org,zcliangcn@gmail.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261206004239.3250411-1-zcliangcn@gmail.com>
References: <20261206004239.3250411-1-zcliangcn@gmail.com>
Subject: [merged mm-stable] mm-hugetlb-stop-hashing-address_space-pointers-for-fault-mutexes.patch removed from -mm tree
Message-Id: <20261212085318.A5A631F01562@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/hugetlb: stop hashing address_space pointers for fault mutexes
has been removed from the -mm tree.  Its filename was
     mm-hugetlb-stop-hashing-address_space-pointers-for-fault-mutexes.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Zhengchuan Liang <zcliangcn@gmail.com>
Subject: mm/hugetlb: stop hashing address_space pointers for fault mutexes
Date: Sat,  5 Dec 2026 16:42:39 -0800

hugetlb_fault_mutex_hash() hashes an address_space pointer and huge page
index to select a mutex from a global table.  An unprivileged process can
exercise it by faulting a HugeTLB memfd mapped with MAP_NORESERVE.  The
mutex is selected before allocation, so the hash remains reachable when no
huge pages are available and the fault returns SIGBUS.

Fault timing under contention reveals whether chosen indices share a
bucket.  These collisions allow exact recovery of the mapping pointer over
the allocator-valid address range.  Since address_space is embedded at a
fixed offset in struct hugetlbfs_inode_info, the leak also identifies the
containing hugetlbfs_inode_cache object and replacement objects if its
slab page is later reused.

Hash only the page index and use mapping->host->i_ino as the seed. 
hugetlbfs assigns each inode a nonzero 32-bit value from get_next_ino()
before exposing the inode, and the value remains stable for the inode's
lifetime.  jhash2() mixes the inode number before reducing the result to
the mutex table size; the seed does not need to be unique, random, or
secret.  This keeps the same mapping and index on the same mutex while
varying bucket selection by inode, without encoding a kernel address.

Link: https://patch.msgid.link/20261206004239.3250411-1-zcliangcn@gmail.com
Fixes: 8382d914ebf7 ("mm, hugetlb: improve page-fault scalability")
Signed-off-by: Zhengchuan Liang <zcliangcn@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Davidlohr Bueso <davidlohr@hp.com>
Cc: <stable@vger.kernel.org>

 mm/hugetlb.c |    9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

--- a/mm/hugetlb.c~mm-hugetlb-stop-hashing-address_space-pointers-for-fault-mutexes
+++ a/mm/hugetlb.c
@@ -6169,13 +6169,8 @@ backout_unlocked:
 #ifdef CONFIG_SMP
 u32 hugetlb_fault_mutex_hash(struct address_space *mapping, pgoff_t idx)
 {
-	unsigned long key[2];
-	u32 hash;
-
-	key[0] = (unsigned long) mapping;
-	key[1] = idx;
-
-	hash = jhash2((u32 *)&key, sizeof(key)/(sizeof(u32)), 0);
+	const u32 hash = jhash2((u32 *)&idx, sizeof(idx) / sizeof(u32),
+				mapping->host->i_ino);
 
 	return hash & (num_fault_mutexes - 1);
 }
_

Patches currently in -mm which might be from zcliangcn@gmail.com are


