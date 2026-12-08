Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760246;
	b=P2NLja8jARijhFjpy7hd1HDI06OcJQJWhAI3pveckwIH5bsdmQoHJLmwiNBDKPXZHlSF
	 115QoaGCaBqpb4ybpVT5+KZDNmkRSg1OOZelV8PkSsDzvFkGK1JlpzfXpUOTWEBD8FH0Q
	 ruOztE2G97PJjJbp5/2AcbylU5nFWrmaDRfWkQSzZrn6YjHEVrbX4GaToxSZuy89PKuvB
	 pBS0uHEV2gm1CLXAmu1JowqifJFBWpOg60AKIJOgtTQjDlPEyi2dHgVbI1sHRbeJARM83
	 hJKSrJ/2OnKWjPSjmDZjxWuBCl1KFngj1GABXvEMLxfCEyVsMd/fb1On3MB2wGByjYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760246;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=4zSEPRdsgwjXKinfZYC6vI0wOFAUh2nWXQQO2UbHLQE=;
	b=in1RMSCXaLV99g1oMOkqgHCCLCpsE0bC6fmVifY7fQAziC0HSQZ7dw2ihO3gb+OOET5v
	 w9Eg/KZpElQSNB6qzHKn+MVnfh/k+mXj7pOfsw12Qy6J/qjqa6LoX+5iMx+EVIzPA7zSO
	 rIW6HzsbU3WaRIZDdS9wqsyFG04Fnn1GZlupslXCHhZZXobHyylUr/zmmAr5uPcXy35LK
	 tx+LruemevSUNWGPHVBaYZFqGmMKIxSaQRyMFhidEeildBbddhDSvTmFMq3bJudpVzwAk
	 pghzEN236DQuYQ5auYf0cjjnTdZevrz0hi3tWm5fQsl5EnmlB1OB/00R8/NK1zA7lBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="1SYFoCc/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FB48606A31D;
	Tue,  8 Dec 2026 20:04:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=1SYFoCc/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 532BF1F00936;
	Tue,  8 Dec 2026 20:04:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796760245;
	bh=4zSEPRdsgwjXKinfZYC6vI0wOFAUh2nWXQQO2UbHLQE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=1SYFoCc/19KYZphWbZ4MDDr6kTJJTM+yqBBEzA8qs4p/KY8t7OvtsnMlwx7ORQxJX
	 SzLBq20kT7/XrUbY64eeBOnI7G4EiXqpPTsQgBkaPcy+JIOdfoejViweNig0hENkeE
	 icSYwbz6XOLFFsoOxEvE9JgFPzwh87qzg5hXlseI=
Date: Tue, 08 Dec 2026 12:04:04 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,sashal@kernel.org,
	joe@perches.com,pavee.zheng@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261208-patch-get-maintainer-json-utf8-v1-1-5911b1310956@gmail.com>
References: <20261208-patch-get-maintainer-json-utf8-v1-1-5911b1310956@gmail.com>
Subject: + get_maintainer-avoid-double-encoding-utf-8-in-json-output.patch added to mm-nonmm-unstable branch
Message-Id: <20261208200405.532BF1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: get_maintainer: avoid double-encoding UTF-8 in --json output
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     get_maintainer-avoid-double-encoding-utf-8-in-json-output.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/get_maintainer-avoid-double-encoding-utf-8-in-json-output.patch

This patch will later appear in the mm-nonmm-unstable branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

Before you just go and hit "reply", please:
   a) Consider who else should be cc'ed
   b) Prefer to cc a suitable mailing list as well
   c) Ideally: find the original patch on the mailing list and do a
      reply-to-all to that, adding suitable additional cc's

*** Remember to use Documentation/process/submit-checklist.rst when testing your code ***

The -mm tree is included into linux-next via various
branches at git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm
and is updated there most days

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

get_maintainer-avoid-double-encoding-utf-8-in-json-output.patch

