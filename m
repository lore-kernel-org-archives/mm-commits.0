Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946246;
	b=vBlI99JBKefW4w5TwwNBIVGv6NWqlwwiO9IuqB+XZnB9FUvWJ4kNNcMVgNhhGT71FfgC
	 jhQ55ZeJaOrw981SB//3Usc2CWYLeL30/P4mhpNe6Ny2vapRCsXN16MEl7lBroa+p2QtV
	 gHgpsoBonKOe2DJJxxLzJ1DmXopp3QcECdmHbb4nC3qkQewd+OSgLk4tEJUOe74RRgfFM
	 LjTvclp5xU+VbGkGx+IMoMB6/B3LRuCfKybr+v0a95WORFNoD1nfMjRjoUIY3AbdjsWLG
	 M9PM/Ie2rpxyJqlGOaNZE4x0B91MiB1RNxLv8uQj1QodX3WEDJb4ZZBPWHM1eP/YzNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946246;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=lMnXSpB2r5hW+GFntfpSxXxycAstx8rQa5vLpCr8fCM=;
	b=4nkYV71t7UKImOF0i9/0rmeu13ahQ/2v0fXP/zUx1HCg3k+nrmPr3dDbUf8dh5qQCDUW
	 /o2KMG+H0faGhazb+JCwsv6InZOcQfyYb3aGqFdHykj/YhhdzlufU/QEJxt+YZibsid5h
	 KL8xRDVcYmheAagFKJdZY/oeAievolrzGfWtAORQ5JJ25KOgT91IEVDm6wo/Oo52tSURJ
	 5gde7eFqVn+Y8pB8COxHtozoGZsqKirGb3IhDdKasyTmfu15owcW8nmrpleim6iHuF24T
	 FwfpgsJYEzMwYQeSDgAmqdB1PZqPCaYpGzlGVlVusK5oQDmZWPHAGTBhHTP5KfM+7iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Hn7x0Aij;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F02DD606A330
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:44:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Hn7x0Aij
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BCD31F00936;
	Thu, 10 Dec 2026 23:44:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946245;
	bh=lMnXSpB2r5hW+GFntfpSxXxycAstx8rQa5vLpCr8fCM=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Hn7x0AijJZRKAujZ9q+xX8OnXi354cBxCmnNLfdpfMynWbtWDg5dhY4cgkPTxNUOH
	 UVKAzi4jTDohp4ea5yXAQLqVPTidgEyERCKPCsumhDJiJUZC/wl/iu68bae0AiEHtV
	 s/tQCogPNVbCvUb1jXUsMVQHxUla+H9et6r1NSX8=
Date: Thu, 10 Dec 2026 15:44:05 -0800
To: mm-commits@vger.kernel.org,ynorov@nvidia.com,vkoskiv@gmail.com,
	edumazet@kernel.org,mfo@igalia.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261126-bloat-o-meter-help-v1-1-fb0785c94bbf@igalia.com>
References: <20261126-bloat-o-meter-help-v1-1-fb0785c94bbf@igalia.com>
Subject: [merged mm-nonmm-stable] scripts-bloat-o-meter-describe-output-fields-in-help-text.patch removed from -mm tree
Message-Id: <20261210234405.7BCD31F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: scripts/bloat-o-meter: describe output fields in help text
has been removed from the -mm tree.  Its filename was
     scripts-bloat-o-meter-describe-output-fields-in-help-text.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Mauricio Faria de Oliveira <mfo@igalia.com>
Subject: scripts/bloat-o-meter: describe output fields in help text
Date: Thu, 26 Nov 2026 19:13:00 -0300

First time users of the bloat-o-meter script might not understand what
its output fields mean (add/remove, grow/shrink, up/down, Before/After),
and even occasional users might eventually forget.

Describe the output fields in the help text, so it is quick to find out.

RawTextHelpFormatter is used in order to keep line breaks in place.

Link: https://patch.msgid.link/20261126-bloat-o-meter-help-v1-1-fb0785c94bbf@igalia.com
Signed-off-by: Mauricio Faria de Oliveira <mfo@igalia.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Yury Norov <ynorov@nvidia.com>
Cc: Valtteri Koskivuori <vkoskiv@gmail.com>
Cc: Eric Dumazet <edumazet@kernel.org>

 scripts/bloat-o-meter |   24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

--- a/scripts/bloat-o-meter~scripts-bloat-o-meter-describe-output-fields-in-help-text
+++ a/scripts/bloat-o-meter
@@ -9,10 +9,32 @@
 
 import sys, os, re, argparse
 from signal import signal, SIGPIPE, SIG_DFL
+from argparse import RawTextHelpFormatter
 
 signal(SIGPIPE, SIG_DFL)
 
-parser = argparse.ArgumentParser(description="Simple script used to compare the symbol sizes of 2 object files")
+description = \
+"""
+Simple script used to compare the symbol sizes of 2 object files
+
+fields:
+  add/remove:   number of symbols added in the new file / removed from the old file.
+  grow/shrink:  number of symbols in both files that had a size increase / decrease.
+  up/down:      size of symbols added plus size increase / removed plus size decrease.
+  (change):     difference between up and down sizes.
+
+  Symbol lines: symbol name, old size, new size, and size delta;
+                '-' means symbol added/removed;
+                '0' delta symbols not included.
+
+  Before:       size of all symbols in old file.
+  After:        size of all symbols in new file.
+  chg:          percent change.
+
+  Symbols in both files with the same size are only counted in Before/After/chg.
+"""
+
+parser = argparse.ArgumentParser(description=description, formatter_class=RawTextHelpFormatter)
 group = parser.add_mutually_exclusive_group()
 group.add_argument('-c', help='categorize output based on symbol type', action='store_true')
 group.add_argument('-d', help='Show delta of Data Section', action='store_true')
_

Patches currently in -mm which might be from mfo@igalia.com are

mm-page_owner-document-shell-usage-of-page_owner-filters.patch

