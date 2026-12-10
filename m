Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946206;
	b=MsV+6MQu+AMsf41mX/pKXCrLnc5SgC+xKLCd3ZoZczrNeQjV79v/Bmwj4imiluXWNDg5
	 lyT5VOzWMSDX8y27sl7bPEtb72KPoo5kxmqxJLIjkcM697YXQAT8F2b64OztbbHRG5h86
	 L0RxWkGJfKXo37J/GNmML3EKwPFtme5MOvX8dDhC60T64TJ8Xd1aszhnCamtOp8VBOj0b
	 pAU/MBaEM8W98d+6doRtTr1zKGeKYJiTkTW3nTuQqI86CQhHo0s4F2K2ajZjbmJbemj/U
	 wuzyjboVy7uw6TuCMy5PPG2PGDRcWaskOYY5XasosDWrSK7/yIeHSRxqSJjDQdlDKfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946206;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=WIVtY18FdB1z/KFVOcMAcQsSFGpJ1n5A3i/xdxnL9/g=;
	b=qrFB19NtlAXvnCLeyhK5gHSExqy0/JY79J3t5ZfEFqoCCFb5rkdrCyC33zr6P850707i
	 7sI/Wmz3AHMI2FZZdakDveNi5ohq2wAOO3VLxgzg4vvDwoSFK25UNYp7faEtQJL0S4i11
	 E5khQ6z7GsRWVZeg65gSYZ6JBryjdIA1srlcuokgXWjn5NS9p9t330O1vpYT9s89eDMyp
	 VVYzUm0sUxmZoalT3O53tFgwMhynmjDVbO4FAsFD+64zuOfyeXHh3LPGZDPQ5n94QYVHi
	 MeTBlZchBJ+ljqmehCS/sQgwnMMzNtGHBfl/LAa4xIlXmR0pLZXdwWuao+XDvwNGNig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=G3cmZR2e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4C41606A31D;
	Thu, 10 Dec 2026 23:43:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=G3cmZR2e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 522D01F00936;
	Thu, 10 Dec 2026 23:43:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946206;
	bh=WIVtY18FdB1z/KFVOcMAcQsSFGpJ1n5A3i/xdxnL9/g=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=G3cmZR2eGUaOTck7xq64DgKGICxH36FGQhfWybCeqbDC5yJooJEOcT/77Eh7cHbyC
	 dRWJ6JhsidrZ2UM10WsAoYZJlSZjQaYg5zbOrJ8lHBDXe6G/WfyLqBZDGf4STryLhT
	 KF4VkADQj9D5IPmQngVcoP2CI9b1EkDUmuYNTtAw=
Date: Thu, 10 Dec 2026 15:43:25 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,phillip@squashfs.org.uk,
	guozh23@xiaopeng.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261029072542.4131873-1-guozh23@xiaopeng.com>
References: <20261029072542.4131873-1-guozh23@xiaopeng.com>
Subject: [merged mm-nonmm-stable] squashfs-read-symlink-error-before-putting-cache-entry.patch removed from -mm tree
Message-Id: <20261210234326.522D01F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: squashfs: read symlink error before putting cache entry
has been removed from the -mm tree.  Its filename was
     squashfs-read-symlink-error-before-putting-cache-entry.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Guo Zihao <guozh23@xiaopeng.com>
Subject: squashfs: read symlink error before putting cache entry
Date: Thu, 29 Oct 2026 15:25:42 +0800

In the read error path of squashfs_symlink_readpage() the entry is
put back before its error value is read:

squashfs_cache_put(entry);
= entry->error;

Once the reference count drops to zero another thread can take the entry
back from the cache for a different block and overwrite entry->error, so
the value read here may be stale.  Read the error before dropping the
reference.

Link: https://patch.msgid.link/20261029072542.4131873-1-guozh23@xiaopeng.com
Fixes: 675f02e5e656 ("squashfs: convert squashfs_symlink_read_folio to use folio APIs")
Signed-off-by: Guo Zihao <guozh23@xiaopeng.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Phillip Lougher <phillip@squashfs.org.uk>
Cc: <stable@vger.kernel.org>

 fs/squashfs/symlink.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/fs/squashfs/symlink.c~squashfs-read-symlink-error-before-putting-cache-entry
+++ a/fs/squashfs/symlink.c
@@ -74,8 +74,8 @@ static int squashfs_symlink_read_folio(s
 			ERROR("Unable to read symlink [%llx:%x]\n",
 				squashfs_i(inode)->start,
 				squashfs_i(inode)->offset);
-			squashfs_cache_put(entry);
 			error = entry->error;
+			squashfs_cache_put(entry);
 			goto out;
 		}
 
_

Patches currently in -mm which might be from guozh23@xiaopeng.com are


