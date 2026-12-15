Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797329682;
	b=SOHzrLfaCH9LgPyritl0blgb6Xqzq4ZBnjiYXAct+SsSTLJ2RPXA3707IA+9YUtzLTIY
	 kcKASuy+/mRtzRTifdBGSyU1YgUANblqaWlVseVAE7HJp6dTHDWjEUZVfr1ed7BIFc9Ca
	 pO79YmYeIwZQEyiwYoxYTYlgP5bMBajVHLxunQcjqL8xnE9OLoIlzSPWUp0BvfLVCb3Vw
	 JAEKm5UFZE6SUlRlU3VTRJ3vJtA9ToaDmWMqY39VK23tz7VQH9/VwhcRgrpR58S7VqClK
	 9TyQjyGa8xgX0Socd+M2orZR/4BeJe3Z9f2xJ3QlNStacuk/R2TYCmQ5jIc5dA/+Mqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329682;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=qlYr2OCmpl9psdqGkBo5agIDX4H17Qe7M0Az6GKOPOg=;
	b=beD6rPafoAjQQzCiqDROj2F2aFaMTgl0cDOprmMAHe4AHZfEQT6fnA2ExtZSshGiunzU
	 s0F+JCd6Xk3v9uwOsXsGofJIAlKicj9TB3IuDeV7I3MY5/dh03KSugE0UParkiBLFKa0h
	 LQuQ80sQrbnZkCfkqYl7PtYAovTf9cra0CceXCHvJYIN5IrixAp+P/AhMyG8JQYx2owlK
	 ooRhUQbcOacSyecRv8MULkcowtsgIPTLdps9YbOBySLDX4Zu8k14+ez03roxsmP+LhMIF
	 RTL0g7HaDMSQelkiM0H9NUtfV04fMRpoY5rz0KfPCIfMH7el+2+tJoifhEyLJJUKNmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lJcqM/xJ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 343B1606A336
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 10:14:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 343B1606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lJcqM/xJ
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b360828905so5148457b3.2
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 02:14:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797329681; cv=none;
        d=google.com; s=arc-20260327;
        b=ktTcEosn8mveicQOpRDUuHse6iwWOSL03swcR7QToXWSMO8Ujqxg1GVxTaaHP58sLB
         bmZvFXVO82lL5HBBobZQAkNNRfAsAnGqSk2ac7UfRmngHNmsve1K+Qd1EYXyqfkxFqxH
         lwvWhcypJag4F4kRwgI2ZF3CHguVfWnNf9n/Nr5Dxk2RuyAi+dRDp2QgHU7SEBqQgybM
         Jx07rPvk43GkCVMfPuGk3v+Z0qtW/g0YdmJVEVLYwMayv4vuP8EHrOCdPfWqXkMIyK8y
         QsPJXh1lulM1xiZJB3B0mMIFwQ01ztuj4Fdjqwzc7pwmv4MkqPGO2Z78bFoL8mkQ0gzQ
         53JA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=qlYr2OCmpl9psdqGkBo5agIDX4H17Qe7M0Az6GKOPOg=;
        fh=MdFYD5YuG1iaRgxvL37aWntcQDxBJ7QWngs0hTTG3uc=;
        b=bWpwxEg84hWjYMjPsB4DNXzHj72FeozH1wYD3kzo7SCeAObpJDiZycft6jgPquYcqo
         3SlU4U2NtGFdbjzipllU4lNtL5T5T8PJLubILTz2NxWUIIX3HxtzG91Bpw3Nu7vaXuzf
         SB8gCuzs9W6CYQv/HtPRofl77qHKjua8TUPxoiL0k0tCmKgty8Gd3YCrdrKTFr/LgVKv
         R3Za3+Deo+1jqjrbT0Aolk0yTXHFADD0Fkpe2bpzZN+19nUiDTGzKMJ1Iai7kybZqfxO
         4OnlmxwtbZmhGLoZ89blb365TbiQCiEQa8gaDzzOduSXN2+oUvBiOT/om2rUrV6yGDJ2
         ai6Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797329681; x=1797934481; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qlYr2OCmpl9psdqGkBo5agIDX4H17Qe7M0Az6GKOPOg=;
        b=lJcqM/xJiL2TetygkLpGIuakaCT6+DLNnXnp8b7gIoBUIhQIpkGms7Yq4nEVrHYN5X
         CbTh8bhMrduc6HdK4X8IzLsxVdrbHR4XCmCwHiqNsr/XD0ypF5Sal4j1Ll201qGoJqxp
         FC9m6DwQUZWgTT6VE7kiQo62dkd9NoDtrJHvQLvtNtF8Cwc1N+w9+7kmEY58lLMPkGA2
         MAh1kpVlpWZUHajBF6HN1dGt0iyopAKouyWZdiy6OGaJxc86piYHs04xmFqU8MiAbZws
         cfVuV7jhIBkJA3YBVUVag+b6d5dlsknpDyX+6aoAnAH30nUT3QxdchBtoCdDQRG0CKU+
         dSmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329681; x=1797934481;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qlYr2OCmpl9psdqGkBo5agIDX4H17Qe7M0Az6GKOPOg=;
        b=OKHRgYRdhP3uqEDipk+6FNZQegi01NSZbJlSS2/DzRwAhw96TxNLnH8rJC21Hfxk8b
         IA6aDv8DiJFy0XX8sCOdzIWhH9b5zEL+cdlBbO6fpthUaI/QwaGhmQWQxL1weiTxVuX5
         W+Fww2lJZMPLNk1RVTdwjpFI9KYL6jIXeUx5XE0APLPWkXXgsOp3tTMm0hLuHS3UD2kY
         zCpZovS5JKjahw0mYrVe93I/8qjAnr+IRr0qpyLX+BB1CxL/Y9EZAyz7uznOowZaxAOj
         l5VunKAFRFfHwqiz6iN1gZompKNPZAM3tMlKx1rQ5hM9oyZJg134981ap+GIPlUdahDN
         HQSQ==
