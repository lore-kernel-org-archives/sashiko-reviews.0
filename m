Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797003582;
	b=ek3zr0yr5xEGdIdPCsOoLo4zpjxhKA/VMJKvk7iweskQd/TSvp2sqn2xjIM6bkWivH4c
	 hd9sG6lpKsewqrJqtSUhvQfq7smQbghkO6IEGxbmfQQne6LdpL/ZMnuCgK0y4BMMXQuig
	 tLwbA8K45GBzxQP7u1HJk7pQgutlvFnyGMDXwC6ZPIp6fFtGg2sY5ZJvnbyxztfgbdzcy
	 1Qizba3phdzLpJai22ODJLVm5lSBIUK/lYUxWqB0jWRjMO70CO46jh6dMW8kKmsYNqCPP
	 z1bsrrPfoBJWWR5ARXUZkLThVZP2pwDl8VeWJftcL9s+Z+pEMmWKkMMjy181Gyw4gIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003582;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=3ORLfOo5rLN1zhfHyxn2hy6dNTaypnsOrxh6is3Z59A=;
	b=oW89p7+Z25JL20/I1wWOknOMjGnL2//kjywia5cIrsrNoEkaDpnuNRzCK6QJrYQn4nlN
	 +q982KYY/MJzAn1AD72yOjmM3NerqUeTgxKpcMF/RwiIHWgB/ZmdPfcyoYO+WCp4PxXi1
	 NynPqv3P4r0YugFrQhR/EYqheb75mNm9J6pOogw6JcDj4YxeT0tE1DtbSsJZkiKl/kWQm
	 1M1W24j4NyMOrU7LgHLcCsoZJeQWQgCQghE92BdYNWdbw63Lya2YyIaqG90+/dN/RFG0L
	 HHjEGGKEFXs4JSpm9Kh/uyQoQ8No6d4L+c2nWXuthOU8Q4EgQp7fQRJ80trr6tqpj5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=NheehdNz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADD9C606A31D
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 15:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADD9C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=NheehdNz
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso796138f8f.2
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 07:39:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797003580; cv=none;
        d=google.com; s=arc-20260327;
        b=XMjdzXtuVQKpnGIwUQwH09CBtUjtnZXop1AaqbAp7JHtXkY139if3vUKs6ZIihs5xi
         YHbSH9jYPqN6GyEETf2pdmTcQFILwFqQJuB6XMqTr+F6hW6S52izCWnt+Vn2xZXFUGVP
         XjNFykYFpuIttzIvnO3wnKhzHuClSU4xqvhBa2zihK35DjrwyZ6ptZVJiQk7LG9aIYEc
         wr+bIbjA1sTYXi07ZLtXPoFyEpbRM5yVWCeLORspuna4x93ejU6NdG6z5BH/oonbqhjQ
         rTxc2DOhslecfB0FOX/FujVT4KUrnH9Wri3eQZYoCbZLAlHOW8+FaQyGFxCpuWoKrhN8
         P8Nw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3ORLfOo5rLN1zhfHyxn2hy6dNTaypnsOrxh6is3Z59A=;
        fh=O224eXYnidHt7/XCq9Whi7HPslFlh1Z19XSxdcqaNLM=;
        b=JmjPQvaSyMLe2Sd7J2E2uAxKvSiNTHYjyiTrU6N91b5CExIJOVRnes3zv7fqkeAmmQ
         HnvCeBfCTFQce6tpDHn0BJ7j8lHWUN7Zhujq4F2HJKODLbxiGMMfmGK4DCvzFwvL9xdj
         S1t5jDUNW0VBnHa1hyh8iKnpdOTOI0Dj2AtaWGgU0W59yOfKhypbjGd3ZyRTOk1U0GVT
         AUZpGpUTN6dX4SX7i0HoP2XiEuZAlWhDj11BCyU4vCGXw+eaL2jGr7btuZ1XYAr4EGRc
         tvqIjT/SYTFyHyTqQM15ZyuFhhsqjQWFlM8bNA9ur40OTxvUOEGmz34oXgJ5XjPumO+Q
         jqXw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797003580; x=1797608380; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3ORLfOo5rLN1zhfHyxn2hy6dNTaypnsOrxh6is3Z59A=;
        b=NheehdNzk4tDMoHBzFQfaph/hy80D1e60K/2X2S9bfHKc5iF8GAx0ry1oBnKk7UlbD
         ebKeq221Jw+PVq9C87lCBXYcWBV7GYOgLozhjitSFmDRekQnpBMpsrCnPhNYfGUwPDQA
         /v2KtW8ngcrO3SFMCvl+i8/odmrH+ta+kkAFChStXj+/dA0B0vTjYEOjFpmYXoKIj8EA
         UEOWIfMZ9+u0CKUZ+r6V7X+U8vF/oSe4E74ZbRy1uaqaewxYcrRwhqfn68YXJGbU7Iix
         UiOPOIjNzCSQcVKAN22oKlr/2f48hlBKEPfr+SnKBD+ejj5L/m9lvTu4M1yn3aC0QdFc
         dc1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003580; x=1797608380;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3ORLfOo5rLN1zhfHyxn2hy6dNTaypnsOrxh6is3Z59A=;
        b=K2kIA6waHKlEIqkUcy+EP/4mC5wIDkKrm/Ik/64QVfp0ziwUPJmy83J+293v3QLQRV
         9NeKoAztAXQeEcWJsvRkddqomHuqn4YqMrNbduq43/ZyIA0DGVSjfCyR43UBARRUqtmB
         asN32Q9khEid7lL2plzcCt5AyKlZUGawfMJg6e6UAri+Iw3X1qMbraFTZf2JBBBoU6cZ
         fKRCCwd6YvaCuGnzfyAL0NIwQeJ0ge6vAq0gIhS9lP/ZVAyuTJQFLIlhGhrMb5J6+OPm
         HRofMAEVRepgRcbcv5VQ2tsYe8b/3OVxEwg9iKVIDytSuPl+dAE+llKJmjgfgAYSjNuY
         4wMA==
