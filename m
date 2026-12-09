Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836948;
	b=P1gQQrOL7C1wIREeUQGbuaUrGvv5tEG/cR6VdIoS+tetGnDzTU86egQwh4pMG2Kmpjeq
	 VbqG0rtNhodTRSsvUxABqEHuXbtWC8VjufaKA0RiDvD2zHHbzK1ZEOlTYfBUXtCF8ire/
	 Rcbd1ZxG0ft3jinq47OwV5ywYGDuWX1N7+uyB0lKjbpNSw4jqNWPFw8z9tJcszRXhE9OW
	 fLwWZeB6YbsWPBBOXqmhCYuk7+LnEmDrqPpn2t8Lw2WCGl2c/uRRmEXXalE7TVH6LOvZL
	 ISRMK5vEd9HPDs1ooASHWsBPHbVYsJ7Eab40MUjxIIqURJrM+HZbOCQmFkd4QXCzmpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836948;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=f5Qj3kqpVqOdc5s7WeFO6ZbKrXjfPYp7al9HqlwqBME=;
	b=0LQJbljkHO78sw7OaZ8o3RLoCfHFgX5hruTggi9UKL8w09t557cqOLfNdK89bZfQ0QFg
	 vzOXfIkz2lYrw9NFUFwmMvBQVEq9Oclc65pcPnSBn6LJgT+2XdmWuDZtsfnWZMSEp7dJ8
	 wxRh3LHmOh9NbWX7yOmm9+o8ccEAT61Wwz20pzxpZN6EtChRU4+zervcd+jJ7UOWsZXae
	 7TsRGxXcB4sOEdPhDuuwoQ753yeTpxKU4YnAPmYWS685fWlWKfB4GOPGGETateaO3ERL5
	 jdukSRxVowcBJloM1OwqnOlHrrEHEFc7LxbRTUSwsZeG80KmMFOF2wVjGX5O1qGtTkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=vdpuxUL2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8583606A339
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:22:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=vdpuxUL2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 933301F00A04;
	Wed,  9 Dec 2026 17:22:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796836948;
	bh=f5Qj3kqpVqOdc5s7WeFO6ZbKrXjfPYp7al9HqlwqBME=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=vdpuxUL28hD2MmDMfAlqGLu4IuqVrw/IeztY7cfwzR8w2jl+7tsMahhaIBJd0N7Ij
	 GXU/HgBBoi7vYrBdTPc5/mTD/o6Q1zu166Astp2Fpkva4w6nx6FvM0QGQaHrzDL1+I
	 VkdPZZS31FB9R0UfZUeHkTELXHfRNK1/d9Y7M864=
Date: Wed, 09 Dec 2026 09:22:28 -0800
To: mm-commits@vger.kernel.org,zhangcoder@yeah.net,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261030093834.13043-1-zhangcoder@yeah.net>
References: <20261030093834.13043-1-zhangcoder@yeah.net>
Subject: [merged mm-nonmm-stable] include-linux-jhashh-fix-kernel-doc-parameter-name.patch removed from -mm tree
Message-Id: <20261209172228.933301F00A04@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: include/linux/jhash.h: fix kernel-doc parameter name
has been removed from the -mm tree.  Its filename was
     include-linux-jhashh-fix-kernel-doc-parameter-name.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Ziran Zhang <zhangcoder@yeah.net>
Subject: include/linux/jhash.h: fix kernel-doc parameter name
Date: Fri, 30 Oct 2026 17:38:33 +0800

The kernel-doc comment for jhash() documents the first parameter as @k,
but the function signature uses key.

Fix the parameter name in the comment to match the signature.

No functional changes.

Link: https://patch.msgid.link/20261030093834.13043-1-zhangcoder@yeah.net
Signed-off-by: Ziran Zhang <zhangcoder@yeah.net>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>

 include/linux/jhash.h |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/include/linux/jhash.h~include-linux-jhashh-fix-kernel-doc-parameter-name
+++ a/include/linux/jhash.h
@@ -58,7 +58,7 @@
 #define JHASH_INITVAL		0xdeadbeef
 
 /* jhash - hash an arbitrary key
- * @k: sequence of bytes as key
+ * @key: sequence of bytes as key
  * @length: the length of the key
  * @initval: the previous hash, or an arbitrary value
  *
_

Patches currently in -mm which might be from zhangcoder@yeah.net are

list-add-missing-empty-list-check-to-list_cut_before.patch
list-add-kunit-test-for-list_cut_before-empty-list-case.patch

