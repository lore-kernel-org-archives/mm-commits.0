Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942345;
	b=IGQuX3mkFuF33m5LsHIZMBWuxHCGX631Bh85WEndQlkQWfHosCk9xiOV+rGmSSi89gWe
	 P4GUH9TVuuRMahXE2DweT+qFRtwFayxEJvy3Xi4QtgudhfKtVBWtBuCPvln1GwATLRoFy
	 SeaufwODwfmoQAR2DRYlyJe0ZedCt0Imz7eJv8/stkYc6NRnTGxPLAKnhJhs16q7UJsIJ
	 2Mc7FLp4a+R8XkOmKKUXz0JIJzZmBGh8+UhFQQ+ysxFegGMEIQeJqQGmkz/mkgC/H8M+H
	 FWBHWpqsUMy/qU7O7O2p/5i2/+WNrEz0/ZhpD9IFJmx6czfHO8vDXVJXPfJ/450hmWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942345;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=zf0PVnnhdIRa/hf/5BcWF7UtISI5NdmrubF92NNx36Q=;
	b=XsAkebd4dF6EWd8dyP8vUwBX1jEbuT1L0AgJZS/uWiSpq3nlMfxGupLlEGnlwJPbFhu1
	 wd021O4DhlU4RPgrSee+mUJkRdYlT67jGg5G1pXU6sn4Kn2iDhrlxgSkgdz7sw2GNEGDl
	 WcdDh3H2fgJhJ6/xVd9FXjeatJKrqBO1WuI6OAJ9zq4CoTOx9baZkjjJCDA71xpBwcUyc
	 TG6qsCHBXXqcFpEgYWdCFKd4RkHYIqaMml4WvE76iLEotQEyYMQze/d4rNpFCH7DtKEaH
	 rlXratRyrI3uxsQzEUEofN7S7HI2PeGwDIBwumAu1n2b2q8iDojWobXy8gQZAUJHLCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=LoLLzGUQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AE0F606A327
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:39:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=LoLLzGUQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D6611F0092B;
	Thu, 10 Dec 2026 22:39:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942344;
	bh=zf0PVnnhdIRa/hf/5BcWF7UtISI5NdmrubF92NNx36Q=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=LoLLzGUQ8+PU4Lf/3u1U3Rj/C8xjdeLnAB5osUwDHJxD9TEiNvsmPdqeecP+o3j2X
	 QXCfN6MHPB7+twgIg4KhXEIvJwiOkLUSsmSwYRr4u68JyxXyxi4ycPRe3lJ0PeIYGd
	 YI0HjpDhG2JyYmrHp+Uy8LA8VbQ9/qWJejhs+T4c=
Date: Thu, 10 Dec 2026 14:39:04 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,surenb@google.com,
	shuah@kernel.org,rppt@kernel.org,mhocko@suse.com,ljs@kernel.org,
	liam@infradead.org,hongfu.li@linux.dev,david@kernel.org,lihongfu@kylinos.cn,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261113-for-mlock2-v2-1-f62195fc8394@kylinos.cn>
References: <20261113-for-mlock2-v2-1-f62195fc8394@kylinos.cn>
Subject: [merged mm-stable] selftests-mm-mlock2-tests-fix-fclosenull-in-is_vmflag_set.patch removed from -mm tree
Message-Id: <20261210223904.7D6611F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/mm: mlock2-tests: fix fclose(NULL) in is_vmflag_set()
has been removed from the -mm tree.  Its filename was
     selftests-mm-mlock2-tests-fix-fclosenull-in-is_vmflag_set.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Hongfu Li <lihongfu@kylinos.cn>
Subject: selftests/mm: mlock2-tests: fix fclose(NULL) in is_vmflag_set()
Date: Fri, 13 Nov 2026 10:52:37 +0800

is_vmflag_set() jumps to the shared 'out' label when seek_to_smaps_entry()
fails.  smaps is NULL on that path, and the code at the 'out' label calls
fclose(smaps) unconditionally.  fclose(NULL) is undefined behaviour, so
the test crashes before it can report a test result.

Return early on that error path instead, so smaps is always valid at the
'out' label.

get_value_for_name() follows the same pattern.  Return early on the
seek_to_smaps_entry() error path there as well, and drop the now redundant
'if (smaps)' guard on the fclose().

Link: https://patch.msgid.link/20261113-for-mlock2-v2-1-f62195fc8394@kylinos.cn
Fixes: b3b0d09c7a23 ("selftests: vm: add tests for lock on fault")
Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Shuah Khan <shuah@kernel.org>
Cc: <hongfu.li@linux.dev>

 tools/testing/selftests/mm/mlock2-tests.c |    7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

--- a/tools/testing/selftests/mm/mlock2-tests.c~selftests-mm-mlock2-tests-fix-fclosenull-in-is_vmflag_set
+++ a/tools/testing/selftests/mm/mlock2-tests.c
@@ -66,7 +66,7 @@ static bool is_vmflag_set(unsigned long
 	smaps = seek_to_smaps_entry(addr);
 	if (!smaps) {
 		ksft_print_msg("Unable to parse /proc/self/smaps\n");
-		goto out;
+		return false;
 	}
 
 	while (getline(&line, &size, smaps) > 0) {
@@ -103,7 +103,7 @@ static unsigned long get_value_for_name(
 	smaps = seek_to_smaps_entry(addr);
 	if (!smaps) {
 		ksft_print_msg("Unable to parse /proc/self/smaps\n");
-		goto out;
+		return value;
 	}
 
 	while (getline(&line, &size, smaps) > 0) {
@@ -123,9 +123,8 @@ static unsigned long get_value_for_name(
 	}
 
 out:
-	if (smaps)
-		fclose(smaps);
 	free(line);
+	fclose(smaps);
 	return value;
 }
 
_

Patches currently in -mm which might be from lihongfu@kylinos.cn are

hugetlbfs-dont-update-i_size-and-ctime-when-fallocate-is-interrupted.patch
hugetlbfs-report-mf_delayed-from-hugetlbfs_error_remove_folio.patch
mm-hugetlb-always-wait-for-free_hpage_work-in-test_pages_isolated.patch

