Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797008311;
	b=GsomBuCw7IrHNpZROs7t90MnxTQlcMUucBCY3HIHRnqnpkjnyLy+U8djGF5yDoFCDq0L
	 mAEfnV0lYEg//seTcjg/zqUvX+Q6ocLCf8QnOGoU0ad5Tf5AfP+XkFWlKx4IyBw7JcuFJ
	 d5BxiEzaAn5n9Cd07IeIIdq5UaMWz5BMCCBRt+mjgDZf/cvsH3w80JXhgrok+zULPzrr5
	 gqx6SqLgVXbZohLigKjW2RI0yuBZcaHPi7PcN7Dix4/grvHVLWPObomCkR5hx5Hyh8tiv
	 tkciCUDR22YBVk1/W4TDLsTniHCcVmpIiSLq4bzYRwi5QpY446a4lGsIS+091ItZGAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=c+a0hharbbRiiTrv0QGs4Zqlj9M6oE/y/5amq/yFqhY=;
	b=IMMKNcmYVXwGI7X2bIXD0G1jAr1jkTHaVfv8kzKGZB421CmoT9RDjBOIwcNiOSSUJCox
	 0pKF9SjjwF5uImCMKLgNQyxrkPC5P37zgvKrv1WOsxt+r/Zj4rWIJEw/TqqhDvkCM6Q1H
	 DyylpkTPSTIRU3gbTG7bbHbsHrDTtLjFijSKye+gDyBtx1HB9GqgHFbyeQIcn+RLMZtvo
	 bRwlhG76Dyu/86G1Ivo0dI2cx6YxiigTsgJtV1wP3Rv+QXc/pyx62B12tdAeaW99BS3Nj
	 gyABJFGLJ0Pqgi9Uv5kqAh2zPsd4qRceQkzQOh/y2GCqZcw3SD3ViHdk1S6BT9J8CCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=dArM+sbk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16188606A31A
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 16:58:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16188606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=dArM+sbk
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso8025335e9.2
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 08:58:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797008308; cv=none;
        d=google.com; s=arc-20260327;
        b=pmuyjT+HbPv64E1EwvS0RkiJLo/hqWoucPOxqPhUpl6kbIa6lQkI+B5xio3iRhPfLt
         +8Z30VgI6TW3o4iCni/QodZQVB8LDIrGDjj4vB6t0KzKef+F52C1Vv8EOy/QWRrzfuXa
         YLn4mVMEtqRClHmZPRlI+O9BrRkXV7hmeloVCXdrRNEJyaT6ymCP/ZAZPQJxWRNljrF4
         jncqF9RplyTncArz9ZqrTBvaAj4XqFgCVJ7OI5osBXaWSkBvF2tURetA4lLQvYctagwE
         Rqpx27FM5miyR8fCrJzZqlCuSwlr6a0hyYL55jFbtDTbS0QqoFaM0Fn0mCawQyqSQQdF
         jy4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=c+a0hharbbRiiTrv0QGs4Zqlj9M6oE/y/5amq/yFqhY=;
        fh=7VUxrnTSQlI6Bowuf6iVgg1ZEXBVv1Sr2A2EmBnZ1y8=;
        b=nzPYjvWizvHhBIuS5AXVLqLB+COHkUBCz7NAtc3rjrAQ8mVPrAoPWAJce5+GSM0Nw3
         vh4QpE+vt1EP/PSdlSkab+5fsYXf5S7LJPqH9koKCt87GrpzhyNGsndwyzRu/tf4irdP
         ia7UVbFJnRSKOBTihuBI1qwVT46/KEbnPJsYSfmJxrrSugu1AoYbWJpQtyp9/I1x3MxC
         245EaY0FE/fuXvnOVeYv/uXyomOwRAkegp/lDrpn/MxjBUo5iidaoSK2UKKMzWeJmFo1
         76P409qtXv92/CHjwaOtJCoeyfg5AuYiGuvnXeIomceTi/tdh8vZEL9ymaJDLE/9kGWr
         QyHw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797008308; x=1797613108; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c+a0hharbbRiiTrv0QGs4Zqlj9M6oE/y/5amq/yFqhY=;
        b=dArM+sbkqBIw0nZ4BOjqO11AzszxKqhTP2BY7QlcN8Onk+MibKglNbC7lNm/Uq1aIU
         kc5JOPkE1ybHLgrYvMAQqsHxjQHYfgM////vIOGWTUYyO83mwPOfMe7uL/5zByDlPvJj
         qUmSrAxHoVJenCqvblLP+XEKZ9CBK1uI5sCdhWpI9gWHxk2I7xL0UFCLdasJxIJ3Yrav
         AXow3yWtAPmrF52UI/THrjfKVeU3lQfDh99yRuScSxsZ2iAJPe8+Na6y5Swu+PdYgnVL
         0Gc4gbeMKafkv69y1BayGles3n8MQuk/hp/wzFY2RQDuEidagqOhqAU/aHZveIx22BHa
         cC9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797008308; x=1797613108;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c+a0hharbbRiiTrv0QGs4Zqlj9M6oE/y/5amq/yFqhY=;
        b=jN/oBA6rHFOQ310rjWXX182xi+e0cfau6hkVyf2CU5dktM7Xy0yvtsCS9uA0JRSCBk
         lDiZRzMq+nXU3ZKvYxFSvY6jt4TLzlSKilLfcfWHWBVoaiTcrBVQ0iuBB2GTmzqzYCns
         VntVaqqumCTAcKLMzLYNdSNAQi/ecfY/uX1ZgEdy+Wj36PMj+OEK8rZ72dh/DCWLTQl/
         Rm9HJDbQMf07UgD0rQr6MYr1ehypOHTA6WOgvQ8ChuGj+XZZgSBLRW9klc4teMirsQl1
         eSOxkAXFF50luZZMuMSurUoARh77erpM9DGsBHWPVtkNQ5QzkYcMQd06sJULGtwKo7yq
         buHQ==
