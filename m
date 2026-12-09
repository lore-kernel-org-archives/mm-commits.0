Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837042;
	b=vJREl8i7zWvFzduX02sWymZbVMflK/WqhDFjCzAo6neQoG/Ao1B8dWlsme75A+dO0Dru
	 ZuTlePMIEfzZ3eVf65MAo1M1UGeQe8FCzBgHFuUzUSgNgvQnfxBLA0NJjvChFd/lIew2E
	 fWtNTz/RFLGRQZypaYiMCQ8VGYoLZkmt8PDaZ/URYCKqVccwXKlOeu0DvfUhXrHuDLN+G
	 oqkHIj3sEtUokaAvXs55e7OZel+v7w34k6ir2fzcPAzUqzGzwzEWVvwHSKrywkwTpJbgg
	 zbzrhBlyK0b125WzZwqb+QRjHMgAt1ArPnQ6oSFfNz79ygdY/RJ/LwaUinPzRGgWs7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837042;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=MWul9gzxnUBhYvN6uKutG2UADHWSKkjKG7Yob7keGlI=;
	b=K+GPOqXMCu3KZgIO8jmch85hChe3uWWK3VbcXYwnOpCcXe2oqm1Sc3fsnMUsxV4rDz5m
	 2Ej1m+jNSojQsEi0yLS/z/bI/6lvK/C7UI7xaXikh5SJwI8mY+Pg/U3CH2jXqzQlU06YT
	 EXGbR7istctFrPYM9VHGW63KaGvYK7H1lxHQ8V229FG9kRNvS1ur+IyjP6Z1Eox1sta27
	 KbqUenVHa103xkBKf+V22XA+/4wh/VzsWiXIHBwfJ5RdFU/gaGTp+11ay7uujghxvcwZq
	 p7/y5uvlSS4Pd1z7HU4VLhx63SZIWVxPZ07s/eawhDv2mrfPyD/S7Tyn3Gs3cWHzqNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=kiqdRK4Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 347BA606A32D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:24:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=kiqdRK4Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00F871F0092B;
	Wed,  9 Dec 2026 17:24:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796837042;
	bh=MWul9gzxnUBhYvN6uKutG2UADHWSKkjKG7Yob7keGlI=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=kiqdRK4QlIUHe3PN/Tkmb2Qn7Ns34yBocB5muS7BsN4NkijGYOsNSyU4CjsVXrEki
	 iHG7jtPvErCtEgoqRpERszYC9EtU7NdgpQlkWhE7rnUwkP3ZUp+L2XQMr2Js8r/162
	 DzYf/kGsmMYIWMkgm9YiNEPcm42Chc8OesjbZdls=
Date: Wed, 09 Dec 2026 09:24:01 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,jlbec@evilplan.org,
	heming.zhao@suse.com,joseph.qi@linux.alibaba.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261109122121.21473-29-joseph.qi@linux.alibaba.com>
References: <20261109122121.21473-29-joseph.qi@linux.alibaba.com>
Subject: [merged mm-nonmm-stable] ocfs2-check-fast-symlink-dinodes-in-online-filecheck.patch removed from -mm tree
Message-Id: <20261209172402.00F871F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ocfs2: check fast symlink dinodes in online filecheck
has been removed from the -mm tree.  Its filename was
     ocfs2-check-fast-symlink-dinodes-in-online-filecheck.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: ocfs2: check fast symlink dinodes in online filecheck
Date: Mon, 09 Nov 2026 20:21:18 +0800

Wire the fast symlink guard and its two sub-checks into the filecheck
validator: an i_size beyond the space available for id2.i_symlink, and a
target that is not NUL-terminated at i_size.

ocfs2_dinode_has_unterminated_fast_symlink() bounds its own strnlen()
against ocfs2_fast_symlink_chars(), so this caller does not have to rely
on the size check having run first to stay inside the inode block.

Link: https://patch.msgid.link/20261109122121.21473-29-joseph.qi@linux.alibaba.com
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>

 fs/ocfs2/inode.c |   24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

--- a/fs/ocfs2/inode.c~ocfs2-check-fast-symlink-dinodes-in-online-filecheck
+++ a/fs/ocfs2/inode.c
@@ -2141,6 +2141,30 @@ static int ocfs2_filecheck_validate_inod
 		}
 	}
 
+	if (ocfs2_dinode_is_fast_symlink(di)) {
+		int max_inline = ocfs2_fast_symlink_chars(sb);
+		u64 i_size = le64_to_cpu(di->i_size);
+
+		if (ocfs2_dinode_has_oversized_fast_symlink(sb, di)) {
+			mlog(ML_ERROR,
+			     "Filecheck: invalid dinode #%llu: fast symlink i_size %llu exceeds max %d\n",
+			     (unsigned long long)bh->b_blocknr,
+			     (unsigned long long)i_size,
+			     max_inline - 1);
+			rc = -OCFS2_FILECHECK_ERR_INVALIDINO;
+			goto bail;
+		}
+
+		if (ocfs2_dinode_has_unterminated_fast_symlink(sb, di)) {
+			mlog(ML_ERROR,
+			     "Filecheck: invalid dinode #%llu: fast symlink is not NUL-terminated at i_size %llu\n",
+			     (unsigned long long)bh->b_blocknr,
+			     (unsigned long long)i_size);
+			rc = -OCFS2_FILECHECK_ERR_INVALIDINO;
+			goto bail;
+		}
+	}
+
 bail:
 	return rc;
 }
_

Patches currently in -mm which might be from joseph.qi@linux.alibaba.com are

ocfs2-dont-bug_on-when-a-group-extend-leaves-too-few-free-bits.patch
ocfs2-validate-chain-allocator-clusters-per-group.patch
ocfs2-check-chain-allocator-clusters-per-group-in-online-filecheck.patch
ocfs2-keep-sub-page-overwrites-of-written-blocks-on-direct-i-o.patch
ocfs2-write-the-dio-zeroed-head-tail-buffers-out-before-completion.patch
ocfs2-make-buffered-writes-wait-for-in-flight-direct-writes.patch
ocfs2-use-kmemdup-in-ocfs2_filecheck_repair_inode_block.patch

