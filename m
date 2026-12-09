Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795021;
	b=lXrIp1H0yBUvGYV8vXO+a2pWurPDmqAb/T8Lvg3Ut/8HvXGhrUI4NDOqTAndDiuVyIg/
	 Arfm6z8pvHmRNOu88BTeaguynIJgzP2Wbvq9XjcD4VSwvMVqpmlsJuYV+L/b4lN1yBJbO
	 aJN6yg1R9XrpQ7QAT4DwkHkAxJfmVpLoa5QdFmGUygVACYmCvMKIqQCPZ61JC0zIeaxMe
	 Cto7avUh9NM+gsAzp6FE+vx8GRwj29g6xSR6tWTo+wa4ejxxAcQh8+uiNDmh8MGqPQiLS
	 87QL2hPfZBNJ1DNLjEiMT9Jacj4fmd8l/Hx13Mhd0fY/6pk6iPvM9iOzyEWyOW5MwnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795021;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=IdfWJLSWRvNHeFbfN7K31k92i76T6qnP5H24uhXI4j0=;
	b=bgOqYfsFbXmoLMdWpXdvvzPSjUNf8JrjwAIsBvs+6Yp3R5BbBz71bpzH6eLbxMirpKvU
	 xXRl5xdPZ7T9A63r6EELf6gzSIImDCeaXxbHpyJOoMH2X7tT3CxdZcIvFWEn9mIm6DVAW
	 giCaOnmp708oQhwgB58egboizrQvnfngj0IRpdLIlkFi4T3VnbKYpQWGkjBbx/Xw90xdH
	 kBFS+bvV5xdS8zRRfgaycTKKyupzNPD3Xb/zG55eaO8wlM9N4uohB6GO68gRELvSExOnA
	 5tCkdb4/zpAnfSJYeNVDl8c0KEeHRKyKpkSgMuPMOHVm5fI9Gtdbt5wrfkVT/XGYCQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ktAK43P5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D8E1606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:43:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ktAK43P5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26F041F0092B;
	Wed,  9 Dec 2026 05:43:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795021;
	bh=IdfWJLSWRvNHeFbfN7K31k92i76T6qnP5H24uhXI4j0=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=ktAK43P5I63uO4FPMBdEXag3V0NBwXvMLg1spx9lS9esLumf27uJ8fGl115wGD/pE
	 Fpeq1CCc+mqUk+scVYOt8FkLXedhmMh5klqPh40vOR2yDlFpmjWnXfz6C4hZCBFltA
	 kPyU8CWSQJka7d9Ws0k/k+DY+ax7wQhhNe4G2WlY=
Date: Tue, 08 Dec 2026 21:43:40 -0800
To: mm-commits@vger.kernel.org,willy@infradead.org,jack@suse.cz,
	odys.yuan@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261102-bug-mm-filemap-init-marks-once-v2-1-985753b11173@gmail.com>
References: <20261102-bug-mm-filemap-init-marks-once-v2-1-985753b11173@gmail.com>
Subject: [merged mm-stable] mm-filemap-clear-page-cache-marks-once-when-removing-a-folio.patch removed from -mm tree
Message-Id: <20261209054341.26F041F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/filemap: clear page cache marks once when removing a folio
has been removed from the -mm tree.  Its filename was
     mm-filemap-clear-page-cache-marks-once-when-removing-a-folio.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Qiliang Yuan <odys.yuan@gmail.com>
Subject: mm/filemap: clear page cache marks once when removing a folio
Date: Mon, 02 Nov 2026 19:43:37 -0500

xas_store() clears the marks of an entry before it replaces the entry with
NULL.

page_cache_delete() calls xas_init_marks() after xas_store() whether it
stored a shadow entry or NULL, so a folio removed without a shadow, as
POSIX_FADV_DONTNEED and drop_caches do, has its marks cleared twice.  With
4K folios that is about 6% of the time it takes to drop clean page cache.

Call xas_init_marks() only after storing a shadow entry, whose marks
xas_store() leaves alone.  Dropping 8 GiB of 4K folios, median of five
runs, averaged over two boots of each kernel, in a 32 vCPU VM:

                          before    after
  POSIX_FADV_DONTNEED    1517 ms  1423 ms
  drop_caches            1515 ms  1422 ms

Link: https://patch.msgid.link/20261102-bug-mm-filemap-init-marks-once-v2-1-985753b11173@gmail.com
Signed-off-by: Qiliang Yuan <odys.yuan@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Jan Kara <jack@suse.cz>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>

 mm/filemap.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/mm/filemap.c~mm-filemap-clear-page-cache-marks-once-when-removing-a-folio
+++ a/mm/filemap.c
@@ -140,7 +140,9 @@ static void page_cache_delete(struct add
 	VM_BUG_ON_FOLIO(!folio_test_locked(folio), folio);
 
 	xas_store(&xas, shadow);
-	xas_init_marks(&xas);
+	/* If xas_store() didn't clear marks, do it now */
+	if (shadow)
+		xas_init_marks(&xas);
 
 	folio->mapping = NULL;
 	/* Leave folio->index set: truncation lookup relies upon it */
_

Patches currently in -mm which might be from odys.yuan@gmail.com are


