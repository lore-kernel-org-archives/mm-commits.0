Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795074;
	b=O7m81fdf2C7CzvMgAxA/75McTHpnk9ndX7y2DpcVupoh7OZ3nmgkmF+4pNOq0lGrdTBI
	 IENvJSyb2Dsv5KLATjfO5k/GzTt2xnJGSOh0Wn8LtCyykmQnB9MiKbchQE0sgOQvHsQG2
	 AO+nuFSSN4LdGM2dda/RQYbzODOv3Ws0Sg0srEkOmkAInrRu4g5TTAdS4iZ8O7ZfUGAJ+
	 +X1M/5WEhpFB6DsMobyOzXbwDx5RmQvVc6hmcjPOoNDZBTxJQNhFcVqYnTq0XYGZzo0ae
	 V6d3BI80rEX01HZOfZ0MDtPxlCZW3anvIK92Kks7BOPC9tq/Qiztl3oOqxXsgOUISrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795074;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=XLDE4NK2nSq+zKfEuQVB/qf7/sOdptO54wr3mrpB0xs=;
	b=o9vVxVHh6wdK9a5mHNs7zYi408mKFJHIVnSd6nXRDdkIzD5PqJhTFB4Lrla1ESAa5WqQ
	 CwhcvpIVIyNOPt3MX6ZRcfnR5duAWgkX1SVzdhoaqoDfsuTlxCuxHvT7T2h2cTkVTZHlI
	 uWw7OmgIwKjQriEC0P1qY3QmThicu0daBlv+JmRgAocHSisNeTSnryad4xXEbW1rK9rcr
	 IPdnsixJQbr4KBsLeSpFn3L9a1XJ45mI8pWic37l0YP0gZtJ8MJFWWawL2ova1L/qQFr+
	 +lFKPO7IYWIwT70yNGllXlU9YOM9DcgdGACaGMpAE87Hs7KH4KLLFed/7662XsYHGhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="tn/f7CzU";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BDA8606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:44:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=tn/f7CzU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA70D1F0092B;
	Wed,  9 Dec 2026 05:44:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795073;
	bh=XLDE4NK2nSq+zKfEuQVB/qf7/sOdptO54wr3mrpB0xs=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=tn/f7CzUyAsx99EGUzlGOSXiih/BSaU0eyNq1pCULw/afuIyqoKDXSQBJcIrZNNAR
	 LNs/nCwI0Mg9uvi4aytW0yCXpQt2BzQrXjc4KddCk42uCeQGkY8J5WxCENv3ycAXrD
	 ovSG7vuU2bxFVKQlYVt90XB3lBmfevdMRI16V4Mw=
Date: Tue, 08 Dec 2026 21:44:33 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,yeoreum.yun@arm.com,
	shuah@kernel.org,kas@kernel.org,david@kernel.org,ampr.mhd@gmail.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261102185130.30504-1-ampr.mhd@gmail.com>
References: <20261102185130.30504-1-ampr.mhd@gmail.com>
Subject: [merged mm-stable] selftests-mm-handle-child-status-safely-in-khugepaged.patch removed from -mm tree
Message-Id: <20261209054433.CA70D1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/mm: handle child status safely in khugepaged
has been removed from the -mm tree.  Its filename was
     selftests-mm-handle-child-status-safely-in-khugepaged.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Muhammad Mahdi Amirpour <ampr.mhd@gmail.com>
Subject: selftests/mm: handle child status safely in khugepaged
Date: Mon, 02 Nov 2026 22:21:30 +0330

collapse_fork(), collapse_fork_compound() and collapse_max_ptes_shared()
take the child result from WEXITSTATUS() without checking WIFEXITED(). 
For a child killed by a signal WEXITSTATUS() is 0, which is KSFT_PASS: the
parent runs its own checks and the test reports ok even though the child
crashed.

Fail the test when the child did not exit normally, and print the signal
that killed it.  Also fail when fork() fails, instead of reading an
uninitialised status.

Use get_child_status() in all four fork tests, and use wait_for_child() to
handle fork() and waitpid() in the three blocking-wait tests.

Link: https://patch.msgid.link/20261102185130.30504-1-ampr.mhd@gmail.com
Fixes: bd212a7dbdb1 ("kselftest: mm: return fail when child test result is fail in khugepaged")
Signed-off-by: Muhammad Mahdi Amirpour <ampr.mhd@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Yeoreum Yun <yeoreum.yun@arm.com>
Cc: Zi Yan <ziy@nvidia.com>

 tools/testing/selftests/mm/khugepaged.c |   61 +++++++++++++++++-----
 1 file changed, 48 insertions(+), 13 deletions(-)

