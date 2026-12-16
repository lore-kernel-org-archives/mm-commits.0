Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381617;
	b=jJRFeeHs2MbVBjKNEqiccgpaJSo3U1cioOELQ2Zq3CbWu03H0aeiPNIWoUHnAjMoNtM5
	 z6TzSPDotkqEj2iQLyRV2z2dx6yCOKk+unBxDcumd9YPCZ9Ckj+8N0ti3cq1ftDHrkz+N
	 9eL+3pw9uDL3bu467egxk8KO6EJeqS8a+78+Mgl+twdjfBXy85Wc/K4+tk1hNvgU/nU/g
	 8rfAoe80nSYcJrpN0uxIjCsrUfcDL7MXgYorSrEPLFKo/JK0rITTJpJbtVen7DeadbNnK
	 uVIFlTiPIy7i5YPWZDz9ih/X4mlZM7lon6+kmeqLany/r+oSu9KmZHDl7C4zaobjodw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381617;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=6f2NVyRUYpXH0Hvd97yMlsBzEP2Ov6XJCoyR79pC1eM=;
	b=wpQuXFH4nxMsCD8vTtBkkwZQMSj5nQ5gVEhUQQgSfZpNJryyU8mTg6gBStYkqbUBEtB7
	 iUcrPLN0AJH0qRTPeV0ksWAMdXW2wWohx2JxpSiPMwkioYdNpe+5D3sySE3v0M0auD9Xd
	 hzOPDIOvYSk7q6kQIf/Oxvb0hiD9AUhOueTwROVspHgzYDLgvU+5XKO37CSlZei2PEC3I
	 Sx4N5HTcwFBTp2FZcsF6KszHT9VI3vBQQj5smhZoN7Hk/8NKMhVgwsdSYk8cUge4HyCDz
	 3Il0w4lLalMg16QoMJdFDFOuSkJG1ZB0ZyIOZG0RA/oTekjwQ4dVLU1ls+g/WbbTUmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Qg5yoYYM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0597C606A31D
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:40:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Qg5yoYYM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4BE91F00936;
	Wed, 16 Dec 2026 00:40:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381616;
	bh=6f2NVyRUYpXH0Hvd97yMlsBzEP2Ov6XJCoyR79pC1eM=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Qg5yoYYMZFXKBhSYTjm/ZVHjlVhtGKfdtD2NRexaEn3SFWpvbbzPiifUjrauJMnDD
	 byQjIgkNe7E7Th6MRCEa4VSi0Z68ZHGWEBeiKxQt2pyZjZjym5sYYIEekUk4SeHkwp
	 hZofjaFMYm1TIiZ7P7WL3bBOiGBoPDFkjMUPithk=
Date: Tue, 15 Dec 2026 16:40:16 -0800
To: mm-commits@vger.kernel.org,surenb@google.com,peterx@redhat.com,
	david@kernel.org,chris@chrisdown.name,azpijr@gmail.com,rppt@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261213-fixes-uffd-move-v1-2-41bf8de56e45@kernel.org>
References: <20261213-fixes-uffd-move-v1-2-41bf8de56e45@kernel.org>
Subject: [merged mm-stable] userfaultfd-move-write-protected-holes-like-holes-in-uffdio_move.patch removed from -mm tree
Message-Id: <20261216004016.C4BE91F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: userfaultfd: move write-protected holes like holes in UFFDIO_MOVE
has been removed from the -mm tree.  Its filename was
     userfaultfd-move-write-protected-holes-like-holes-in-uffdio_move.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Subject: userfaultfd: move write-protected holes like holes in UFFDIO_MOVE
Date: Sun, 13 Dec 2026 11:39:49 +0200

With UFFD_FEATURE_WP_UNPOPULATED, UFFDIO_WRITEPROTECT puts uffd-wp markers
into empty PTEs, and so does PAGEMAP_SCAN with WP_ASYNC.

move_pages_ptes() treats only pte_none() as a hole and fails on any other
non-present entry that is not swap with -EFAULT.

For example, moving a range that was write-protected while partly
unpopulated fails with -EFAULT at the first unpopulated page, even with
UFFDIO_MOVE_MODE_ALLOW_SRC_HOLES.

A uffd-wp marker in an empty PTE has no data to move. Treat it like an
empty PTE: skip it with UFFDIO_MOVE_MODE_ALLOW_SRC_HOLES and fail with
-ENOENT without it.

Link: https://patch.msgid.link/20261213-fixes-uffd-move-v1-2-41bf8de56e45@kernel.org
Fixes: adef440691ba ("userfaultfd: UFFDIO_MOVE uABI")
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/bug/linux-5f33b673-0c7c-4b59-b85e-71d45e428896
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
  Link: https://lore.kernel.org/ax-p5Wfgkc-1DqrG@chrisdown.name
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Cc: Peter Xu <peterx@redhat.com>
Cc: Suren Baghdasaryan <surenb@google.com>

 mm/userfaultfd.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/mm/userfaultfd.c~userfaultfd-move-write-protected-holes-like-holes-in-uffdio_move
+++ a/mm/userfaultfd.c
@@ -1522,7 +1522,7 @@ retry:
 	spin_lock(src_ptl);
 	orig_src_pte = ptep_get(src_pte);
 	spin_unlock(src_ptl);
-	if (pte_none(orig_src_pte)) {
+	if (pte_none(orig_src_pte) || pte_is_uffd_wp_marker(orig_src_pte)) {
 		if (!(mode & UFFDIO_MOVE_MODE_ALLOW_SRC_HOLES))
 			ret = -ENOENT;
 		else /* nothing to do to move a hole */
_

Patches currently in -mm which might be from rppt@kernel.org are


