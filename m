Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798583396;
	b=qWS/uiZ4r6H87Y3TmcmxZHJNgs3qSaN4CGobr30aBDcCfWtYIO0+uNQhJhs3mwvw7jHb
	 bz4ppHUWSh0Y2bujhzK3L3IC4RYNO4NdIGWtpYUyNE0Uk3K+VdzF8tmPLonYFfWMwHHps
	 erzlvsOh6J5nnKk69dGkbqkyYgR1q3cRpXVN64pgb5ooPU9sspAtPKvlPlUp5bmt80WNB
	 iGs3dFY4jbuMYu/9hSGY7/gSgRpI9UghpXiCG3hJtqGCk2kJy0UgLna/jLhN7PcO79LIP
	 2/nQjiKqXXGePif45VECzkUYcxN8iVpidY4tE0QyiiRu9c6ANLNCA8ptmvQlazgF52A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798583396;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=X0EBBGREoBgTW6NhAy4EiuvLS4SOFRO+pDxBhX/+SOA=;
	b=rIxJVWHLmTLo1xMSJdJFm81xeajP3IwL8YcG/3gqWXkQL2FCRAaONt370r6W48txpJS4
	 TFUsWNvCCeEtllDrUsbgzykRK4rCYpwxnoKfHDkwQe0OeJddJdWIIvZHc8kgYcWqVfH1a
	 HqIq7bZuK/qhYMuumwT+gpQiih3+CQ7+Y14Ts8/e07NN2hMSU0gkR6GVA4H7yLf/62DtW
	 vN6Hodp0CXGV8yKiE/gNQjCFhNNzu533DHoUTy7MfCD7vRgtB14S2vhtZ3KYW+V/P5J5a
	 Za1F/vaAwcBbIBhE5N0YU7nMroaW6EqvMcPWAywAVz9wKgY1dIEFFDQMG9jIAjvyAwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=yuHSCOJi;
	arc=none smtp.remote-ip=185.70.43.97