--- a/tools/testing/selftests/mm/khugepaged.c~selftests-mm-handle-child-status-safely-in-khugepaged
+++ a/tools/testing/selftests/mm/khugepaged.c
@@ -1006,9 +1006,44 @@ static void collapse_compound_extreme(st
 	ksft_test_result_report(exit_status, "%s\n", __func__);
 }
 
-static void collapse_fork(struct collapse_context *c, struct mem_ops *ops)
+static int get_child_status(int wstatus)
+{
+	char buf[64];
+
+	if (WIFEXITED(wstatus))
+		return WEXITSTATUS(wstatus);
+
+	if (WIFSIGNALED(wstatus)) {
+		snprintf(buf, sizeof(buf), "Child killed by signal %d",
+			 WTERMSIG(wstatus));
+		fail(buf);
+	} else {
+		fail("Child terminated abnormally");
+	}
+
+	return KSFT_FAIL;
+}
+
+static int wait_for_child(pid_t pid)
 {
 	int wstatus;
+
+	if (pid < 0) {
+		fail("fork() failed");
+		return KSFT_FAIL;
+	}
+
+	if (waitpid(pid, &wstatus, 0) == -1) {
+		fail("waitpid() failed");
+		return KSFT_FAIL;
+	}
+
+	return get_child_status(wstatus);
+}
+
+static void collapse_fork(struct collapse_context *c, struct mem_ops *ops)
+{
+	pid_t pid;
 	void *p;
 
 	p = ops->setup_area(1);
@@ -1021,7 +1056,8 @@ static void collapse_fork(struct collaps
 		fail("Fail");
 
 	ksft_print_msg("Share small page over fork()...");
-	if (!fork()) {
+	pid = fork();
+	if (pid == 0) {
 		/* Do not touch settings on child exit */
 		if (ops->check_huge(p, hpage_pmd_size, 0, hpage_pmd_size))
 			success("OK");
@@ -1037,8 +1073,7 @@ static void collapse_fork(struct collaps
 		_exit(exit_status);
 	}
 
-	wait(&wstatus);
-	exit_status = WEXITSTATUS(wstatus);
+	exit_status = wait_for_child(pid);
 	if (exit_status == KSFT_FAIL)
 		goto out;
 
@@ -1055,12 +1090,13 @@ out:
 
 static void collapse_fork_compound(struct collapse_context *c, struct mem_ops *ops)
 {
-	int wstatus;
+	pid_t pid;
 	void *p;
 
 	p = alloc_hpage(ops);
 	ksft_print_msg("Share huge page over fork()...");
-	if (!fork()) {
+	pid = fork();
+	if (pid == 0) {
 		/* Do not touch settings on child exit */
 		if (ops->check_huge(p, hpage_pmd_size, 1, hpage_pmd_size))
 			success("OK");
@@ -1087,8 +1123,7 @@ static void collapse_fork_compound(struc
 		_exit(exit_status);
 	}
 
-	wait(&wstatus);
-	exit_status = WEXITSTATUS(wstatus);
+	exit_status = wait_for_child(pid);
 	if (exit_status == KSFT_FAIL)
 		goto out;
 
@@ -1106,12 +1141,13 @@ out:
 static void collapse_max_ptes_shared(struct collapse_context *c, struct mem_ops *ops)
 {
 	int max_ptes_shared = thp_read_num("khugepaged/max_ptes_shared");
-	int wstatus;
+	pid_t pid;
 	void *p;
 
 	p = alloc_hpage(ops);
 	ksft_print_msg("Share huge page over fork()...");
-	if (!fork()) {
+	pid = fork();
+	if (pid == 0) {
 		/* Do not touch settings on child exit */
 		if (ops->check_huge(p, hpage_pmd_size, 1, hpage_pmd_size))
 			success("OK");
@@ -1148,8 +1184,7 @@ static void collapse_max_ptes_shared(str
 		_exit(exit_status);
 	}
 
-	wait(&wstatus);
-	exit_status = WEXITSTATUS(wstatus);
+	exit_status = wait_for_child(pid);
 	if (exit_status == KSFT_FAIL)
 		goto out;
 
@@ -1250,7 +1285,7 @@ static void collapse_fork_cow_race(struc
 	for (; i < n; i++)
 		ip[i * stride] = i + 0xbeef0000;
 	/* A child that died reading the racing pages is a failure, not a zero */
-	child_status = WIFEXITED(wstatus) ? WEXITSTATUS(wstatus) : KSFT_FAIL;
+	child_status = get_child_status(wstatus);
 
 	ksft_print_msg("Check the parent sees only its own writes...");
 	for (i = 0; i < n; i++)
_

Patches currently in -mm which might be from ampr.mhd@gmail.com are


