Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794943;
	b=M3ZKhtngxmdk3HtxmXQVcRBh7mGLGJGVWrLeBNmCMHtW8Yy0bvS6f0ZJNY0XtQJNd888
	 NjrXVlAqkoDlDcPsAyCcVQTaKlVglUvRy2+ZQXiCXnPlN72EeJKQ+OVoTsPEPRJvKTfHO
	 G6ibDui+OnYQM+Dd8iKfjuA4jk2yJPayCFbeygKbeyMgttZwo/sxWc4VH6QtXlorWHKJF
	 lrhFQZuV5YT65U3WmFV3zik64TgUJDkhTVqPtA9caoGt/GUD7iGK9yAdl9oShwMIEPNBy
	 qg1qn7LMHnk1MQy2ei8jV88Z8Kx8FLdG6on2jFdypcUIO8DWjU3+/2VC7tNDv0jS8Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794943;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=TUjits2dfb1XnDKOHQBQkwOZPXxfy838t52khknaGYY=;
	b=pBfMgBLYxF2AjOgx+TKvkLli0YPTiv0HS4LmF17CTOXvjL5DYfhs9wVsy9GfsBN1phjk
	 sVLrSoXYncq4vshRylAcnu9vaQss36juXM1PjB+DE4LqGqeMMoFDGdessRIjriR1htHEY
	 vyMeB8EFXY9NQL4pdvWOWgx9JQsf+0dFN9AcJp7xmrBJ2dQOlwAoZwn06jo69N6tbUjJB
	 5XJSrY26MtUuP+6b01jaZuQvBhnCf03rGu5tSlhMn1H7DrOmH6ohx3LAkSMnY9Unlxd4z
	 JbCOeFLYKe2G71FKEEe0QZ3zRge5DRc4mvQgTejRx599hm5Pa3frzuGVqDVFUkFUrDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=T+MjgvpL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A84FA606A32D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:42:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=T+MjgvpL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 725A11F0092B;
	Wed,  9 Dec 2026 05:42:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796794943;
	bh=TUjits2dfb1XnDKOHQBQkwOZPXxfy838t52khknaGYY=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=T+MjgvpLKU+u67OHNBjMqAtYU/zFMUaeIWqL2XRz4yp4rr9nJJg2OOdFMvk5aDfXv
	 z/76Y7icDLkZSwjlbkqwYhs/KOGvgb1uIq8JjyHs4fH7NSn5EYWu4eXYLg7ryWIh42
	 HwMRz5LlURV3z3vC6h2Vh6Bk4SaAP0DeCVkjlTEc=
Date: Tue, 08 Dec 2026 21:42:23 -0800
To: mm-commits@vger.kernel.org,shuah@kernel.org,osalvador@suse.de,
	david@kernel.org,chihsheng@google.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261022052245.1138709-2-chihsheng@google.com>
References: <20261022052245.1138709-2-chihsheng@google.com>
Subject: [merged mm-stable] selftests-memory-hotplug-use-id-u-instead-of-uid-for-root-check.patch removed from -mm tree
Message-Id: <20261209054223.725A11F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/memory-hotplug: use $(id -u) instead of $UID for root check
has been removed from the -mm tree.  Its filename was
     selftests-memory-hotplug-use-id-u-instead-of-uid-for-root-check.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Darren Chang <chihsheng@google.com>
Subject: selftests/memory-hotplug: use $(id -u) instead of $UID for root check
Date: Thu, 22 Oct 2026 05:22:45 +0000

$UID is a bash-specific variable and is not defined in other shells such
as Android's /system/bin/sh (mksh) or POSIX sh. When running this test
on environments without bash (e.g. Android), $UID is unset and
'[ $UID != 0 ]' expands to '[ != 0 ]', causing a syntax error.

Replace $UID with "$(id -u)" so the root privilege check works across
different shells.

Link: https://patch.msgid.link/20261022052245.1138709-2-chihsheng@google.com
Signed-off-by: Darren Chang <chihsheng@google.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Oscar Salvador <osalvador@suse.de>

 tools/testing/selftests/memory-hotplug/mem-on-off-test.sh |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/tools/testing/selftests/memory-hotplug/mem-on-off-test.sh~selftests-memory-hotplug-use-id-u-instead-of-uid-for-root-check
+++ a/tools/testing/selftests/memory-hotplug/mem-on-off-test.sh
@@ -10,7 +10,7 @@ prerequisite()
 {
 	msg="skip all tests:"
 
-	if [ $UID != 0 ]; then
+	if [ "$(id -u)" -ne 0 ]; then
 		echo $msg must be run as root >&2
 		exit $ksft_skip
 	fi
_

Patches currently in -mm which might be from chihsheng@google.com are


