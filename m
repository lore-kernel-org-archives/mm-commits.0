Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796605950;
	b=2Bq0jnVaNg5S5dR50UUwv5NR5DFTqzKoSp+X2GGMfTwkRxO1eI3+piwR8ePFwPVdLU9a
	 NnHx8yhAw5LpbQoKWwjWOx6Yv5EdUc9cBBUsGlfv7Q3zD8zApLjtEj9K1lHiTrThQZ4GW
	 BItfyWejFnJNHhryy0lb/fr+JVhnuGFN1ghokiMg3Bw71umKA7zC7kHw84cMG+xUxckCZ
	 T18goWHQX2Eb/nma+1SpqsClt6ZTihroIgbm9mpohsFPZX02GMOnybd6Y3hlZgLDBWbBk
	 Hj6BoKQcibFrzbgxb7VWRxXr0J4MpZO/vghptsmS5a5FsNlZp7SeMahPXZI8oOJQWRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796605950;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=hdeBgYp/Fwb9A+rbBdXc57tZIoUAoGisa6FvS8U3w9Q=;
	b=LXzBFc+hONsEOcAn2KJaFlBVInr/BXga7C+RH/UWpNbK0X8UxC0njzhs/n021lU/9oAO
	 XrRJLd1NdaqgwksfDQT8IL/PymxICJVZreM+Sv7jajEXDGcrj+K9f6DJmCxremkBceObQ
	 Ta4lYN1rEXH2suD3vm/et6RUVrai+jmDOc6VqViV/bZbOa0L1T4LctsgVJD8LTbf0lKLf
	 1iYjaJ0/mbePfBxVVVBWLfEDmF7b0sWKEpX71Vagrk4xWqqvOCWGGFYqriYSbL1I+8wq3
	 xnFXom2rM6rDYkyEJg8muT4FukU2hJuZBTfXV+yHNMdJLSot0kNoT+zF9VbMnUaVGUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=m4xjwNjx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11831606A31F
	for <mm-commits@vger.kernel.org>; Mon,  7 Dec 2026 01:12:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=m4xjwNjx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79DAE1F00936;
	Mon,  7 Dec 2026 01:12:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796605949;
	bh=hdeBgYp/Fwb9A+rbBdXc57tZIoUAoGisa6FvS8U3w9Q=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=m4xjwNjx5pWZWv1QrRzex9lyqvFoXYPnb4MbQ6Qva5CUXxy6NFRYl5fKIz10GfCtF
	 Vulup2TRk1nqGpEBEjAxVlhiuReA9hNsQ501XaYhINmlhKMx1dddE3W/H5G3fOMBWP
	 EpkINrZ294ZvsYzVXEbXyQTqbBuZio7WQZcqSjFg=
Date: Sun, 06 Dec 2026 17:12:29 -0800
To: mm-commits@vger.kernel.org,njavali@marvell.com,mkp@kernel.org,
	james.bottomley@hansenpartnership.com,gr-qlogic-storage-upstream@marvell.com,
	jun930436@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261205230723.96179-3-jun930436@gmail.com>
References: <20261205230723.96179-3-jun930436@gmail.com>
Subject: + lib-btree-stop-btree_get_prev-from-wrapping-around-below-key-0.patch added to mm-nonmm-unstable branch
Message-Id: <20261207011229.79DAE1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: lib/btree: stop btree_get_prev() from wrapping around below key 0
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     lib-btree-stop-btree_get_prev-from-wrapping-around-below-key-0.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/lib-btree-stop-btree_get_prev-from-wrapping-around-below-key-0.patch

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
From: Jyun-An Chen <jun930436@gmail.com>
Subject: lib/btree: stop btree_get_prev() from wrapping around below key 0
Date: Sun, 06 Dec 2026 07:07:23 +0800

When btree_get_prev() finds no smaller key in the leaf it descended to,
it retries the search below retry_key, the key of the last inner node
entry it followed.  Inner node keys are not updated when entries are
removed, and find_level() lowers the rightmost inner key to the key it
looks for, so that key can be 0 while the tree has no entry with key 0:
after key 0 was removed, or after btree_remove() was called for a key 0
that was not in the tree.  dec_key() then wraps it around to the
largest possible key, and the search starts over at the end of the
tree.  A btree_for_each_safe*() loop that reaches the bottom of such a
tree never terminates.

For example, with keys 0..51 in a btree32, removing key 0 and then
walking the tree with btree_last() and btree_get_prev() returns 51..1,
then 51..1 again, without end.

There is no key below 0, so stop when retry_key is 0.

Link: https://patch.msgid.link/20261205230723.96179-3-jun930436@gmail.com
Fixes: 5db53f3e80de ("[LogFS] add new flash file system")
Signed-off-by: Jyun-An Chen <jun930436@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: James Bottomley <james.bottomley@hansenpartnership.com>
Cc: Martin K. Petersen <mkp@kernel.org>
Cc: Nilesh Javali <njavali@marvell.com>
Cc: QLOGIC ML <gr-qlogic-storage-upstream@marvell.com>

 lib/btree.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/lib/btree.c~lib-btree-stop-btree_get_prev-from-wrapping-around-below-key-0
+++ a/lib/btree.c
@@ -346,7 +346,7 @@ retry:
 		}
 	}
 miss:
-	if (retry_key) {
+	if (retry_key && !keyzero(geo, retry_key)) {
 		longcpy(key, retry_key, geo->keylen);
 		retry_key = NULL;
 		goto retry;
_

Patches currently in -mm which might be from jun930436@gmail.com are

lib-list_sort-drop-stale-reference-to-plug_ctx_cmp.patch
lib-btree-fix-btree_remove-of-a-key-0-that-is-not-in-the-tree.patch
lib-btree-stop-btree_get_prev-from-wrapping-around-below-key-0.patch

