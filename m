Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798645380;
	b=tdr5VoDbvNFW+El8BNdo6CxGNmzNySpIz4ggAG0Nv7sAyXU5+0eAvVNk6GwoOeUpc711
	 5Nk1zy0ZwxESZSgp4tceRGDRL84m+R6WaSy+uItlhtkItMw1g9+m3r3oBtDacko95k28S
	 9WbuCMwmLcCOEqJCDAdzycbEZ+X4atKD4ddyOYr9ETCmaJxdfHaV+DuUDphApTJYU1k1g
	 MKTaDa5XTdFN9aJ+iqwXQIwUiMCKHRYw0MITkfM8CsxiMSzZhrH74ajBSIKTtxCvBYj5H
	 f9eaA5JoM4hvTE5ZhWEsV8+d6PFt2XPgqPoJatvkriAKiHEkc9dCoAv2b9ozXZCiN2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=c6RYmv5QmCGquM70SHeNxv2gmxVkl2hZYpiVNoqGilc=;
	b=5U/XQYQ+lFV1HBiQHqXhKDX6fhMb6oUZk//tbfiMqVf9k626A4afEz40O2QVp+kBWjzI
	 BmYWNF0Eez53ruTVw6EHXSldN7bZ7HVD1fFjW0aBg6+n0EzkTgd+IiLc3IYjXmnqbvAA7
	 7kWeUnGFuXX1Pda+lNYICIvquBqaRBkNeaulJkIho67tnbMItOq383MFvaCzfwi54mZ6b
	 Kk9brUo4CViPfsezpEmSzO+FUv9eVwMbfTJAH3y/ifEKix3YMColjfBdlgRKc9SejutGQ
	 Io5g9mrf/YP7SvbhBMtl9OfEUVWCRJx7JxTmCs6Q2ePPi6HHervTwn2r5V4lyCwVMjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RCacmliR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A673606A31F
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 15:43:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A673606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RCacmliR
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6d02bc3dc44so100383a12.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 07:43:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798645379; cv=none;
        d=google.com; s=arc-20260327;
        b=oSkM3ZEBZMEtVOel/3UdGsG8PPW4jTkFPkLSR3/kcBqHZ6kfiiWekuZ5GOCSq0UqqN
         PCtll13XDWQTJ/qLzOuIA9NQ6m/a2f0x5dAmQRfHy8Q6h/LDLz6HIyjw9+WXoMm8d6W3
         Ely7GNm/rnwc8A5GKowqRtcnhX4jZZLcndjwe80Zqhes1IbBksK4pWo5Y5LerMZYr2Zy
         cg+5XNoey1TEYuc14/5iLeHdc74Xif3ZBHTRR5NhTvYYh+pztwUEb4ZcSYPx6VTSNUux
         KFPydpjy6/OHtE0BV0B0I50ETH8AFFrpcw4CBt82d7R7iy4ltbGGjI0NXD7diw07cFb+
         AGtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=c6RYmv5QmCGquM70SHeNxv2gmxVkl2hZYpiVNoqGilc=;
        fh=+Kn94FVzl6rE7mDhn4pFvEHlRshbQ57dQ5o19v04Oyg=;
        b=eCgB54cZ//RfP4j/3ySGLMfZrB6cV+euvyd5PxxRN7LlBTe/vFgmeKpnLwWVi7P3PJ
         Qm5SddSBv67QP9hC7Cdtpsgzarx3X4/YH0if3h/z2Egfeyng/0GVFs+HFx7PsSrtSbPV
         n5RJ6BY3MtMFnxdCNeV8/bfVqVYseHQDfi7ygqkzeKWkk4oqomihvgSPYn9BkLxiBT8L
         2BP0jdahpdk3G+Pqt5psDC4eKzGOigfNs56aURFYB/ZB9Qd8MxVVLjSZXtHYdgMtK+7E
         rU8bGFDb8buv3FdzB9FTvBB4ckBMRZzRvOv0I6cbB/rrreKSV6Q7RWIG1VIZSPN/WXdF
         jFEQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798645379; x=1799250179; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c6RYmv5QmCGquM70SHeNxv2gmxVkl2hZYpiVNoqGilc=;
        b=RCacmliRf8bgEXUJYG85F7IspsyXeOnOPZtsQOHMZaoUHB0mA9CTFtecAHEYfg6wX4
         6Mqp3iOZLhZskqm059NZ+OlU5ehrBDBPFt5J+Ky+wSYMik8hcqrHpRN9MNhS8610r+8A
         xzC+i106eGsi3Uc8/6F8DSdmgU+iekgc+mo5bBcpmwvVWQCeL7uS9BgI0qLvr3+vxAPu
         GLmsDVDT1HlWnLzteitKcUX9SG/R3yODl344vcEh/RVxc5g3NkzPG22QX6nQvQNRZcQd
         gD7PJocmroRCgkRsk05ZYFCvOF+MHS9cggcWVZqjCQZZx+oRuoaDYV9cipG9NOaeFh7O
         Mr1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798645379; x=1799250179;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=c6RYmv5QmCGquM70SHeNxv2gmxVkl2hZYpiVNoqGilc=;
        b=x+j5aXiamr+fyWQdKq4dTSjPeQrZgqTe2evZ/yTb59jFHJH2Fx6/SchAMDPIg7st5Q
         fpcUJs7c2WhI0dxHvzl/MYribgn/4MaTSrXjFkI3KSTtz3ibdkqLMofUGJcJ04Zejqnk
         OGqU3vucztpaBbmteiES/cz/zMJEjytIusoi/vizt1+VCtoZvBEihEdrN3X6ufjlA6vZ
         pknMykArTnNM30Ncm9xpPbQiaZnmw6Xl+HSVw6LzjO87vJ+BZmrUdT2Zl8vEFZXz1kd/
         In+uSVsdjvdqwXjzCkPja3ZJsyHsIIErG5gWAxuS4beYUYvRCWhxJTa+tilkNYf473ar
         31Qw==