Received: from mail-4397.protonmail.ch (mail-4397.protonmail.ch [185.70.43.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F261606A31F
	for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 22:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F261606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=yuHSCOJi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798583392; x=1798842592;
	bh=X0EBBGREoBgTW6NhAy4EiuvLS4SOFRO+pDxBhX/+SOA=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=yuHSCOJiq4SDszSHfztkwIKboCtQegeP9/EDQb87paGzSno/H2XzwtyWf7Kj3YSqJ
	 NwUsYnXQbcEsY+O0HsMwClBQ+/5qgt5kI1L5cOVWyc6QCLK9BJMRykFUFfsrcqrf0u
	 iH7//NjGimtn6CR9nilrSnxYSCIQBM+Q8oD1MvIOBHpl6G1z3p7KQYQVi60gzDFYXP
	 KtNSFALG+62J0XNywfHVLkB5jaY2+7Ewx4s2eZnF/ho1S2CI1UpJ8jzhnAqp/zZRmf
	 LmT0qTNQfpjoUFZ/BS3aFuiOckSmfCH08hmSsbjKvWFNBh8vM9IDlS9P/1tAMbErUD
	 +Vtbt3ie9VDhA==
Date: Tue, 29 Dec 2026 22:29:48 +0000
To: sashiko-reviews@lists.linux.dev
From: Miroslav Cimerman <mc@raidlab.org>
Cc: linux-nvme@lists.infradead.org, Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>, Jens Axboe <axboe@kernel.dk>
Subject: Re: [PATCH] nvmet: retry a buffered request that was only partly completed
Message-ID: <x4gYGE5oashiXV2iNKKpAaEWSlPb7_2t2zqB2l6-vJRXRVuvrQ4V1E3eMIy6sQF0MZJpbdHaGROINqpgKZGjTjSn35IZOCw5B3dQiija19k=@raidlab.org>
In-Reply-To: <sashiko-outbox-292091@kernel.org>
References: <20261229204753.4136459-1-mc@raidlab.org> <sashiko-outbox-292091@kernel.org>
Feedback-ID: 232820807:user:proton
X-Pm-Message-ID: 7f9bd118a3b9c65ed349fa193bf536ec14859467
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

sashiko-bot@kernel.org <sashiko-bot@kernel.org> wrote:

> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] nvmet: nvmet_file_execute_io() replays partial buffered writes
>   from offset 0
> - [Medium] nvmet: full retry after partial NOWAIT I/O duplicates copies
>   and FUA flushes
> --
>=20
> commit 372886fd4fc4bccd26c9bfe28769a766f3012b90
> Author: Miroslav Cimerman <mc@raidlab.org>
>=20
> nvmet: retry a buffered request that was only partly completed
>=20
> When buffered I/O with IOCB_NOWAIT completes only part of a request,
> nvmet_file_execute_io() now returns false so the request is retried in
> full without IOCB_NOWAIT on buffered_io_wq.
>=20
> > diff --git a/drivers/nvme/target/io-cmd-file.c b/drivers/nvme/target/io=
-cmd-file.c
> > index a2f89ff46229c..ba800470bd1be 100644
> > --- a/drivers/nvme/target/io-cmd-file.c
> > +++ b/drivers/nvme/target/io-cmd-file.c
> > @@ -193,6 +193,10 @@ static bool nvmet_file_execute_io(struct nvmet_req=
 *req, int ki_flags)
> >
> >  =09ret =3D nvmet_file_submit_bvec(req, pos, bv_cnt, total_len, ki_flag=
s);
> >
> > +=09/* Only a part was done without waiting. Retry the whole request. *=
/
> > +=09if ((ki_flags & IOCB_NOWAIT) && ret >=3D 0 && ret !=3D total_len)
> > +=09=09return false;
> > +
> >  =09switch (ret) {
> >  =09case -EIOCBQUEUED:
> >  =09=09return true;
>=20
> [Severity: High]
> Can replaying a partially completed buffered write from offset 0 silently
> corrupt data on filesystems that support async buffered writes?
>=20
> XFS and Btrfs both set FMODE_NOWAIT and FOP_BUFFER_WASYNC.  When an
> IOCB_NOWAIT write W1 dirties earlier folios [pos, pos + ret) and hits
> -EAGAIN on a later folio, xfs_file_buffered_write() or
> btrfs_buffered_write() drops the inode lock and returns ret.  Returning
> false here queues W1 on buffered_io_wq with no range lock held:
>=20
> CPU0                              CPU1
> nvmet_file_execute_rw() (W1: A)
>   nvmet_file_execute_io(..., IOCB_NOWAIT)
>     xfs_file_buffered_write()
>       copy A to [pos, pos + ret)
>       xfs_iunlock()
>       return ret
>   nvmet_file_submit_buffered_io()
>                                   read R1 [pos, pos + ret) -> sees A
>                                   write W2 [pos, pos + ret) =3D B -> ok
> nvmet_file_buffered_io_work()
>   nvmet_file_execute_io(W1, 0)
>     write A to [pos, pos + total_len)  <-- overwrites B with A
>=20
> Both W1 and W2 complete with NVME_SC_SUCCESS, so the committed update B
> from W2 is silently lost even though W2 started after R1 already observed
> W1's write.  Advancing pos and the remaining bvec/iter state by ret (like
> io_uring's io_write() does), or skipping IOCB_NOWAIT for buffered writes,
> would avoid re-writing already-published bytes.

The case that Sashiko points out here (A written and read, B written,
A written again) needs 2 writes in-flight at the same time, and to the
best of my knowledge the NVMe spec does not guarantee any order of
these [1]. It seems like this would be an issue only for a misbehaving
host, right?

Either way, would you like me to handle this? If yes, I would do the
position advancement as Sashiko suggests.

> [Severity: Medium]
> Even without concurrent writers, does retrying the full request from offs=
et
> 0 duplicate work on partial reads and FUA writes, and bounce EOF reads
> unnecessarily?
>=20
> On a partially cached buffered read, filemap_read() has already copied
> [pos, pos + ret) into req->sg, so replaying from pos rebuilds req->f.bvec
> and copies that prefix a second time.
>=20
> On a buffered FUA write over XFS or Btrfs, nvmet_file_submit_bvec() sets
> IOCB_DSYNC alongside IOCB_NOWAIT.  Both xfs_file_buffered_write() and
> btrfs_do_write_iter() call generic_write_sync() on the partial prefix
> before returning ret, so the retry re-dirties and flushes [pos, pos + ret=
)
> a second time.
>=20
> Finally, filemap_read() returns -EAGAIN rather than 0 when blocked before
> copying any bytes, so checking ret >=3D 0 instead of ret > 0 also bounces
> ret =3D=3D 0 (EOF) through buffered_io_wq before it still fails with -EIO=
.

Yes, the ret > 0 check would be better and save a "roundtrip" before
returning -EIO.

[1] NVM Command Set Specification revision 1.1, section 2.1.2 Command
    Ordering Requirements

Thanks,
Miroslav