X-Gm-Message-State: APuU4Z/TkWnfmaFsQaXcKeOWy/OdVI+JF99V6Va5Ssa32xFHnSGvMN6f
	omAcWePkeuCuXLMtfCH7s7/YeznA6QxoFK1Xv/arsPNCQrRChywJMOtWwPKPLhbq3VVbBCYFSjA
	rEwncJhDveFxh9ObyMmOGt7gUD+GEU1rWLWeLa384q9bBhmwzZafViAYSfQ==
X-Gm-Gg: AZFdTZeomFts5M6wAYngbV8tTBBMmnGq9JUe9p2MbxKsDVP8n/y6bgM7gjyNh5vHcf0
	E4ODD8FEflf4ZU6z+GtwI0QTFCdLUc2eRjO8yjW6pMfKUvxPpebGZ8P6b/PDRbUQgtiPDedsMLe
	2NjbA1xspB5v0Y5lODQm25IK6hjElEdhnLQdvrDeJZJ+dX1u0z4/v5BnXhd30P4Xa5fPlRy0gwc
	IKpurI16r4XUKrny62bEBPscm1Dl0K5LbgklCysJ9ZDgkAIL0Ms3exzibAwQM/fc+wm6kjBjfUC
	DZCMtn17WRlKLJUGPF7ujJq3XHSX+QnimSgiJirfziFSK1wREUDsSoL5Aw8q4YYTXJE4Wd1/rfY
	wBqHMdNjwvsxr3G2oVnldmL/bK6CgJnciXE7yqGzIxG6zVIcvAcVuHfB/4sDLshdA8+5uUh6NvP
	ne73BrBDcGnnQ2ZieJlVpcAcNgcmh8NNgZyS995SGo2UYxCL2RC1GHQiAUzL/o0zGerbHVNejB6
	fqA
X-Received: by 2002:a05:600c:860b:b0:4bc:2600:b6e6 with SMTP id
 5b1f17b1804b1-4bc27ba7409mr63067135e9.31.1797008308478; Fri, 11 Dec 2026
 08:58:28 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261211154059.778777-1-neelx@suse.com> <sashiko-outbox-263882@kernel.org>
