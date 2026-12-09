Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836943;
	b=fJWf4472sOtnGsyVs6qn5YPcDqvTcWHd2i0qFfTT3by8qz9yJjL+i0ptvjyVirIihHk+
	 YDMIGezar/xWc68M8tr0QuuSMUSOXpPMEZNXgmHDI49k8TuyTFs1tak+8Ihxd8nBzSA0p
	 GqA3MROoIYDtgA7FO83jD6ijgsikb9ddvdgVX0LEEI56vOzsVY7QPcO91y9g+77Uin/vC
	 qFJhUAQfC967yGBOVB91dEK5E1i40o7yGqwAtyBEryxhee4DAydI9aq93srW8/Mo8Cc2j
	 7nwpZP3EI+NIHYCAfHu//8UU/BWE8d8YabJOTdBdgq/QtZdKaTQT9nmGtUFFXI+QqWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836943;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=3wJcrlxF7M/qUypDsR7OG3pznQh5cjmDP2Zh/lurn60=;
	b=aIBkdB/Gl+L35y6QcPURLdp8+PpqLwFTo1z56USeJZlgrn5RSZ0gOGQ1BhWALRHU8tyX
	 OAbcXLsOiJ713YKQ1JOJM3rco2tMdiblRypjOLT8hYxdK7tkwlBfj7QrB8ihPM49Pm/Bi
	 OOBWDer/pGZLOxUzk3/KRvb1TYMeSsYZHKhJJxRx4LPFB/xzVv3xnP3HO/a+YP6BThr/7
	 32eyYopzVn8q6pb0zn0weVxifZGspXn1ckw6mYfdgeyCdM8og0SSwtW/Iu+rjEENZ3Bn6
	 HxYLpKN8IA1RZ8L8iAT1sj99BzzWjN05tCHsPQa4tVcE2c+t1Da5x/UKztdTz0udm5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=wJnykazy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A00C3606A32F;
	Wed,  9 Dec 2026 17:22:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=wJnykazy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A1E41F00A06;
	Wed,  9 Dec 2026 17:22:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796836943;
	bh=3wJcrlxF7M/qUypDsR7OG3pznQh5cjmDP2Zh/lurn60=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=wJnykazyi3yV5BKvF7cav2wPdiZrDNspThWINeqJVxijBx/KB3Lf4E589lAwc+SSp
	 O+hhgIZN8iaKYGbeLTpodHTDaZm9Jv890vrioz8HDNRgI/3b9roBi0bi30mc29tP5j
	 cBdcaH0pdj97gJlChJDrLjkbYaaqTcQlnRjEt6jQ=
Date: Wed, 09 Dec 2026 09:22:22 -0800
To: mm-commits@vger.kernel.org,yang.yang29@zte.com.cn,xu.xin@linux.dev,
	wang.yong12@zte.com.cn,wang.yaxin@zte.com.cn,stable@vger.kernel.org,
	jiang.kun2@zte.com.cn,bsingharora@gmail.com,brads@mainlining.org,
	dennylin0707@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261022160648.37411-1-dennylin0707@gmail.com>
References: <20261022160648.37411-1-dennylin0707@gmail.com>
Subject: [merged mm-nonmm-stable] delayacct-preserve-delay-extrema-when-aggregating-taskstats.patch removed from -mm tree
Message-Id: <20261209172223.5A1E41F00A06@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: delayacct: preserve delay extrema when aggregating taskstats
has been removed from the -mm tree.  Its filename was
     delayacct-preserve-delay-extrema-when-aggregating-taskstats.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Hungyu Lin <dennylin0707@gmail.com>
Subject: delayacct: preserve delay extrema when aggregating taskstats
Date: Thu, 22 Oct 2026 16:06:48 +0000

delayacct_add_tsk() adds each task's statistics to the accumulated TGID
statistics, but overwrites the delay maxima, minima and peak timestamps.
Consequently, the last task determines these fields, and a task with no
recorded delay can erase an earlier task's peak despite a nonzero total.

For example, a four-thread process has a worker writing copy-on-write
pages and a last-created thread with no WPCOPY events. With the group
stopped, getdelays -d -t 49 reports the following before and after the
fix (WPCOPY excerpt, spacing compacted and timestamp column omitted):

Before:
  WPCOPY count delay total delay average  delay max  delay min
          4103     5163661       0.001ms 0.000000ms 0.000000ms

