Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794916;
	b=10TBcCFoa1qmTayCVn855g62aFzLO7YtLIUWAHMowefI+nQmhLD9AM117Fi38APHbaD4
	 I+K95OvHZTE1FrzfthL1UQEi2ybwvpbDEzNpoSlCdXj28ebgj90+s3xG/RPxJhBSJ9eau
	 4kTo55NgTcye/BSdeJoJ1XSyh68BdlK1Ho+vc+9BRVuBgKLxYaSS6Lezhr6hGckheuIHe
	 v+KnqOgak4BOnRifWak5KgaHo9Y5HSIGbYvk5LhGjO7vczjbXGfbKQnkxYsq3/8u4DpsA
	 86eRib7W/WpqwrzhN4Yr4fBdoCrrI83YLn6NPlFV1sM+F1ZPGcIzld3NY3/FXFPPBEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794916;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=J+1arxNQE1Dm1hKUXWmeJsCsw3oI56e0sFwd1GKxXcg=;
	b=rWi/vI2Tyr2r0T2T7ioDNKnBOBEuQiABZviCR4NgMHsNHGpsK3gozJN4uNw3axLN8tXk
	 99oCfDBGwzicm/psrCIsWkQ2PhpNPeBCC3Di5AJh/N/jHcSiP3raZDojVxbv3y6QCr24Y
	 uw8V59CS2IqwIYsbBPAWcyjo9qCm3p8rrtts/Ng9KxEwpeK1qpWvCLpeDNc4jINCL2+sC
	 IPi12Oms9QvfvWnBaplevlIl3j43gAdgpcTBemluYBqR2iUSoOfBOQYhpTvqAbIraFG4i
	 JJdI/1bg5BJPOGqKeVjGFByvy44ZUQ2mDxpRasPEiLMeRCVwPW5z6XhO1tuKY9O53GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=SnZe2ydf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70C35606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:41:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=SnZe2ydf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1258B1F0092B;
	Wed,  9 Dec 2026 05:41:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796794916;
	bh=J+1arxNQE1Dm1hKUXWmeJsCsw3oI56e0sFwd1GKxXcg=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=SnZe2ydf/kzezprmRBQwuByVm+w+DZ3vGlPDvlEVnAAuTs1RPtk6CirQoYdMk4WJe
	 0puphIQwt92i0y2UL89vQip9Wk3nlUpeK/L0rZmfDSvA9vLzAF2Oo4FhVFUh76N0fR
	 SCsC/B5xqdPdAbk1wHZCSsZmuQH3GDNyuaNm+ZDo=
Date: Tue, 08 Dec 2026 21:41:55 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,vbabka@kernel.org,
	surenb@google.com,shuah@kernel.org,rppt@kernel.org,mhocko@suse.com,
	ljs@kernel.org,liam@infradead.org,david@kernel.org,azpijr@gmail.com,
	odys.yuan@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261029-bug-selftests-mm-run-vmtests-xfs-modprobe-v3-1-16ad772850ee@gmail.com>
References: <20261029-bug-selftests-mm-run-vmtests-xfs-modprobe-v3-1-16ad772850ee@gmail.com>
Subject: [merged mm-stable] selftests-mm-track-the-modules-run_vmtestssh-loads.patch removed from -mm tree
Message-Id: <20261209054156.1258B1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/mm: track the modules run_vmtests.sh loads
has been removed from the -mm tree.  Its filename was
     selftests-mm-track-the-modules-run_vmtestssh-loads.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Qiliang Yuan <odys.yuan@gmail.com>
Subject: selftests/mm: track the modules run_vmtests.sh loads
Date: Thu, 29 Oct 2026 02:24:35 -0400

Patch series "selftests/mm: run the XFS-backed THP tests when xfs is a
module", v3.

run_vmtests.sh only creates the XFS that "khugepaged all:file" and the
pagecache folio split cases of split_huge_page_test need when xfs is
already registered, so with xfs built as a module and not loaded yet
those tests are all skipped.

