Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795002;
	b=fu3xejJdo1D5UmqSO9e+vYzOo1FdpLdx69OSYbO2yiFPsXUyvE8LPfYAatogEBgibRD9
	 U9v4rQfwi5EJUK/c7RG6xfuTQiY2ru9sPLS/avA8kB5T753qwrc8GXYiGBWikZiYGowYi
	 /pJoXXNKQkXO/A3zissqUnNMHi7qBORzUMDCyvLgAtda//pLKTqRE/ifLGAqR4VKIL03K
	 iyGN3WJ/uewe4ZvESTN8c8l5ebNi6jnEpRt+DhL4pnH2bF0CbwZ5Dx2PyJrAl9j0mjHRy
	 rJGCQWfMyNpgvXc2nH/KGOQti7/h6UuRnMGxFfQz9HuAUDWSw7ubeGiJrjSPZuP1gcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795002;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=trtpp8tbEnHyBG7KkkVcE59n/BWlGm344JxlyZiSvSE=;
	b=fSF+vuflixtmgxUDvUGKLdUCwOXb8pD35LgPR2pGQGqSoMAToqSLl4hywPx+xIsyrCrR
	 fLJaJa2tftO59e7V/jpoGWu4Qc8+NUc2C6vpsGdv4wTGeC3oV0ANmMD4hwmg+4PoWipBo
	 PUziif0445Rw3nw+BVPc9K7T9oixq4VtnQLuQ+3nrSY9zl4JsMPDwbArRP/sFsdID7OMZ
	 R1sDqarruF4w5fDKJXMa3kJxSYf3NDEju2ryzR/BtFUT+nxOFgUgBFzy3QM03FB0fEhSm
	 pK2uxNDhrCXN9GZYrnGEQFCs3U7izi4XRQmOvLMNQD6ZiC2i5V5XwIt31DF1IqkAWeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=W+y5qruv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7981C606A338
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:43:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=W+y5qruv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 443061F0092B;
	Wed,  9 Dec 2026 05:43:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795002;
	bh=trtpp8tbEnHyBG7KkkVcE59n/BWlGm344JxlyZiSvSE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=W+y5qruvmaHbpDSlpYKW4x10UV66nSkR/N+LumKjNAL2ht54e2Dn85umOqKRjC1yW
	 +4HLcNfs6/F56BdLcJHG20ZnjKk/hCVY31ylslVqONgyT8NN5OsQoLDKr6QijaVqHp
	 KkUd8XVT+f2ibiEc8ENTeyDxOx+SKBmChnb0/8Xw=
Date: Tue, 08 Dec 2026 21:43:21 -0800
To: mm-commits@vger.kernel.org,sj@kernel.org,shuah@kernel.org,sh@gentwo.org,
	ruanjinjie@huawei.com,manuelebnerli@mailbox.org,lienze@kylinos.cn,
	jm5905938@gmail.com,adrianhuang0701@gmail.com,jaeyeon.lee.dev@gmail.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261102150757.93058-7-sj@kernel.org>
References: <20261102150757.93058-7-sj@kernel.org>
Subject: [merged mm-stable] selftests-damon-sysfspy-stop-obsolete_target-shells-hanging-the-test.patch removed from -mm tree
Message-Id: <20261209054322.443061F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/damon/sysfs.py: stop obsolete_target shells hanging the test
has been removed from the -mm tree.  Its filename was
     selftests-damon-sysfspy-stop-obsolete_target-shells-hanging-the-test.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Jaeyeon Lee <jaeyeon.lee.dev@gmail.com>
Subject: selftests/damon/sysfs.py: stop obsolete_target shells hanging the test
Date: Mon, 02 Nov 2026 07:07:53 -0800

The obsolete_target test spawns three 'sh' processes as monitoring
targets.  The processes inherit stdin from the test.  When the test is
run via 'make run_tests' from an interactive terminal, the kselftest
runner executes it under 'timeout', which puts it in a background
process group.  The 'sh' processes then try to read the terminal, so
the kernel sends SIGTTIN to the whole process group.  This stops the
'sh' processes, and also the child the test has just forked to spawn
the next 'sh', before it can run 'sh'.  The test then waits on that
child forever, until the kselftest runner kills it after 45 seconds.
The test passes when run directly.

Fix this by passing stdin=subprocess.PIPE when spawning the processes.
The processes then read from a pipe that never receives input, so they
stay alive and idle as the test expects.

Link: https://patch.msgid.link/20261102150757.93058-7-sj@kernel.org
Signed-off-by: Jaeyeon Lee <jaeyeon.lee.dev@gmail.com>
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: SJ Park <sj@kernel.org>
Tested-by: Aveline Noir <jm5905938@gmail.com>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Manuel Ebner <manuelebnerli@mailbox.org>
Cc: Enze Li <lienze@kylinos.cn>
Cc: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: "Adrian Huang (Lenovo)" <adrianhuang0701@gmail.com>
Cc: "Shubhang Kaushik (Ampere)" <sh@gentwo.org>

 tools/testing/selftests/damon/sysfs.py |   12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

--- a/tools/testing/selftests/damon/sysfs.py~selftests-damon-sysfspy-stop-obsolete_target-shells-hanging-the-test
+++ a/tools/testing/selftests/damon/sysfs.py
@@ -390,12 +390,12 @@ def main():
     kdamonds.stop()
 
     # test obsolete_target.
-    proc1 = subprocess.Popen(['sh'], stdout=subprocess.PIPE,
-                             stderr=subprocess.PIPE)
-    proc2 = subprocess.Popen(['sh'], stdout=subprocess.PIPE,
-                             stderr=subprocess.PIPE)
-    proc3 = subprocess.Popen(['sh'], stdout=subprocess.PIPE,
-                             stderr=subprocess.PIPE)
+    proc1 = subprocess.Popen(['sh'], stdin=subprocess.PIPE,
+                             stdout=subprocess.PIPE, stderr=subprocess.PIPE)
+    proc2 = subprocess.Popen(['sh'], stdin=subprocess.PIPE,
+                             stdout=subprocess.PIPE, stderr=subprocess.PIPE)
+    proc3 = subprocess.Popen(['sh'], stdin=subprocess.PIPE,
+                             stdout=subprocess.PIPE, stderr=subprocess.PIPE)
     kdamonds = _damon_sysfs.Kdamonds(
             [_damon_sysfs.Kdamond(
                 contexts=[_damon_sysfs.DamonCtx(
_

Patches currently in -mm which might be from jaeyeon.lee.dev@gmail.com are


