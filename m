Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635827;
	b=iu564vgmVVv+D96g+N4k7XPl/4hspib+ApnnBJuYDRG2f2UJa9CwWaS0c7/IIGpeQEZF
	 fy748iITiep+vaWZynjAelK9+9cPqBXXqfsFyG7TQMXHGiLNOkVvs5IqDXhdrMO99jEWw
	 jdF5LeAXteQu5tYl87PIR99L7s79zX+mYfHhUncjTnl5AJ61zPFlnd29hGHS3iKQfnVtD
	 EdMaQRRakWP46nTJ5Ygll46YmAl70aRTzWZhfHXQe2v1+65BBNkM7nJPEr38GtPSccLwi
	 QJ9WPg2zwy1ZBkiZcNKKEE8L2T94puGMcqyXAHRhUbcLtRn+yHaQ5oxKuRS/IZldz9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635827;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DUG1V6g4i1wnxhUpFTMO8w1mvN9iDWzdes0qs1Mib0c=;
	b=UFvmP+ckKiR7LZ4SosueJ4c1gSBy1iIUu5CtqUy5p6kBEW5kk1BJkbSg9bbv8l9XM4ad
	 n45T7EWQww3M03QB5McFTg8EjIQfjGnjDBwGcmikmPnNUI+iF7WqD4Gz/UMFZNdEDOcRV
	 TjFoAoJGHhjD99G0ryzAQ/Z3N5NzcilYmlbBLoPcrcPzaSjbskYzMk4pVCTfZndXw8lE7
	 tXdOedE/OVF7OW7XiJxKaNyrIOl1hXsYpCGRXiqPYi1c1i/Ih1MdwSigXvdHxp2hwowRe
	 5PS6LsAHuG+OwGd3/8TON1w7D2+Tkrf86SPKwhMnmtKGdVIdf2LOONdjpuzQRrEz8YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RzUqOrBR;
	arc=none smtp.remote-ip=91.218.175.163
Received: from mta0.migadu.com (out-163.mta0.migadu.com [91.218.175.163])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 896B3606A697
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 09:30:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 896B3606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RzUqOrBR
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=so/DOnNx0ToX4otxrOtXMpoO0fOoSRQzhdkUcfyKsaA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796635823; v=1; x=1797240623;
 b=RzUqOrBRrPaoI0Udf14NOsrcr9mU7p354bym5oAXlwNXie6fOhIaE5rBqG9McK56TI+y7w4F
 SUdFRsX//eDPsqxaN20HfYBhtpLhp3tEYAGc70M5VPeFQaJip5oTDIH+HVRPxiT8ht61a5bew2C
 hEri4GDtPcdwQ1omCLa9LoVs=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 34db76eb0ebc4b43;
	Mon, 07 Dec 2026 09:30:21 +0000
X-Mizu-Trace-ID: 34db76eb0ebc4b43
X-Migadu-Flow: FLOW_OUT
From: Mengmeng Zhao <mengmeng.zhao@linux.dev>
To: sashiko-bot@kernel.org
Cc: dri-devel@lists.freedesktop.org,
	linux-ext4@vger.kernel.org,
	media-ci@linuxtv.org,
	nj.shetty@samsung.com,
	nvdimm@lists.linux.dev,
	sashiko-reviews@lists.linux.dev,
	tytso@mit.edu
Subject: [RFC PATCH v4 09/13] iomap: don't fallback to buffered io for dma-buf iterator
Date: Mon,  7 Dec 2026 17:30:12 +0800
Message-ID: <20261207093012.186688-1-mengmeng.zhao@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-243800@kernel.org>
References: <sashiko-outbox-243800@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Mengmeng Zhao <zhaomengmeng@kylinos.cn>

-ENOTBLK tells the file system to retry the write as buffered I/O.
A dma-buf iterator has no pages, so it can't fallback. Return the
real error instead.

-ENOTBLK from the file system's iomap_iter_next_fn callback becomes
-EOPNOTSUPP if nothing was transferred, while a partial transfer still
returns its progress.

Only files with a dma-buf I/O tag reach these branches.
XFS and ext4 add the tag in the last two patches.

V2: remove mapping -EBUSY to -EAGAIN under dma-buf, which will trigger
ASSERT failure and an infinite loop in xfs_file_dio_write_unaligned.
(sashiko review)

Signed-off-by: Mengmeng Zhao <zhaomengmeng@kylinos.cn>
Reviewed-by: Li Wang <liwang@kylinos.cn>
Signed-off-by: Anuj Gupta <anuj20.g@samsung.com>
Signed-off-by: Nitesh Shetty <nj.shetty@samsung.com>
---
 Documentation/filesystems/iomap/operations.rst |  4 ++++
 fs/iomap/direct-io.c                           | 12 +++++++++---
 2 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/Documentation/filesystems/iomap/operations.rst b/Documentation/filesystems/iomap/operations.rst
index a5784dee0850..8870ebfcffcb 100644
--- a/Documentation/filesystems/iomap/operations.rst
+++ b/Documentation/filesystems/iomap/operations.rst
@@ -519,6 +519,10 @@ Return Values
    cache before issuing the I/O to storage.
    The ``begin`` or ``end`` functions may also return
    this value.
+   A dma-buf iterator cannot fall back to buffered I/O: a page invalidation
+   failure is returned as is, and ``-ENOTBLK`` from the filesystem's
+   ``iomap_iter_next_fn`` callback becomes ``-EOPNOTSUPP`` when nothing was
+   transferred, or a short I/O if some data was already transferred.
 
  * ``-EIOCBQUEUED``: The asynchronous direct I/O request has been
    queued and will be completed separately.
diff --git a/fs/iomap/direct-io.c b/fs/iomap/direct-io.c
index 1cd907204501..a8848b597081 100644
--- a/fs/iomap/direct-io.c
+++ b/fs/iomap/direct-io.c
@@ -717,8 +717,11 @@ static int iomap_dio_iter(struct iomap_iter *iter, struct iomap_dio *dio)
  * the correct total number of bytes transferred; this is essential for
  * completing partial requests asynchronously.
  *
- * Returns -ENOTBLK In case of a page invalidation invalidation failure for
- * writes.  The callers needs to fall back to buffered I/O in this case.
+ * Returns -ENOTBLK in case of a page invalidation failure for writes, and
+ * the caller needs to fall back to buffered I/O.  A dma-buf iterator cannot
+ * use that fallback: the invalidation error is returned as is, and a
+ * filesystem -ENOTBLK becomes -EOPNOTSUPP if nothing was transferred, or a
+ * short I/O if some data was already transferred.
  */
 struct iomap_dio *
 __iomap_dio_rw(struct kiocb *iocb, struct iov_iter *iter,
@@ -832,7 +835,7 @@ __iomap_dio_rw(struct kiocb *iocb, struct iov_iter *iter,
 					 * the caller tries again.
 					 */
 					ret = -EAGAIN;
-				} else {
+				} else if (!iov_iter_is_dmabuf_map(iter)) {
 					/* fall back to buffered write */
 					ret = -ENOTBLK;
 				}
@@ -879,6 +882,9 @@ __iomap_dio_rw(struct kiocb *iocb, struct iov_iter *iter,
 	if (ret == -ENOTBLK) {
 		wait_for_completion = true;
 		ret = 0;
+		/* a partial transfer is still reported as a short I/O */
+		if (!dio->size && iov_iter_is_dmabuf_map(iter))
+			ret = -EOPNOTSUPP;
 	}
 	if (ret < 0)
 		iomap_dio_set_error(dio, ret);
-- 
2.43.0