X-Gm-Message-State: AB4q+uGC1wjwHXbmz2xghoq572g0VfC5OKzgWSMp2nIDxzE5hxiAtsgQ
	5vRTpO0UdDtvWWNMk/ZCV07HyRnbEBOtOJoBdSe3NSCeUgj2AZVi2NTt/yi5Kry5EcAVdfexbP1
	LDsYp4/F2MIoVhD8QpBP+qlBOrv38n/X7+SkkxOg+wQ==
X-Gm-Gg: AZFdTZdopC36oqfqikmOc7f7zu2Q0jvBF4pXCVvKn/gin7xSu4Nr8WqeAhxs8aIO4VH
	J/pD8+nMWjWOxipIVJyLaUEfuG/CvpvM4WyN2eopiaLy779iUCP2uwH7tF4Sr3BA8Oyg4TQT1tj
	qec6CxWXY8QZY4/a/xRCw3D/+1ETW+/w2xGTBt7tfN20oRcse7ZnOzsZ4S16BSzHnl1TwQuwC/U
	bKyuw61MheWRi3BMy+dXxhxJgOs/VCm4XFOgPozCfoBWS2YIfeLCy2g60LrAlwjRn1v46gC8Yo4
	BblUoliEDC9qsZDB1ZflDsa//nrC3JRtET6v68iC8XRsXHuo5gjpZnMalUKM7/WVgZMvEonpkPo
	6jMf8JU7m04FVHfwcwbLoO8r8rXwhAgblPDxkITvrSwaSsceo15QxJGMvBo3yQE3v7irZvGsXtf
	WlXWoh1TQxMDlu8dqOMd/b
X-Received: by 2002:a05:6402:c303:b0:6b7:8b02:726e with SMTP id
 4fb4d7f45d1cf-6d266a8e96cmr10689773a12.18.1798645378620; Wed, 30 Dec 2026
 07:42:58 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
 <20261230082334.1664618-8-jerrysteve1101@gmail.com> <sashiko-outbox-292487@kernel.org>
In-Reply-To: <sashiko-outbox-292487@kernel.org>
From: Jun Yan <jerrysteve1101@gmail.com>
Date: Wed, 30 Dec 2026 23:42:46 +0800
X-Gm-Features: Aa3M54rE6RogjRD9ZMEuVuyCYFsuADSd2qcFGyAl3DlvYwpdg5a01s4-UUZdYdA
Message-ID: <CADOC9A9psfHx3pWB=B60=8zmE5nzXwQT_UCOce5r13H-riSKYA@mail.gmail.com>
Subject: Re: [PATCH 07/12] dt-bindings: iio: gyroscope: bosch,bmg160: allow
 falling-edge interrupts
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Sashiko,

> Commit 1f22b1319a86 ("dt-bindings:iio:gyro:bosch,bmg180: txt to yaml format
> conversion.") only converted the existing bmg160.txt binding, which already
> required IRQ_TYPE_EDGE_RISING.  Should the Fixes tag cite the commit that
> originally introduced that requirement instead?
>
>   Fixes: e8379e05e811 ("dt-bindings: iio: add Bosch BMG160 gyroscope sensor")

Will be fixed in v2.
