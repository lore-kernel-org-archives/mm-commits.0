Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837006;
	b=bkPesa04UWC+Rc8r/l4OnmpN7wKB81fYsoClgNg0utsJlqTzH4CcV2hrWSUnsAWxG+Zm
	 aNPYejHRAnUPTChaHuKMb1KP1TUrbnMfxOvUxsSTS4CwaVL004nj78OtyXFcupjyO3pY5
	 FVtbZJ0/F7XiSE6W0mLyEow82woVWg2dHnqX6aAZcFyK+oXfK6H5UGB40xSWtROYnVdL9
	 /HlTa9mjiuJySLdhU82437z4reo1ht0R5866sxylOahCnqmR8tCkzapk+Q8B2WOamzSEv
	 t6YzaVsskeocAXwO5Fkmx0yMev+pnA8Q6q8VjKNfQ2U8K7u5b3PRuF9EfdlmxJ1Gk4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837006;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=AfO6NPZpE3I3/LzAvqcBr7U80a+lEhkp1EPNqlIDjHU=;
	b=nevbWi9eTCXScfmqK/MHEE9W4aZyojlOHlVsbOa5g2P2g7fAx6g9Nc1/iRwwf8Uz2Qxj
	 rs2tbHjfk5AlFBt1pusuNG38JhixaV/T/QU5gBhPxl/a5wb4e95NLKkacbuF3PktCX8AH
	 z04XLmcwxNnM1hpoy78MUFCzoKfxM+49ku1O/g7NIlctwMumT60hQvIXvOoIx8Ya7I+xm
	 0mALOqoXjxtJNwBypbN9iUKba7YEfg5gHqoG0b0rpMnq4J7sbSo5vDnAt7nviCksxvIpX
	 t0WTw8Sbh/80aGeuFZCaU5HCupLVFxEl4VJHJypIiXpyaJ24loSYnZBdwbDdoCbGEqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=JFk+3Shg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB71F606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:23:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=JFk+3Shg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5F061F00936;
	Wed,  9 Dec 2026 17:23:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796837005;
	bh=AfO6NPZpE3I3/LzAvqcBr7U80a+lEhkp1EPNqlIDjHU=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=JFk+3ShgE6iQBRb7Ktzcfqw41tpDHY7PkWBLFG/L4ocekxvOrjgi/ObFxn/eYQti2
	 hrHwiVoeHl9of0fPl6qy2FW7Z13cbeSmXfzTwol23yA17VVbmnh+3qYXKJx/ftBwTJ
	 2s4XDBUc9x+5rRf3LkYXdV4f1FGKyB+Oltw7LHlU=
Date: Wed, 09 Dec 2026 09:23:25 -0800
To: mm-commits@vger.kernel.org,joe@perches.com,apw@canonical.com,
	ptosi@google.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261107-checkpatch-asm-complex_macro-v1-1-9a7b3c69fc28@google.com>
References: <20261107-checkpatch-asm-complex_macro-v1-1-9a7b3c69fc28@google.com>
Subject: [merged mm-nonmm-stable] checkpatch-fix-bad-complex_macro-on-asm-volatile.patch removed from -mm tree
Message-Id: <20261209172325.B5F061F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: checkpatch: fix bad COMPLEX_MACRO on asm volatile
has been removed from the -mm tree.  Its filename was
     checkpatch-fix-bad-complex_macro-on-asm-volatile.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Pierre-Clément Tosi <ptosi@google.com>
Subject: checkpatch: fix bad COMPLEX_MACRO on asm volatile
Date: Sat, 07 Nov 2026 15:57:02 +0100

Commit 42e152931deb ("checkpatch: exclude asm volatile from complex macro
check") added a substitution converting "asm volatile" into "asm_volatile"
so that macros expanding to an asm volatile statement would be treated
like a single function call and excluded from the COMPLEX_MACRO error
("Macros with complex values should be enclosed in parentheses").

However, that substitution was placed after the loop that flattens
parenthesized expressions into "1u" (originally "1").  For a macro without
whitespace between "volatile" and "(", such as:

    #define foo(x) asm volatile("..." : : "r" (x))

flattening the parenthesized argument list first turns the statement into
"asm volatile1u".  Because "1u" starts with a word character, the trailing
word boundary (\b) in /\b_*asm_*\s+_*volatile_*\b/ no longer matches after
"volatile", leaving the space between "asm" and "volatile1u" intact and
causing the macro to still fail the single-lvalue check and trigger a
false-positive COMPLEX_MACRO error.

Move the "asm volatile" to "asm_volatile" substitution before the
parenthesis-flattening loop so that "asm volatile(...)" is first rewritten
to "asm_volatile(...)" and then flattened to "asm_volatile1u" as intended.

Link: https://patch.msgid.link/20261107-checkpatch-asm-complex_macro-v1-1-9a7b3c69fc28@google.com
Fixes: 42e152931deb ("checkpatch: exclude asm volatile from complex macro check")
Signed-off-by: Pierre-Clément Tosi <ptosi@google.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Joe Perches <joe@perches.com>
Cc: Andy Whitcroft <apw@canonical.com>

 scripts/checkpatch.pl |    6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

--- a/scripts/checkpatch.pl~checkpatch-fix-bad-complex_macro-on-asm-volatile
+++ a/scripts/checkpatch.pl
@@ -6056,6 +6056,9 @@ sub process {
 			$dstat =~ s/^\s*//s;
 			$dstat =~ s/\s*$//s;
 
+			# Make asm volatile uses seem like a generic function
+			$dstat =~ s/\b_*asm_*\s+_*volatile_*\b/asm_volatile/g;
+
 			# Flatten any parentheses and braces
 			while ($dstat =~ s/\([^\(\)]*\)/1u/ ||
 			       $dstat =~ s/\{[^\{\}]*\}/1u/ ||
@@ -6069,9 +6072,6 @@ sub process {
 			{
 			}
 
-			# Make asm volatile uses seem like a generic function
-			$dstat =~ s/\b_*asm_*\s+_*volatile_*\b/asm_volatile/g;
-
 			my $exceptions = qr{
 				$Declare|
 				# named exceptions
_

Patches currently in -mm which might be from ptosi@google.com are