Patch 1 adds load_module(), which records the modules the script loads
and unloads them again before it exits, and moves hwpoison_inject over
to it. Patch 2 loads xfs through it.


This patch (of 2):

run_vmtests.sh loads hwpoison_inject for the memory-failure test when it
is not there yet, remembers that in a variable local to run_test() and
unloads the module right after the test.

The thp tests need xfs loaded in the same way, and repeating the load,
the bookkeeping and the unload for every module that some test needs
does not scale.

Add load_module(), which loads a module unless it is already present
and records it, and unload every recorded module, in reverse order,
before the script exits. Use it for hwpoison_inject.

Link: https://lore.kernel.org/20261029-bug-selftests-mm-run-vmtests-xfs-modprobe-v3-0-16ad772850ee@gmail.com
Link: https://patch.msgid.link/20261029-bug-selftests-mm-run-vmtests-xfs-modprobe-v3-1-16ad772850ee@gmail.com
Signed-off-by: Qiliang Yuan <odys.yuan@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Tested-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Acked-by: Zi Yan <ziy@nvidia.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Shuah Khan <shuah@kernel.org>

 tools/testing/selftests/mm/run_vmtests.sh |   31 ++++++++++++++------
 1 file changed, 23 insertions(+), 8 deletions(-)

--- a/tools/testing/selftests/mm/run_vmtests.sh~selftests-mm-track-the-modules-run_vmtestssh-loads
+++ a/tools/testing/selftests/mm/run_vmtests.sh
@@ -171,11 +171,30 @@ pretty_name() {
 	echo "$*" | sed -e 's/^\(bash \)\?\.\///'
 }
 
+# Modules this script loaded, unloaded again before it exits
+LOADED_MODULES=()
+
+# Usage: load_module [module]
+load_module() {
+	if [ -d "/sys/module/$1" ]; then
+		return 0
+	fi
+	modprobe -q "$1" || return 1
+	LOADED_MODULES+=("$1")
+}
+
+unload_modules() {
+	local i
+
+	for (( i = ${#LOADED_MODULES[@]} - 1; i >= 0; i-- )); do
+		modprobe -r -q "${LOADED_MODULES[i]}"
+	done
+}
+
 # Usage: run_test [test binary] [arbitrary test arguments...]
 run_test() {
 	if test_selected ${CATEGORY}; then
 		local skip=0
-		local LOADED_HWPOISON_INJECT_MOD=0
 
 		# On memory constrainted systems some tests can fail to allocate hugepages.
 		# perform some cleanup before the test for a higher success rate.
@@ -201,8 +220,7 @@ run_test() {
 						| tap_prefix
 					skip=1
 				else
-					modprobe hwpoison_inject > /dev/null 2>&1
-					LOADED_HWPOISON_INJECT_MOD=1
+					load_module hwpoison_inject
 					if [ ! -d "$HWPOISON_DIR" ]; then
 						echo "hwpoison debugfs interface not present" \
 							| tap_prefix
@@ -225,11 +243,6 @@ run_test() {
 			local ret=${PIPESTATUS[0]}
 		fi
 
-		# Unload hwpoison_inject if we loaded it
-		if [ "${LOADED_HWPOISON_INJECT_MOD}" = "1" ]; then
-			modprobe -r hwpoison_inject > /dev/null 2>&1
-		fi
-
 		count_total=$(( count_total + 1 ))
 		if [ $ret -eq 0 ]; then
 			count_pass=$(( count_pass + 1 ))
@@ -453,4 +466,6 @@ CATEGORY="memory-failure" run_test ./mem
 echo "SUMMARY: PASS=${count_pass} SKIP=${count_skip} FAIL=${count_fail}" | tap_prefix
 echo "1..${count_total}" | tap_output
 
+unload_modules
+
 exit $exitcode
_

Patches currently in -mm which might be from odys.yuan@gmail.com are


