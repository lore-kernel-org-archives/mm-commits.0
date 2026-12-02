Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796237258;
	b=ny2A2o/lAoa17sgQuEz+fIXrmSdmr7ElSI0ivEsiBVLYCgBOQXJ+/Od+KDIIW6AutICL
	 mr7+FYIGNBYs+gJuuHW26s7KAhRUFeq1ri2u4z4wygNQfWlT2p3g0Jei6cLa/sc4tLbKV
	 A0XyUXwH8VghPgBUX/tl/kbAf4PdP6ZtyY3KQPuBOzUmIwvylYRdH3514By6rz7lAmvPP
	 oJcBvi0y5BJu9VmxlA5VxfcFPKyrKIpOiLvWMUWmvRae7HWzu01ZdI5Yi3YYFQgYkMTzN
	 cfTDBOORtUS5VCUmRPDttbqJl1tzUBUJykX00DN4vIduN1O4s/8O1lfAWt3M8l4OlFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796237258;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=uqTjgn/OS2exMU+nZbZlK+gOhoddYpxfO8oIE25twqQ=;
	b=iTke3SXZ0MYKk9v7qYs7/EjVyGLyJNsRZHMup8drcE0eXkvlJRrs1EURc/kwUpSHoBtR
	 NrPeYhIyr7FhlCYlbcmQiiqFiZPODP3QzpyuKI5mpO9+mA34gm3OUza8Tg5xjgcJhOGuS
	 pnG9cpO/29wjo26SaImgDfzvRZIbJdiIACjuym78ClUCY0WOYOhoVE8QO9ZFXQWGMWkH0
	 Fckw8DpGiTsN6gnaWi9kU3R4MEMBlCQwoLMztoyErUzzErR1QxCY2O7pxEjIpxu3sKWGd
	 sqGLXR7HzYb6HUZ0oji9tHuCXCsRaw0GsJ8G2rdoGo9Gphx2E7lDspJzvvAjV5X7y5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ADlXRw2P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DB72606A693
	for <mm-commits@vger.kernel.org>; Wed,  2 Dec 2026 18:47:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ADlXRw2P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02CC01F000C1;
	Wed,  2 Dec 2026 18:47:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796237258;
	bh=uqTjgn/OS2exMU+nZbZlK+gOhoddYpxfO8oIE25twqQ=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=ADlXRw2PFLs/iW5mCGH0H1vrDr+HwwfYSbdkhCB8xf6goo1z2Xr7ZeH4b49A3ELiC
	 A7BX1faOqSJFORf1svaCYpiyUrIGkTnqLxQ2urppz1sPG3J1xpUihWOvZiPRx1pXm7
	 /wwj6K2uwDKujiiMTGP5F5BEw0LIDLi3GA3o/Ydo=
Date: Wed, 02 Dec 2026 10:47:37 -0800
To: mm-commits@vger.kernel.org,joe@perches.com,apw@canonical.com,
	elsk@google.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261118193921.683813-1-elsk@google.com>
References: <20261118193921.683813-1-elsk@google.com>
Subject: + checkpatch-externalize-function-like-type-macros.patch added to mm-nonmm-unstable branch
Message-Id: <20261202184738.02CC01F000C1@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: checkpatch: externalize function-like type macros
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     checkpatch-externalize-function-like-type-macros.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/checkpatch-externalize-function-like-type-macros.patch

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
From: HONG Yifan <elsk@google.com>
Subject: checkpatch: externalize function-like type macros
Date: Wed, 18 Nov 2026 19:39:19 +0000

