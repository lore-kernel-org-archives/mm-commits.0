Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797313631;
	b=Mn8UF+/KNr5aGvJZcZRhECT9gukOnebJTD8yBJx9kE6FBAX9IojnJ0YICFE1yEK+647r
	 tj3GB082mhSWECzEGUJ5DNzMiIIDWScc2bPUyTEs+dUkmMK7CmCjs8so20MWL+xFhc/08
	 GcfS+SCCw9L6UO3IPAuHLy4SrpyXaTliYj+mmaIy+E9Y3Bxf+sHYKJcdo7w1bUYKaNBMO
	 BG8mEP27h1j2befA3ep8eDuFwQH9dzcCNpSbg6cd8sv7VJmMnvJsDbTDFuUNFzOYsVp7l
	 v8gwFavgL4CC5F82trX+CWS9C4YgUtH0GpICtQEfcTRsHbY3Ur6jsBY2tT0G2y9pQQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313631;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=9C/bKUHQCe5ul7MIDMPFWYa9LLiTl7wx1nm0o/0bm6o=;
	b=TCyzeCNEopKsQ5zcsLCCS9R31zBbXIDIqKlp0XvKOsSf4eDyR/ZV9ojAVn94MdzPtoc/
	 woG2MaxfUPfPvPJAwaJzfDzhcIW+6DT4UV8TS+f9IDLeVRA29Xj+b6NGXa5/UTuvSxONd
	 QD2ZuyYg64uiyPA2PYZwa0hml7bn5Dx+h023kCih5F0Ic+1zZ9Jqtc1E+KNOUZovN63ac
	 pvl5hsCGRPBmoDbS4i75CparbLRiu89ZNaHN15L6zdAY6BpUkXmM+sdYBilNJCb9NpxgC
	 cfpmZJxjcr9AXMPrjHN8Ks/b+ErRoJehl1fxqoxfaXzLs9Dn0p4o5y91D1SX5N+Kj8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=JclD2kLy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF85E606A31F
	for <mm-commits@vger.kernel.org>; Tue, 15 Dec 2026 05:47:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=JclD2kLy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 989E71F00936;
	Tue, 15 Dec 2026 05:47:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797313631;
	bh=9C/bKUHQCe5ul7MIDMPFWYa9LLiTl7wx1nm0o/0bm6o=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=JclD2kLykWzvssyqmeebBmErdbZFyWPQYCWWG/WetXN/NMHTWMa79WNeqpLgOZufj
	 i7bJIFD+qJbqBxfeFYoUqICwmsdWXNMzGAXjEp+Pc0d+fI0D9kCpUO5l+FB/av7Sxy
	 /bn9uAlvNN7f67l6A0rql/n38C0QVZCos7JJb3mc=
Date: Mon, 14 Dec 2026 21:47:11 -0800
To: mm-commits@vger.kernel.org,simona.vetter@ffwll.ch,paulmck@kernel.org,
	nilay@linux.ibm.com,elver@google.com,ecree.xilinx@gmail.com,
	dhowells@redhat.com,corbet@lwn.net,andriy.shevchenko@linux.intel.com,
	ajordanr@google.com,zhangcoder@yeah.net,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261212075956.12809-1-zhangcoder@yeah.net>
References: <20261212075956.12809-1-zhangcoder@yeah.net>
Subject: [merged mm-nonmm-stable] list-make-list_count_nodes-take-a-const-head.patch removed from -mm tree
Message-Id: <20261215054711.989E71F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: list: make list_count_nodes() take a const head
has been removed from the -mm tree.  Its filename was
     list-make-list_count_nodes-take-a-const-head.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Ziran Zhang <zhangcoder@yeah.net>
Subject: list: make list_count_nodes() take a const head
Date: Sat, 12 Dec 2026 15:59:55 +0800

list_count_nodes() never modifies the head it traverses, so make the head
argument const.

No functional change.

Link: https://patch.msgid.link/20261212075956.12809-1-zhangcoder@yeah.net
Signed-off-by: Ziran Zhang <zhangcoder@yeah.net>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>
Cc: Paul E. McKenney <paulmck@kernel.org>
Cc: David Howells <dhowells@redhat.com>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Jordan R Abrahams-Whitehead <ajordanr@google.com>
Cc: Marco Elver <elver@google.com>
Cc: Edward Cree <ecree.xilinx@gmail.com>
Cc: Simona Vetter <simona.vetter@ffwll.ch>

 include/linux/list.h |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/include/linux/list.h~list-make-list_count_nodes-take-a-const-head
+++ a/include/linux/list.h
@@ -810,7 +810,7 @@ static inline void list_splice_tail_init
  * list_count_nodes - count nodes in the list
  * @head:	the head for your list.
  */
-static inline size_t list_count_nodes(struct list_head *head)
+static inline size_t list_count_nodes(const struct list_head *head)
 {
 	struct list_head *pos;
 	size_t count = 0;
_

Patches currently in -mm which might be from zhangcoder@yeah.net are


