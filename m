Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381593;
	b=HMWT9fxEkLv8viKF4LUUPQeSC1KjkKY2nuox0BSvxbKkxew3n6+N54Zs3Bqdyt3Y+hC9
	 BNiNs15BF1XrhU/29xQxwOj4YY0qLztV7Yejvo58I9X1Wd6k85DR193HBWMaWPutf5m8h
	 3IoPY7hRgktbdzmGJ55sisTw58ga/dTEHYY6kAboxc0maT6CIxAn29I+Sh0yItZyUbgQd
	 we33XCFLCWW92pBki34ca2rJGcz+804dUecdWKSSzzEJO7heGJI+sIW+sNb6v8AFQSZgm
	 J+koCM2K9m1vxpuqEHfNiPIcII6ZjQYeM/BRKoR2OfwgcTwmAo1wqmMZU6LZZy/kgqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381593;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=2hcLlFLZoJGHWfgwiIt6dWiug2etJpvlBa5Gt+LuO5A=;
	b=QJhRuSCO0FnJ5DBvhCpuj4IU41xO+nkaoNkMmq2mTKpphePGR6/O9Oa6ZKr7y8JukRfF
	 +A5W4g/geZ7NWrdJEgmtpNNExNDuAgJGYJ5n1hIGoIpBR4kJvqSofuIbEVIwYjRyCJTUK
	 rTEb/Fp+dtTXsVhpf4Byt1OMcdNdMGULLdz2med5pGok+N4XS4ZFNktlSGmzA7m1O2BxX
	 NfhKqiH+GzY1R8LTu9Dgld+g+Bjs+gHrG1r5rGgHY9EdtqL4bpsZkuYejiF0Uscjfe3iP
	 A67w1SOkNR28XuxGybkWsRil6naQXJaKkS+DkjGJVdeY3L3A4P0ygm8VL0GUg5YlhEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="lZ4tjg/c";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B13AA606A31D;
	Wed, 16 Dec 2026 00:39:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=lZ4tjg/c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C40B1F01565;
	Wed, 16 Dec 2026 00:39:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381593;
	bh=2hcLlFLZoJGHWfgwiIt6dWiug2etJpvlBa5Gt+LuO5A=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=lZ4tjg/cFkXunXQeZS/jScJf3XWR/zcYPLxXWkZgDXch2b7gvWgkF/gNghWctVkpx
	 +r2owJ2Vjcr4aCqV7E7c97/7TZhFotVnZUPA6FyITMQEF0JILqfgtt25HpIRPl7VMi
	 Ilr1UMbQnQXIbFugdL1HLrAyfPDYctJvqSCfvmrk=
Date: Tue, 15 Dec 2026 16:39:53 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,vbabka@kernel.org,
	usamaarif642@gmail.com,stable@vger.kernel.org,rostedt@goodmis.org,
	pyyjason@gmail.com,pasha.tatashin@soleen.com,liam@infradead.org,
	hao.ge@linux.dev,hannes@cmpxchg.org,david@kernel.org,clrkwllms@kernel.org,
	brendan.jackman@linux.dev,bigeasy@linutronix.de,surenb@google.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261211030041.2301648-3-surenb@google.com>
References: <20261211030041.2301648-3-surenb@google.com>
Subject: [merged mm-stable] alloc_tag-do-not-leak-module-tag-areas-when-removing-them-fails.patch removed from -mm tree
Message-Id: <20261216003953.7C40B1F01565@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: alloc_tag: do not leak module tag areas when removing them fails
has been removed from the -mm tree.  Its filename was
     alloc_tag-do-not-leak-module-tag-areas-when-removing-them-fails.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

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


