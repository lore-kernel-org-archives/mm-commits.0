Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946300;
	b=udn2lsENa7JS24pTxHUXhLbT+EUOB96y7aMYEeKScSrhQ9eQdT/osOZhm1yV1PXoMugZ
	 ayukEYr1ge15mKN+eVMIh+usX5hsc/2Lngzpg80r5Nij1ozdDzxIvpYGk0i3rel2d+Q4y
	 x45bv5JHjlhx7slY3ebT/6D44N9cOiGx/bYaczSFDCBYSOtrKpMUwDpbIOOYM0BwV11aZ
	 T9cO/SeM5wHlGePtYLHoBGjX3GN80kqhIucR/ocEZJidSu3cULqHC73w2V8P0AGLPpxjf
	 B3/gGkbjo58rkU14zS0EM+dy7xuQx/HT6VdLx5kt6Dk5713N1PQn6Y7P91PnKxdyBlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946300;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=1y5S2jFvZQJQ+fciPZ8BSJSsDU03GlwOXhAPZiViHgk=;
	b=Y7YlJgJE4RqrYRO8P8qPoSPAhIEix0gal9BrRZer3fpE0nvFEevNtDARnZqt9FKoy/TV
	 0EqC7+0jC4CTSvtdEMCvkNaFCfP0fY9zMf1P9qE6u84iTaVOrq/KDYf1s9ZgoZ9cEj2H4
	 OkNYX3iqRfi8qofLUAWYRKEAweP8M4C3aETc4WkOjuFnvWdWRZo9Q+XLsNYmytslXIdSJ
	 Ozqc9IFzT7x381wQPO6yQmYp0PKLCE1LD7wXQ6nXqnD6lTYmH96HPW1dcG6EkM1rkWFPG
	 LLUM/f41+BNxriyIQcpBpcpB516cG6kHVvRrMtk0fULCZh4vEDYLKNBIHtDYKc2N+Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=D2FCYXlR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0F1F606A31D;
	Thu, 10 Dec 2026 23:44:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=D2FCYXlR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA7AA1F00936;
	Thu, 10 Dec 2026 23:44:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946299;
	bh=1y5S2jFvZQJQ+fciPZ8BSJSsDU03GlwOXhAPZiViHgk=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=D2FCYXlR+dHBtdQilyfDW3ZXmXSksyqd7auMyh0DRE7HcLj4HcG2ueqJNXYz8NK+r
	 aQ4FlNGavWQIPFWvNJarhBqLHEzFt3SXH2D5UJhcf0rGXViH7cNrLSyftuGSzeaZWC
	 MoAEYKzPbg6HzQdXSuKnoRqMbtXQJ+qMGH460f34=
Date: Thu, 10 Dec 2026 15:44:59 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,sashal@kernel.org,
	joe@perches.com,pavee.zheng@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261208-patch-get-maintainer-json-utf8-v1-1-5911b1310956@gmail.com>
References: <20261208-patch-get-maintainer-json-utf8-v1-1-5911b1310956@gmail.com>
Subject: [merged mm-nonmm-stable] get_maintainer-avoid-double-encoding-utf-8-in-json-output.patch removed from -mm tree
Message-Id: <20261210234459.BA7AA1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: get_maintainer: avoid double-encoding UTF-8 in --json output
has been removed from the -mm tree.  Its filename was
     get_maintainer-avoid-double-encoding-utf-8-in-json-output.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Pavee Zheng <pavee.zheng@gmail.com>
Subject: get_maintainer: avoid double-encoding UTF-8 in --json output
Date: Tue, 08 Dec 2026 16:42:06 +0800

scripts/get_maintainer.pl enables the :encoding(UTF-8) PerlIO layer on
STDOUT via "use open qw(:std :encoding(UTF-8));".  When --json is used,
JSON::PP->new->canonical->utf8 encodes Perl character strings into raw
UTF-8 byte sequences, and print() then encodes those bytes as UTF-8 a
second time.

As a result, non-ASCII names from MAINTAINERS and git history are
corrupted into mojibake in --json output; for example, the U+00DF ("ß")
in "Thomas Weißschuh" is encoded as U+00C3 U+009F (0xc3 0x83 0xc2 0x9f).

Drop ->utf8 from the JSON::PP encoder so encode() returns a Perl character
string and STDOUT performs UTF-8 encoding once.

Link: https://patch.msgid.link/20261208-patch-get-maintainer-json-utf8-v1-1-5911b1310956@gmail.com
Fixes: 09d8b39563e8 ("get_maintainer: add --json output mode")
Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Joe Perches <joe@perches.com>
Cc: Sasha Levin <sashal@kernel.org>
Cc: <stable@vger.kernel.org>

 scripts/get_maintainer.pl |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/scripts/get_maintainer.pl~get_maintainer-avoid-double-encoding-utf-8-in-json-output
+++ a/scripts/get_maintainer.pl
@@ -685,7 +685,7 @@ if ($json) {
     $result{web} = \@web if ($web);
     $result{bug} = \@bug if ($bug);
 
-    my $json_encoder = JSON::PP->new->canonical->utf8;
+    my $json_encoder = JSON::PP->new->canonical;
     print($json_encoder->encode(\%result) . "\n");
 } else {
     output(@maintainers) if (@maintainers);
_

Patches currently in -mm which might be from pavee.zheng@gmail.com are


