Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381592;
	b=OBBaJReT3v/P9DlnfkAaTnGBwRK7jzLAUYetlEUqdXf3PWgtTBNiLN6l9zE4bx9miG6e
	 CDSVfnQ3t4tsfQuD8YiLVxWuuT5sf5/AqJidWuh2lCSjqqxPMDA2nohMYR/0pk35ULVyP
	 Ifkagr8VJOeEkw4ih/9+X31iv9S3BOqhQxNcXu7OP3Rt6hN0oIeKKG6choreMSNfjEzFQ
	 Cj1WT3EXgdVJevs+zyuyWYd4JaYqqt5jlXl53HHWRRzK9aykfFhsDY77Tc5u2uIuNb41j
	 uEGK9/ESqki4fHihMJ4KL9RvQEReqipoBoTkaUqF1ETKIp5yZon/yj/4Dku5tZxrJzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381592;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=FRvjJwsCQ9gSkte11UuuKPZv8SieuEf8odYr24B5DrQ=;
	b=f3zZMi1ftXkAnzrGPcuRySprsJ17+4QMFHOtUlftEmpRlFagEVil2DLUI/RSqaDXIN5B
	 eJra96ISDkDHWtobOx5TpUV3SKrKzPFPmluxoBvVwtVULtn+ImFOs5peflEwQTn1aRN01
	 ycgklEZqh2+bD7SLikpt+vjpJy+dP+6fgMddGynCjtxjF9bDNqTY5j0Rvwlx97HWX+aRL
	 Wr47TtcXGcL1NKnDlsO4GgDgk1clmFyp0AcG12V0hrBo/cgPPDe2Us2VEZN4hogzY6xx1
	 BZZ4MMORCzQfIjc5mAdhG+Kv68NrBCkyqnrjCpnzCBVlwGm5LP4nbx4+9/+rGqfLf/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=iJpxGxJL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D553606A31D;
	Wed, 16 Dec 2026 00:39:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=iJpxGxJL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56FBA1F01565;
	Wed, 16 Dec 2026 00:39:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381592;
	bh=FRvjJwsCQ9gSkte11UuuKPZv8SieuEf8odYr24B5DrQ=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=iJpxGxJL37+3dXXZ0nyqTNRrUZLLiARXlMTMm58l8JReA3Kf96UczI2svyUogrsLo
	 DH5gBIgZ1jXLTsfiFQjt6AFQ+uCcZAKdg47NJ4KzxHg3M8NZ0ZhTbTb4XkKKCaj95P
	 dXvp+54FrhTw281g4eYINiiN2j1QS/CPwORoZdRw=
Date: Tue, 15 Dec 2026 16:39:51 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,vbabka@kernel.org,
	usamaarif642@gmail.com,stable@vger.kernel.org,rostedt@goodmis.org,
	pyyjason@gmail.com,pasha.tatashin@soleen.com,liam@infradead.org,
	hao.ge@linux.dev,hannes@cmpxchg.org,david@kernel.org,clrkwllms@kernel.org,
	brendan.jackman@linux.dev,bigeasy@linutronix.de,surenb@google.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261211030041.2301648-2-surenb@google.com>
References: <20261211030041.2301648-2-surenb@google.com>
Subject: [merged mm-stable] alloc_tag-preserve-the-error-when-reserving-a-module-tag-area-fails.patch removed from -mm tree
Message-Id: <20261216003952.56FBA1F01565@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: alloc_tag: preserve the error when reserving a module tag area fails
has been removed from the -mm tree.  Its filename was
     alloc_tag-preserve-the-error-when-reserving-a-module-tag-area-fails.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Suren Baghdasaryan <surenb@google.com>
Subject: alloc_tag: preserve the error when reserving a module tag area fails
Date: Thu, 10 Dec 2026 19:00:39 -0800

Patch series "alloc_tag: fixes for module tag area handling and the
show_mem() report", v3.

This series fixes three issues in memory allocation profiling which were
reported by Sashiko.

Patches 1 and 2 fix the error handling while operating on the maple tree
which tracks the areas reserved for module allocation tags.  Patch 3 fixes
the locking used by the "Memory allocations" report in __show_mem(), which
can be called from any context, including hardirq or NMI as well as on
PREEMPT_RT.  It also moves top allocation reporting code from __show_mem()
into separate alloc_tag_show_top_users() function.


This patch (of 3):

When storing the module area fails after the padding in front of it was
stored, reserve_module_tags() removes the padding with mas_erase() and
only then reads the error from the maple state. mas_erase() walks the
tree and overrides the error stored in mas.node, therefore the correct
error code gets cleared and later treated as area reservation success.
This leaves the same memory area available for allocation to subsequent
modules, causing silent memory corruption of allocation tags.

Store the error before removing the padding.

Link: https://lore.kernel.org/20261211030041.2301648-1-surenb@google.com
Link: https://patch.msgid.link/20261211030041.2301648-2-surenb@google.com
Link: https://lore.kernel.org/all/20261209020219.509452-1-surenb@google.com/ [1]
Fixes: 0db6f8d7820a ("alloc_tag: load module tags into separate contiguous memory")
Signed-off-by: Suren Baghdasaryan <surenb@google.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Closes: https://sashiko.dev/#/bug/linux-64e7eab3-9791-43b6-a55e-fc05f931983c
Reviewed-by: Liam R. Howlett (Google) <liam@infradead.org>
Reviewed-by: Hao Ge <hao.ge@linux.dev>
Cc: David Hildenbrand <david@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Brendan Jackman <brendan.jackman@linux.dev>
Cc: Zi Yan <ziy@nvidia.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: <clrkwllms@kernel.org>
Cc: Steven Rostedt <rostedt@goodmis.org>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>
Cc: Yueyang Pan <pyyjason@gmail.com>
Cc: Usama Arif <usamaarif642@gmail.com>
Cc: <stable@vger.kernel.org>

 mm/alloc_tag.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/mm/alloc_tag.c~alloc_tag-preserve-the-error-when-reserving-a-module-tag-area-fails
+++ a/mm/alloc_tag.c
@@ -1010,9 +1010,10 @@ static void *reserve_module_tags(struct
 		mas.last = offset + size - 1;
 		mas_store(&mas, mod);
 		if (mas_is_err(&mas)) {
+			/* mas_erase() resets the error in the maple state */
+			ret = ERR_PTR(xa_err(mas.node));
 			mas.index = pad_start;
 			mas_erase(&mas);
-			ret = ERR_PTR(xa_err(mas.node));
 		}
 	} else {
 		mas.last = offset + size - 1;
_

Patches currently in -mm which might be from surenb@google.com are


