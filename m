Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946290;
	b=3qgIctChvUma4civRzMR8koUyIbRLaU1n55EEFqG5A8C1OaaV+CvAMlkC+VwdnrhbUUX
	 uvu2Kfn3gur9HVCQnsXE3szChEPvqBo1QsgnoYtgsmZj24Yo0Hw3BYnXdU25L04JUbKvQ
	 75V3rykooyhfO4WrrRNyaSnL9Caj57asaRGg6J6N7xFwK9RNS76fvU7vH7tXXC2/K9PQ4
	 QXzliVtaPeTY89j0UjEpUf+UF0oqp5KX4y13dwxNjAY0vxZ5hTLoiKBQ2Znm5AsLxFoXJ
	 7c4s6Y/0jC18930C+3CL2jBRh9HLIH/B/TqdryE2asubR1SsGRML0bFYL0HX3fcqWzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946290;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=MEBQ5hv17lWMxKlRXNdU0espZhmjNZECiRM+xVy6el0=;
	b=rr4J5nhhxsGEq9ZJT80z/6vOHMHZGVTH7E/uX7c8huRmzSLRnKplVovqZlhva3zQQSHq
	 4M/YlFIalO1nJc8h2poBGFHFv+lKGEuVv3sUAxYQIczKh8Xpf9dtIgLygN0wQqx+SSEW/
	 IFZTkYqC0D6ZoSWJlKLsYi/vL9anjyVcrqJQwx2rg/4AL6Co52tzptzBPebWCOkIbvReV
	 tNBcTeqsPq9RuCSGIbr8Js6x4PIYOdd03ziwY1GtrADmjymbCjLeUJA7QtiZPw0wQ6KPS
	 d8mRgNp3XkguV2H4PTmr7FQIqBz8PtUglLsm1i2GfeTYlBVZVUEJocqyOy+px610wbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="PrxP/Rp0";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 714BA606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:44:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=PrxP/Rp0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BA131F0092B;
	Thu, 10 Dec 2026 23:44:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946290;
	bh=MEBQ5hv17lWMxKlRXNdU0espZhmjNZECiRM+xVy6el0=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=PrxP/Rp07kn2+FegBcBQfGRHY2Y1dM+CvJQ7Sk5qvNmhMlZZzxSJENWFegVLBjJzG
	 jiuM2o7uuKAJPGDw+72L5uXrUcPA5qgF1orV4di9RXeshbKgA/3cfyw2yEs9InmF8M
	 PNLOtGE2Kl5+ZP/LT9DBXYWfKGU1DHyZedbR7ZfQ=
Date: Thu, 10 Dec 2026 15:44:49 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,jlbec@evilplan.org,
	heming.zhao@suse.com,hch@lst.de,joseph.qi@linux.alibaba.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261205143959.704982-10-joseph.qi@linux.alibaba.com>
References: <20261205143959.704982-10-joseph.qi@linux.alibaba.com>
Subject: [merged mm-nonmm-stable] ocfs2-write-the-dio-zeroed-head-tail-buffers-out-before-completion.patch removed from -mm tree
Message-Id: <20261210234450.3BA131F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ocfs2: write the dio zeroed head/tail buffers out before completion
has been removed from the -mm tree.  Its filename was
     ocfs2-write-the-dio-zeroed-head-tail-buffers-out-before-completion.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: ocfs2: write the dio zeroed head/tail buffers out before completion
Date: Sat, 05 Dec 2026 22:39:58 +0800

Preparing a direct write of a new or unwritten cluster zeroes the head and
tail folios outside the user range and leaves them dirty in the page cache,
outside the range iomap invalidates.  They can be wholly beyond i_size
until ocfs2_dio_end_io_write() updates it at completion.

Writeback will not submit such buffers.  ocfs2_writepages() uses
mpage_writepages(), which for a folio at or past i_size falls through to
block_write_full_folio(), and __block_write_full_folio() does:

	if (block > last_block) {
		clear_buffer_dirty(bh);
		set_buffer_uptodate(bh);
	}

So if writeback runs before the conversion, the zeroes are discarded
without ever reaching the disk, the folio is left clean, and the cluster
exposes stale blocks once ocfs2_dio_end_io_write() marks it written.  A
short write leaves the zeroed tail folios of the unconverted trailing
clusters dirty in the same way.

ocfs2_dio_cleanup_pages(..., true) cannot fix this: it only runs when the
conversion fails, and even then the buffers may already have been cleaned
or the folio reclaimed, so ocfs2_write_range_buffers() finds nothing to
write.  The zeroes have to reach the disk while the clusters are still
ours and the folios are still locked.

Write them in ocfs2_write_end_nolock() for a direct write, right after
block_commit_write() has marked them dirty.  Submit every buffer first and
wait in a second pass, so a cluster spanning hundreds of folios does not
cost one round trip per folio.  bh_submit()/wait_on_buffer() bypass the
i_size check, which is the point.

The folio lock keeps the buffers alive and excludes any other io on them,
so no extra buffer reference is taken and a write error seen in the wait
pass can only come from the submit pass.  ip_alloc_sem, the inode cluster
lock and an open journal handle are held; the data io needs no journal
progress, so there is no cycle with a commit that is blocked on our handle
and waiting for the folio lock.  IOMAP_NOWAIT never reaches here,
ocfs2_dio_wr_map_blocks() returns -EAGAIN before the allocation path.

