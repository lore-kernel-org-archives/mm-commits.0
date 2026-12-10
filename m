Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942380;
	b=uBjjNflU+9bGPSfZsY0ot0v4D52cVCefgXknDSrUW3WUxmkBwBBUQyN+X7QhMQDj2riy
	 zuWb5RdX4kasc1Abi4s+nysR/XtloON8VIe5xD0ZekMvM9fNB24vBQkg8wX98uTpFk8t4
	 tAj29lK22Yk4aq9ZSmrZNfyPGaCdjUk1DmpCDifSCWD3dmZAuPDRxQ3zPfg5DdRKP8P3T
	 8pXWEi8NOmUwjS8TgruJjLe96YWVadlyri07nb8EmAnPmyRH2Au/kfQWx1ya+CbBIT379
	 1LXV5T6Gku605ywLmz309UJHo7zCf1bZ+RhDuag/hNK7qwyiOdbB1n3qhCTv3C8eC9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942380;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=2yViT6x40Toj4FDk16GvUfu0WOsrDjYAfE7rFF3Lhzw=;
	b=s2Cco2DlRBrQHXWLxnvw3FRNoHE2aPUc3Msc+9WXeOEsN+/YxSv0gdyxbPGbd6yMWF1Z
	 ccjqVCw5GjW+2iLWqjE+ng7c8Mab3M5FkR2uz3fROpMr5Nmw7uQYZADFGIJ+dldNTnYqK
	 Sm7HuEaIsiOKdDThMfop67Mwe7zQNF2JKPpw9epCw+3Qx6IcTFuoeW+33/3lqThdNeWTJ
	 oABtngopXfbGrNDSyQTWQtMuVnN7fuZiISQ7YMRncIx/CnpwshkcDoyziYKbUM9brYoBv
	 nilUXRIbMx5cyHoK/6HBEoSI3EOy+hgJrGI8c60r4jeCLv4LPw6GjwjHlpj4cvGHpTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=mKx5zdqp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A91D7606A32D;
	Thu, 10 Dec 2026 22:39:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=mKx5zdqp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 704701F00A04;
	Thu, 10 Dec 2026 22:39:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942380;
	bh=2yViT6x40Toj4FDk16GvUfu0WOsrDjYAfE7rFF3Lhzw=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=mKx5zdqpIOpvMAa+URMGis2bbcEnw/pyIEsn4SZmi83jMeyuYdqk3gvGrNb45Ms4G
	 x6s16aOfA9GxjKK7qjErnSOFc4XgxeStdpW+YZZQY4NsVDYvPlob4AjZCigkQr+5Tf
	 NR+qUzwlfT8RwGrutECqywvGyrZ0ZYyvUZDOhL+w=
Date: Thu, 10 Dec 2026 14:39:40 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,surenb@google.com,
	stable@vger.kernel.org,pfalcato@suse.de,ljs@kernel.org,liam@infradead.org,
	jannh@google.com,ahuang12@lenovo.com,adrianhuang0701@gmail.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261118103421.776-1-adrianhuang0701@gmail.com>
References: <20261118103421.776-1-adrianhuang0701@gmail.com>
Subject: [merged mm-stable] fs-proc-task_mmu-avoid-spurious-seq_file-warning-on-interrupted-vma-lookup.patch removed from -mm tree
Message-Id: <20261210223940.704701F00A04@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: fs/proc/task_mmu: avoid spurious seq_file warning on interrupted VMA lookup
has been removed from the -mm tree.  Its filename was
     fs-proc-task_mmu-avoid-spurious-seq_file-warning-on-interrupted-vma-lookup.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Adrian Huang (Lenovo)" <adrianhuang0701@gmail.com>
Subject: fs/proc/task_mmu: avoid spurious seq_file warning on interrupted VMA lookup
Date: Wed, 18 Nov 2026 18:34:21 +0800

Commit 5631da56c9a8 ("fs/proc/task_mmu: read proc/pid/maps under per-vma
lock") introduced the possibility of returning -EINTR from proc_get_vma()
when a fatal signal interrupts mmap_read_lock_killable().

The issue can be reproduced using stress-ng's VMA stressor, which reads
/proc/self/maps while concurrently modifying VMAs and periodically
terminates child processes with SIGKILL.  The reproduced command is:

  # stress-ng --vma 0 -t 60

When the VMA lookup is interrupted, proc_get_vma() returns an error
pointer without advancing the position index.  Consequently,
seq_read_iter() emits the following rate-limited informational message:

  seq_file: buggy .next function m_next did not update position index

Save the current position in priv->last_pos before checking the VMA lookup
result, allowing it to be reused by both successful and error paths. 
Advance the position index when returning an error to avoid the spurious
warning, while preserving the original error handling.

Link: https://patch.msgid.link/20261118103421.776-1-adrianhuang0701@gmail.com
Signed-off-by: Adrian Huang (Lenovo) <adrianhuang0701@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Jann Horn <jannh@google.com>
Cc: Pedro Falcato <pfalcato@suse.de>
Cc: Adrian Huang <ahuang12@lenovo.com>
Cc: <stable@vger.kernel.org>

 fs/proc/task_mmu.c |    7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

--- a/fs/proc/task_mmu.c~fs-proc-task_mmu-avoid-spurious-seq_file-warning-on-interrupted-vma-lookup
+++ a/fs/proc/task_mmu.c
@@ -211,16 +211,17 @@ static struct vm_area_struct *proc_get_v
 
 retry:
 	vma = get_next_vma(priv, *ppos);
-	/* EINTR of EAGAIN is possible */
+	/* Store previous position to be able to restart if needed */
+	priv->last_pos = *ppos;
 	if (IS_ERR(vma)) {
 		if (PTR_ERR(vma) == -EAGAIN && fallback_to_mmap_lock(priv, *ppos))
 			goto retry;
 
+		/* Advance to avoid spurious buggy seq warning in dmesg */
+		(*ppos)++;
 		return vma;
 	}
 
-	/* Store previous position to be able to restart if needed */
-	priv->last_pos = *ppos;
 	if (vma) {
 		/*
 		 * Track the end of the reported vma to ensure position changes
_

Patches currently in -mm which might be from adrianhuang0701@gmail.com are


