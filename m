Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797313619;
	b=vherYMq7MvAEWOZowDI8ynrM5RfcwL+Q2bV/A08maNarasiAzuNamfdilgWLjX/SQAsp
	 8so64EJZGH1u/lAHR/b/MaXel077pdMnPSKWOh1PVzyWm/a95VqeT9DY9XOBTTwm5BDBe
	 v6E06ZbNLuVAiSAlsjxXGhePBsLRoFik9Pjj8v+KMVcIKYZTQlO1W0hJoLm/C9IgwniVs
	 ko1fLuDI+dP4jbgQ3VDHHrP1V0Vx3v/hIpp/Q9DuN/3Hs0yxXuLGEhwQRGt4cAwUYFuwU
	 24gjH0KCTReYhSh2AOlYxI1zw+VM25R4UhE7ZJ/PUN0LlQgDhacT+4TQDyfxl0zAVzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313619;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=7CzdW88f1NWXZrYuxzhGBuKBJVYPLbh3md4BeFtjvQM=;
	b=hMNlFSAt5To610Y7Owjf5QbQaXukakhekhhxaWo+KFrTieJT2b3HaHu2trd8utxtrnFF
	 /xTQByhb3/o1uT6SnP0svkV4sHjaOzkc6I6GtAu7ZDKWAfJpqshEKw98M+dMc+LyB53oz
	 nYJssainfXS4jD2Rp/u18IE50QMyDnMnOHeU7tCShGQ3anyFMNTVQ0T8SzRzhV9a/bW+J
	 c3Jnlxm2035Sm9Ma8eoR85rRI2gHzAcyhoG4jfVep1o5qBQaS/zh4jtQW+KwTXVnYIvuM
	 vgu8lD2ocXePZMY4IXAWr4M3FhhWxVV7vnR/lcW7AV3JDEysTPSZ9wVUq3JPc9u6zSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=WamRPi6n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1610606A31D;
	Tue, 15 Dec 2026 05:46:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=WamRPi6n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AB091F00936;
	Tue, 15 Dec 2026 05:46:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797313619;
	bh=7CzdW88f1NWXZrYuxzhGBuKBJVYPLbh3md4BeFtjvQM=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=WamRPi6nJW9dVyp8TMqiOo+rEDaWaa7IncOTSbidm4v4QBAKggmi+U715KtE60idw
	 T4OC07K+YVtMBkZ2F1NKJklXMtMpl/TtXd/ElXbfLf3lnRjf3f5+H4PwQHOdSEMxHA
	 sv6pib/BCmkugGsvj4BdJUYDiQbfYd9ZV3EVGXow=
Date: Mon, 14 Dec 2026 21:46:58 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,
	senozhatsky@chromium.org,pmladek@suse.com,muchun.song@linux.dev,
	mhiramat@kernel.org,leon.hwang@linux.dev,lance.yang@linux.dev,
	atomlin@atomlin.com,zhujia.zj@bytedance.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261209115056.58598-1-zhujia.zj@bytedance.com>
References: <20261209115056.58598-1-zhujia.zj@bytedance.com>
Subject: [merged mm-nonmm-stable] partially-revert-hung_task-dump-blocker-task-if-it-is-not-hung.patch removed from -mm tree
Message-Id: <20261215054659.8AB091F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: Partially revert "hung_task: dump blocker task if it is not hung"
has been removed from the -mm tree.  Its filename was
     partially-revert-hung_task-dump-blocker-task-if-it-is-not-hung.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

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


