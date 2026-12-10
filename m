Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796905193;
	b=GQmyFXgxHqqEgUiRVUwDWXw52C/+CDmyAUjMwqHaGTGV+lVcmcZBE+ijN+oDktKoSIon
	 Uq6zY4cvIA00s4F82lhBw7qFrGmvhPKb5uXXsdDmV0HeFVfanFBgnoiCaiVA69XRE9Lpn
	 KhcUbBWbjSYzT/+7bv55/TSBQ11ZrpcRcyoELUNK90JDC+PGpjelLuaWRVnHNuzQE21+1
	 yYOFwi+o5dEU9UwIJgIODrDO1ybNKJvDGNVB2UM1jUeXs28oqKLgiNvbZtVVbWUGkD1vx
	 c2TCceiWGmWCHXYFXx0Z9wLdMBVbu2BHumeYlq3d77KI9IWaddnsEM6tYITcL+743rw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905193;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=9LXyTGGuWC0Lq3dE3Ki1XOiTNpGWNnXJy0f7FDW1iZE=;
	b=OBpUfpgS0rn8I5CXXwN+izZjPdJkGpVmhF1eQAD6gIUTaUntkvNuLFjoQOdoPl+uMdJ+
	 q3SOdGIhrHiUpiwJOoP0aQL1aQetvOuUgRLkqark46rvQq0kgW+bFRGYKMufHA8PQr5FY
	 sh4VczPy0ySvfS4GK7wdJGyMosn4AOBQj01CBVy79R7xafP/4slFzdqAZZWxrd0osmEm6
	 R3OrMxkp64O+ekGF7I4sKEe0qrXRMyycfgPIgDFDQDaHikktNpQkWLqcikcK2dlHotxst
	 0P6FaApyC30z0SMCCZr70K2tPr13vL7GYmMgthWY9r1u9+ZUsj3cSciFdVu26Lk7gnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gMJhnoQA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 769C1606A31A
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 12:19:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 769C1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gMJhnoQA
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cc751eddf25so1383772a12.3
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 04:19:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796905193; cv=none;
        d=google.com; s=arc-20260327;
        b=IuhzgIA54HMtBebVFLctKCKLSO/zpwQa5sKnlpwZasoP1f2rCIw4J9WwVfvGm496EQ
         aANsedreGfeDoUiueNFiykw8bvX1v06EllrzZfMPRCn+dXxRy2AurbVivcs5+XDmfkfH
         hQ/ZilV9CLB+RHVaJTUFCcePOJvSWVnksH46RBdaF5GImK1U6LdNZ3PNO8ay0eOIVedd
         T0OVjttzaTKYeHUZBMWR79c0zcB7IOIk8f7zITkFo/guQJWbO+hZMyQhxk+KHO/w1fro
         w0PoCt8EV/op/mBIFUzjQsmsPsENNfPYQwGAW1hMWG0afWeWhW3HKka8rbUwsTOHDCBt
         ksjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=9LXyTGGuWC0Lq3dE3Ki1XOiTNpGWNnXJy0f7FDW1iZE=;
        fh=j7qE0RlvzNR5Qm6xA4ehUDBqPqcz09gsE3Wa6zaxdUU=;
        b=Fj3OHx/6eBt6oFxsP3eXjKXnHeOE2P4Zihx4Aae9dnRw/tAr4j4SwNNlH9F2R7e8/t
         +bbaoifPCT89dUqVQI8okTRrbryu/Efpa0aMsVRaKQTVaza2sCIxa5SuDvnAfmKwftl/
         UBnxndX6lOaTUUkdEjLFzSxNGvN1bqToJPmubgpIwzlCShBN5qKELSc0YP0q8xNaMmzF
         uClmCZcI833OY0s5gnvbVIMh3IO6cXn/vW+Wtjwqbk+QhythceFxhGwdnhLYaL7cdv/3
         iWJeCAB+27L6jiioWsJqYzi9MuHiBHo0UFTkUxchl2CNA81YFIdwv8pTdXdCM+WaMmRc
         vcsw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796905193; x=1797509993; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9LXyTGGuWC0Lq3dE3Ki1XOiTNpGWNnXJy0f7FDW1iZE=;
        b=gMJhnoQAy27g3bEU8U1bd1Jnz35+/gfpvEYd/HwuAWgBsRLyUkgXgzIOhxvhiavur9
         Tc8rQlB8WYjGY2TfgyilzSr6r/aYuTtrDztKpEqYOI9ebpV1HabGYeHmCXOu35yMZn+s
         Kn+cncd3fOfFmVeXwaC0Y66cvjX85pAM+EsfXrGxWrXL39uzvxG60nFZwiDxIkm9B4Dq
         0dC/o/qcJmVoZjfi4JTX6e/VNIbV+2SGJsAoUPQmGXI+dipHLUYCJN5v8PDReer6iPeU
         JXYXrLginmVz1fLNRGL1OSTnvZXVTjshoi1dJTmaTjmkC7g80ZrQPXZvAArSV6u0Cdd9
         +/wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905193; x=1797509993;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9LXyTGGuWC0Lq3dE3Ki1XOiTNpGWNnXJy0f7FDW1iZE=;
        b=RO86jtbnC7fvdIs5V7Dt4CxcXUrKDKxUGpx2+bBZ2B6M8Q36TXfoFZ2oaL/KK5/3CW
         xHAqV4fKa7HoRRJ1CjgX+5ExkgiVzH+bkHjYJgOy/+RiLCjUeZp6faK0USADCloKyLqB
         IyhHTXAaCnN7vK0QAEUVciFxa/GyBSkKT8Gv8x6q8BbAw554M4WaM/ZfY5HN886vJbbM
         vcFUD4z+rPK4yX6s9TCdN8dYRYZ99/jATIJjtZvyrRHwrIEeSlrf+pqPvY8CrA/FIj2j
         Xo0Zf6M31Ahusil+j3U9tn1DY/bEzXT+BIL+fBpEZa4CK75rNpgZZNSsNEXBQMdDqTe+
         LWxA==
