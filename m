Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797063664;
	b=VEx5d07TwMQm+1q2WQbF1hOnYz8hAHy1C1IQ9YAk5t/iWjHrj8HoKEzbloKgTsDxWxSn
	 W+MAvH20zqYt74xk4VR0pELhFHrgALzKtn/fM3xrnm92K0XStJIS8QXAxdGDpVzvHciwQ
	 Y7iIAXRGQJd3QNXThK2n7lVveHysuPN7cKwjvdUqnQocZChhY8lHZPnMjX2G93BmJeCQg
	 xZlKbRCeBxI1Kw08GKqnDo4TuKFANKzY9+ikduOHEQg2wdxgStEuigTLKCJn1ztRbGfwm
	 GT+Ihm2AKaFBMcDebUoftNycRbz8/pR3aJr0IkWuFXQI7XB5BkUQc4jJ1/D0ZWNCDYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797063664;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=tOtcr5xOSeRe104YAOVDYgDGQ2foJOkV/2cK3VbuQI0=;
	b=5gKWKt5Eczkr0o2BoYT509eix3r9lOXNPqjxsnxfPrc4FnpL6xO/bxxmmlZKOa4Gs+fE
	 qomHW38SCldQ9u1My+V/Qhz26vjpIbokFt4SNrl1jRH85XkC656paq3/a1WFnYEI72fso
	 d9gr4pSWG/AVllTIMzho/HUXvovMksX81sCcaDwHdcfwY/jjwr5xVhFOGN374kfKLydyj
	 C/LDybpsaUllcG4O2d2yw64NXhe91j+VgpNAbS2pZPYMgw/dAYc1xyn7zkqaed8pOvXZu
	 rh+4mSwDvXd3nQ6pmRhG2VN9UcTAk6WwvbcowiaHYDej1s/8mn3rH6yPOwxr65DPAFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=n42sgqrp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE553606A31A
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:21:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=n42sgqrp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A78E1F00936;
	Sat, 12 Dec 2026 08:21:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797063663;
	bh=tOtcr5xOSeRe104YAOVDYgDGQ2foJOkV/2cK3VbuQI0=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=n42sgqrp09YMTpYSznjAFD0jJrx1WQqHX+cyYd1PF3uc1+YQJcSuV5tMnYDWAf5oF
	 3qZu7fw/w5Lg1fehrRO1uGXGBNzwWz49kpBUypxXqiQzbmRvMEkuVZuSEW7yoWP752
	 pO4HUcoos+2f0/brGdbIw6CkozA04klRRWOjNy8c=
Date: Sat, 12 Dec 2026 00:21:02 -0800
To: mm-commits@vger.kernel.org,simona.vetter@ffwll.ch,paulmck@kernel.org,
	nilay@linux.ibm.com,elver@google.com,ecree.xilinx@gmail.com,
	dhowells@redhat.com,corbet@lwn.net,andriy.shevchenko@linux.intel.com,
	ajordanr@google.com,zhangcoder@yeah.net,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261212075956.12809-1-zhangcoder@yeah.net>
References: <20261212075956.12809-1-zhangcoder@yeah.net>
Subject: + list-make-list_count_nodes-take-a-const-head.patch added to mm-nonmm-unstable branch
Message-Id: <20261212082103.4A78E1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: list: make list_count_nodes() take a const head
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     list-make-list_count_nodes-take-a-const-head.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/list-make-list_count_nodes-take-a-const-head.patch

This patch will later appear in the mm-nonmm-unstable branch at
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

list-make-list_count_nodes-take-a-const-head.patch

