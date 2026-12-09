Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836977;
	b=2i1uJYQhA69beKIVjTOSHzHSMkGcNVnUsfDDUBgJlQjiYRech7K5cvHA9aWB2NZL5+tP
	 ebVyX/WcaUCFbm/oa0napNviIRs15eEh4buzhtO4ja1BFtb6oxOU8qmu1x4aNRQTJ1zhy
	 Iq+GbD22VY3TVRsbHWq/0DsD5a1YrqTjQ8gw9DacwFn0QRrLT4dR/WY1LgOMBZ8vCKrwd
	 ao2wAUgvRWT/3X3pIQd8xlFfQmKH4NEJXBq55vPoccHuw9Usc0V8F8mLzKF8Q0b3ImjQF
	 qTps5gu+EGD85ewar6nOh7tDMLeGEQ0uMgZKEZzVb63XN4Xmh/LpWWlwQI8Z0fG5cKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836977;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=M6YJZkmrAdvONd2HIBLk54MnR+OA5afOhDtnL1qU98c=;
	b=wMjC5QmaKWYPiTsU6Inh9Bgkf835jbzpVdS3H9wzKJEMW0F60yWxFvKSamZ3IYDuKXBj
	 FH5QLScLJYs4j0RIf8Ttci13flBY3XsT0dD6O9G8Ywqrr3gqNPx44qE77AKzn4fzP+YjK
	 mrnjcfvdtWarZ/2UNN0b9W/Mey83CTlBP6mzvdR2yHwDUKUFqgQ2UVbb3WVGIKlxm66VH
	 IGjLcnIV1o8d5bos6hTE8nu2QZQvcgOubOBwvvCvxrSauNyceCxTl7Zmk7odnS+mI1gJ1
	 R8Sw5nwyg5StpEG2LpY45PhBAtVN4XBMtUlWTX+BWKUX+W5buVNKYB1bGYaaGSqDX/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=r7OVmpAd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 711AB606A32F
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:22:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=r7OVmpAd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C3BD1F00936;
	Wed,  9 Dec 2026 17:22:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796836977;
	bh=M6YJZkmrAdvONd2HIBLk54MnR+OA5afOhDtnL1qU98c=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=r7OVmpAdHFO4/02u1rOt3I6jGOZwwys/haRGqAAIf0uUd3JNYVbzmnW/hFkCnZ4lR
	 U4mAWnHeGKVyFRXO3Qs434svO1VYi4FpxOPZfwgX3zp3PAvZNNwJ6iGcIGJWjmU81e
	 bs09Bcl0ZzY6c4U9wZLmctIzImGvskKu7a/5/iQI=
Date: Wed, 09 Dec 2026 09:22:56 -0800
To: mm-commits@vger.kernel.org,balbirs@nvidia.com,brads@mainlining.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261101005743.3022780-2-brads@mainlining.org>
References: <20261101005743.3022780-2-brads@mainlining.org>
Subject: [merged mm-nonmm-stable] taskstats-take-the-inode-once-in-exe_add_tsk.patch removed from -mm tree
Message-Id: <20261209172257.3C3BD1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: taskstats: take the inode once in exe_add_tsk()
has been removed from the -mm tree.  Its filename was
     taskstats-take-the-inode-once-in-exe_add_tsk.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Bradley Morgan <brads@mainlining.org>
Subject: taskstats: take the inode once in exe_add_tsk()
Date: Sun, 01 Nov 2026 00:57:41 +0000

exe_add_tsk() walks exe_file->f_inode twice, once for the superblock
device and once for the inode number.  file_inode() is the accessor for
that field, and hoisting the inode out of the two assignments also gets
stats->ac_exe_dev onto one line instead of a split continuation.

Link: https://patch.msgid.link/20261101005743.3022780-2-brads@mainlining.org
Signed-off-by: Bradley Morgan <brads@mainlining.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Balbir Singh <balbirs@nvidia.com>

 kernel/taskstats.c |    7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

--- a/kernel/taskstats.c~taskstats-take-the-inode-once-in-exe_add_tsk
+++ a/kernel/taskstats.c
@@ -159,10 +159,11 @@ static void exe_add_tsk(struct taskstats
 	struct file *exe_file = get_task_exe_file(tsk);
 
 	if (exe_file) {
+		struct inode *inode = file_inode(exe_file);
+
 		/* Following cp_new_stat64() in stat.c . */
-		stats->ac_exe_dev =
-			huge_encode_dev(exe_file->f_inode->i_sb->s_dev);
-		stats->ac_exe_inode = exe_file->f_inode->i_ino;
+		stats->ac_exe_dev = huge_encode_dev(inode->i_sb->s_dev);
+		stats->ac_exe_inode = inode->i_ino;
 		fput(exe_file);
 	} else {
 		stats->ac_exe_dev = 0;
_

Patches currently in -mm which might be from brads@mainlining.org are