After:
  WPCOPY count delay total delay average  delay max  delay min
          4101     4680983       0.001ms 0.049292ms 0.000208ms

The timings vary between runs. Before the fix, the zero extrema disagree
with the individual worker's nonzero values. After the fix, the group
extrema match the largest maximum and smallest nonzero minimum across
the individual threads.

Keep the largest maximum and its associated timestamp, and combine the
minima with min_not_zero() since zero denotes an unrecorded delay. Apply
this to CPU delay and the seven delay types handled by UPDATE_DELAY().
Single-task queries still start with zeroed statistics and retain the
task's values.

Link: https://patch.msgid.link/20261022160648.37411-1-dennylin0707@gmail.com
Fixes: 658eb5ab916d ("delayacct: add delay max to record delay peak")
Fixes: f65c64f311ee ("delayacct: add delay min to record delay peak")
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Bradley Morgan <brads@mainlining.org>
Cc: <bsingharora@gmail.com>
Cc: Yang Yang <yang.yang29@zte.com.cn>
Cc: Wang Yaxin <wang.yaxin@zte.com.cn>
Cc: <wang.yong12@zte.com.cn>
Cc: Xu Xin <xu.xin@linux.dev>
Cc: Jiang Kun <jiang.kun2@zte.com.cn>
Cc: <stable@vger.kernel.org>

 kernel/delayacct.c |   23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

--- a/kernel/delayacct.c~delayacct-preserve-delay-extrema-when-aggregating-taskstats
+++ a/kernel/delayacct.c
@@ -12,14 +12,18 @@
 #include <linux/taskstats.h>
 #include <linux/sysctl.h>
 #include <linux/delayacct.h>
+#include <linux/minmax.h>
 #include <linux/module.h>
 
 #define UPDATE_DELAY(type) \
 do { \
-	d->type##_delay_max = tsk->delays->type##_delay_max; \
-	d->type##_delay_min = tsk->delays->type##_delay_min; \
-	d->type##_delay_max_ts.tv_sec = tsk->delays->type##_delay_max_ts.tv_sec; \
-	d->type##_delay_max_ts.tv_nsec = tsk->delays->type##_delay_max_ts.tv_nsec; \
+	if (tsk->delays->type##_delay_max > d->type##_delay_max) { \
+		d->type##_delay_max = tsk->delays->type##_delay_max; \
+		d->type##_delay_max_ts.tv_sec = tsk->delays->type##_delay_max_ts.tv_sec; \
+		d->type##_delay_max_ts.tv_nsec = tsk->delays->type##_delay_max_ts.tv_nsec; \
+	} \
+	d->type##_delay_min = min_not_zero(d->type##_delay_min, \
+					 tsk->delays->type##_delay_min); \
 	tmp = d->type##_delay_total + tsk->delays->type##_delay; \
 	d->type##_delay_total = (tmp < d->type##_delay_total) ? 0 : tmp; \
 	d->type##_count += tsk->delays->type##_count; \
@@ -174,10 +178,13 @@ int delayacct_add_tsk(struct taskstats *
 
 	d->cpu_count += t1;
 
-	d->cpu_delay_max = tsk->sched_info.max_run_delay;
-	d->cpu_delay_min = tsk->sched_info.min_run_delay;
-	d->cpu_delay_max_ts.tv_sec = tsk->sched_info.max_run_delay_ts.tv_sec;
-	d->cpu_delay_max_ts.tv_nsec = tsk->sched_info.max_run_delay_ts.tv_nsec;
+	if (tsk->sched_info.max_run_delay > d->cpu_delay_max) {
+		d->cpu_delay_max = tsk->sched_info.max_run_delay;
+		d->cpu_delay_max_ts.tv_sec = tsk->sched_info.max_run_delay_ts.tv_sec;
+		d->cpu_delay_max_ts.tv_nsec = tsk->sched_info.max_run_delay_ts.tv_nsec;
+	}
+	d->cpu_delay_min = min_not_zero(d->cpu_delay_min,
+					tsk->sched_info.min_run_delay);
 	tmp = (s64)d->cpu_delay_total + t2;
 	d->cpu_delay_total = (tmp < (s64)d->cpu_delay_total) ? 0 : tmp;
 	tmp = (s64)d->cpu_run_virtual_total + t3;
_

Patches currently in -mm which might be from dennylin0707@gmail.com are

hugetlbfs-report-inode-limits-without-a-memory-subpool.patch

