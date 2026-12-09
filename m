Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836990;
	b=FhKxHx+8mxvUWBjGrSTAQIYtJYlZUuXCqqP4My+QlHhm94LwCRV8ZI5kb8xPZadW3c1F
	 yU+die50mwCDCSmHRPfGKKL8gp23Uhpb00paZnUBiruVD1vO6MtccxsLI0mgXL7yGUQrj
	 24TD5VbXnXnENi+ilMtjX/muFATesYGilNVAkcmQbZzTz/5z6n8l9WgziQjR928vx2IP0
	 xERfpa/8hsF18LSMAjY8EBlvrtjX3N/9Dy13JGGfgwD4YOkch2l6nw3SjI/kGiGdkx/y/
	 TcBLdTFznHR/cRqE3xR0C5pG5g751VHEC18snM2rn3xKnoHmDFQHbIXAFTHZpZs4hBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836990;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=eBuM+Q1+9sLSBRK2L7YAD7xB4vuoJj6vhcvQYfrDgxU=;
	b=Jt7GzkZlaRLz4KNLSSwGeTwhd16cIyZYb8X8GU7a1QlgjuY14h+ATAyZiI0d6j8yC7Ki
	 7ExxCtJQb3JeqaBLnWbIJ/bTvr+d8rAALLDRkbpN89pJRlJ98VxXeaImJ/YrdneppqV04
	 uqBXZGxGISSdpu88DSL4KfTOetzcovjoU84Q/dCOlXnTqRzmwllqiwxBkblE8UBNoeSxH
	 3ia9FFA0ATGTj/3uxGgAbcsmuyqChOkfa4gZWdMkwPjJiwnFM7YGWG8R+F5b3ic1/9EA1
	 ByMvx8dTTzYI5h/3eJeoLqq9rsGraIPW5XPqMtYSBE54Hh0chmkeEVnqb5/j/qeyBaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=y+zVzmdN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F15F606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:23:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=y+zVzmdN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A9FD1F0092B;
	Wed,  9 Dec 2026 17:23:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796836990;
	bh=eBuM+Q1+9sLSBRK2L7YAD7xB4vuoJj6vhcvQYfrDgxU=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=y+zVzmdNzfAtd9msUKJ1ni8rIzRk4SuY0/EvJtpdm7NxUkcXu3rmd+qmYp+215Xbt
	 8tpE5RR+YB6WU5/2wdowMmW7BCE1P2Zb4KaBubSDkrJQjz4XUta2cyPLj1f5qJkn7Q
	 hLkdunlKdJIHULptGmU+oH2ji8psWmsRuhVQXZWk=
Date: Wed, 09 Dec 2026 09:23:09 -0800
To: mm-commits@vger.kernel.org,sashal@kernel.org,hamdy.aea@protonmail.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261103164203.129660-1-info@daylightlinux.ch>
References: <20261103164203.129660-1-info@daylightlinux.ch>
Subject: [merged mm-nonmm-stable] scripts-decode_stacktrace-preserve-input-while-reading-lines.patch removed from -mm tree
Message-Id: <20261209172310.2A9FD1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: scripts: decode_stacktrace: preserve input while reading lines
has been removed from the -mm tree.  Its filename was
     scripts-decode_stacktrace-preserve-input-while-reading-lines.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Hamdy Abou El Anein <hamdy.aea@protonmail.com>
Subject: scripts: decode_stacktrace: preserve input while reading lines
Date: Tue, 03 Nov 2026 17:42:03 +0100

Plain read strips leading and trailing whitespace and interprets
backslashes before the decoder sees a line.  It also drops a final line
without a newline.  This loses log text and defeats the alignment
preservation in handle_line().

Read with an empty IFS and -r, and process a nonempty final fragment.

Tested passthrough text with indentation, backslashes and trailing spaces,
plus a real debug-enabled object and stack entries terminated by LF, CRLF
or EOF.  All three stack entries decode with their original indentation.

AI assistance: ChatGPT/Codex identified the issue and prepared the
change, commit message and executable regression tests.

Link: https://patch.msgid.link/20261103164203.129660-1-info@daylightlinux.ch
Fixes: dbd1abb20971 ("decode_stacktrace: make stack dump output useful again")
Signed-off-by: Hamdy Abou El Anein <hamdy.aea@protonmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Sasha Levin <sashal@kernel.org>

 scripts/decode_stacktrace.sh |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/scripts/decode_stacktrace.sh~scripts-decode_stacktrace-preserve-input-while-reading-lines
+++ a/scripts/decode_stacktrace.sh
@@ -346,7 +346,7 @@ handle_line() {
 	echo "${spaces[$last]}${symbol}${module:+ ${module}}${info_str:+ ${info_str}}"
 }
 
-while read line; do
+while IFS= read -r line || [[ -n $line ]]; do
 	# Strip unexpected carriage return at end of line
 	line=${line%$'\r'}
 
_

Patches currently in -mm which might be from hamdy.aea@protonmail.com are


