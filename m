Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796994369;
	b=lA/jHXXlXwDFaCcdtuLTjKK5Qw7wvet446n846exME9mc+6sT2N60MRZL6ICxWTNM3EA
	 SPCuY/E8v0l5No6IWXQPFGb9OI1o3+BXVIOyZ22EpqoaTWR0l6GOs59UMTVjiIc/LhHCT
	 3tdd2iPFZ4arsk6i8mrxHbs78H9s3Axk4GbPxywq9rijvZ5g7JJHJ/2mX8AReiR4Z9a50
	 7rN0ehovtUNQ/1535DiuAHuOh0sMtqPwM4kp+hXl5WeH1mv9AGRZJ5PuOBqosCl9Lktwm
	 NJ/ve+XaEDwNE4l8LrDu9iM/F42vGLyqyTFrc6dVqpozQCuqFW71s+hmkY+v9fFs9Sg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=dCsfdreINm6yrMkSa35V5qmgRMDLvy+3oirXbdZA9iQ=;
	b=Zd8am350N4JUctrrFxrEnzE494AsWWefxOCrsrAvveKKzr4AWDMvQZ7BBXU2T+5imf9q
	 9C47Uyi7lbzQC4TQCUmL9BPcsWVC0Mxv/SkLft0YHVauE7wPwecDa0ZS0GmYJD+eXCe8T
	 iiakUDSGJYgPNOCrJgltCskZwrcQoulOItMjc6DmpWspvh1YH5rkxLKfx9pt89U9ksI3g
	 LwDaWbP8IK3J/NoFG0KkUfPEgFptH8nhyDCf1FIEblKt7IVi7b4CFBt7iUC3ACIBmAH+m
	 aDIzRgyFXNBO7EcmP9Cgr3focKK2prrjIFibDQJU7eSVij2ZqE+dOtbamxGQTI0Cwvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HSvL0B2i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC392606A31D
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 13:06:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC392606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HSvL0B2i
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67990a45e02so648492d50.3
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 05:06:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796994368; cv=none;
        d=google.com; s=arc-20260327;
        b=Chg5Otb4ElJ+8shkVTrs/ObidDUmY3P1yqsrg55DyPFHd4p7JcI+BNMKBHuIeeoaeS
         T5JI+c4WQ7mgKSXmqYpQ2E+lO5TwedF7Q275AJuw2fiE5gr8LJxDDb8vugyyZgn62eVf
         rIqvKIM9rxP1d5KIgLoNiFfwazAkdR/HVnVdcZN1k/71GKFG61kTP+PBdf6Flezbvjoc
         3Gw/vnYBmFEVlS87HnZDk3Xy5LRbg6dpxXlJGpq/mRcuqL0J+oaCqP3WSZrP4U/GaX86
         JM97lWhJhWJpy1AXuTpakJcKK6MPdkg3iyx3hdWOdRqwV+knjCUjRNbEoZRY6M3UXYHy
         26JA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dCsfdreINm6yrMkSa35V5qmgRMDLvy+3oirXbdZA9iQ=;
        fh=qIwY5C2F30xfLyuEXbewLzgOtQhPhAgj6wNTw39guz8=;
        b=BepstRdbh3q/ExqM02g7V8vZ7hiNrI3XS3gM5Wx9NhG1H52XpF2MiOvWOiYoMX/Wc6
         Tkr9zC/V66Z7fSffLuQUWQXAdizg3FHH1oRuwpzf6oNDiCm6eBxDIaABi6MfMQHkLCTX
         X/3ZIVds72wxTy1LgJSe+LiyWg9+Omek45nByFmVC1lq3wkyfoXoZWAPwuqck62WtHuv
         Igjv++pcxoEFBzLJgWGr5kjTjL5CT0yD0AaQtRdMwhbI57udx9Z/zof94jKDEj3h27oz
         x5ODfhJ1DhzxdW0aMZdzUeuD3QU5POYfh3dya7F/diHrBvxe0DErrrcvtOjwZqbVN7GW
         iOng==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994368; x=1797599168; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dCsfdreINm6yrMkSa35V5qmgRMDLvy+3oirXbdZA9iQ=;
        b=HSvL0B2ib4s9QSVWJhkTDJEgS29zRTcBDgm9ZHK9ndmXJ8plsdc+6Kjv1s1nBKLKWX
         Zn8QWC00bUV4KcqH99INeasRojS+xlhK+nRtvDJEh6NFNFEm37f25fswWHaz34c0fOU/
         vcHjfJp7RLOUCNQn8xqxgG5Sf/ziSwvU6npsP50qynsPoVFbH1mhRQQsxaX/o6JNuONX
         XHdJF1PcScDL3fhhPH449dc8mK7h/ITHXP1czNLwMAdmBXVDk/Yi6LyB9dqW3VXdrNGU
         cDXY37Z3tuw5mc7bFAd9833MyLnzkf7GafZf5YYuS1Fctc3kvYj/KoV3CoJDelVgp8Z8
         Je4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994368; x=1797599168;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dCsfdreINm6yrMkSa35V5qmgRMDLvy+3oirXbdZA9iQ=;
        b=Zau7gaNWsrCYDLtrw8wje1MBishHJ7ay53msBuO01mIclZFilYJAdCikXeB6SGrEBc
         FXH8mh1MlCCXACMpK8IGygesYvsqyuPYHrCYP0bpVQKa5NcdMhQ7X2O4zhgAezal3L+h
         PzBacSTj9dqQvb5Uc7F+j7P79w6tBcrFx13ybyXQ+P9R9futmf+QWUU5ekvp14ARjun4
         e9okIRR5l23Stt51hznZa41pLJvutIfsOT60JwukuuB1bw3Q+JA+zcq1rVsU1QwipdTN
         gg2K0upeMPA3SibmbvjKnKw8esr4TA4wNJBjd8qfQxoV1ivHv1RjFLz/x+dLJXkr5vHM
         Fu8g==
