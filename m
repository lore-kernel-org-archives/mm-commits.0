Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946261;
	b=YONclMBuakzLIx16q6UWxLVTAXqJTBMWpIhs8qHBe/Y+m1UkNGPJjPQRJCAABRyWgolo
	 +TJ5x4YyLX0F/J4McfxjvaTXzcUt+ayyXN8QIzsHhR/k2wa9sQQIXH7swiBSMbG4gSIfR
	 w7S3gY56RkSJe1UHyPJOEZfilw5c3lXNrTM+5jiMbnAvIaloTaKN5xu1IxqP32R+VYFUm
	 K/TUhcp70TGvTtFOT+hZESeZgKOcKGzPYD+iscZCzQS0zigBbohowGszPVUyBiykAuZvC
	 Rn3ltQ9szvKv9G8WwzDzU8mN+FDz4OwfWXhEpzUaIpG3pMhcYbTl2LF8ttNyb5v74Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946261;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=RjuegS0iKUNVSfBb/aGt1gSlNP6yc9Ua1wLALZ8g71Q=;
	b=JoCf1lNlefNxcxzoyhRcWntesQ83j4jHDW3PpJu/o//dWKv3CobFswmOZaJBgn8MrLo7
	 21FZFIL7RI6VFrUed35cGbRXFcm9tXGJkDCwL3rzyjUzDntpeAlWG/BmTZyMlCYDmlVaM
	 JP75BN/Jl32icGAeESP7eHl74tE88IjIEDz9sXxD/IKk/9gg3oMSgKnCth4NNPKquXULQ
	 fdt3VNf2FDmPdxp7gc3GJYEKYfIOS5a78vYyIuPXqcAbcVadjfPtyjp6zx1wy6QHf6ObK
	 gtVUC2NkZzJvIw2jtQNtb5a5g5fQG8iLE1dYlauGON1H1OX60MYty2ZzZ0b9ZvCoWTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=mBqEtASy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31A4C606A325
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:44:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=mBqEtASy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFA991F0092B;
	Thu, 10 Dec 2026 23:44:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946261;
	bh=RjuegS0iKUNVSfBb/aGt1gSlNP6yc9Ua1wLALZ8g71Q=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=mBqEtASy7rSNldFtHaEfSAjOAhiERAa8Ldrr1NPgQpdwlJKzVhiLHK5VH6I52DKhK
	 QqMEmbPYbt+Y1yYEw7OokzFRk2qKiDLzdAdknrxdLWd8i3j6bVYUGQo8yQhCS+Znt0
	 CCmW21UYGdJ3q0kSTbJjRkCsRD6IprJKxPx+0OiM=
Date: Thu, 10 Dec 2026 15:44:20 -0800
To: mm-commits@vger.kernel.org,simona.vetter@ffwll.ch,paulmck@kernel.org,
	nilay@linux.ibm.com,elver@google.com,ecree@solarflare.com,
	dhowells@redhat.com,david@davidgow.net,corbet@lwn.net,
	andriy.shevchenko@linux.intel.com,ajordanr@google.com,zhangcoder@yeah.net,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261130032224.15372-2-zhangcoder@yeah.net>
References: <20261130032224.15372-2-zhangcoder@yeah.net>
Subject: [merged mm-nonmm-stable] list-add-missing-empty-list-check-to-list_cut_before.patch removed from -mm tree
Message-Id: <20261210234420.EFA991F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: list: add missing empty list check to list_cut_before()
has been removed from the -mm tree.  Its filename was
     list-add-missing-empty-list-check-to-list_cut_before.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Ziran Zhang <zhangcoder@yeah.net>
Subject: list: add missing empty list check to list_cut_before()
Date: Mon, 30 Nov 2026 11:22:23 +0800

Patch series "list: add missing empty list check to list_cut_before()", v4.

Patch 1 adds the missing list_empty() guard; patch 2 adds a KUnit
test case.


This patch (of 2):

list_cut_before() lacks the list_empty() guard present in
list_cut_position().  With an empty head, the function falls through
to the pointer updates instead of returning early.

Both helpers share the same kernel-doc wording:

  'You should pass on @entry an element you know is on @head.'

Nevertheless, list_cut_position() returns early for an empty head,
and list_splice() also checks its source list before doing any
pointer updates.  Make list_cut_before() consistent with them for
the empty-list case.

Link: https://lore.kernel.org/20261130032224.15372-1-zhangcoder@yeah.net
Link: https://patch.msgid.link/20261130032224.15372-2-zhangcoder@yeah.net
Signed-off-by: Ziran Zhang <zhangcoder@yeah.net>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: David Gow <david@davidgow.net>
Cc: Paul E. McKenney <paulmck@kernel.org>
Cc: David Howells <dhowells@redhat.com>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Jordan R Abrahams-Whitehead <ajordanr@google.com>
Cc: Marco Elver <elver@google.com>
Cc: Nilay Shroff <nilay@linux.ibm.com>
Cc: Edward Cree <ecree@solarflare.com>
Cc: Simona Vetter <simona.vetter@ffwll.ch>

 include/linux/list.h |    5 +++++
 1 file changed, 5 insertions(+)

--- a/include/linux/list.h~list-add-missing-empty-list-check-to-list_cut_before
+++ a/include/linux/list.h
@@ -555,6 +555,11 @@ static inline void list_cut_before(struc
 				   struct list_head *head,
 				   struct list_head *entry)
 {
+	if (list_empty(head)) {
+		INIT_LIST_HEAD(list);
+		return;
+	}
+
 	if (head->next == entry) {
 		INIT_LIST_HEAD(list);
 		return;
_

Patches currently in -mm which might be from zhangcoder@yeah.net are


