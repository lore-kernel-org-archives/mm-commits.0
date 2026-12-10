Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946295;
	b=t8J2WjF4bLBrrNxyLzRdAYJd/UWBCCHutRoer/xUWAuDhnRlOYgr4nYRH2JFmcveBVCp
	 HpGrXyt1uXy/lo9YM0bndrVh7fLkdaC2z7hia8c+BuNqa6zGMVxN1ZxNgfe2sjhXULN5R
	 gQhdlPXMNnrLJRvZ65MdTy6MyoZVnJN0m7hNdleOn3kCJi3ENGo5jPdVR9COtYrdq1jK+
	 mfilRf7lQyuL/8JBlTiIZF/jE5s89jbTM3nQKu4DQiI3B+EiVzslq4Y6bFidFih/5u5JA
	 VM35imjysSo+hODeAGssRkD/5AX7qN05V6t0rs8EN24ow1SXTcfN1qeMfIL5TzBtZDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946295;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=aEAfokiERBaekhnRw7wfLX+1sxspz8fcM6ZEXaV/hjg=;
	b=oFrVV30CCWzVD+uf6bKGLUZ6tX3JzfcdxPqpJKwLGpDkQZBzXYIO2ZpwUFjs/yQApwl+
	 bi+YoKpFOU+s6N+rwyW9mO5w3W/Kj2I98KmxEDcngNRPbLu1VEeWQi+o2lWF/XLT9JZeD
	 KKpmdsshXhBwqw+WfMvCQj6RsdQbgS486IF9qCnVZHqqKDibxYQTLRzYhNbK2BBhFKm9S
	 kzO0RPkX4Zw1/QfzQHqZKZgVHRgzEiQ548gPEZdeRVeYVjkSoOjGF8tZqjglzYiiRhhIL
	 GN6ak3SXXFfVrKiA25Y1/eKZ4mWqkVvnQtsCdN6UeF3d0mT4IYj1rHW4G/lkTtViVFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=HcHURvCP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35F3F606A325
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:44:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=HcHURvCP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 007661F00A06;
	Thu, 10 Dec 2026 23:44:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946295;
	bh=aEAfokiERBaekhnRw7wfLX+1sxspz8fcM6ZEXaV/hjg=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=HcHURvCPMeWs8vHA5zC/n8u3LbOmduZXMrUuphtQ4dYFHNQizptkG06kx+WgEWtAm
	 +5CvVYd5JHD+rn1NqXzgjwrqZONJpyx6qas1vX+KRjGxEQ7ZQpWLEmMs++B3/pGVZ1
	 aHzSpsQtN4T810dJ1i79zr+NvVez42v2ioS1yAb4=
Date: Thu, 10 Dec 2026 15:44:54 -0800
To: mm-commits@vger.kernel.org,njavali@marvell.com,mkp@kernel.org,
	james.bottomley@hansenpartnership.com,gr-qlogic-storage-upstream@marvell.com,
	jun930436@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261205230723.96179-3-jun930436@gmail.com>
References: <20261205230723.96179-3-jun930436@gmail.com>
Subject: [merged mm-nonmm-stable] lib-btree-stop-btree_get_prev-from-wrapping-around-below-key-0.patch removed from -mm tree
Message-Id: <20261210234455.007661F00A06@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: lib/btree: stop btree_get_prev() from wrapping around below key 0
has been removed from the -mm tree.  Its filename was
     lib-btree-stop-btree_get_prev-from-wrapping-around-below-key-0.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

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


