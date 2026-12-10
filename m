Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884008;
	b=rAslKfTxkrMoS/Ea6hdCYh4VH0UFMO+rC/Jfj1FJ/9JpqS7rmfWkqmmdd1/mxgOmcDGI
	 4QI7olpsBs2WheR6Mzwpt+kiZ6fc2vyfxfH4aNu2HXWXdwXi8c5ksr3twWHho8wznsfQP
	 7VsxmAP1yWChnZtO0W7eaMc3Bl0enjnfpi3e2KbHQSrLjnByAhd1LryhELK74pH5dMSo6
	 J6ebR1jHHaczldalmTqJF64U7SkT76Xg0nMxQtJONQjYz4gWrgJZuramB/hMcvmRpPsn6
	 4FAAO52FW+kouyxLoTbjxw7zbJf4Siki+SM7kgnlKluVbybVX3vhF+/INAbGh2cb7NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884008;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=hZTueHdySBXxOqR7/DY7cb0UO6nkbY5i1CJUNqrNkGs=;
	b=AGOce2k6UPrRFKLMiow4rcEbV+8RUP75sYbNmQzBHMMy/AnfZ0f957MHqO5l/vWkJzhk
	 1gQ2REhy9so0NMlrS0hySBM+TK065msV4nl7/A64iK6lPAEWdrGySfjwTG2AHkLL77OhA
	 sFL9jyUSCFsImp0myVM7pqn7XFsF7bdxWfi8GrC+r2OSDOlmtRuFSffhp+QmsO+WoBuIV
	 3nwr98H1CcDC6aciqr9GXaI3RTpJid+upJGbWnHb+Oskmq4mPwrxx53eWEwRR4abFSxF9
	 LP8zXGlm1QYH8ufGoj1hjzpJ/fRfui6zaGn2ApVo9l2TdgFNsOLb4TtmzBLyQvMOqqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=KJ1ZEf5B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C48A606A323;
	Thu, 10 Dec 2026 06:26:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=KJ1ZEf5B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D3D01F00A04;
	Thu, 10 Dec 2026 06:26:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796884008;
	bh=hZTueHdySBXxOqR7/DY7cb0UO6nkbY5i1CJUNqrNkGs=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=KJ1ZEf5BGAKEkdn4yP6jGr1cWENz5anbS+FkmOWnnTuilfUH2yAtEjsimVddUKQbH
	 WUEbc7Ntkh+KrHORWAQSp/bPg/edf6LQ65+TRyOj9ItnSTKOugOIfGMUHd6UAV9pBw
	 7tEwh8LTkrQtWidlGyhKRd4J0/G08MQTG2WXQjpU=
Date: Wed, 09 Dec 2026 22:26:47 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,
	senozhatsky@chromium.org,pmladek@suse.com,muchun.song@linux.dev,
	mhiramat@kernel.org,leon.hwang@linux.dev,lance.yang@linux.dev,
	atomlin@atomlin.com,zhujia.zj@bytedance.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261209115056.58598-1-zhujia.zj@bytedance.com>
References: <20261209115056.58598-1-zhujia.zj@bytedance.com>
Subject: + partially-revert-hung_task-dump-blocker-task-if-it-is-not-hung.patch added to mm-nonmm-unstable branch
Message-Id: <20261210062648.0D3D01F00A04@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: Partially revert "hung_task: dump blocker task if it is not hung"
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     partially-revert-hung_task-dump-blocker-task-if-it-is-not-hung.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/partially-revert-hung_task-dump-blocker-task-if-it-is-not-hung.patch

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
From: Jia Zhu <zhujia.zj@bytedance.com>
Subject: Partially revert "hung_task: dump blocker task if it is not hung"
Date: Wed, 09 Dec 2026 19:50:56 +0800

This partially reverts commit 1440648c0fee ("hung_task: dump blocker
task if it is not hung").

Skipping the blocker dump in debug_show_blocker() when the blocker is
also hung assumes the outer scan will report it later. However, if
earlier tasks exhaust hung_task_warnings_budget first, the hung
blocker's stack trace is never printed (~21%-60% of hung-owner scans in
our production logs).

Since non-panic per-task reports are already budgeted, always dump the
blocker in debug_show_blocker() again, while keeping the task_is_hung()
helper now used by check_hung_uninterruptible_tasks().

[akpm@linux-foundation.org: changelog tweak, per Lance]
Link: https://patch.msgid.link/20261209115056.58598-1-zhujia.zj@bytedance.com
Fixes: 1440648c0fee ("hung_task: dump blocker task if it is not hung")
Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Acked-by: Leon Hwang <leon.hwang@linux.dev>
Reviewed-by: Aaron Tomlin <atomlin@atomlin.com>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Cc: Masami Hiramatsu <mhiramat@kernel.org>
Cc: Petr Mladek <pmladek@suse.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: <stable@vger.kernel.org>

 kernel/hung_task.c |   15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

--- a/kernel/hung_task.c~partially-revert-hung_task-dump-blocker-task-if-it-is-not-hung
+++ a/kernel/hung_task.c
@@ -146,7 +146,7 @@ static bool task_is_hung(struct task_str
 }
 
 #ifdef CONFIG_DETECT_HUNG_TASK_BLOCKER
-static void debug_show_blocker(struct task_struct *task, unsigned long timeout)
+static void debug_show_blocker(struct task_struct *task)
 {
 	struct task_struct *g, *t;
 	unsigned long owner, blocker, blocker_type;
@@ -223,14 +223,12 @@ static void debug_show_blocker(struct ta
 			       t->pid, rwsem_blocked_by);
 			break;
 		}
-		/* Avoid duplicated task dump, skip if the task is also hung. */
-		if (!task_is_hung(t, timeout))
-			sched_show_task(t);
+		sched_show_task(t);
 		return;
 	}
 }
 #else
-static inline void debug_show_blocker(struct task_struct *task, unsigned long timeout)
+static inline void debug_show_blocker(struct task_struct *task)
 {
 }
 #endif
@@ -238,13 +236,12 @@ static inline void debug_show_blocker(st
 /**
  * hung_task_info - Print diagnostic details for a hung task
  * @t: Pointer to the detected hung task.
- * @timeout: Timeout threshold for detecting hung tasks
  * @this_round_count: Count of hung tasks detected in the current iteration
  *
  * Print structured information about the specified hung task, if warnings
  * are enabled or if the panic batch threshold is exceeded.
  */
-static void hung_task_info(struct task_struct *t, unsigned long timeout,
+static void hung_task_info(struct task_struct *t,
 			   unsigned long this_round_count)
 {
 	trace_sched_process_hang(t);
@@ -274,7 +271,7 @@ static void hung_task_info(struct task_s
 		pr_err("\"echo 0 > /proc/sys/kernel/hung_task_timeout_secs\""
 			" disables this message.\n");
 		sched_show_task(t);
-		debug_show_blocker(t, timeout);
+		debug_show_blocker(t);
 
 		if (!hung_task_warnings_budget && !hung_task_call_panic)
 			pr_info("hung_task: further per-task details suppressed until warning budget is reset (see sysctl kernel.hung_task_warnings)\n");
@@ -351,7 +348,7 @@ static void check_hung_uninterruptible_t
 			 */
 			atomic_long_inc(&sysctl_hung_task_detect_count);
 			this_round_count++;
-			hung_task_info(t, timeout, this_round_count);
+			hung_task_info(t, this_round_count);
 		}
 	}
  unlock:
_

Patches currently in -mm which might be from zhujia.zj@bytedance.com are

partially-revert-hung_task-dump-blocker-task-if-it-is-not-hung.patch

