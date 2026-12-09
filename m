Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836953;
	b=JEWAyydz5Ny1LX86k8KoqSH+JNWEwzsx5R2Xed8XgKVC9VIBxqlUcwQc0jtyK042OTqQ
	 uup2qxsEEMTXYoNxnvo+I5gW25cwOUcH7ekE33a8p8A2Z2qHpPIXaSYEf5k31Ze2DnUjf
	 piD6BzmQ+zFD/K9iyW+hDVVtCz7nA2cxn7E6/szOMPJXpwAezWCeMA6tEv6o0peDY1om7
	 m0bv/qJXR7QP0rgbUbF6La9Uc33SgWq8l7HsI+cScEMWXo+aXEApvqb0SvfTnOze/WS9H
	 Hn4Y1mW/DJC6A/VhOlu49G1TvQ6L12ncnIFzZYLYJWuymgAgj/a2Uy/s6+vR0NVU1pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836953;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=4QcXsR5WvAh80Noddc1pnRAV9y4LE727d4FpRevxyF8=;
	b=kqykoccQBGV6RnQW9FsxFYdFiA6DE0U7uS3OrULzVC0oZhiRMXfTOxZqQWUVeQ6EDECx
	 lbCCfFHuCqTEaPPk3wmh+SedMIaC+Q7QsFyMEPHKaals7NrgQMAp8SbT8s2caaOPIkixj
	 9U3S5jSuXd1JDbV1/THxLVPwIcduPjB2w0Nuj2vqqMgoX8PQcBkMfY3TphpOWSbvAZeF9
	 xtQ//Lbs0HzA/YDog9C4PzWyiEa82wzCh2AKZtYys/pa0i8dROfLKiX02E3tbAafuu8Tn
	 6MKlOnAAOKlH/p0TRkkcmMzHR2QjUKlAsgvb5qgLJjBD1LNyPsP7Y28HA9rza32/dWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Wx+9JspH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA516606A32F;
	Wed,  9 Dec 2026 17:22:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Wx+9JspH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80D391F00936;
	Wed,  9 Dec 2026 17:22:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796836952;
	bh=4QcXsR5WvAh80Noddc1pnRAV9y4LE727d4FpRevxyF8=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Wx+9JspHbVMqcBZiBWM2d20LaPq4cJuGLZApJxP0574ggRC7HLs64d2Cnuykpnhs1
	 Bhwq93VbLPPbRl7rdGn+Wa+0HwaB4Lgy1PpTANdqx+V4JDjlqfisoYOTARsCKxDnM4
	 7vB6T3ovrr++anZ43hcfo66grNeS3YuzyQXDY3C4=
Date: Wed, 09 Dec 2026 09:22:32 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,
	shubhang@os.amperecomputing.com,shuaibinglu@126.com,shuah@kernel.org,
	manfred@colorfullife.com,jan.koester@tuxist.de,dave@stgolabs.net,
	cl@gentwo.org,teel4res@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <179328314077.648427.7284615104475689945@gmail.com>
References: <179328314077.648427.7284615104475689945@gmail.com>
Subject: [merged mm-nonmm-stable] ipc-msg-align-compat-version-0-msqid_ds-with-native-ipc_old.patch removed from -mm tree
Message-Id: <20261209172232.80D391F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ipc/msg: align compat version-0 msqid_ds with native IPC_OLD
has been removed from the -mm tree.  Its filename was
     ipc-msg-align-compat-version-0-msqid_ds-with-native-ipc_old.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Cheng Yongkang <teel4res@gmail.com>
Subject: ipc/msg: align compat version-0 msqid_ds with native IPC_OLD
Date: Thu, 29 Oct 2026 07:12:20 -0700

The compat version-0 IPC_STAT path copies the 64-bit counters into the
16-bit msg_cbytes/msg_qnum/msg_qbytes fields without clamping, and leaves
msg_lcbytes/msg_lqbytes zero.  A queue with 65536 bytes, 8 messages and
q_qbytes=200000 is reported as cbytes=0, qnum=8, qbytes=3392,
lcbytes=lqbytes=0, while the native IPC_OLD path reports the clamped
counters and the full values in the l fields.

The compat version-0 IPC_SET path reads only the 16-bit msg_qbytes and
ignores msg_lqbytes.  A caller following the old ABI with msg_qbytes=0 and
msg_lqbytes=131072 gets q_qbytes=0 and the queue stops accepting messages,
while the native IPC_OLD path falls back to msg_lqbytes.

Mirror the native IPC_OLD handling in both compat version-0 branches:
clamp the counters to USHRT_MAX and fill the l fields on stat, and fall
back to msg_lqbytes when the 16-bit qbytes is zero on set.  The compat
IPC_64 branches and the native paths are unchanged.

Link: https://patch.msgid.link/179328314077.648427.7284615104475689945@gmail.com
Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Cheng Yongkang <teel4res@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Christopher Lameter (Ampere) <cl@gentwo.org>
Cc: Davidlohr Bueso <dave@stgolabs.net>
Cc: Jan Koester <jan.koester@tuxist.de>
Cc: Lu Shuaibing <shuaibinglu@126.com>
Cc: Manfred Spraul <manfred@colorfullife.com>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Shubhang Kaushik <shubhang@os.amperecomputing.com>
Cc: <stable@vger.kernel.org>

 ipc/msg.c |   29 +++++++++++++++++++++++++----
 1 file changed, 25 insertions(+), 4 deletions(-)

--- a/ipc/msg.c~ipc-msg-align-compat-version-0-msqid_ds-with-native-ipc_old
+++ a/ipc/msg.c
@@ -687,10 +687,17 @@ static int copy_compat_msqid_from_user(s
 			return -EFAULT;
 	} else {
 		struct compat_msqid_ds __user *p = buf;
+		compat_ulong_t qbytes;
+
 		if (get_compat_ipc_perm(&out->msg_perm, &p->msg_perm))
 			return -EFAULT;
-		if (get_user(out->msg_qbytes, &p->msg_qbytes))
+		if (get_user(qbytes, &p->msg_qbytes))
 			return -EFAULT;
+		if (qbytes == 0) {
+			if (get_user(qbytes, &p->msg_lqbytes))
+				return -EFAULT;
+		}
+		out->msg_qbytes = qbytes;
 	}
 	return 0;
 }
@@ -721,9 +728,23 @@ static int copy_compat_msqid_to_user(voi
 		v.msg_stime = in->msg_stime;
 		v.msg_rtime = in->msg_rtime;
 		v.msg_ctime = in->msg_ctime;
-		v.msg_cbytes = in->msg_cbytes;
-		v.msg_qnum = in->msg_qnum;
-		v.msg_qbytes = in->msg_qbytes;
+		if (in->msg_cbytes > USHRT_MAX)
+			v.msg_cbytes = USHRT_MAX;
+		else
+			v.msg_cbytes = in->msg_cbytes;
+		v.msg_lcbytes = in->msg_cbytes;
+
+		if (in->msg_qnum > USHRT_MAX)
+			v.msg_qnum = USHRT_MAX;
+		else
+			v.msg_qnum = in->msg_qnum;
+
+		if (in->msg_qbytes > USHRT_MAX)
+			v.msg_qbytes = USHRT_MAX;
+		else
+			v.msg_qbytes = in->msg_qbytes;
+		v.msg_lqbytes = in->msg_qbytes;
+
 		v.msg_lspid = in->msg_lspid;
 		v.msg_lrpid = in->msg_lrpid;
 		return copy_to_user(buf, &v, sizeof(v));
_

Patches currently in -mm which might be from teel4res@gmail.com are