X-Gm-Message-State: AB4q+uEL00KsDQCzClHNlF9upaje5iN+pEase9UO8BmX+j4/L5wX8rHM
	IT6Un2ig5mmzCHs0PDX2lW+5onzifjFApKpXDqXNFm01MsdERGxGKtnXeL4d7Hk/zkXhx2y8WQt
	0v1vB2rGvfluPstZCiKz/HqJY32NQBRagvXkak2Mdqy6pOYMz4xrYA4I=
X-Gm-Gg: AZFdTZfZqohAu1oJx6NRDZpDXRBPIna2zeBtdsoqd5LAdvL/ivax/w2BoIx/nD7Vi4/
	suZhtGUQ9UZW9DI8CJsr0phNLH22W04DBD572fVqNgbrjH95fG3vesF5xkJJ0//Zp6YISMP5yC4
	8VGjObYodwBX0iZwoMc9r+Es9fWbyosOqQ1D/dXnNkdhar7s+FrPB3zgsQUZhfOrRRwsaiykUA/
	TXMhjL0cuY1teANfHd9E8nyjw1oC99L3yLI70Cl/lbe2e+I7FJbq162E66+aYGGKsebqX8xa7lU
	SAPYqOBWogGYK2flPeKe+iH8+oO59TsaKkDcm1dNurw31pvCg0F0mljVziGRQnxEklFfSXfwLOQ
	nSeFkTV3UjwH1SW8z7Su+JJNBJCpYksYLxQD41YlxY/dD8n+VcbzEQE57JwJtDdtzSch1G8ml+R
	1QLK2ywGs/iwLUtGLIqZgJRWfVnAGQZdUHN/hbpIl6u7MqBg1yA8NcYLk=
X-Received: by 2002:a05:6000:2912:b0:4a9:dcdb:2e11 with SMTP id
 ffacd0b85a97d-4e33ec5962dmr6337665f8f.41.1797003580052; Fri, 11 Dec 2026
 07:39:40 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261211124133.758578-1-neelx@suse.com> <sashiko-outbox-263436@kernel.org>
