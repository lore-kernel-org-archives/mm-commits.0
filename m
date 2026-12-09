Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794990;
	b=l3iZG1gbxly4UJvQcoWxklPeyUdLx7KsG61CagZ/a+m157fZkXv9i6fQcbo6+EmbYkY/
	 JfFnDXvDFIEAa1VbB/eCf/6KY43atBYPOPxS3e/1D/YyWAdTfckSB3159i4NTFn/Y81th
	 HTf6Y7N1uGntdrQx4iBUWpe730s/8Mk3lUXZNrhsuPsRWDGKgYIycpvjbVVnzcY35WlLR
	 N/LFvUQpxwqqKd+uCEgrSnlpWW6AoCKrcShjNh1MCD/3X3VjvPiUK7QhJxjthm4ztUTWV
	 OuDIxtQvbRifUKuaZDhg/swvNYJpzY1Mfj6qVQ1GHThWHhUpLdjGAeJeg8jVb285SpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794990;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Hmy9IV13RxduK7bzT0mTP+h+8nIf/Bb6IHyAdHzNtno=;
	b=rBVmebhQsDYkV+S9Yr1+I5z/alRkFfm7Xu14EYj+E65P9nPE99cXOQBu2SlolYsEi4tp
	 89F/+glYAi8wI+AibtEQevpu3m5ysV19hTtTNMD+pn8sOrierNwEOpBj/Um9zBIIP0yQ0
	 eM17UBr/G4oDMGEGDUOlq7eanut0Ih5lr0vuJERq7MmNigTvEu5NmTERs4cVFi5Z8podL
	 inu/IdECegNmYfK30XpGLmKQiZmj6MngP+uhvWxBFlj+6KhLgMOrfQKW9tY63gcjJAklN
	 HcL4yvMNrRHlFdlPfibfmE58I+jhzqkaberPU2k1uzPO0LRpqXAf+JmQuVShzr7aeoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ev3YqDxt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92320606A338
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:43:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ev3YqDxt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C9681F0092B;
	Wed,  9 Dec 2026 05:43:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796794990;
	bh=Hmy9IV13RxduK7bzT0mTP+h+8nIf/Bb6IHyAdHzNtno=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=ev3YqDxtXEvz+SdPMkaFZ7aLnptIqFPTIxxQWhuIhHVg+GNW5RFfE3uZi6NG+Ump3
	 4PmUq6zHAusKaGweq/ZTSB4VFBuS/rPt+SvPHV1yRPLRbsEyT6vKp4IQozLNbqwDHL
	 8tiXYCRkk+vVJrFbgzTEIelK5L/OfjsshFq/KNk0=
Date: Tue, 08 Dec 2026 21:43:09 -0800
To: mm-commits@vger.kernel.org,ryan.roberts@arm.com,david@kernel.org,
	baolin.wang@linux.alibaba.com,akpm@linux-foundation.org,
	tongweilin@linux.alibaba.com
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261104061641.1115805-1-tongweilin@linux.alibaba.com>
References: <20261104061641.1115805-1-tongweilin@linux.alibaba.com>
Subject: [merged mm-stable] tools-mm-thpmaps-handle-carriage-returns-and-non-utf-8-filenames.patch removed from -mm tree
Message-Id: <20261209054310.5C9681F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: tools/mm/thpmaps: handle carriage returns and non-UTF-8 filenames
has been removed from the -mm tree.  Its filename was
     tools-mm-thpmaps-handle-carriage-returns-and-non-utf-8-filenames.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Weilin Tong <tongweilin@linux.alibaba.com>
Subject: tools/mm/thpmaps: handle carriage returns and non-UTF-8 filenames
Date: Wed, 04 Nov 2026 14:16:41 +0800

VMAList opens smaps with universal newline handling and strict decoding.
A carriage return in a mapped filename can split a header into multiple
records, while non-UTF-8 bytes cause UnicodeDecodeError.

Read LF-terminated records and use surrogateescape to preserve filename
bytes. Escape filename characters that stdout cannot encode to avoid
UnicodeEncodeError when printing mapping names.

Link: https://patch.msgid.link/20261104061641.1115805-1-tongweilin@linux.alibaba.com
Fixes: 2444172cfde4 ("tools/mm: add thpmaps script to dump THP usage info")
Signed-off-by: Weilin Tong <tongweilin@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Andrew Morton <akpm@linux-foundation.org>
Link: https://lore.kernel.org/linux-mm/20261101211644.c63a2028bbede0f763f41f80@linux-foundation.org/
Reviewed-by: Ryan Roberts <ryan.roberts@arm.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>

 tools/mm/thpmaps |    7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

--- a/tools/mm/thpmaps~tools-mm-thpmaps-handle-carriage-returns-and-non-utf-8-filenames
+++ a/tools/mm/thpmaps
@@ -196,7 +196,8 @@ class VMAList:
     # instance to receive VMAs.
     def __init__(self, pid='self', stats=[]):
         self.vmas = []
-        with open(f'/proc/{pid}/smaps', 'r') as file:
+        with open(f'/proc/{pid}/smaps', 'r', newline='\n',
+                  errors='surrogateescape') as file:
             for line in file:
                 elements = line.rstrip('\n').split(maxsplit=5)
                 if '-' in elements[0]:
@@ -363,12 +364,14 @@ def cont_parse(vma, order, ranges, anons
 def vma_print(vma, pid):
     # Prints a VMA instance in a format similar to smaps. The main difference is
     # that the pid is included as the first value.
+    name = vma.name.encode(sys.stdout.encoding, errors='backslashreplace')
+    name = name.decode(sys.stdout.encoding)
     print("{:010d}: {:016x}-{:016x} {}{}{}{} {:08x} {:02x}:{:02x} {:08x} {}"
         .format(
             pid, vma.start, vma.end,
             'r' if vma.read else '-', 'w' if vma.write else '-',
             'x' if vma.execute else '-', 'p' if vma.private else 's',
-            vma.pgoff, vma.major, vma.minor, vma.inode, vma.name
+            vma.pgoff, vma.major, vma.minor, vma.inode, name
         ))
 
 
_

Patches currently in -mm which might be from tongweilin@linux.alibaba.com are


