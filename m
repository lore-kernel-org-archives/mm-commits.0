Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797063712;
	b=bE6jOTene5emgwTe9orDDDsOAncTBNuc85cobfIKQ2SUdtNPl7U5Fa0Q3olgeXQKYWkI
	 P8KJtvJd6LPcuv0t1XCyJxOLfezywMMo5H8lqSnpJJo5iK5VtlcmkyzL5L38p0hvzZhC5
	 56zpB8FJyqSluTygehGHsJCeh/IYySDsSQfQjmV19tBoNMmIWGFNzx1S69gyFUHUPYPyg
	 5ScbrI5SPSeO1TlGS98k251GRiSeWEnvgn1kSiKD3wQxapU5X4SPChKeCQhpU3SrklC9d
	 S77DyeECWxaf3CWMhyNriwT/UipScaoN1yLF1VmvYb3tbSxLgIBcOqf8Kce9sNSA3Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797063712;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=TnUPnK60jGErxex8ljKvRsrzMVWuFhExhU2nKGlD9Bg=;
	b=nuLyMJo4X3SjkVntdo2yLhGP81BvaPCd1QvhMVOK1Rr6bVQdAKeOs4Roq68KJNQ1jlMd
	 G7lAR1ptcN9PRIikvJ8ex/uiy/entr+cVy9Ul0gfCoUvCv1N3Pv96CkSMuNlR9VlABe9n
	 Oj6k/ArzBez/wlbMo+AEVEpWgD639paYF3g9kbctQIPl66geajMuo1NrIEOqmG3P/C9kb
	 7yCu+3pi1lMji/JoXLgyVqgp0FUh5nedp65kzaRf4e5fyvW13olKV/lP9ROq4yM2hS7Cb
	 QUQ6mlwxWOCBZM1InVfp5XiQrpDhpzE+rGvKDk1S/wUUspiyQe02vJLjwdmVVlwFuVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=EOL6ZdGY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5790D606A32F
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:21:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=EOL6ZdGY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F2B31F01565;
	Sat, 12 Dec 2026 08:21:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797063712;
	bh=TnUPnK60jGErxex8ljKvRsrzMVWuFhExhU2nKGlD9Bg=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=EOL6ZdGYtE5sbnRLrm5kZTEJFLJPkAX2dUxiwWTGFYFTETidYYfChPT+Vya+5t31w
	 oaYBkvXhtQosHIxwjGgHb8bFvWUkzHkjEF5Awr5kOX8uMtpUfINAzOTkz/IDmOovmr
	 277NRHSBrKtU/LppdbzZhNf454CyJq6IZpvz8wSM=
Date: Sat, 12 Dec 2026 00:21:51 -0800
To: mm-commits@vger.kernel.org,simona.vetter@ffwll.ch,paulmck@kernel.org,
	nilay@linux.ibm.com,elver@google.com,ecree.xilinx@gmail.com,
	dhowells@redhat.com,corbet@lwn.net,andriy.shevchenko@linux.intel.com,
	ajordanr@google.com,zhangcoder@yeah.net,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261212080030.13009-1-zhangcoder@yeah.net>
References: <20261212080030.13009-1-zhangcoder@yeah.net>
Subject: + list-document-hlist_move_list-behavior-for-non-empty-new.patch added to mm-nonmm-unstable branch
Message-Id: <20261212082152.0F2B31F01565@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: list: document hlist_move_list() behavior for non-empty new
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     list-document-hlist_move_list-behavior-for-non-empty-new.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/list-document-hlist_move_list-behavior-for-non-empty-new.patch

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

list-make-list_count_nodes-take-a-const-head.patch
list-document-hlist_move_list-behavior-for-non-empty-new.patch

