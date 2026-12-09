Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836947;
	b=LmjbP82hX00BryQann8zvrFZl5rj+W97OtoZKQ61z7DtuKNs56aO2gfpi5DlPRgF8Ama
	 /4vlK2htzft3QXTUpKFSHFCzO5nhPacBfQzZbytIPoKjNQWZIhlgjo4zzEmKHxrQQCcHz
	 CYQPPuOPie9cqMNi2N3g46JcHfUC4ziPAVQAdyizGZthgP0eL1n3LJqIolhwqaWzy8PRX
	 s3CY7YgzE9tyryQncqBtd/WTN3MgyYgzbVpCVMncUqGaM4EM4L/+dTO38CvAlPZ+PVgHs
	 T0hjLy/miI5lFjLY2WXD63atq8lPq/k8zXmgMpfArjOwTwdH3iHl7tJaY1TlmE3gmuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836947;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=E7AIMzoxsgSJra2hrvc1MVNNbz2LtR6POrz2dkiH7iE=;
	b=FztX9gZJqmUNj/jo9S8zZoyK60wa+/nemAyva/tDzNIMNjLMQjglNVCFs40s90H/I6yR
	 DB3Joi8oqPa+w6tBTFQANsVWtDinsaO/eG2xGb+Ty3+N0PfSUJjdp8Wq9ZxgPeA9KPB3k
	 5M7LsA3CFs9BiV3DkXkLhwjGMCeiJhFjsyZN+/WBWBcGW+S/+EXhomm3fDGHOQdOE1VDU
	 bXkh2bTe6LYStxrIZBU4l7IqTcSLgMzbZvtCvWZ2Ifq7aY8D1xpFwiuFzVHMAHNiaaW0O
	 ZPfosrCeWPn10bsxbWByO6Pi53by43fZYk8/ssc1l8WQRN5xmylOhdbkfE95UAktZ8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=GIjZfx6o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2B6D606A32D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:22:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=GIjZfx6o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4906F1F00A04;
	Wed,  9 Dec 2026 17:22:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796836947;
	bh=E7AIMzoxsgSJra2hrvc1MVNNbz2LtR6POrz2dkiH7iE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=GIjZfx6oP0ZDh8lrroi3/Kwac0LwGxVWJnXqTD2as/H3zVxi/J7ZZYjXWIeYgmQbN
	 Ym9C2mfKVD/ra5kCpdBrCy89P8972xq98gK4bRrJ2QevSy29LG2DuLNfuNI2J6L/OL
	 kIvZljytnEz0wTaKZS9mrPC9cNvFD2+3xqoSrShw=
Date: Wed, 09 Dec 2026 09:22:26 -0800
To: mm-commits@vger.kernel.org,brauner@kernel.org,oleg@redhat.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <atObuVZXbl9n-zFq@redhat.com>
References: <atObuVZXbl9n-zFq@redhat.com>
Subject: [merged mm-nonmm-stable] proc-use-pid_has_task-in-proc_inode_is_dead.patch removed from -mm tree
Message-Id: <20261209172227.4906F1F00A04@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: proc: use pid_has_task() in proc_inode_is_dead()
has been removed from the -mm tree.  Its filename was
     proc-use-pid_has_task-in-proc_inode_is_dead.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Oleg Nesterov <oleg@redhat.com>
Subject: proc: use pid_has_task() in proc_inode_is_dead()
Date: Sat, 17 Oct 2026 18:00:57 +0200

to make it more readable and consistent.

Link: https://patch.msgid.link/atObuVZXbl9n-zFq@redhat.com
Signed-off-by: Oleg Nesterov <oleg@redhat.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Christian Brauner <brauner@kernel.org>

 fs/proc/base.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/fs/proc/base.c~proc-use-pid_has_task-in-proc_inode_is_dead
+++ a/fs/proc/base.c
@@ -2064,7 +2064,7 @@ out:
 
 static inline bool proc_inode_is_dead(struct inode *inode)
 {
-	return !proc_pid(inode)->tasks[PIDTYPE_PID].first;
+	return !pid_has_task(proc_pid(inode), PIDTYPE_PID);
 }
 
 int pid_delete_dentry(const struct dentry *dentry)
_

Patches currently in -mm which might be from oleg@redhat.com are


