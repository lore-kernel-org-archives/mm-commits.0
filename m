Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065585;
	b=FYSaEJJYOgZ2PUpuIFeAy1MeejMU7TBz5KlDPbe9O3dWqpr69nOCijuZcXUtYR1+9yOM
	 +/LeR2jc5Yq8Hc5PSWp/tLMaW/4Qd4/oipycNbtn5/TZpaMUfHkhFOn4CXKMLDf4kgEQs
	 +oPXTWMnZZ0MWkgFyqnPWFNT3yUJ4EdXX+DMtDhbrOFBaHtz9PxoixjBx/taAsVKYqQcT
	 t5VqL43XDGvjXWTSTN6+cN6etZO5iaWnk4g75//exX8OSlTJrwNCWL98pyWOT3IWrN9eb
	 yPZr7r+LVNf53WGw5OdolZgxzgQSzOks+ksUFO/VmD6n8DKn+voKX9JUdCeCXUNyUgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065585;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=dZDuw5PX7ljZyH+W0b4f1TO4UQlkXEE8qEdLAVJvBvo=;
	b=5tOW/hc081Ta4FMK56GnvcIj/U+QBQiYsmgI3/CfV5T09f4VYI8L+fUI5vQjwERmW2vx
	 nlpMOjpM3U6ikoC5q2uIl2xdkP4jO9fM8OdG1PxB1CDdDQmNsclbl5J/NCmc1dlPzNQBW
	 O/eEBXSiGn9Rsb7+teIKUiY/GCzFdFgpsHA+3VIJ+d1xfdNX2xJAvVnjrqzLISEDykfcj
	 7DkuyQslep4x+GFGuvLUywTBTsee8Yi85OTPIU5+CbxLjW3HHBHurMttu0/0EHJ7DhF3H
	 a5siNwmgwQdxFEY4Tt+zc1uXOf8JtcOTClUQBHlqXnLZcaxsFOpf4B4Zm8L/9tL24Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="co9ZQ/j9";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D826606A31D
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:53:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=co9ZQ/j9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 653991F00936;
	Sat, 12 Dec 2026 08:53:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065585;
	bh=dZDuw5PX7ljZyH+W0b4f1TO4UQlkXEE8qEdLAVJvBvo=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=co9ZQ/j9CibgKAEIDPF6XssiK/4YOu4X/bX5+3Y8fHklujep81EJ0GrjN/7CsbsbA
	 mcnT592lr4d7eQLZlbL6WRSq6gMSZZRyVRb1E7fcwU+8kyUva8Dn/k8tXbfD7ntuPE
	 0a/M22oij2K8Nb5EtVebjPBxV+u3UQTcoDxPXkM4=
Date: Sat, 12 Dec 2026 00:53:04 -0800
To: mm-commits@vger.kernel.org,jm5905938@gmail.com,sj@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261203151352.731319-3-sj@kernel.org>
References: <20261203151352.731319-3-sj@kernel.org>
Subject: [merged mm-stable] mm-damon-ops-common-use-probe-hits-weighted-sum-in-damon_hot_score.patch removed from -mm tree
Message-Id: <20261212085305.653991F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon/ops-common: use probe hits weighted sum in damon_hot_score()
has been removed from the -mm tree.  Its filename was
     mm-damon-ops-common-use-probe-hits-weighted-sum-in-damon_hot_score.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: SJ Park <sj@kernel.org>
Subject: mm/damon/ops-common: use probe hits weighted sum in damon_hot_score()
Date: Thu, 03 Dec 2026 07:13:51 -0800

DAMOS finds memory that is eligible to apply the action, using DAMOS
core filters and target access pattern.  If the total amount of the
eligible memory is larger than DAMOS quota, DAMOS selects memory to
apply the action based on their relative hotness and the action type.
For migrate_hot action, hotter regions are selected.  For migrate_cold
action, colder regions are selected.

The hotness is calculated using the age and the access frequency.  The
frequency is counted by the traditional access monitoring and saved in
damon_region->nr_accesses.  When DAMON is configured with data attribute
probes and probe weights, it runs in attributes-only monitoring mode. In
the mode, the traditional access monitoring is skipped and therefore the
access frequency counter is not updated.  If the mode is enabled at
runtime, the counter would have a stale value for the remaining
aggregation interval.  Though the counter will eventually be reset after
the aggregation interval.

Assuming the counter values are zero for the above mentioned reason, the
prioritization logic will show all regions as having zero access
frequency.  For actions that prefer hot regions such as migrate_hot,
regions of shorter age will be prioritized.  For actions that prefer
cold regions such as migrate_cold and pageout, regions of longer age
will be prioritized.  No real access frequency or the attributes
monitoring results are considered.  It is only chaotic and useless.  It
could be even more chaotic if the counters have stale values.

In the attribute-only mode, probe hits weighted sum plays the role that
is similar to that of the traditional access frequency.  The adaptive
region adjustment logic uses it in the attributes only mode.  Do the
same for the DAMOS quota region prioritization purpose hotness
calculation.  Replace the access frequency with the probe hits weighted
sum for the hotness calculation in the mode.

Link: https://patch.msgid.link/20261203151352.731319-3-sj@kernel.org
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Aveline Noir <jm5905938@gmail.com>

 mm/damon/ops-common.c |   23 ++++++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

--- a/mm/damon/ops-common.c~mm-damon-ops-common-use-probe-hits-weighted-sum-in-damon_hot_score
+++ a/mm/damon/ops-common.c
@@ -165,6 +165,25 @@ void damon_hugetlb_mkold(pte_t *pte, str
 #define DAMON_MAX_SUBSCORE	(100)
 #define DAMON_MAX_AGE_IN_LOG	(32)
 
+static int damon_freq_subscore(struct damon_ctx *c,
+		struct damon_region *r)
+{
+	unsigned int num, denom, samples_per_aggr;
+	struct damon_probe *p;
+
+	samples_per_aggr = damon_nr_samples_per_aggr(&c->attrs);
+	if (damon_has_probe_weights(c)) {
+		num = damon_probe_hits_wsum(r, false, true, c);
+		denom = 0;
+		damon_for_each_probe(p, c)
+			denom += samples_per_aggr * p->weight;
+	} else {
+		num = damon_nr_accesses_mvsum(r, c);
+		denom = samples_per_aggr;
+	}
+	return mult_frac(num, DAMON_MAX_SUBSCORE, denom);
+}
+
 int damon_hot_score(struct damon_ctx *c, struct damon_region *r,
 			struct damos *s)
 {
@@ -175,9 +194,7 @@ int damon_hot_score(struct damon_ctx *c,
 	unsigned int age_weight = s->quota.weight_age;
 	int hotness;
 
-	freq_subscore = mult_frac(damon_nr_accesses_mvsum(r, c),
-			DAMON_MAX_SUBSCORE,
-			damon_nr_samples_per_aggr(&c->attrs));
+	freq_subscore = damon_freq_subscore(c, r);
 
 	age_in_sec = div_u64((u64)r->age * c->attrs.aggr_interval,
 			     USEC_PER_SEC);
_

Patches currently in -mm which might be from sj@kernel.org are

mm-damon-core-use-pfns-covered-physical-addresses-for-eligible_mem_bp.patch
mm-damon-paddr-return-pfns-covered-address-from-damon_pa_phys_addr.patch