X-Gm-Message-State: AB4q+uFU4D62FlloKCZb7gPBznnd2PhEfQtCzBgel7Rqr3dFwqR4zUQn
	D5CXc7j46lEHtAtyLUhkUvx7X9P41crDZyePjBreC58TV6gY0gmO9ZI/0y0tDZVv4/xPHqDjhuP
	EmJCi9ePb9rMRFAFli8YCCHno53XftO5tCGSg
X-Gm-Gg: AZFdTZeBmHx2HgCSfjxx+e0aB6/Ib/CeVZD0LWhGMG/UGy/N6eQiTz2o0oVapVKygZe
	IlI3s68CfnUyyoKTAd0B0cuCFlZSPlbGoJ0l9QPutXXNQGaPlu+JfdIEvTKtLrrR5bpeZyB04yC
	jEmEvL14l1VsWbgVSu/GHR+UOKMV3Wrjflq9tNt/EMu6Ob1DpW42yCS14CCs3VDnbnt/Kec70cJ
	7+B5xIJyqF/T0XyZvwalYytNKldjOf8nQE5aVjwhEKTrcSkOQ0pAbGZBX15v5uX5wt06OmgTw7M
	wM1xvFhnamv68H840CNb0+wMQ1zwvFBQRvfEtz0ZH99Etql0c4l/EuTfmPLKJUdLmZrXWNEGDQp
	dTfoliZTLGYKdEwWe8p6rBNQSeZr9LneVjWZPzwsY7bt4WRcuDMV0wqDCUty+sG4iv3WrTkjuKQ
	LB6P36lekEn0wqJHnk5M/fT09PzO9fAFk0T9MKQz8nkNC9Gt4uj0C+rj6xGSnRxMG/UcyqVl91Z
	NOqh/A0tOiyHGS2Qd2d55pscNrHhNNkBBFcfuappg==
X-Received: by 2002:a05:690e:4845:b0:67d:bb89:acba with SMTP id
 956f58d0204a3-68067e1fbf9mr1761921d50.74.1797329681205; Tue, 15 Dec 2026
 02:14:41 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 15 Dec 2026 02:14:40 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 15 Dec 2026 04:14:14 -0600
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Tue, 15 Dec 2026 02:14:13 -0800
In-Reply-To: <sashiko-outbox-267504@kernel.org>
References: <20261213-mt7620-ethernet-rfc-20261208-v5-0-a301d5ab45d2@gmail.com>
 <20261213-mt7620-ethernet-rfc-20261208-v5-2-a301d5ab45d2@gmail.com> <sashiko-outbox-267504@kernel.org>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Tue, 15 Dec 2026 02:14:40 -0800
X-Gm-Features: Aa3M54rcxs5rlYVf6D5HNxlUWj2nugEbqFl4_uY2TTannDvYzf9wii8R1TZfHZE
Message-ID: <CAKb52URkGFwvPZWviqkJfUDDxzO6GoiVGQ9ssSeZGGsQrqLp4g@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v5 2/6] net: ethernet: mtk_wed: serialize
 hardware lookup with teardown
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

> Can a racing mtk_wed_attach() still win hw_lock ahead of mtk_wed_exit() and
> leave the caller with a freed struct mtk_wed_hw?

Thanks for pointing this out. I agree that hw_lock only protects
lookup and assignment. Rechecking the ops pointer would reject an
attach once the pointer is cleared, but a client that attached
earlier can still hold dev->hw after the mutex is released.

I have dropped this patch from the MT7620 RFC reroll. MT7620 does
not use WED. The MAC teardown patch keeps mtk_wed_exit() ahead of
freeing the MACs on removal and also orders it that way on late
probe failure. That ordering does not protect the lifetime of an
attached client.

I have not reproduced the race on WED hardware.

Thanks,
Gleb
