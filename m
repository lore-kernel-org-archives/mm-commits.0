Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942986;
	b=U5jYjYIYW1rR38V3DaDnpn3gFLfwSKumknlJaEAKib/7LhZNPbt0mmZQ7w7chtZthCTZ
	 M0+TPp/xiLohXgmzBh4ik78SB67H2BfL5nr27AxceqRy45F0VkW1Gs9zYYambk1wKJ7bl
	 u/yMkVhnWCYL08UnL1L9x5EhbTOMCHJ6T94NKveLZ64Q06bikISqAe8SXUQATRkI9dmYr
	 N/NbSzh96zYkwMKN4kEXJ/ijld1GUnaCAbspxw0tKGeI5UH6l7T/kc1++1MerpnzO30XM
	 m+XhhsJTfFen+u7rhquIvmFCEsq+xXPcvkWb0pt4CL/qkHYifoNwg/0fe5VvxAnQ+/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942986;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=pPIbAJC3DhoQQk0HlV/IGs2awNyB5A8KsdcalnXUMQY=;
	b=is0LIqEKoSwkrpjNtsPlA+dUL4T5QlzaPNnZLSh1ZTz4FAnczn5pT0NkWhYNFDSLRhZl
	 yDF8JG30qiAn/sw2LuJBI9bPtJKQ/LnVEkLjPN08OiH0UnLgPRh78aZhxb3BpNlvpvuz9
	 Vwl/OWIbUCZqsVzES2G5i1QgUeMA2GFKRUHNer2MzM/i8p9NfVKwO/vC6TppmAs4msrxY
	 3cHNT0so2RIdWIXeE1ZjwJwNKuRc5aQK5KDekjX/LU7TN3N8hdhYHqhDIkb+h5EWS9a28
	 rbvB2qCikjAYFvzrveLTn8RM+t27ziyssuaFPBtzo+YpHkEDEGMyN2JJg6rDkXhVB4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=SdVgaMLj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1BBF606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:49:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=SdVgaMLj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 840711F00936;
	Thu, 10 Dec 2026 22:49:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942985;
	bh=pPIbAJC3DhoQQk0HlV/IGs2awNyB5A8KsdcalnXUMQY=;
	h=Date:To:From:Subject;
	b=SdVgaMLjebNvsblpM39Up85tm1J0mXN3vmKY2X5enyNErayqQGOwfYgrLPjlasoZ2
	 JjWPJpNu9tiGIeBrBbFzTd2t1Cw6dblUiBK+YmiHBunC7eqNqTO7JfIEQYO0xIpa4R
	 OtuJKAVY9yZkUWyqk4584xPK8aISa3p46Jb9Lyr8=
Date: Thu, 10 Dec 2026 14:49:45 -0800
To: mm-commits@vger.kernel.org,joseph.qi@linux.alibaba.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: [folded-merged] ocfs2-skip-network-flush-when-no-domain-handlers-are-registered.patch removed from -mm tree
Message-Id: <20261210224945.840711F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ocfs2: skip network flush when no domain handlers are registered
has been removed from the -mm tree.  Its filename was
     ocfs2-skip-network-flush-when-no-domain-handlers-are-registered.patch

This patch was dropped because it was folded into ocfs2-drain-domain-handlers-before-destroying-the-dlm-worker.patch

------------------------------------------------------
From: Andrew Morton <akpm@linux-foundation.org>
Subject: ocfs2: skip network flush when no domain handlers are registered
Date: Sun, 15 Nov 2026 06:55:10 -0800

Cen's domain-handler cleanup drains the o2net workqueue before destroying
dlm_worker.  The handler list can be empty on registration failure before
the first handler is installed.  A partial registration failure can also
call dlm_unregister_domain_handlers() twice: once in the registration
error path and again in the join error path.  The second call finds an
empty list.

An empty list has no domain handlers left to drain.  Avoid taking
o2net_wq_mutex and flushing unrelated receive work in these cases, as
Joseph Qi requested [1].  Keep the unregister-and-flush operation for a
nonempty list so in-flight handlers finish before dlm_worker is destroyed.

Link: https://lore.kernel.org/r/88281285-5b3e-4266-88d9-784dfea5ebe7@linux.alibaba.com [1]
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>

 fs/ocfs2/dlm/dlmdomain.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/fs/ocfs2/dlm/dlmdomain.c~ocfs2-skip-network-flush-when-no-domain-handlers-are-registered
+++ a/fs/ocfs2/dlm/dlmdomain.c
@@ -1708,7 +1708,8 @@ static void dlm_unregister_domain_handle
 {
 	o2hb_unregister_callback(dlm->name, &dlm->dlm_hb_up);
 	o2hb_unregister_callback(dlm->name, &dlm->dlm_hb_down);
-	o2net_unregister_and_flush_handler_list(&dlm->dlm_domain_handlers);
+	if (!list_empty(&dlm->dlm_domain_handlers))
+		o2net_unregister_and_flush_handler_list(&dlm->dlm_domain_handlers);
 }
 
 static int dlm_register_domain_handlers(struct dlm_ctxt *dlm)
_

Patches currently in -mm which might be from akpm@linux-foundation.org are

selftests-mm-mlock2-tests-skip-overflow-tests-in-32-on-64-compat-mode.patch
lib-test_hmm-serialize-chunk-removal-with-migration.patch
mm-memory-failure-dont-leave-a-filtered-hugetlb-page-poisoned.patch
alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix-fix.patch
alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix.patch
mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target.patch
mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target-fix.patch
mm-hmm-refuse-secretmem-vmas-in-hmm_range_fault-fix.patch
powerpc-mm-radix-map-only-the-requested-vmemmap-range-with-base-pages.patch
ocfs2-drain-domain-handlers-before-destroying-the-dlm-worker.patch
selftests-ptrace-check-that-ptrace_set_syscall_info-rejects-invalid-error-values-fix.patch
lib-atomic64-separate-hashed-locks-by-smp-cache-line.patch
nvdimm-btt-separate-map-locks-by-smp-cache-line.patch
percpu_ref-replace-the-global-switch-lock-with-hashed-locks-fix.patch
lib-tests-add-kunit-test-for-nested-objpool-pushes-fix.patch
afs-do-not-put-error-pointer-after-address-lookup-failure.patch
drivers-media-v4l2-core-v4l2-vp9c-reduce-inlining.patch

