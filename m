Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942379;
	b=lloL32qoVg2bfO50TxVQt7+H/PWv3DNBlfzWoazvhGIAbnimY41q64CHcxRqoMrCBDH6
	 sQNkC6UBTKsmw8KNfoVkyeH4iz0+b2SyryCQ/zAyNTXxIKKSWTJm2Kt65WVXlDBM/LQ1B
	 4TBoQvHSx4S4m58aWLgo1Xh1Y5i1dM1bCUnql8ytD6y0WhcBEBg7WrHQmmPdN7tdV79Y/
	 /LtzqA3kz4KstTn4eyxYXjXqgj45Ku1Mi4ZXvV0vTgMPTNBlpIRHxwyWswxLqBcq59pje
	 epg4YRoFBkOe9ITXyHVJJOYCYs9rBRjDard4vbh1LDY6AhZPYL/wqU1QPeG4iMcOKiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942379;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=nidFh3aam2xcTYDUU47JNM8E0fwbJDL4ZblLUHnKHTk=;
	b=v2SD/hFNj6HzzCMFJ+9qeeY6TlQeoCEHKEvJ2LUI7IsP3KmWM7poPTMmmhe8T0Ijgn7j
	 s2LWCuoCN86lSGzTmqMaE8z/w+tV2BVUTuUG1XW4t5x0oJmhv+Nki4hnMn4yTXk1SNEHo
	 +gjyBP+KmOcopaNv3QkNd4wd1Lgq+0kru3rL5yECehBL47y8FEhaXKTo+Ywt4GeNbpUmP
	 yzmnUCqjzD7gxgVIg+I2iboqIDJSOE5AaNPlpu3NRxKegISig+Deued0sb5m3jFLlu8Cz
	 ZoKZV0vpptR3NK0/316y4Vhl5MAhInaY8A+Jdw7/7a8XQUmcErXGDqRKhi7V4S3Smdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=re6QIIVn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC469606A329
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:39:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=re6QIIVn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 431D81F0092B;
	Thu, 10 Dec 2026 22:39:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942379;
	bh=nidFh3aam2xcTYDUU47JNM8E0fwbJDL4ZblLUHnKHTk=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=re6QIIVnDTyQFFtQM5NXcZZP9/ETchN2KBsP/RYcarZ57NXIh4fs7JNy+2hw0yvAW
	 tR1YWupZf0Na/Hh41oc5BBOxmTZyVhsVVxsucQfyXz9tkUOkUsmBKO0WSIgocQdkKx
	 vI8bwZt9oSWs/ggg5tFp3Yg0GZZZKMiWXAWdMZjA=
Date: Thu, 10 Dec 2026 14:39:38 -0800
To: mm-commits@vger.kernel.org,shuah@kernel.org,ljs@kernel.org,
	cyphar@cyphar.com,cmllamas@google.com,aris@redhat.com,wakel@google.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261105030843.3319056-1-wakel@google.com>
References: <20261105030843.3319056-1-wakel@google.com>
Subject: [merged mm-stable] selftests-memfd-rename-local-union-semun-to-avoid-bionic-clash.patch removed from -mm tree
Message-Id: <20261210223939.431D81F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/memfd: rename local union semun to avoid bionic clash
has been removed from the -mm tree.  Its filename was
     selftests-memfd-rename-local-union-semun-to-avoid-bionic-clash.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Wake Liu <wakel@google.com>
Subject: selftests/memfd: rename local union semun to avoid bionic clash
Date: Thu,  5 Nov 2026 03:08:43 +0000

Commit b24335521de9 ("selftests/memfd: use IPC semaphore instead of
SIGSTOP/SIGCONT") added a local definition of union semun, since glibc and
musl expect the caller to define it before calling semctl().  Bionic,
however, already defines union semun in <sys/sem.h>, so memfd_test no
longer builds against it:

  memfd_test.c:45:7: error: redefinition of 'semun'

Rename the local union to memfd_semun.  Its layout is unchanged, so it can
still be passed as the variadic semctl() argument with any C library.

Link: https://patch.msgid.link/20261105030843.3319056-1-wakel@google.com
Fixes: b24335521de9 ("selftests/memfd: use IPC semaphore instead of SIGSTOP/SIGCONT")
Signed-off-by: Wake Liu <wakel@google.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Aristeu Rozanski <aris@redhat.com>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Aleksa Sarai <cyphar@cyphar.com>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Carlos Llamas <cmllamas@google.com>

 tools/testing/selftests/memfd/memfd_test.c |   10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

--- a/tools/testing/selftests/memfd/memfd_test.c~selftests-memfd-rename-local-union-semun-to-avoid-bionic-clash
+++ a/tools/testing/selftests/memfd/memfd_test.c
@@ -42,7 +42,13 @@
 		    F_SEAL_EXEC)
 
 #define MFD_NOEXEC_SEAL	0x0008U
-union semun {
+
+/*
+ * glibc and musl leave union semun for the caller to define, but bionic
+ * already provides it in <sys/sem.h>. Use a private name so the test
+ * builds against all of them.
+ */
+union memfd_semun {
 	int val;
 	struct semid_ds *buf;
 	unsigned short int *array;
@@ -1387,7 +1393,7 @@ static void test_sysctl_sysctl2_failset(
 static int sysctl_nested_child(void *arg)
 {
 	int pid, sem;
-	union semun semun;
+	union memfd_semun semun;
 	struct sembuf sembuf;
 
 	printf("%s nested sysctl 0\n", memfd_str);
_

Patches currently in -mm which might be from wakel@google.com are