In-Reply-To: <sashiko-outbox-263882@kernel.org>
From: Daniel Vacek <neelx@suse.com>
Date: Fri, 11 Dec 2026 17:58:17 +0100
X-Gm-Features: Aa3M54oLuw1xNZ6dB_hOSfhWhN3xMPGu4robKI9HHeaPUEgu8H3Ar7mhEy-c_M8
Message-ID: <CAPjX3FcQpHJyExzd2u=yiArTH4vPrcUZHAEa=NbXMmdpK0y1eQ@mail.gmail.com>
Subject: Re: [f2fs-dev] [PATCH v2] fscrypt: Don't limit filesystem to 8 devices
To: sashiko-reviews@lists.linux.dev
Cc: Daniel Vacek via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>, 
	Eric Biggers <ebiggers@kernel.org>, linux-fscrypt@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, 11 Dec 2026 at 16:55, <sashiko-bot@kernel.org> wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] fscrypt: for_devices() mixes fs_reclaim eviction with
>   GFP_KERNEL key setup
> - [Low] fscrypt: undocumented infallibility and reclaim constraints on
>   for_devices()
> --
>
> commit 1ba776c87d8660d07bb6f9b931c8419402d9906e
> Author: Daniel Vacek via Linux-f2fs-devel <linux-f2fs-devel@lists.sourcef=
orge.net>
>
> fscrypt: Don't limit filesystem to 8 devices
>
> This commit replaces the fscrypt_operations.get_devices() callback and it=
s
> fixed 8-device stack array with a for_devices() iterator callback impleme=
nted
> by multi-device filesystems.
>
> > diff --git a/fs/crypto/block.c b/fs/crypto/block.c
> > index 67df7cdbacaae..f953d859e3cff 100644
> > --- a/fs/crypto/block.c
> > +++ b/fs/crypto/block.c
>
> [ ... ]
>
> > @@ -118,13 +140,9 @@ int fscrypt_prepare_inline_crypt_key(struct fscryp=
t_prepared_key *prep_key,
> >       }
> >
> >       /* Start using blk-crypto on all the filesystem's block devices. =
*/
> > -     num_devs =3D fscrypt_get_devices(sb, devs);
> > -     for (i =3D 0; i < num_devs; i++) {
> > -             err =3D blk_crypto_start_using_key(devs[i], blk_key);
> > -             if (err)
> > -                     break;
> > -             fscrypt_log_blk_crypto_impl(mode, devs[i], blk_key);
> > -     }
> > +     args.blk_key    =3D blk_key;
> > +     args.mode       =3D mode;
> > +     err =3D fscrypt_for_devices(sb, fscrypt_start_using_key, &args);
> >       if (err) {
> >               if (err =3D=3D -EOPNOTSUPP && is_hw_wrapped)
> >                       fscrypt_err(
>
> [ ... ]
>
> > @@ -159,9 +174,7 @@ void fscrypt_destroy_inline_crypt_key(struct super_=
block *sb,
> >        * Evict the key from all the filesystem's block devices.
> >        * This *must* be done before the key is freed.
> >        */
> > -     num_devs =3D fscrypt_get_devices(sb, devs);
> > -     for (i =3D 0; i < num_devs; i++)
> > -             blk_crypto_evict_key(devs[i], blk_key);
> > +     fscrypt_for_devices(sb, fscrypt_evict_key, blk_key);
> >
> >       kfree_sensitive(blk_key);
> >  }
>
> [Severity: Medium]
> Can a dynamic multi-device filesystem like btrfs implement for_devices()
> without an fs_reclaim deadlock?
>
> fscrypt_for_devices() calls device_key_func() from both key setup and key
> eviction.  During eviction, blk_crypto_evict_key() sleeps in
> blk_crypto_hw_enter(), so for_devices() cannot hold rcu_read_lock() or a
> spinlock, nor can it allocate a device snapshot under direct reclaim.
>
> If for_devices() holds a sleeping lock such as btrfs's device_list_mutex,
> key setup establishes device_list_mutex -> tfms_init_lock -> fs_reclaim v=
ia
> GFP_KERNEL allocations in blk_crypto_fallback_start_using_mode(), inverti=
ng
> the lock order with inode eviction:
>
> CPU0                            CPU1
> ----                            ----
> lock(&device_list_mutex)
>                                 fs_reclaim_acquire()
>                                 lock(&device_list_mutex)
> lock(&tfms_init_lock)
> fs_reclaim_acquire()
>
>  *** DEADLOCK ***
>
> CPU0: fscrypt_prepare_inline_crypt_key() -> for_devices()
>       -> blk_crypto_fallback_start_using_mode()
> CPU1: evict_inode() -> fscrypt_destroy_inline_crypt_key()
>       -> for_devices()
>
> Wrapping for_devices() in memalloc_nofs_save() does not break this cycle
> because other filesystems acquire global tfms_init_lock without it.

Perhaps this can be solved in btrfs wrapping device_list_mutex in
memalloc_nofs_save()?

> In addition, iterating devices only at key setup and destruction does not
> handle online device add or remove, so a newly added device misses
> blk_crypto_start_using_key() and a removed device misses
> blk_crypto_evict_key() before blk_key is freed.

Yes. This will need an extra handling.

> [ ... ]
>
> > diff --git a/include/linux/fscrypt.h b/include/linux/fscrypt.h
> > index ecf825cafa6a7..004d924f8e5df 100644
> > --- a/include/linux/fscrypt.h
> > +++ b/include/linux/fscrypt.h
>
> [ ... ]
>
> > @@ -181,20 +181,22 @@ struct fscrypt_operations {
> >       bool (*has_stable_inodes)(struct super_block *sb);
> >
> >       /*
> > -      * Retrieve the list of block devices to which the filesystem may=
 write
> > -      * encrypted file contents.
> > -      *
> > -      * This writes the block_device pointers to @devs and returns the=
 count
> > -      * (between 1 and FSCRYPT_MAX_DEVICES inclusively).
> > +      * Walk the list of block devices to which the filesystem may wri=
te
> > +      * encrypted file contents and call the given function on each su=
ch
> > +      * a device.  The given device_key_func() may possibly sleep so a=
ny
> > +      * for_devices() implementation should call it from preemptible c=
ontext.
> > +      * for_devices() should also return and pass with the first error
> > +      * from the device_key_func().
> >        *
> >        * If the filesystem is block-based and can use multiple block de=
vices
> >        * (other than block devices that aren't used for encrypted file
> >        * contents, such as external journal devices), then it must impl=
ement
> >        * this function.  Otherwise it's not needed.
> >        */
> > -     unsigned int (*get_devices)(
> > +     int (*for_devices)(
> >               struct super_block *sb,
> > -             struct block_device *devs[FSCRYPT_MAX_DEVICES]);
> > +             fscrypt_device_key_func device_key_func,
> > +             const void *args);
> >  };
>
> [Severity: Low]
> Should the for_devices() comment state that it must be infallible and
> reclaim-safe?

Yep. Agreed.

--nX

> Commit 6fe4e4b8259e ("fscrypt: Avoid dynamic allocation in
> fscrypt_get_devices()") made device enumeration infallible to prevent
> use-after-free bugs on key eviction.  Returning int makes for_devices() l=
ook
> fallible, while fscrypt_destroy_inline_crypt_key() ignores its return val=
ue.
>
> If a future for_devices() implementation fails on its own (for example on=
 an
> allocation), blk_crypto_evict_key() will be skipped on remaining devices
> before kfree_sensitive(blk_key), causing a use-after-free in blk-crypto.
>
> Documenting that for_devices() must never fail itself, runs under direct
> reclaim during eviction, and invokes GFP_KERNEL allocations during setup
> (plus checking the return value with WARN_ON_ONCE() in
> fscrypt_destroy_inline_crypt_key()) would make the contract explicit.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211154059.77=
8777-1-neelx@suse.com?part=3D1
