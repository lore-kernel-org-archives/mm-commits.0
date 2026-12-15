Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797313633;
	b=1Ngp0DC8fOy5qMp2YZ9jfVMYP6W218jNpu7Y1SFqNRu69g4HaaMoxPdD2+6zujkOB1e2
	 wGjngbHN6BUA9qsn9GMASuT6rthN14gR1SUzSWZui+0LZabsR+lN4Os4pUG1CxYmf5xqV
	 1MRCOIuz1yrlyTpxvyAgmgj9DcwWbq4dcjPT8QcI2TxVipizADUT7gHkWS7rvODxQ2jC/
	 GOPd1zV/VRpvShf1SbVuBLsIkqGCFYx7SOYima6PJqHZbaq7Z9jZU/3qZMo5szKVG4FSs
	 ynqnAjxs/xx05vOp314yv9Y8W/Gb9JbbKYETk2nR6Zclkjm8LqZEh0SOpJ81B3ovSSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313633;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=jxatLaVZhPvLm/IHYeLiph1304A+NnuuuA5TspqSY7g=;
	b=f7lH0Eln1ubC5gS25NaIpx5oZ8T/4MwuLpjMVFMF+Rt0UAOjdNtTPwRBAerDfMtTD8EX
	 TMCCF5lxbe1mhcxbeRYono6QQ3tL9AyKh9SQOgsKpk64z9/V7Ocfi8Tx7Oe66c7h8mcbI
	 2Aw/xXEwHF6DPFdyd814ewYuibLEX4PsQfNmvI4OZOZQ51kuddpitCb0KFeVugB6JOl7B
	 ak+jnqDxE6sQGtxEnyUVxtdNI1uuLsZ1ZFyy4wLdPpklMLzo3e31nackvXBGg81HBYBUx
	 QG3ftjUpj5JEw3wGF/P+S09fJL0T35+UCRcITZkFiPQejbdIGFMz2x0fgweD4otaZBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=HtYIR3k+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 282A2606A31F
	for <mm-commits@vger.kernel.org>; Tue, 15 Dec 2026 05:47:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=HtYIR3k+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E53971F01564;
	Tue, 15 Dec 2026 05:47:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797313633;
	bh=jxatLaVZhPvLm/IHYeLiph1304A+NnuuuA5TspqSY7g=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=HtYIR3k+J0h7nfwFbzG+TQ3ZcWP22DHVUOfYzfbgZk8cuJ9xUWax2V/JORp0Dkhfx
	 WSqW4hCMlqSb43zka0iA8BdmVZARgds/Iv4VrClBL3TQBN8sRJKTh+9SAZ/skkgzag
	 95y09jGLLq6Y8zzz/CkQ66KyJiculPU5KgFy5ZUI=
Date: Mon, 14 Dec 2026 21:47:12 -0800
To: mm-commits@vger.kernel.org,simona.vetter@ffwll.ch,paulmck@kernel.org,
	nilay@linux.ibm.com,elver@google.com,ecree.xilinx@gmail.com,
	dhowells@redhat.com,corbet@lwn.net,andriy.shevchenko@linux.intel.com,
	ajordanr@google.com,zhangcoder@yeah.net,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261212080030.13009-1-zhangcoder@yeah.net>
References: <20261212080030.13009-1-zhangcoder@yeah.net>
Subject: [merged mm-nonmm-stable] list-document-hlist_move_list-behavior-for-non-empty-new.patch removed from -mm tree
Message-Id: <20261215054712.E53971F01564@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: list: document hlist_move_list() behavior for non-empty new
has been removed from the -mm tree.  Its filename was
     list-document-hlist_move_list-behavior-for-non-empty-new.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Ziran Zhang <zhangcoder@yeah.net>
Subject: list: document hlist_move_list() behavior for non-empty new
Date: Sat, 12 Dec 2026 16:00:30 +0800

hlist_move_list() overwrites new->first without checking whether new
already contains entries.  If new is not empty, its original entries are
silently discarded.

Document this in the kernel-doc comment to warn callers.

Link: https://patch.msgid.link/20261212080030.13009-1-zhangcoder@yeah.net
Signed-off-by: Ziran Zhang <zhangcoder@yeah.net>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Paul E. McKenney <paulmck@kernel.org>
Cc: David Howells <dhowells@redhat.com>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Jordan R Abrahams-Whitehead <ajordanr@google.com>
Cc: Marco Elver <elver@google.com>
Cc: Edward Cree <ecree.xilinx@gmail.com>
Cc: Simona Vetter <simona.vetter@ffwll.ch>

 include/linux/list.h |    3 +++
 1 file changed, 3 insertions(+)

--- a/include/linux/list.h~list-document-hlist_move_list-behavior-for-non-empty-new
+++ a/include/linux/list.h
@@ -1171,6 +1171,9 @@ hlist_is_singular_node(struct hlist_node
  *
  * Move a list from one list head to another. Fixup the pprev
  * reference of the first entry if it exists.
+ *
+ * The caller must ensure @new is empty; otherwise entries already
+ * linked to @new become unreachable from that list head.
  */
 static inline void hlist_move_list(struct hlist_head *old,
 				   struct hlist_head *new)
_

Patches currently in -mm which might be from zhangcoder@yeah.net are


