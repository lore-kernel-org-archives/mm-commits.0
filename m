Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975904;
	b=GcfYlgpDqmDzASRAWeDnJqmx1EBPgWe5xqbVIFg+nwo0sI/rBTD86INVFmv9hFljFkiT
	 CSyaEhq6aexuEgqc8sNojtChc5ltSKrx4YCbpxNTnOxaFL9U3h+iOQsOn2+6KCRxjcwfx
	 FSgUcR2MRbdVPFwBOqQIIW8xqj+vr84D73oNGDVZ3VklIn5j5iLX/bjbv4TwpPoTZDQ2S
	 hZEevLK/AppH+WNHOS+pHYvbDZWkTOtsLHzcztKPAtCg/7/ofcQ+GlKgKNqOhNkkeHnHe
	 SuR/ud+cUaeefvP+z7QDqamPuHJhlX1Aa1zG0eNvY/7zbo9bwfI7P21/7DNLmzr3q7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975904;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=bHW6wCK5YG6BhB9kA/Vwgvn6HobFi+bHI2mtEN/MMWY=;
	b=v1GphwYsEPFYTSz62APqYcsG7F0HvqBsYXNpDh6VryP0jUMOScZs0ao3TGD2eGl7RQxp
	 lCSyNj4ZbbNW9Ry8wMo38CVbPh4owJM5VBlUj9KoxCUiuGPI0U2B/o7F1nRqvHwInw6+0
	 meHxlN0iSM1WmU9dlpcANq+aly3F1pIaedymHlQDbUwhY7dtV62WbbJ6vO65CPqtvZ8BZ
	 m+Q2BK95kZaGNnHFzmyJP1UHZF1+oq+6+SLQWWY/4uUNeSXi1Ws1+gGGpeUB7V549K/hJ
	 YL+2GOsXAPfODovl2cBjJA2Q1qye6nSTKfxkDUBSLtal8zfPTcQtiTdWy1ILYm5R7Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=gHjPfPRK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D64C8606A31A;
	Fri, 11 Dec 2026 07:58:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=gHjPfPRK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F4C01F0092B;
	Fri, 11 Dec 2026 07:58:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796975904;
	bh=bHW6wCK5YG6BhB9kA/Vwgvn6HobFi+bHI2mtEN/MMWY=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=gHjPfPRKL0M/pinoguiLLUghONyAHG2cLew8XaZJud/jWkdxF+KJKximlYHFvrh7o
	 Nk63g4KCzlp504Z6N25uiGj+yWQym6X7mQeib3ZsqKd+SVY4yoZYx605sS9q8aApax
	 8UYAQXt4QCdWsHrwvd3qjwHtu44wpeAgXFbJDlrs=
Date: Thu, 10 Dec 2026 23:58:23 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,vbabka@kernel.org,
	usamaarif642@gmail.com,stable@vger.kernel.org,rostedt@goodmis.org,
	pyyjason@gmail.com,pasha.tatashin@soleen.com,liam@infradead.org,
	hao.ge@linux.dev,hannes@cmpxchg.org,david@kernel.org,clrkwllms@kernel.org,
	brendan.jackman@linux.dev,bigeasy@linutronix.de,surenb@google.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261211030041.2301648-2-surenb@google.com>
References: <20261211030041.2301648-2-surenb@google.com>
Subject: + alloc_tag-preserve-the-error-when-reserving-a-module-tag-area-fails.patch added to mm-unstable branch
Message-Id: <20261211075824.4F4C01F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: alloc_tag: preserve the error when reserving a module tag area fails
has been added to the -mm mm-unstable branch.  Its filename is
     alloc_tag-preserve-the-error-when-reserving-a-module-tag-area-fails.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/alloc_tag-preserve-the-error-when-reserving-a-module-tag-area-fails.patch

This patch will later appear in the mm-unstable branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

Before you just go and hit "reply", please:
   a) Consider who else should be cc'ed
   b) Prefer to cc a suitable mailing list as well
   c) Ideally: find the original patch on the mailing list and do a
      reply-to-all to that, adding suitable additional cc's

*** Remember to use Documentation/process/submit-checklist.rst when testing your code ***

The -mm tree is included into linux-next via various
branches at git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm
and is updated there most days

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

alloc_tag-preserve-the-error-when-reserving-a-module-tag-area-fails.patch
alloc_tag-do-not-leak-module-tag-areas-when-removing-them-fails.patch
mm-show_mem-avoid-unsafe-locking-when-reporting-allocation-profiling.patch

