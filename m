Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975907;
	b=fwe0BNrdzKk4iKXk1wHlHeK+4/Y4K5iYHJbWZH61oE5N5+RmnLHzeNdBwjQw40GD1R+b
	 FjIFiQgcLFO2XgZAdlA7dHf40hEDOPvB9vQHlGMqQIEeUdqMHire2OE/vntcUjP+NHAlB
	 3bgSrnAYToIbHvt7IQuIS/KEZE+8gM9orFePOwlzm+/j3WChH1dD7m5Psjh5tPnD/SQCD
	 4WDTERskwk+F2DcwzeFpZUD2BkAWC6ZRp6wfNJdZ0kfD7hI4+JrgoJxJ5dNkIWVJJ/jLo
	 XpgxT0XpojNzzAy3ZCmTix0q7KUwIDCcBXk6ejpGPMyjneKTTufwzAp2xgNRNfeE8/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975907;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=4RRUh8UtDgVPB2YD0HhN93luwdGISnj4jIWFFjubbeQ=;
	b=wDfASDf/eMEknBGV/xgpa7Th2vT6m0oQngiec9Vu99W9ziys2SxoKZbroOnzzubJWdYW
	 9fWCwkc9NGP21J1Sx8/wOPTItTORGWFo5U44GBFZlfwnKJGtgmBrlEjhEu+4T2EDUGoR5
	 1GJaCep5TMrH586TtjEBxvQfuAQLMA6vQqCDMcjgpqGBLBMySpv/cuQCefgdYjle5Zqhc
	 c1rzbJfzjCC9u/6M+uU/k90kHpcKdmBi5pwdoMPB9I5jH6PfWmA7PVzcl0opjE5CMocHR
	 Cvljbu191e0Ei71t4O1xW/9tS8D+9my+m44IM6b/pkIcRA2zpzwIi8nSyTnt4/BRGYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=g0rqygsW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 540B9606A31D;
	Fri, 11 Dec 2026 07:58:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=g0rqygsW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0C7D1F0092B;
	Fri, 11 Dec 2026 07:58:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796975906;
	bh=4RRUh8UtDgVPB2YD0HhN93luwdGISnj4jIWFFjubbeQ=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=g0rqygsW/yRDdb0R46X3GVthbscUanmFcgBGcTgbtjFvv9FXjCPNpdNaLqiRKkvmE
	 4Jge32708xu15eSPeYXI4sZPLSrXtijSfZd3NU9d8eRv5Wgwr1vg/3jeWRHVC2j0RA
	 MnWgkukHqPu7jtJmTnmJDJUQn09aLVdcgmMVO6nw=
Date: Thu, 10 Dec 2026 23:58:26 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,vbabka@kernel.org,
	usamaarif642@gmail.com,stable@vger.kernel.org,rostedt@goodmis.org,
	pyyjason@gmail.com,pasha.tatashin@soleen.com,liam@infradead.org,
	hao.ge@linux.dev,hannes@cmpxchg.org,david@kernel.org,clrkwllms@kernel.org,
	brendan.jackman@linux.dev,bigeasy@linutronix.de,surenb@google.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261211030041.2301648-3-surenb@google.com>
References: <20261211030041.2301648-3-surenb@google.com>
Subject: + alloc_tag-do-not-leak-module-tag-areas-when-removing-them-fails.patch added to mm-unstable branch
Message-Id: <20261211075826.D0C7D1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: alloc_tag: do not leak module tag areas when removing them fails
has been added to the -mm mm-unstable branch.  Its filename is
     alloc_tag-do-not-leak-module-tag-areas-when-removing-them-fails.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/alloc_tag-do-not-leak-module-tag-areas-when-removing-them-fails.patch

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
Subject: alloc_tag: do not leak module tag areas when removing them fails
Date: Thu, 10 Dec 2026 19:00:40 -0800

release_module_tags() removes the area of a module, and the padding in
front of it, from mod_area_mt with mas_store(&mas, NULL).  Storing NULL
can merge the range with its neighbours and rebalance the tree, which
needs new maple tree node allocations (with GFP_NOWAIT) and therefore can
fail.  If the allocation fails, the area stays in the tree and still
points to the module that is going away.  The maple state is left in the
error state, so mas_prev_range() returns NULL and the padding is not
removed either.  If the allocation fails when the padding is removed, the
padding is leaked.

Use mas_erase() to remove the entries.  It retries the allocation with the
tree lock dropped and cannot fail.  Dropping the lock is fine because all
the changes to mod_area_mt are serialized by codetag_lock.  Marking the
area with unloaded_mod replaces the entry in place using mas_store() which
does not allocate and therefore can't fail.

Link: https://patch.msgid.link/20261211030041.2301648-3-surenb@google.com
Fixes: 0db6f8d7820a ("alloc_tag: load module tags into separate contiguous memory")
Signed-off-by: Suren Baghdasaryan <surenb@google.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Closes: https://sashiko.dev/#/bug/linux-55c2bd22-02fc-49f6-9ee7-e43117224340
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

 mm/alloc_tag.c |   14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

--- a/mm/alloc_tag.c~alloc_tag-do-not-leak-module-tag-areas-when-removing-them-fails
+++ a/mm/alloc_tag.c
@@ -1087,10 +1087,20 @@ static void release_module_tags(struct m
 		used = false;
 	}
 release_area:
-	mas_store(&mas, used ? &unloaded_mod : NULL);
+	/*
+	 * Replacing the entry in place does not need new maple tree nodes and
+	 * cannot fail. Removing it might, and mas_store() allocates them with
+	 * GFP_NOWAIT. A failure would leave the area reserved forever, with a
+	 * stale module pointer in it. Use mas_erase(), which does not fail.
+	 */
+	if (used)
+		mas_store(&mas, &unloaded_mod);
+	else
+		mas_erase(&mas);
+
 	val = mas_prev_range(&mas, 0);
 	if (val == &prepend_mod)
-		mas_store(&mas, NULL);
+		mas_erase(&mas);
 out:
 	mas_unlock(&mas);
 }
_

Patches currently in -mm which might be from surenb@google.com are

alloc_tag-preserve-the-error-when-reserving-a-module-tag-area-fails.patch
alloc_tag-do-not-leak-module-tag-areas-when-removing-them-fails.patch
mm-show_mem-avoid-unsafe-locking-when-reporting-allocation-profiling.patch

