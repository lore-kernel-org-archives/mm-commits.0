Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946198;
	b=kRitEo6soWkqlGZXVfqOzHJRvB2RRSEllphL623aayCj8B8hLzqkLYE+jQ3cIqfNTVjm
	 fVFil8/kTHSRSylWVCFHxRVasUvr6oLNc9YE8K0G1OsFDPHbz+ywmBx2uoGu9rhuFxDCn
	 pGdgHescQD3ZBP215KJ3+RuDK3fIB8z6JQOzTB7BYzCaqOTBeW114PROECwogWRkxVFJA
	 uwM7z4XFgoXetNsCTiCco5iGvaBcdmaCer6t1fa5jHITpb9iD/2bSZv52BVmrSikwps6/
	 tMxCLIQBkGVWJNJPqqVwYrSvikzTR748nbBimYlVpkd/0gelkYSYueYGDmdp3ZRupDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946198;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=1/Z99O6iZhtsldyYzRpeHoVx/S6zyllbnXg8LyYb/fg=;
	b=qoX4uttX0zYZ/hdRo+He7OmoxjOth+SPVlhQYDHLoZvxOCZGYc/lm8sP5S/pCyp9xUrE
	 qXRsXWEXhMf3SfHYRG0gsgfMAKA92MH0wLctGhLAskkHnRsLA5w0mmaq+RqEaea9sp8U6
	 mBRhPjfccq3tkvyvlRIeZUaRcmkXAwDC/lb4yzWKDKsXlH2ixli/m2DaRQRxXZ9gdKap6
	 lgwC14OybRhBQuSK93/XqZjMtPRc7DApiDnVpGdc032ymgGboDmE8g/vCxLWDYyKxMCm7
	 2D6z9VhBKJ15lpDLNwatVOENRiJUe85PHGwG3Fz7BjbdG++G0vd+Mrys+57KxH8vhvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ZNyAOA0p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38437606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:43:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ZNyAOA0p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00FBC1F0092B;
	Thu, 10 Dec 2026 23:43:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946198;
	bh=1/Z99O6iZhtsldyYzRpeHoVx/S6zyllbnXg8LyYb/fg=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=ZNyAOA0pwS1zr/fB7JnA5H+Lje/tyRmeHgMeA0r9dG7qwqyUgID/4UJ50lP69/tDT
	 t9w5mweLIkXp0xnOedkzhIk6vjDSpIND7xx8OmYl8QIjSbE2je+7z+L+WXBnsc0Yzx
	 y6XsKTUuVbQ3Xy5cY28TSfrNZCotmBynmIyis76w=
Date: Thu, 10 Dec 2026 15:43:17 -0800
To: mm-commits@vger.kernel.org,wfelipe@google.com,ryan.roberts@arm.com,
	rppt@kernel.org,mhiramat@kernel.org,leitao@debian.org,ekffu200098@gmail.com,
	brauner@kernel.org,blum@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261115142321.96774-4-blum@kernel.org>
References: <20261115142321.96774-4-blum@kernel.org>
Subject: [merged mm-nonmm-stable] init-combine-blacklist-entry-allocations-in-initcall_blacklist.patch removed from -mm tree
Message-Id: <20261210234318.00FBC1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: init: combine blacklist entry allocations in initcall_blacklist()
has been removed from the -mm tree.  Its filename was
     init-combine-blacklist-entry-allocations-in-initcall_blacklist.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Thorsten Blum <blum@kernel.org>
Subject: init: combine blacklist entry allocations in initcall_blacklist()
Date: Sun, 15 Nov 2026 15:23:21 +0100

Use a flexible array member for the function name and allocate it together
with the blacklist entry.  This removes the pointer and saves one
allocation call per blacklist entry.

Link: https://patch.msgid.link/20261115142321.96774-4-blum@kernel.org
Signed-off-by: Thorsten Blum <blum@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>
Cc: Breno Leitao <leitao@debian.org>
Cc: Christian Brauner <brauner@kernel.org>
Cc: Sang-Heon Jeon <ekffu200098@gmail.com>
Cc: Wilson Felipe Pereira <wfelipe@google.com>
Cc: Ryan Roberts <ryan.roberts@arm.com>
Cc: Mike Rapoport <rppt@kernel.org>

 init/main.c |    7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

--- a/init/main.c~init-combine-blacklist-entry-allocations-in-initcall_blacklist
+++ a/init/main.c
@@ -28,6 +28,7 @@
 #include <linux/init.h>
 #include <linux/initrd.h>
 #include <linux/memblock.h>
+#include <linux/overflow.h>
 #include <linux/acpi.h>
 #include <linux/bootconfig.h>
 #include <linux/console.h>
@@ -1288,7 +1289,7 @@ static void __init do_ctors(void)
 #ifdef CONFIG_KALLSYMS
 struct blacklist_entry {
 	struct list_head next;
-	char *buf;
+	char buf[];
 };
 
 static __initdata_or_module LIST_HEAD(blacklisted_initcalls);
@@ -1303,8 +1304,8 @@ static int __init initcall_blacklist(cha
 		size_t buf_size = strlen(str_entry) + 1;
 
 		pr_debug("blacklisting initcall %s\n", str_entry);
-		entry = memblock_alloc_or_panic(sizeof(*entry), SMP_CACHE_BYTES);
-		entry->buf = memblock_alloc_or_panic(buf_size, SMP_CACHE_BYTES);
+		entry = memblock_alloc_or_panic(struct_size(entry, buf, buf_size),
+						SMP_CACHE_BYTES);
 		strscpy(entry->buf, str_entry, buf_size);
 		list_add(&entry->next, &blacklisted_initcalls);
 	}
_

Patches currently in -mm which might be from blum@kernel.org are