X-Gm-Message-State: AB4q+uGEoQuo7Sc8T1MQ4LkFjvfGtEG5JS6dCtuRfjkOTzNmEofqjJOe
	OR5WmpNV7/9Q7JOdgeMIi7bVun2SA+Om+vb+QCL7Iq7vtm7N3mNkCs8la38eopJd4qOIP6y09Gd
	o+qzwKRwB1cpzWhyBa3X5S4SJzfwC4xMnQ5zHZftLcQ==
X-Gm-Gg: AZFdTZdsKXGWkfKR1J0veMrOyO4qv4poVWssstHkAJYWgACGAgpQAxskth0Am5q01mB
	Klq6UxyN4fzuZ8c+w4ySpDzjlBTSdfq47mAFf3o6eKVzeuxiMOrUnb9r8W8qVCHsxMmMoEAQwIS
	ooFcdf7/um72MqBqaLTrSB8Trn6FtXCBEe7kxmvUpHUuhq+4Nfcak1lv2LB6jHlzmo4YM7heWte
	KBTTNvMMBnA0hP2QCEQMiKCWtLIDIcUAOrfrTiRERdefsoQRyLrMrucos1LeS/BkrjJtG5KloUV
	bkC2ooldWOFcdnjtzzB1PjYf/UwsOZ3/4svPL222m1WoTxfitfETcA3ZM/uLKqJTlPb69thkS5I
	M5xHMOiGqOHK+x3IvG3CrcYoo1c4ujJkLpvT0Q1wijZcSSkK0ofQaScW9gh8=
X-Received: by 2002:a05:690e:130e:b0:66d:1877:121b with SMTP id
 956f58d0204a3-680500aa1a8mr2208948d50.32.1796994367701; Fri, 11 Dec 2026
 05:06:07 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210140734.994655-1-a.s.protopopov@gmail.com>
 <20261210140734.994655-2-a.s.protopopov@gmail.com> <sashiko-outbox-261260@kernel.org>
In-Reply-To: <sashiko-outbox-261260@kernel.org>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Fri, 11 Dec 2026 14:05:55 +0100
X-Gm-Features: Aa3M54ohLTyf6AddTCQjb1g624IXfKVK5qZRGvTaZEbefbylxpyraIux3ssaTXQ
Message-ID: <CAGn_ityq62BLnTtafE51bHNAY1+Xd10VVeUdhNFnALLFFrTthA@mail.gmail.com>
Subject: Re: [PATCH vfs.bpf 1/3] bpf: Let sleepable LSM programs read xattrs
 on more hooks
To: sashiko-reviews@lists.linux.dev, Christian Brauner <brauner@kernel.org>, 
	linux-fsdevel@vger.kernel.org, Daniel Borkmann <daniel@iogearbox.net>
Cc: bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Bpf-side sashiko found some issues.

These will be fixed for the next version:

> - [Medium] bpf: bpf_fs_kfuncs_filter() breaks non-sleepable LSM async
>   callbacks
> - [Low] bpf: bpf_lsm_func_proto() needlessly blocks non-sleepable
>   bpf_get_stack()

The 'High' all seem to be pre-exisisting, and we need to address them
as a follow-up in a more general approach, as was asked by Christian
in other thread in bpf list. (The "read-only hooks" added in this
series remove the deadlocks which a program on the hook causes by
itself.)

> - [High] bpf: eCryptfs xattr reads deadlock on newly sleepable LSM hooks
> - [High] bpf: overlayfs xattr reads bypass read_only_lsm_hooks via
>   inode_getxattr
> - [High] bpf: read-only LSM hooks leave bpf_copy_from_user*() unfiltered
> [...]

Cut off the full output, it can be found here:

> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210140734.99=
4655-1-a.s.protopopov@gmail.com?part=3D1