tools/testing/selftests/kselftest_harness.h defines FIXTURE_DATA() and
FIXTURE_VARIANT() to expand to struct type specifiers ("struct
_test_data_##datatype_name" and "struct _fixture_variant_##fixture_name").

Because checkpatch.pl does not recognize these function-like macros in
$NonptrType or $NonptrTypeWithAttr, annotate_values() parses them as
function calls and tags a following '*' as a binary multiplication
operator instead of a pointer declarator.  This triggers false-positive
errors across kselftests whenever helper functions take pointers to
fixture data or variants (over 150 sites in tools/testing/selftests/), for
example on commit d2b82fa39fda ("selftests/mm: add a GUP selftest"):

  ERROR:SPACING: need consistent spacing around '*' (ctx:WxV)
  #319: FILE: tools/testing/selftests/mm/gup.c:191:
  +		FIXTURE_DATA(gup_test) *self,

Following scripts/const_structs.checkpatch in commit bf1fa1dae68e
("checkpatch: externalize the structs that should be const"), read
additional function-like type macro names from a new companion file
scripts/type_macros.checkpatch into $type_macros (named to mirror
$const_structs/$conststructsfile and initialized with the built-in typeof
and __typeof__ keywords) and use $type_macros in $NonptrType and
$NonptrTypeWithAttr.

Seed scripts/type_macros.checkpatch with FIXTURE_DATA and FIXTURE_VARIANT,
and list scripts/*.checkpatch under CHECKPATCH in MAINTAINERS.  Valid
pointer declarations and casts no longer emit false SPACING errors, while
malformed pointer placement (such as "FIXTURE_DATA(foo)* p" or
"(FIXTURE_DATA(foo)*)p") is flagged by POINTER_LOCATION.  Keep typeof and
__typeof__ built-in as C/GCC language operators so $type_macros is never
empty and typeof() keeps working when scripts/type_macros.checkpatch is
missing or empty.

Link: https://patch.msgid.link/20261118193921.683813-1-elsk@google.com
Signed-off-by: HONG Yifan <elsk@google.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Joe Perches <joe@perches.com>
Cc: Andy Whitcroft <apw@canonical.com>

 MAINTAINERS                    |    1 +
 scripts/checkpatch.pl          |    9 +++++++--
 scripts/type_macros.checkpatch |    6 ++++++
 3 files changed, 14 insertions(+), 2 deletions(-)

--- a/MAINTAINERS~checkpatch-externalize-function-like-type-macros
+++ a/MAINTAINERS
@@ -6265,6 +6265,7 @@ CHECKPATCH
 M:	Andy Whitcroft <apw@canonical.com>
 M:	Joe Perches <joe@perches.com>
 S:	Maintained
+F:	scripts/*.checkpatch
 F:	scripts/checkpatch.pl
 
 CHECKPATCH DOCUMENTATION
--- a/scripts/checkpatch.pl~checkpatch-externalize-function-like-type-macros
+++ a/scripts/checkpatch.pl
@@ -71,6 +71,7 @@ my $codespell = 0;
 my $codespellfile = "/usr/share/codespell/dictionary.txt";
 my $user_codespellfile = "";
 my $conststructsfile = "$D/const_structs.checkpatch";
+my $typemacrosfile = "$D/type_macros.checkpatch";
 my $docsfile = "$D/../Documentation/dev-tools/checkpatch.rst";
 my $typedefsfile;
 my $color = "auto";
@@ -1053,6 +1054,10 @@ if (defined($typedefsfile)) {
 	$typeTypedefs .= '|' . $typeOtherTypedefs if (defined $typeOtherTypedefs);
 }
 
+my $type_macros = "typeof|__typeof__";
+read_words(\$type_macros, $typemacrosfile)
+    or warn "No additional type macros will be considered - file '$typemacrosfile': $!\n";
+
 sub build_types {
 	my $mods = "(?x:  \n" . join("|\n  ", (@modifierList, @modifierListFile)) . "\n)";
 	my $all = "(?x:  \n" . join("|\n  ", (@typeList, @typeListFile)) . "\n)";
@@ -1066,7 +1071,7 @@ sub build_types {
 	$NonptrType	= qr{
 			(?:$Modifier\s+|const\s+)*
 			(?:
-				(?:typeof|__typeof__)\s*\([^\)]*\)|
+				(?:$type_macros)\s*\([^\)]*\)|
 				(?:$typeTypedefs\b)|
 				(?:${all}\b)
 			)
@@ -1082,7 +1087,7 @@ sub build_types {
 	$NonptrTypeWithAttr	= qr{
 			(?:$Modifier\s+|const\s+)*
 			(?:
-				(?:typeof|__typeof__)\s*\([^\)]*\)|
+				(?:$type_macros)\s*\([^\)]*\)|
 				(?:$typeTypedefs\b)|
 				(?:${allWithAttr}\b)
 			)
diff --git a/scripts/type_macros.checkpatch a/scripts/type_macros.checkpatch
new file mode 100644
--- /dev/null
+++ a/scripts/type_macros.checkpatch
@@ -0,0 +1,6 @@
+# SPDX-License-Identifier: GPL-2.0
+#
+# Function-like macros that expand to type specifiers (for example,
+# struct types) and take parenthesized arguments.
+FIXTURE_DATA
+FIXTURE_VARIANT
_

Patches currently in -mm which might be from elsk@google.com are

checkpatch-externalize-function-like-type-macros.patch

