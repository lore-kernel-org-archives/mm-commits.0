Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942346;
	b=y5HLgNgh0uM27O8Nqdi0GyajNcDd7Pq4jLJs0oWAHQQevcIRmlCkEQnJ4RnxeaLBeNqO
	 kNtDzKrZhhIwikbNQK41sSbtgei/8pN/7UApDcroXAc5nSLz4Oos7vqJ1YI6uBOhcqSWm
	 EKue0k+px9YFWIu1iRZlYwrjNS2H02owaEwLEt9vpE1yRro36SFih1nuDxGDvyqGWDC91
	 i9+pX5KMy92tx3/OJaMCCu+o9yeSc05J34IfyTZF0FZ3qpLmT9uC/ohKMDL9KWDZ2KZ0F
	 bCKfZl18aA3zb5zitYrPCof+Q7aOY+9y6f4f5En4EFgmKIUKSTWydiV6g/oZwQijBeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942346;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=gtJNHCInE5YtOz0/KDsQS9zP9tdXpqBoMwOrYBcau2Y=;
	b=Q3Z9kT7lyADq4prru8QPIKQneQIXEHHU6uUMWC6iuHFGM/W8EwXcNdJ+S+6jkte+HpPQ
	 X1e8BmBFMfWpv4/BZF4Gchih3PJ47oqKd34LHhvKSwkRrf2riAHI/E9aKKhIrjX1cDDXT
	 eh3AeO0TgTDis0F+Iiy+5kZmPNxEPhU+zOnkn9LqymYmVYxirnrr/rJaCmsiI4zQwFk5H
	 Vkpx1whWb5bKeQd/vlRJ5jeyCTRqodPVX8NUWjAymwfpHmji8BQihkNje5vgdLZj5O1MK
	 fM7l5DX7HToriZjZkoInyizolMSxPP8tf4lJAmIPUS/PV6m+tI1c2I0dYnZFhy+6ptA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=DNlUKeqE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D20F606A31D
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:39:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=DNlUKeqE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33BC11F0092B;
	Thu, 10 Dec 2026 22:39:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942346;
	bh=gtJNHCInE5YtOz0/KDsQS9zP9tdXpqBoMwOrYBcau2Y=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=DNlUKeqEfBAw9ziC246rRIM47hEvUOj8FV4uZyA5OH+WY4DWJgmvhaYF3mJI0/gQN
	 OnF3D6sXB9En6wcQVJ/7AnW/jzEWK6GZ+NTaQyb2IBO2lGSpK8LTLw3iUxEU20uZCl
	 +1nujca/DDpNMwwA/m9ra89baf8xO2XKPFGbPEqc=
Date: Thu, 10 Dec 2026 14:39:05 -0800
To: mm-commits@vger.kernel.org,willy@infradead.org,p.raghav@samsung.com,
	jack@suse.cz,gopalmalaviya53@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261113072711.235264-1-gopalmalaviya53@gmail.com>
References: <20261113072711.235264-1-gopalmalaviya53@gmail.com>
Subject: [merged mm-stable] mm-readahead-dont-skip-the-fallback-after-aligning-index-down.patch removed from -mm tree
Message-Id: <20261210223906.33BC11F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/readahead: don't skip the fallback after aligning index down
has been removed from the -mm tree.  Its filename was
     mm-readahead-dont-skip-the-fallback-after-aligning-index-down.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Gopal Malaviya <gopalmalaviya53@gmail.com>
Subject: mm/readahead: don't skip the fallback after aligning index down
Date: Fri, 13 Nov 2026 07:27:11 +0000

page_cache_ra_order() rounds the start of the readahead window down to the
minimum folio size of the mapping, so on a file system with blocks larger
than the page size, index can end up below start.  If adding the first
folio then fails, for example with -EEXIST because that folio is already
cached, the loop stops with index still below start, and the check before
the fallback

	if (ra->size > index - start)

wraps around, so do_page_cache_ra() is not called and nothing of the
window is read.

For example, with read_ahead_kb 128 and 16 KiB blocks, the mmap
read-around window for a fault on page 1042 starts at page 1026, index
becomes 1024, and if pages 1024-1027 are cached, pages 1028-1057 are not
read ahead.

Compare with the end of the window instead.  Where index is not below
start, this is the same check and the same number of pages as before.

Tested in a KVM guest (x86_64, 2 vCPUs, 3 GiB) on mm-hotfixes-unstable,
with XFS with 16 KiB blocks and with ext4 on virtio-blk, read_ahead_kb
128.  A test caches page 1026 of a file with pread() on a
POSIX_FADV_RANDOM descriptor, then faults page 1042 through a mapping, and
counts the cached pages of the window [1026, 1058) with mincore():

                                       before   after
  XFS, 16 KiB blocks                      6       32
  XFS, 16 KiB blocks, nothing cached     32       32
  ext4                                   32       32

Tracing shows the fallback now running after the -EEXIST, as
page_cache_ra_unbounded with index=1024 and nr_to_read=34.

Touching 1% of the pages of a cold 20 GiB file on XFS with 16 KiB blocks,
at random, at a stride of 2053 pages, or as random runs of 2 or 4 adjacent
pages, reads the same amount before and after, within 5% over two runs
each, at read_ahead_kb 128 and 8192.

The problem was pointed out by the Sashiko AI review of an unrelated patch
[1].  An AI assistant (Claude) helped with the analysis and the test, and
drafted this changelog.  I reviewed, implemented, built and tested the
change.

Link: https://patch.msgid.link/20261113072711.235264-1-gopalmalaviya53@gmail.com
Link: https://sashiko.dev/#/bug/linux-da6e8836-f808-4b39-9f04-de52995a0162 [1]
Fixes: d5ea5e5e50df ("readahead: properly shorten readahead when falling back to do_page_cache_ra()")
Signed-off-by: Gopal Malaviya <gopalmalaviya53@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Jan Kara <jack@suse.cz>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Pankaj Raghav <p.raghav@samsung.com>

 mm/readahead.c |    8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

--- a/mm/readahead.c~mm-readahead-dont-skip-the-fallback-after-aligning-index-down
+++ a/mm/readahead.c
@@ -552,10 +552,12 @@ void page_cache_ra_order(struct readahea
 fallback:
 	/*
 	 * ->readahead() may have updated readahead window size so we have to
-	 * check there's still something to read.
+	 * check there's still something to read. Compare with the end of the
+	 * window, as index may have been rounded down below start to the
+	 * minimum folio size.
 	 */
-	if (ra->size > index - start)
-		do_page_cache_ra(ractl, ra->size - (index - start),
+	if (index < start + ra->size)
+		do_page_cache_ra(ractl, start + ra->size - index,
 				 ra->async_size);
 }
 
_

Patches currently in -mm which might be from gopalmalaviya53@gmail.com are


