Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942439;
	b=4Nkf2VoaVp6FTrLk+0QTMmJx1qN3WRXuqLnk3ZWpCYD35iNNzMD65faLgufQl2UydYdq
	 rgTa5XlgozvmmW5uvAZSBaRotHIVKJRFiboN61KOaHL2B7CF/vakR6HiyEye4KI4xBRXA
	 wA64F72R7/xux4aNIYqgI9pCFMUk86Pn4/jAlgGbmzVY7LELuFiLHnp592m5hB9eqVyQ4
	 o3UGxcE/lhL6bDPQh5VaeqRty5mRAAeKY4jtQXLQkC4NlENkQP7KVLnnmWwg4Sss+G/AZ
	 dN3gB9FBzYXp1F89d70EIVrvJbTd5Cq7muHfYdj3W8WvNf8m67+v2rMvfwJX1eerYWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942439;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=8VAr+dwfWPwc2GzBs4Dn1gIjlMFlBfDUfEernn3wiKo=;
	b=LZ7THGb8+5ujXUpw7KInrMFIeDo8ixsO7aAtMABMH4aCNDPMboOs3qL28q+Wwd01jEC0
	 12iYh30Hm00EsUTwcMZuphrRBlpoYc+DJs8TbDZTS0pZBmmvRo+5mM9o512DFGjjA+WM3
	 +ah0CJ4/J/qCAK9NmDLoYIlsSHggM60sjlIRLCoGDmadZoGM2PBPTqnbENt6IUW+wNHKG
	 ZRCJbjtnxAubyMwpChqn9pwKi+a6LcjVrDX0cjdctBIEL2RXRjq1EtTtGOTCbKODXBYO9
	 y3zcdjGjXEk67NRD1B/hw//RpymI4fUvjm6U9v8r8Mqs+WjR4pj2tNlgQFvkSDXqUVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=DgQebqGz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B47F606A327
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:40:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=DgQebqGz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44AA01F00936;
	Thu, 10 Dec 2026 22:40:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942439;
	bh=8VAr+dwfWPwc2GzBs4Dn1gIjlMFlBfDUfEernn3wiKo=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=DgQebqGz9IO6Qw1TAmsOEG/Y9eMaUaSxA/Xx88J8mC77+MVaG4s3Wb0pte/npryPG
	 VF9y2ejIstvQP0s668Nfi51hXOTDW/azf1tft4DZuPQzPCaqI6vrR41YVXA5PTpf7E
	 YWUHWhuVW8lEuBkciBtCmQCS3N1f7YZKBPhegI7c=
Date: Thu, 10 Dec 2026 14:40:38 -0800
To: mm-commits@vger.kernel.org,skhan@linuxfoundation.org,sj@kernel.org,
	rdunlap@infradead.org,corbet@lwn.net,mattathias.pinchover@uber.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261123151309.82675-5-sj@kernel.org>
References: <20261123151309.82675-5-sj@kernel.org>
Subject: [merged mm-stable] docs-mm-damon-design-update-for-sz_ops_filter_passed_last.patch removed from -mm tree
Message-Id: <20261210224039.44AA01F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: Docs/mm/damon/design: update for sz_ops_filter_passed_last
has been removed from the -mm tree.  Its filename was
     docs-mm-damon-design-update-for-sz_ops_filter_passed_last.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Mattathias Pinchover <mattathias.pinchover@uber.com>
Subject: Docs/mm/damon/design: update for sz_ops_filter_passed_last
Date: Mon, 23 Nov 2026 07:13:05 -0800

Update DAMON design document for the newly added DAMOS stat,
sz_ops_filter_passed_last.

Link: https://patch.msgid.link/20261123151309.82675-5-sj@kernel.org
Signed-off-by: Mattathias Pinchover <mattathias.pinchover@uber.com>
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: SJ Park <sj@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>

 Documentation/mm/damon/design.rst |    2 ++
 1 file changed, 2 insertions(+)

--- a/Documentation/mm/damon/design.rst~docs-mm-damon-design-update-for-sz_ops_filter_passed_last
+++ a/Documentation/mm/damon/design.rst
@@ -876,6 +876,8 @@ scheme's execution.
 - ``sz_tried``: Total size of regions that the scheme is tried to be applied.
 - ``sz_ops_filter_passed``: Total bytes that passed operations set
   layer-handled DAMOS filters.
+- ``sz_ops_filter_passed_last``: Bytes that passed operations set
+  layer-handled DAMOS filters in the last ``apply_interval``.
 - ``nr_applied``: Total number of regions that the scheme is applied.
 - ``sz_applied``: Total size of regions that the scheme is applied.
 - ``qt_exceeds``: Total number of times the quota of the scheme has exceeded.
_

Patches currently in -mm which might be from mattathias.pinchover@uber.com are


