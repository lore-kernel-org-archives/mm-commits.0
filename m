Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942329;
	b=daTZ2dTgYN9V+O0utWenhmOmFCxTlNtY7yPbQDrjwboSOYqh77btFwR5DBmI81kl8u8c
	 VbzN+XgrlmrK4U74fDUHA6Sh8nH1XaCVbuldb/ZCL/DB6qQ+Cr2LGLxvCizW9X2kru+wj
	 ZNZl4VAk0ZH7cNtB3/F40Jo4XYWonxzkXt6aF9e2F55L2f0g+lHHwdiJ5QfDtpluJFFX4
	 00VlPBh/7YayjpWCfLrHXbMJU/M1AuS4fHVz2KIPn53H0WGPj+pk5WCN064U75OAiaVJd
	 mN95Ee/AM+ysus959WcKUqjyOs8XlW3RFqXsv75YNKDZWiB1MAuD9roH6oER+kdFsAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942329;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=ACvm7OLWDhuh4FzHP0b3qopOuAFz2yXMPMl+2bJgtew=;
	b=cavI7kaXbMdD331JEZ/F+W4uWwqvi7hD6NjDQ1ySTcyOjiv0BrKzBwmUMKq2Sf/Y3cms
	 +y+Fi7iiU+fkbY0x3gGBs/WBq5ynZSVz79KXUaf+LjSx5ME82WdITHksLnhCxupLkPE1i
	 XWZWgPKzY79oDUSaPzJcadmBFfzt/TCo8he/sTfln4l+uzormd+xFxuxR5xSZrOQwmajj
	 69z12uSaDMBjluXiYiMKwsetMbIZvj1bp1/As8upjmZJUsN052v4Fub8vx8jSll3UxwmT
	 xuevtPfvDEw5yM0BBPv3iKbpKQHz1XuxXSFmBDOsUnomuXFQGjybMC6vZjZ1TMANWRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="zulLfa/2";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FA1D606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:38:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=zulLfa/2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 591271F0092B;
	Thu, 10 Dec 2026 22:38:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942329;
	bh=ACvm7OLWDhuh4FzHP0b3qopOuAFz2yXMPMl+2bJgtew=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=zulLfa/2x71VbjmGZiUAeszGZFcDnPiFudA9PvCQb1zO6//4bL4nBcn/mbRo/kQlT
	 zcIufDvvfdnt1asN5JQ5kCdx4jt7FWGIBekyk8nqXcL3kGGeaOp78aRDobdKj3bD2O
	 aUhocvFyYMjpEqNgUC8q+AqntYWZuFwraK87FpAc=
Date: Thu, 10 Dec 2026 14:38:48 -0800
To: mm-commits@vger.kernel.org,osalvador@suse.de,osalvador@kernel.org,
	muchun.song@linux.dev,jm5905938@gmail.com,david@kernel.org,azpijr@gmail.com,
	dennylin0707@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261111130145.96534-1-dennylin0707@gmail.com>
References: <20261111130145.96534-1-dennylin0707@gmail.com>
Subject: [merged mm-stable] hugetlbfs-report-inode-limits-without-a-memory-subpool.patch removed from -mm tree
Message-Id: <20261210223849.591271F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: hugetlbfs: report inode limits without a memory subpool
has been removed from the -mm tree.  Its filename was
     hugetlbfs-report-inode-limits-without-a-memory-subpool.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Hungyu Lin <dennylin0707@gmail.com>
Subject: hugetlbfs: report inode limits without a memory subpool
Date: Wed, 11 Nov 2026 13:01:45 +0000

A hugetlbfs mount can limit inodes with nr_inodes independently of size or
min_size.  hugetlbfs_statfs() only fills f_files and f_ffree when a memory
subpool exists, so an inode-only limit is enforced but its inode counts
are reported as zero.

For example, a fresh mount with nr_inodes=4 reports zero total and free
inodes instead of 4 and 3.  This hides the inode limit from tools such as
df -i, even when creating another file fails with ENOSPC.

Report the inode counters when an inode limit is configured, independently
of the memory subpool.  Preserve the existing zero and -1 results for
unlimited inode counts.

Link: https://patch.msgid.link/20261111130145.96534-1-dennylin0707@gmail.com
Fixes: 74a8a65c5261 ("[PATCH] Fix hugetlbfs_statfs() reporting of block limits")
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Aveline Noir <jm5905938@gmail.com>
Tested-by: Aveline Noir <jm5905938@gmail.com>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Acked-by: Oscar Salvador (SUSE) <osalvador@kernel.org>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: David Hildenbrand <david@kernel.org>

 fs/hugetlbfs/inode.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/fs/hugetlbfs/inode.c~hugetlbfs-report-inode-limits-without-a-memory-subpool
+++ a/fs/hugetlbfs/inode.c
@@ -1133,6 +1133,8 @@ static int hugetlbfs_statfs(struct dentr
 				- sbinfo->spool->used_hpages;
 			buf->f_bavail = buf->f_bfree = free_pages;
 			spin_unlock_irq(&sbinfo->spool->lock);
+		}
+		if (sbinfo->spool || sbinfo->max_inodes >= 0) {
 			buf->f_files = sbinfo->max_inodes;
 			buf->f_ffree = sbinfo->free_inodes;
 		}
_

Patches currently in -mm which might be from dennylin0707@gmail.com are


