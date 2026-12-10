Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946238;
	b=aZeIWkHCSextM98ovhwRQjlA3NedvHX2hn1od8BOW2M/GieW3nXuLvSdgaovwUZalM9T
	 nFvcrcyqRKFzAcGgiUmEWoPLgfQqdwroSBlQpyxZex3SDISiw/torth9uAXOhelrsoe3p
	 OK2taOZC3YGcxWf4Sx8eRGk86NYEh0BLP1xlhDvQqpq8FDFrBQw0ob/bQoPdZKGBHj5If
	 Agy3ECq88gvtOGMEOrTXc6BpH/onl5wYpogewgekJduXHE/vcx7vCl6FRfTxFU6giulgK
	 fXQ1Mu/3Dr0gN1TKg7by8n3JGklONIgimKtMFVjFMOtEtTAbMLUTw+E6piK/knFtNeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946238;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=SnJSQfI6wnY/khZagq+Q5K1u1ZhmIcaxqEwhCBIMdSE=;
	b=dFqREvMI0AqEfsEWJoU87gfBI5kDVotAkjK/ALPrtRovdq7wo7YKcTwM9MDz8GLxZqQc
	 tIOjE3UdxRrA3SkRuICpW4vH/EUTSTWTZ0eDeJW4b8IhOagaSlUeONQVBTSf8P/6GTPFB
	 GGQ8x0PF3bt9CEZgffQRBQuVuoC+v776rAv2Q2TJiU5Gu71z0FiDz0uuK5tn2sDU+mya4
	 EWWj3vyT2zr0pzeNe1TEqCfeiDyTOrQFxmbhG8g6cJ2d/f/hUxTzClLRpmewfVeFah4Aj
	 9elnRe3lme+KIHLs+QWw6T9AyqulGuSG3A9o7PYqrmaRZCX9kVRes4hDKqdxdMcR7Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Bz1EOo2S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B58D606A31D;
	Thu, 10 Dec 2026 23:43:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Bz1EOo2S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 566751F00936;
	Thu, 10 Dec 2026 23:43:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946238;
	bh=SnJSQfI6wnY/khZagq+Q5K1u1ZhmIcaxqEwhCBIMdSE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Bz1EOo2SYuAHTJBCEmhQGIDgzv5qJRGdf4DmWzrGGIChNkdvINAyqNtcSIXfq4ga1
	 ZR/YEOaRenF6CGsc88kpdzfTGRBXbPyvjQXUJvRQW9sdb18nQGYi7bklVHPgKkadFR
	 +sloyO745IfAjPPP/eZuk4GCPisOb40ikMlrllhE=
Date: Thu, 10 Dec 2026 15:43:57 -0800
To: mm-commits@vger.kernel.org,
	syzbot+487e39304129321dd253@syzkaller.appspotmail.com,stable@vger.kernel.org,
	mark@fasheh.com,jlbec@evilplan.org,heming.zhao@suse.com,firefly0158@163.com,
	joseph.qi@linux.alibaba.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261125025505.343454-1-joseph.qi@linux.alibaba.com>
References: <20261125025505.343454-1-joseph.qi@linux.alibaba.com>
Subject: [merged mm-nonmm-stable] ocfs2-dont-bug_on-when-a-group-extend-leaves-too-few-free-bits.patch removed from -mm tree
Message-Id: <20261210234358.566751F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ocfs2: don't BUG_ON when a group extend leaves too few free bits
has been removed from the -mm tree.  Its filename was
     ocfs2-dont-bug_on-when-a-group-extend-leaves-too-few-free-bits.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: ocfs2: don't BUG_ON when a group extend leaves too few free bits
Date: Wed, 25 Nov 2026 10:55:03 +0800

ocfs2_reserve_suballoc_bits() extends a metadata chain allocator by
one block group when it holds fewer free bits than the caller wants,
then asserts that the extend satisfied the request.

That assertion trusts the on-disk allocator geometry.  With
id2.i_chain.cl_cpg and cl_bpc both set to 1, ocfs2_bits_per_group()
returns 1, so the only bit of the new group is consumed by its own
descriptor and ocfs2_block_group_fill() leaves bg_free_bits_count at
0.  The extend then adds 1 to both i_total and i_used, free_bits
stays 0, and BUG_ON(bits_wanted > i_total - i_used) fires on a plain
open(O_CREAT):

    ocfs2_reserve_suballoc_bits
    ocfs2_reserve_new_metadata_blocks
    ocfs2_mknod
    ocfs2_create
    path_openat

The reservation runs before ocfs2_start_trans(), so no transaction is
open and no dquot is charged when it fires.

Report the volume as errored instead, the way the missing
OCFS2_CHAIN_FL check just above already does.  The status is not
-ENOSPC, so callers propagate it rather than falling back to stealing
from another slot.  No new unwind is needed: ac->ac_bh is not set yet
on this path, so the bail label only releases the local bh, and the
allocation context is freed by the callers' existing error paths.
ocfs2_block_group_alloc() has already committed its own transaction,
so the degenerate group stays on disk - which is what every other
ocfs2_error() corruption path leaves behind.

Link: https://patch.msgid.link/20261125025505.343454-1-joseph.qi@linux.alibaba.com
Fixes: ccd979bdbce9 ("[PATCH] OCFS2: The Second Oracle Cluster Filesystem")
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: <syzbot+487e39304129321dd253@syzkaller.appspotmail.com>
Cc: CJ <firefly0158@163.com>
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>
Cc: <stable@vger.kernel.org>

 fs/ocfs2/suballoc.c |   14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

--- a/fs/ocfs2/suballoc.c~ocfs2-dont-bug_on-when-a-group-extend-leaves-too-few-free-bits
+++ a/fs/ocfs2/suballoc.c
@@ -957,10 +957,16 @@ static int ocfs2_reserve_suballoc_bits(s
 		}
 		atomic_inc(&osb->alloc_stats.bg_extends);
 
-		/* You should never ask for this much metadata */
-		BUG_ON(bits_wanted >
-		       (le32_to_cpu(fe->id1.bitmap1.i_total)
-			- le32_to_cpu(fe->id1.bitmap1.i_used)));
+		/* Corrupt geometry can extend by a group with no usable bits. */
+		free_bits = le32_to_cpu(fe->id1.bitmap1.i_total) -
+			le32_to_cpu(fe->id1.bitmap1.i_used);
+		if (bits_wanted > free_bits) {
+			status = ocfs2_error(alloc_inode->i_sb,
+					     "Invalid chain allocator %llu: %u free bits after group extend, %u wanted\n",
+					     (unsigned long long)le64_to_cpu(fe->i_blkno),
+					     free_bits, bits_wanted);
+			goto bail;
+		}
 	}
 
 	get_bh(bh);
_

Patches currently in -mm which might be from joseph.qi@linux.alibaba.com are