This makes the zeroing io synchronous in the mapping path instead of
deferring it to background writeback.  That io was always required; iomap
issues its own block-size padding the same way through iomap_dio_zero().

Link: https://patch.msgid.link/20261205143959.704982-10-joseph.qi@linux.alibaba.com
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: Christoph Hellwig <hch@lst.de>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>

 fs/ocfs2/aops.c |  110 ++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 110 insertions(+)

--- a/fs/ocfs2/aops.c~ocfs2-write-the-dio-zeroed-head-tail-buffers-out-before-completion
+++ a/fs/ocfs2/aops.c
@@ -2694,6 +2694,103 @@ static void ocfs2_write_end_inline(struc
 	     le16_to_cpu(di->i_dyn_features));
 }
 
+/*
+ * The head/tail folios a direct write zeroed are outside the range iomap
+ * invalidates, and they can be wholly beyond i_size until ->end_io() updates
+ * it.  Writeback will not submit such buffers: __block_write_full_folio()
+ * clears their dirty bit without writing them, so the zeroes would never
+ * reach the disk and the cluster would expose stale blocks once
+ * ocfs2_dio_end_io_write() converts it.  Flushing at completion is too late,
+ * by then the buffers may already have been cleaned or the folio reclaimed.
+ * Write them here, while the folios are locked and the clusters are ours.
+ *
+ * The folio lock keeps the buffers alive and excludes any other io on them,
+ * so no extra buffer reference is needed and a write error seen in the second
+ * pass can only come from the first.
+ */
+static int ocfs2_dio_write_zero_folios(struct ocfs2_write_ctxt *wc)
+{
+	int i, ret = 0;
+
+	/* Submit them all before waiting, a cluster can span many folios. */
+	for (i = 0; i < wc->w_num_folios; i++) {
+		struct folio *folio = wc->w_folios[i];
+		struct buffer_head *bh, *head;
+
+		if (!folio)
+			continue;
+		head = folio_buffers(folio);
+		if (!head)
+			continue;
+
+		/*
+		 * Tag the folio for writeback before submitting its buffers,
+		 * as __block_write_full_folio() does.  clear_dirty_for_io()
+		 * drops PG_dirty and write-protects any mmap so a concurrent
+		 * write re-dirties it; start_writeback() then clears the
+		 * PAGECACHE_TAG_DIRTY that block_commit_write() left and sets
+		 * PAGECACHE_TAG_WRITEBACK.  Without the pairing the dirty tag
+		 * survives, so a RWF_NOWAIT direct read keeps seeing the folio
+		 * as needing writeback and writeback never clears it.  Wait out
+		 * any earlier writeback first: start_writeback() BUGs on a
+		 * folio already under writeback.
+		 */
+		folio_wait_writeback(folio);
+		folio_clear_dirty_for_io(folio);
+		folio_start_writeback(folio);
+
+		bh = head;
+		do {
+			lock_buffer(bh);
+			/*
+			 * Clear a stale error bit from an earlier writeback; no
+			 * write of this operation has completed yet, so only the
+			 * wait pass below may latch an error into ret.
+			 */
+			clear_buffer_write_io_error(bh);
+			if (!buffer_dirty(bh)) {
+				unlock_buffer(bh);
+				goto next;
+			}
+			if (!buffer_mapped(bh) || !buffer_uptodate(bh) ||
+			    buffer_delay(bh) || buffer_unwritten(bh)) {
+				unlock_buffer(bh);
+				if (!ret)
+					ret = -EIO;
+				goto next;
+			}
+			clear_buffer_dirty(bh);
+			bh_submit(bh, REQ_OP_WRITE | REQ_SYNC, bh_end_write);
+next:
+			bh = bh->b_this_page;
+		} while (bh != head);
+	}
+
+	for (i = 0; i < wc->w_num_folios; i++) {
+		struct folio *folio = wc->w_folios[i];
+		struct buffer_head *bh, *head;
+
+		if (!folio)
+			continue;
+		head = folio_buffers(folio);
+		if (!head)
+			continue;
+
+		bh = head;
+		do {
+			wait_on_buffer(bh);
+			if (buffer_write_io_error(bh) && !ret)
+				ret = -EIO;
+			bh = bh->b_this_page;
+		} while (bh != head);
+
+		/* Every buffer is on disk; end the writeback started above. */
+		folio_end_writeback(folio);
+	}
+
+	return ret;
+}
+
 int ocfs2_write_end_nolock(struct address_space *mapping, loff_t pos,
 		unsigned len, unsigned copied, void *fsdata)
 {
@@ -2798,6 +2895,19 @@ int ocfs2_write_end_nolock(struct addres
 		}
 	}
 
+	if (wc->w_type == OCFS2_WRITE_DIRECT) {
+		ret = ocfs2_dio_write_zero_folios(wc);
+		if (ret) {
+			copied = ret;
+			/*
+			 * On failure out_write_size still runs: the allocation
+			 * is committed below regardless, so refresh i_blocks and
+			 * record the fsync transaction; a first-mapping failure
+			 * has no end_io to do it later.
+			 */
+		}
+	}
+
 out_write_size:
 	/* Direct io do not update i_size here. */
 	if (wc->w_type != OCFS2_WRITE_DIRECT) {
_

Patches currently in -mm which might be from joseph.qi@linux.alibaba.com are