In-Reply-To: <sashiko-outbox-263436@kernel.org>
From: Daniel Vacek <neelx@suse.com>
Date: Fri, 11 Dec 2026 16:39:28 +0100
X-Gm-Features: Aa3M54qYZCJ6p4hi4LN9a_maeNCA7SbeQorjNWMkAoDeOKOzZdHSvmAnL2GGpvo
Message-ID: <CAPjX3FdO2hhk9uhFb953mQJDZuBv8B1UrYXpbr_A3iofkN0iQw@mail.gmail.com>
Subject: Re: [PATCH] fscrypt: Don't limit filesystem to 8 devices
To: sashiko-reviews@lists.linux.dev
Cc: Eric Biggers <ebiggers@kernel.org>, linux-fscrypt@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, 11 Dec 2026 at 13:50, <sashiko-bot@kernel.org> wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] fscrypt: missing struct blk_crypto_key forward declaration
>   breaks builds
> - [Low] fscrypt: for_devices() lacks locking/no-fail docs and leaks
>   internal args
> --
>
> commit 39c25c3b529cd96bc5fe2a07deddb3c379449768
> Author: Daniel Vacek <neelx@suse.com>
>
> fscrypt: Don't limit filesystem to 8 devices
>
> This commit replaces fscrypt_operations.get_devices() and its 8-device
> stack array with a for_devices() iterator callback so filesystems can
> walk their own block devices when setting up or evicting inline
> encryption keys.
>
> > diff --git a/include/linux/fscrypt.h b/include/linux/fscrypt.h
> > index ecf825cafa6a7..815fcef509148 100644
> > --- a/include/linux/fscrypt.h
> > +++ b/include/linux/fscrypt.h
> > @@ -52,11 +52,12 @@ struct fscrypt_name {
> >  /* Maximum value for the third parameter of fscrypt_operations.set_con=
text(). */
> >  #define FSCRYPT_SET_CONTEXT_MAX_SIZE 40
> >
> > -/* Maximum supported number of block devices per filesystem */
> > -#define FSCRYPT_MAX_DEVICES  8
> > -
> >  #ifdef CONFIG_FS_ENCRYPTION
> >
> > +typedef int (*fscrypt_device_key_func)(struct block_device *dev,
> > +                                    const struct blk_crypto_key *blk_k=
ey,
> > +                                    void *mode);
> > +
> >  /* Crypto operations for filesystems */
> >  struct fscrypt_operations {
>
> [Severity: High]
> Does this break the build when linux/blk-crypto.h has not been included
> first?

My bad I was building on v7.4-rc3 with additional patches on top of it.

> include/linux/fscrypt.h does not include linux/blk-crypto.h or
> forward-declare struct blk_crypto_key, so using it in the parameter
> lists of fscrypt_device_key_func and for_devices() creates distinct
> prototype-scoped types.
>
> Because fs/f2fs/super.c never includes linux/blk-crypto.h,
> f2fs_for_devices() declares a third incompatible struct blk_crypto_key
> tag and fails to compile on the device_key_func() calls and the
> .for_devices assignment.
>
> Adding a file-scope struct blk_crypto_key forward declaration, or
> passing a single opaque void *data pointer instead of blk_key and mode,
> would fix this.

I was already considering opaque void *args to address such an issue.
I'll change it in v2.

> [ ... ]
>
> > @@ -181,20 +182,20 @@ struct fscrypt_operations {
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
> > +      * a device.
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
> > +             const struct blk_crypto_key *blk_key,
> > +             void *mode,
> > +             fscrypt_device_key_func device_key_func);
> >  };
>
> [Severity: Low]
> Should the comment on for_devices() document its locking, no-fail, and
> error-propagation contracts for future multi-device filesystems?
>
> Both callbacks passed by fs/crypto/block.c can sleep
> (blk_crypto_start_using_key() acquires tfms_init_lock and allocates, and
> blk_crypto_evict_key() calls blk_crypto_hw_enter()), so for_devices()
> cannot hold spinlocks or rcu_read_lock() across device_key_func().
>
> fscrypt_destroy_inline_crypt_key() ignores the return value of
> fscrypt_for_devices() and immediately frees blk_key.  for_devices() must
> not fail or skip devices on its own during eviction (including under
> reclaim), or blk_key will be freed while still in use.

This matches the former behavior. No changes here. This patch does not
address such scenarios.
We can take on this later.

> The comment should also note that for_devices() must stop and return the
> first non-zero error from device_key_func().  Replacing blk_key and the
> internal void *mode (NULL during eviction) with a single opaque
> void *data pointer would also keep fs/crypto internals out of the
> callback signature.

Already done for v2.

Thanks,

--nX

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211124133.75=
8578-1-neelx@suse.com?part=3D1