X-Gm-Message-State: AB4q+uHpUWtbaHKoF83O7FKxTYvTDm7f+9pyt6QUa/ez23cphJdIOX9M
	ecZVxNUTACU6T2kxUsWQFrz8X3Iu8kDJpRJGfxBsn4/Bsn10N2TBt8KQ1AL/s3JZqqVP8o1Swk5
	kajZhyYoHPjXDItL6yXzs81frL6R4Vroe4cGA
X-Gm-Gg: AZFdTZezmZbwR1rFj7eHbueMk6w8i23e2Q7TUFkK8NzYlIDvvmjCHv4LzaS55CIF7oF
	nAgIkdLKz/Z5zArR51sTOcz5CJFFATNTNsparmvR9rrTPTcKU7fygnasnGNFJktfG4ybwLdHRv5
	1K1eYd8JBBKMQzWuxtJ2d+Ra1lXYnyvdKlP9SmI2mqpTWtFUFQQKqWwC4zluEFr9jnvtGRu6O3m
	zdj0s2WLF8xPj7aeUF11dCiLEiVK3zQzTw3sUJWJaR/uRvFFyNokod9mvyvWs5pB5h6H+mXULh1
	/WyQdZyiAS15xggyk4Z9pC7GSc9RJBBKXpKyrS3m5D9PE5PYZgu6cD77T/gG09F/BCFytDOPkTS
	EOt1Mc8TdfwZ66DuaTxfR5zNbl5d7m9vS7IIyL/1y/3yA1emBR8TDT2O3wXk41LTXq2hvXGiDnL
	0f55RUYxigcpzJ6CGEcy97UUMZXRpvc+kDL9CKylUyvUjz6w/u
X-Received: by 2002:a17:902:fc43:b0:2f0:44b2:648a with SMTP id
 d9443c01a7336-2f42c56a28emr67120365ad.42.1796905192804; Thu, 10 Dec 2026
 04:19:52 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210114805.355101-1-phucduc.bui@gmail.com>
 <20261210114805.355101-8-phucduc.bui@gmail.com> <sashiko-outbox-260978@kernel.org>
In-Reply-To: <sashiko-outbox-260978@kernel.org>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Thu, 10 Dec 2026 19:19:41 +0700
X-Gm-Features: Aa3M54qUa2i5mvrfQOmkg-fMN94XTAjF1SxF7Be7tv9Vbd6F9gDuELZluuHaxfE
Message-ID: <CAABR9nGn2cFEwnKLPpb7h+GYpLGyYBrspoE95-jSa-CG77_YsQ@mail.gmail.com>
Subject: Re: [PATCH v5 07/10] ASoC: amd: vangogh: Use devm_pm_runtime_enable()
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> [Severity: Medium]
> Can switching to devm_pm_runtime_enable() leave ACP_EXTERNAL_INTR_ENB
> cleared on re-probe while the device is marked RPM_ACTIVE?
>

Vijendar Mukunda pointed out that this register write is redundant and
can be dropped,
so I removed it following his review.
