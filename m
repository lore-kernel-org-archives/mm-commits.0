Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794918;
	b=nP9Y1fAJb9LBeYwDJv1q0N3BhU6/P8MK7TIuptl4j0O2Tgd6o7RFvm9NWee978EBOh9s
	 YfoYXrknCbsygsX2lsjoQaybJ1s3Z00Yd56tYiQ9lgQNkYNoxD5Q1IjYuVCRsPbXR0vct
	 Mb5QdQd0nD31UQeujHXYwoPC/55QuBrRzk9mGK8WoZqGTQRVfw7KA/7d4Qs32bLSGl+3u
	 tMaHAeNeginY/6pMIBHb1o/pssJnty6Pr9UYkOWFo9yjyVdaKTveOFZ25z4UKnPNtATLn
	 mdFEOsREiFLmd8IrFhG+0d7luD0YC9+YJ+ZqzZlXLTPLzDqkNdFPCN5W1GQuINx73EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794918;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=wMXuraOpRYKV9+Zm8hcnv7EwgpLXjvQUfZwQqsFHKAc=;
	b=iIwS3wItD+j2G+sy12EXPj+JEHd5qZJ/8pbhz3sLyJKm47MP4WwFR2obz84XvOhezaNo
	 kdClSYQruvotGMRG2rUzibK01td2YOw5KJUr0m7Ztq/LeLy2XpDV2dzBIjw3i41/Cv/yo
	 Hu2t6qvcOBX2zy2f0qQRHC3FK0MQ8Gz/DMGIXYknjAU2rvA9ZyPOiTvnptCGUq7e7Kqpu
	 cM2FlMd6cIyGIkliOm6cmXhetF04HW94XObfRK2XGkpV6mir07cnD3MMUX/GOrXesSSX4
	 aROEbjS1VcCg+14kB1NSwnp67kwKvrAAToELXtwE9MCl4Qbw0fcFW2grtMEVVs3w+EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=A1HOlzYb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7F4F606A32F
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:41:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=A1HOlzYb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 601151F0092B;
	Wed,  9 Dec 2026 05:41:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796794917;
	bh=wMXuraOpRYKV9+Zm8hcnv7EwgpLXjvQUfZwQqsFHKAc=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=A1HOlzYbhXxlrY+5Fmb5V4bor9BwW/uaP7OhMoczhvYIQ6hN4x7KY6e+7wwlIg8UB
	 hvxaseJt1+D+WBwFNDtrFY9UUp/B2WwXErR9iXQEPxTpWsl4hwyxwbgVQZY37HkMF0
	 3pIQjpY4Ov4bCrnrcGnC4Ujxi6AYungM9ZTvgdoU=
Date: Tue, 08 Dec 2026 21:41:56 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,vbabka@kernel.org,
	surenb@google.com,shuah@kernel.org,rppt@kernel.org,mhocko@suse.com,
	ljs@kernel.org,liam@infradead.org,david@kernel.org,azpijr@gmail.com,
	odys.yuan@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261029-bug-selftests-mm-run-vmtests-xfs-modprobe-v3-2-16ad772850ee@gmail.com>
References: <20261029-bug-selftests-mm-run-vmtests-xfs-modprobe-v3-2-16ad772850ee@gmail.com>
Subject: [merged mm-stable] selftests-mm-load-xfs-before-checking-for-it-in-run_vmtestssh.patch removed from -mm tree
Message-Id: <20261209054157.601151F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/mm: load xfs before checking for it in run_vmtests.sh
has been removed from the -mm tree.  Its filename was
     selftests-mm-load-xfs-before-checking-for-it-in-run_vmtestssh.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Qiliang Yuan <odys.yuan@gmail.com>
Subject: selftests/mm: load xfs before checking for it in run_vmtests.sh
Date: Thu, 29 Oct 2026 02:24:36 -0400

run_vmtests.sh creates a loop-mounted XFS for "khugepaged all:file" and
for the pagecache folio split cases of split_huge_page_test, since
tmpfs does not give them large pagecache folios.

It only does so when xfs already shows up in /proc/filesystems. When
xfs is built as a module that is not loaded yet, the check fails, no
XFS is created, "khugepaged all:file" is reported as skipped and every
pagecache folio split case of split_huge_page_test is skipped with "No
large pagecache folio generated".

Load xfs with load_module() when it is not registered yet, so that it
is unloaded again once the script is done. Match xfs as a whole word,
as "selinuxfs" contains it too, as does "vxfs" on kernels before 7.3,
and would otherwise skip the load and leave xfs to be loaded by
mount(). "run_vmtests.sh -t thp" with xfs built as a module and not
loaded:

                                        before    after
  khugepaged all:file                  skipped      run
  skipped split_huge_page_test cases        43        0
  xfs loaded after the run                  no       no
  xfs loaded after the run, with
  selinuxfs or vxfs registered             yes       no

Link: https://patch.msgid.link/20261029-bug-selftests-mm-run-vmtests-xfs-modprobe-v3-2-16ad772850ee@gmail.com
Fixes: fc4d182316bd ("mm: huge_memory: enable debugfs to split huge pages to any order")
Signed-off-by: Qiliang Yuan <odys.yuan@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Tested-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Acked-by: Zi Yan <ziy@nvidia.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Shuah Khan <shuah@kernel.org>

 tools/testing/selftests/mm/run_vmtests.sh |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/tools/testing/selftests/mm/run_vmtests.sh~selftests-mm-load-xfs-before-checking-for-it-in-run_vmtestssh
+++ a/tools/testing/selftests/mm/run_vmtests.sh
@@ -412,7 +412,7 @@ CATEGORY="thp" run_test ./khugepaged -s
 # Try to create XFS if not provided
 if [ -z "${SPLIT_HUGE_PAGE_TEST_XFS_PATH}" ]; then
     if test_selected "thp"; then
-	if grep xfs /proc/filesystems &>/dev/null; then
+	if grep -qw xfs /proc/filesystems || load_module xfs; then
 	    XFS_IMG=$(mktemp /tmp/xfs_img_XXXXXX)
 	    XFS_DIR=$(mktemp -d /tmp/xfs_dir_XXXXXX)
 	    truncate -s 314572800 ${XFS_IMG}
_

Patches currently in -mm which might be from odys.yuan@gmail.com are


