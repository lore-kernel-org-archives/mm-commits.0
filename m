Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946197;
	b=epckbW+dpquYMX77PY4yVPFut6JnIHl8Qon2DVgNF9Qk/JYRzeEdNBKqNzD3ZUKk9pGv
	 dqpVyb7qU+FdB3IBPMEvLbwxh4svXiQVx5pXSFKMjGaDsVi0JtS1RwwXgoIA/B4gERQs1
	 xOnSd7rlo4mWYlZV97Pyy+0hXzJgLnD5luxUUi5fVFlQql2iT6qwmu49pH/hwA8C44w9G
	 VQKXpFkS7ufZvOpVnuji6HdJyPKC1fVXqyVFB84i2i9ik73QbmfyBs7aBYsk8hBPVnzQB
	 R80MfgdN0p4h/ZCQRNJeNzS0vgtu1VMnNjHyBQBStvwg9SU7WbWv3sPPYxm/ZMG9ZxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946197;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=3K8WLhXRCuWsUJINbwEBww838UfB3mwLL7eSlsLYR6I=;
	b=0wJkt9KYp45JeVMBl4DRTEMCY9qjd9bsqUK5PRfw1tjC7cRn8s1dCSEGolJnhjCm4Mdu
	 3OkMeouEG/HEnffIC89i7/0v3UR7cXGO7cEOarglT4ZJxQv5kjx5meq8iJo6cVijA6LHV
	 Wn/qfcnlToB6Phx5aJ01PTywcyzeUPvOPYF5maE2Ky08gEHlli57piDYkDrhzV7jbSkK8
	 47kQP51YouAHSEMqoUwI+KeJgioiPhh1uNrsjqJb97mziH4WdfCM1RzGQrOv8LSwzgyDk
	 O8w8dS7Ux0o7IgUyAYLnWFyv2m5DznVfecHSvSni7SQ/RYLIcp/3s+xfGNMYCEKePAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=PcEAEG3p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49528606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:43:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=PcEAEG3p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAE1E1F0092B;
	Thu, 10 Dec 2026 23:43:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946196;
	bh=3K8WLhXRCuWsUJINbwEBww838UfB3mwLL7eSlsLYR6I=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=PcEAEG3pKQotM4ds7XtBT2vhGlp9wwlmIQT4c8Tapsswlck1Iq2lskCBAh+6V3M9d
	 j/uLGPraDdgYy2UhwQ8ctMH5AyeeDMAJQcbeCYLjzjyuJRsBzDJvqWj6X8GbSET8VR
	 c+ZXLfFVD7zsPSQrTYTN89sH+dy7mSdm1pqCLXHc=
Date: Thu, 10 Dec 2026 15:43:16 -0800
To: mm-commits@vger.kernel.org,wfelipe@google.com,ryan.roberts@arm.com,
	rppt@kernel.org,mhiramat@kernel.org,leitao@debian.org,ekffu200098@gmail.com,
	brauner@kernel.org,blum@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261115142321.96774-3-blum@kernel.org>
References: <20261115142321.96774-3-blum@kernel.org>
Subject: [merged mm-nonmm-stable] init-use-strscpy-in-initcall_blacklist.patch removed from -mm tree
Message-Id: <20261210234316.CAE1E1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: init: use strscpy() in initcall_blacklist()
has been removed from the -mm tree.  Its filename was
     init-use-strscpy-in-initcall_blacklist.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Thorsten Blum <blum@kernel.org>
Subject: init: use strscpy() in initcall_blacklist()
Date: Sun, 15 Nov 2026 15:23:20 +0100

Replace the deprecated strcpy() [1] with strscpy() to bound the copy to
the allocated buffer size.

Also use a simple while loop to reduce code indentation.

Link: https://patch.msgid.link/20261115142321.96774-3-blum@kernel.org
Link: https://www.kernel.org/doc/html/latest/process/deprecated.html#strcpy [1]
Signed-off-by: Thorsten Blum <blum@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>
Cc: Christian Brauner <brauner@kernel.org>
Cc: Breno Leitao <leitao@debian.org>
Cc: Sang-Heon Jeon <ekffu200098@gmail.com>
Cc: Ryan Roberts <ryan.roberts@arm.com>
Cc: Wilson Felipe Pereira <wfelipe@google.com>
Cc: Mike Rapoport <rppt@kernel.org>

 init/main.c |   21 +++++++++------------
 1 file changed, 9 insertions(+), 12 deletions(-)

--- a/init/main.c~init-use-strscpy-in-initcall_blacklist
+++ a/init/main.c
@@ -1299,18 +1299,15 @@ static int __init initcall_blacklist(cha
 	struct blacklist_entry *entry;
 
 	/* str argument is a comma-separated list of functions */
-	do {
-		str_entry = strsep(&str, ",");
-		if (str_entry) {
-			pr_debug("blacklisting initcall %s\n", str_entry);
-			entry = memblock_alloc_or_panic(sizeof(*entry),
-					       SMP_CACHE_BYTES);
-			entry->buf = memblock_alloc_or_panic(strlen(str_entry) + 1,
-						    SMP_CACHE_BYTES);
-			strcpy(entry->buf, str_entry);
-			list_add(&entry->next, &blacklisted_initcalls);
-		}
-	} while (str_entry);
+	while ((str_entry = strsep(&str, ","))) {
+		size_t buf_size = strlen(str_entry) + 1;
+
+		pr_debug("blacklisting initcall %s\n", str_entry);
+		entry = memblock_alloc_or_panic(sizeof(*entry), SMP_CACHE_BYTES);
+		entry->buf = memblock_alloc_or_panic(buf_size, SMP_CACHE_BYTES);
+		strscpy(entry->buf, str_entry, buf_size);
+		list_add(&entry->next, &blacklisted_initcalls);
+	}
 
 	return 1;
 }
_

Patches currently in -mm which might be from blum@kernel.org are


