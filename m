Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836974;
	b=BIevawSzxB2Owq4iDbW1BwEG3YncnFIZwT9mGzDM4tnfq31MWv/ovaET0u9iUjYmUCk+
	 fZ7vlYTA4SL1PfJ8Xuv0M3l4KysGbPpXqUirVdhUz2tjutpPf83zCBwRT/Rw2NCD0eInF
	 sL81mEQRtMdxdSrSltNnTqQsSECBlEsUfLIoC5CLkQEYCPbnCx9LplrgZp8+zh26SbT0x
	 6Ly37CDaKL7JSKgtkzDKhNlcvzrt+yZzfsFzTQ8s8bAwcBKNcVtoiNotu9Sge629EIVbY
	 c79meOz7XXQwuf5XPCTc6MZ+gBeSvLHOp2SJ5tytnq/RHmeJXUMdH4nokv3OXNk69IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836974;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=0Rfp0N4Jw0YOZW83lvttLmxnE7yAP4iCu+HxNVzjpEM=;
	b=qiAfzrbF8HwOGk6yfqwWc6d77Jug5Odk52UFryt+lxkAD1BuSr73vWHoWo8TPI7WjdCJ
	 maUrXkvMT2BEjjYmJTGDXZ2pFfNJytR8Hbmg6Za9yBOAxFaflSw3gjwWTtslniOvatHr6
	 hvaWdoUuBp6GOuUZkmcXeoxjSwIw8Pz99nWg5j7oOgC3E/+UPEWZ3g1GcsptulCQawkb0
	 5wNUnDUCLv2ojbZ1Ml0DIRRNaGd4t8KC8kNiln66fpRkBWSuuuVRC0rw8dAiCYEj3WglR
	 z4lYXkk1wa9xGP5J/5vbgiy6FHA20hnEOitvcfquREvTaGT0olLRhIPYN7lBRqzopUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=NiaJShqD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBA38606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:22:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=NiaJShqD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A23991F00A07;
	Wed,  9 Dec 2026 17:22:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796836974;
	bh=0Rfp0N4Jw0YOZW83lvttLmxnE7yAP4iCu+HxNVzjpEM=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=NiaJShqDbzWBXZVgZwL8UQNvHZ+N5pqW5y8J5mrrUm3HmhJEWEmdwGSm67wYnnWlB
	 TtuzlNdY4tWGRtj3DOQQYdWDX+oWWeNHaI+/F+0tjVFbmMw3bBWQbBHXOm9KtqXhji
	 ac4PVp1FOl8cUhVOgGUJlwZLMTjmVeqWrm/UttDM=
Date: Wed, 09 Dec 2026 09:22:54 -0800
To: mm-commits@vger.kernel.org,bp@alien8.de,joe@perches.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <9d9626b16393901994012fa59824a63e96acd6ab.camel@perches.com>
References: <9d9626b16393901994012fa59824a63e96acd6ab.camel@perches.com>
Subject: [merged mm-nonmm-stable] get_maintainerpl-fix-inexact-file-pattern-matching.patch removed from -mm tree
Message-Id: <20261209172254.A23991F00A07@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: get_maintainer.pl: fix inexact file pattern matching
has been removed from the -mm tree.  Its filename was
     get_maintainerpl-fix-inexact-file-pattern-matching.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Joe Perches <joe@perches.com>
Subject: get_maintainer.pl: fix inexact file pattern matching
Date: Sun, 01 Nov 2026 10:36:27 -0800

The intent of file pattern matches is to exactly specify a file pattern
with or without wildcard **, *, or ?  expansion.

The pattern match code failed to include a trailing $ to match the end of
the pattern.

A pattern like:

F:	include/drm/drm

would match files like include/drm/drm_<foo>

Fix it and the self-test code too.

Link: https://patch.msgid.link/9d9626b16393901994012fa59824a63e96acd6ab.camel@perches.com
Signed-off-by: Joe Perches <joe@perches.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Borislav Petkov <bp@alien8.de>

 scripts/get_maintainer.pl |    6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

--- a/scripts/get_maintainer.pl~get_maintainerpl-fix-inexact-file-pattern-matching
+++ a/scripts/get_maintainer.pl
@@ -768,6 +768,10 @@ sub self_test {
 	    if ((-d $value)) {
 		$value =~ s@([^/])$@$1/@;
 	    }
+	    if (substr($value, -1) ne "/") {
+		$value .= '$';
+	    }
+
 	    if (!grep(m@^$value@, @lsfiles)) {
 		print("$x->{file}:$x->{linenr}: warning: no file matches\t$x->{line}\n");
 	    }
@@ -1071,7 +1075,7 @@ sub file_match_pattern {
 	    return 1;
 	}
     } else {
-	if ($file =~ m@^$pattern@) {
+	if ($file =~ m@^$pattern$@) {
 	    my $s1 = ($file =~ tr@/@@);
 	    my $s2 = ($pattern =~ tr@/@@);
 	    if ($s1 == $s2 || $pattern =~ /\(\?:/) {
_

Patches currently in -mm which might be from joe@perches.com are


