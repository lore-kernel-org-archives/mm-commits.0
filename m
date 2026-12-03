Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315574;
	b=Zz4ybSiDSEujZpWmOwRMaXP0e7OYUrgWVDzKo2J6Dw1SadyAyix/xDuPAQkJXeicv92K
	 CLGcqHhFVJbXmhptV/5GvSEZ6oADWmPu5MKyoPw0Xuavupb2khrf9TaSr4T7PbrHnXK8A
	 VNmo8eKf4vbAaIgTll9roC4+zFy+xy5dcdJO/OGwofZRf3YjVao28JkUv7rmH3JcBeXhL
	 I0wGeK2fGqxQsN4YRD2CmQ+fCQlq+w3joDz4ZdWHwDF5I/nP3PKXv7Kv/TVhu1ZKbg+VN
	 mgDEL/Q7yBJGFN1dorKX4OARdlHhTntVq86pSD2ZS0mjQHjsVvZPJKVsf7B7pGkqLQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315574;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=xnxMR79MPorrhDDvJJ7V40AMkg8IsxkqK2AF8yfTLwg=;
	b=rQft/zn0fVSo+SGq6I+4VwsFajqJHr1lTQsE27l8sY0Bzelyt5xgVmNlvzUFJ096jvXw
	 7yaw+pQx+9iSVeyj46/J34m7YuCSFl6agQUDSdluEwErudi+HvcDuLoGqsGqkOhhs59Tj
	 PkV5b4etq0Cnv3LJt9n0UQahY4hkuKrZLUCIKKW1OMNLYGvTYnT36FkwK+mHHd71VTIan
	 t+oK0eDY2Kh1HgnIzGp7OwzVDw8Dq4PPa/tvXG2T5+v24ojHfKtXTmdaFmta2dby8Vk+t
	 m2vNP7L0QUZUZmAOj7pEOKjbA/4QT+c6QSggo6ELe7SNaJJbeOF/n27N+QpL/NHaFwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=CTN9dWNb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B73B0606A322
	for <mm-commits@vger.kernel.org>; Thu,  3 Dec 2026 16:32:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=CTN9dWNb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 294491F00896;
	Thu,  3 Dec 2026 16:32:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796315574;
	bh=xnxMR79MPorrhDDvJJ7V40AMkg8IsxkqK2AF8yfTLwg=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=CTN9dWNbGjtFP4WKkRhQEe2luE4DB+5ercgI2oE+kP9/yKofSM2twlDnBEKWN8g0m
	 5WxuWHbErEtc8asF06Ika67fpqVjXxRX9S+mS2+7GpfFpmdSVZI7KGEedGvHAN4FRQ
	 Pi80CTyUKv23FhOVj7JkWHID7eR1OKf9w7AyH7as=
Date: Thu, 03 Dec 2026 08:32:53 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,usama.arif@linux.dev,
	ryan.roberts@arm.com,nico.pache@linux.dev,liam@infradead.org,
	lance.yang@linux.dev,kas@kernel.org,irogers@google.com,dev.jain@arm.com,
	david@kernel.org,baolin.wang@linux.alibaba.com,baohua@kernel.org,
	elkin@google.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261202200056.3555477-1-elkin@google.com>
References: <20261202200056.3555477-1-elkin@google.com>
Subject: [-] mm-huge_memory-check-vma-end-bounds-in-insert_pmd-and-insert_pud.patch removed from -mm tree
Message-Id: <20261203163254.294491F00896@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/huge_memory: check VMA end bounds in insert_pmd() and insert_pud()
has been removed from the -mm tree.  Its filename was
     mm-huge_memory-check-vma-end-bounds-in-insert_pmd-and-insert_pud.patch

This patch was dropped because David is taking it

------------------------------------------------------
From: Elkin Cruz <elkin@google.com>
Subject: mm/huge_memory: check VMA end bounds in insert_pmd() and insert_pud()
Date: Wed, 02 Dec 2026 20:00:56 +0000

insert_pmd() and insert_pud() currently check only that addr lies within
[vma->vm_start, vma->vm_end), without verifying that the full PMD or PUD
mapping fits below vma->vm_end.

All current in-tree callers already validate VMA end alignment/bounds, so
no existing user triggers this.  Harden both helpers defensively by
requiring addr + HPAGE_PMD_SIZE <= vma->vm_end in insert_pmd() and addr +
HPAGE_PUD_SIZE <= vma->vm_end in insert_pud().

Link: https://patch.msgid.link/20261202200056.3555477-1-elkin@google.com
Signed-off-by: Elkin Cruz <elkin@google.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: Zi Yan <ziy@nvidia.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Nico Pache <nico.pache@linux.dev>
Cc: Ryan Roberts <ryan.roberts@arm.com>
Cc: Dev Jain <dev.jain@arm.com>
Cc: Barry Song <baohua@kernel.org>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: Usama Arif <usama.arif@linux.dev>
Cc: Kiryl Shutsemau <kas@kernel.org>
Cc: Ian Rogers <irogers@google.com>

 mm/huge_memory.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/mm/huge_memory.c~mm-huge_memory-check-vma-end-bounds-in-insert_pmd-and-insert_pud
+++ a/mm/huge_memory.c
@@ -1630,7 +1630,7 @@ static vm_fault_t insert_pmd(struct vm_a
 	spinlock_t *ptl;
 	pmd_t entry;
 
-	if (addr < vma->vm_start || addr >= vma->vm_end)
+	if (addr < vma->vm_start || addr + HPAGE_PMD_SIZE > vma->vm_end)
 		return VM_FAULT_SIGBUS;
 
 	if (arch_needs_pgtable_deposit()) {
@@ -1768,7 +1768,7 @@ static vm_fault_t insert_pud(struct vm_a
 	spinlock_t *ptl;
 	pud_t entry;
 
-	if (addr < vma->vm_start || addr >= vma->vm_end)
+	if (addr < vma->vm_start || addr + HPAGE_PUD_SIZE > vma->vm_end)
 		return VM_FAULT_SIGBUS;
 
 	ptl = pud_lock(mm, pud);
_

Patches currently in -mm which might be from elkin@google.com are


