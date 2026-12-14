Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272688;
	b=Lxn93W6pNLO4Danhkk4g5iM9zFqPQl3mXDevwlx0Q2XgrGM6PgKZfN6JvgKI61beop8u
	 GPQu6KSJfU+HK0CIrmUWZi7U6Od2X+wpF1QuTNC8xw+q0TFiaBw/LVJ/TuhBUa0n9gNW9
	 rfjRBXL++c+LKgZSiQ8V1RpSKvltE1XjO6tIAioSPeI2lXafvGNZPCe8KP/Fmgtvutiqm
	 HhgZFiYlG0gXbh7JRqMnct2S2Awzu/WWFPMjLlzVv5v8AfYkAQ1nLP//AQ6Y2fmKd9SRo
	 DT0HkPiiFOLURCF/lMJBqGMoQ/91zNreabSiDCD8ICdWoTDT6XoqF5Bc1Rb2WdiBMiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=Hi8ItEm5rSll854PpF7YNcQoQzyEbbIH5hkKycCDDo4=;
	b=N3XZKm/5Cx/apQzajkuFlx0sVLDWD5VBdhA4IPFedV/eeFAaGBYyFn+UiaNYD73cYXkY
	 9LzgLF9t11lrZXZDmMZcy3kmojgwHtO7GTac6lTahwGgttvWh1BfmD4OheSbtUA7wWTeC
	 y8RR8U760gQsbVZdFec7OHREIeNMZROWK8cjEZUfQTX9Anep67QDTnkXPhVApMJsBcl1C
	 hYQAMGkZv2cUYYkXeEHOr2egQCqtZXTqK/WdWjcsx4osCWWJY46xw9HPYSXryROqL0rkf
	 eocjpjxJPGWKvVCW+MCO2unOzL2wd2UaHfxFbgKzYlrE8ywJAjuXWA91ae2vNfnQong==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eg6D6ORA;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC6FE606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 18:24:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC6FE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eg6D6ORA
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f47db694b9so14905525ad.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 10:24:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272687; x=1797877487; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Hi8ItEm5rSll854PpF7YNcQoQzyEbbIH5hkKycCDDo4=;
        b=eg6D6ORAHdVBkQzlVDk7T8KPEqXssieLVE/rJ5kqgCzMRWjb3Js+gqcTD5vhqeFHBv
         HNf2FElwPgHkkEsGKQdqclub0xVSlnX2XRJC/S8lCOV/RoqjKzbCfD6Yuw/xS4yy7l1c
         qRbAVJgamjwRAeIrk93N1mMyDMGfBN/iHSMrb5AnRmT2gJcF/62spz+DX2zjjPoJ7w7k
         7aK74wXO7/ENXx7vMX3QbpIRduhDNCSU52b0YHk1t3kfAxQ1sqMYk1wM68qd2y6wHHA6
         lkgOnJk6yQyd9HJZ503nZgo3BF2pYtPI6EXZ/kiewCFxWUE7V/Ii5mpAQt/QOOlgEByx
         n/Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272687; x=1797877487;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hi8ItEm5rSll854PpF7YNcQoQzyEbbIH5hkKycCDDo4=;
        b=vZUo4Xa1yAM1wu0gIJSnBKCBJ+rL7Pv4UrMJCKo2edZX4+viawNHfvncfR2yafNVbP
         Cms119vVRlYNzxJZ6jFrEWh1SRAKJmvLZRvlzfSAElV4PcX2uc0lWG8JfOkJTWRM3QVH
         09kNf/zWU0V/FOg4lPrBE73D6SwEvt4VcotKwDUoGXNSFYrHdC6aPOax0pI7KlA6ezvo
         8IKBqTvrlkq49OrQFZ6/sGY28REjGz5SOcrGKQeAiAkB4iNc81XK/3YdK8Lr6uaOFL1H
         xb8VS5+ehOhi/UDkNt+53thSba9kOXdqhpkbaMnTWoW2gdx5GdtmKT90h2EO60jcKv4O
         b/mw==
X-Forwarded-Encrypted: i=1; AL+hErHSSmqxKg9NbcFDqSapmRvfrAG8wm5o5lFljmtbiENLp9jWeAwa8Wavn9eKpLyXUd+SCCj99hLt13Z/cq+KEGY=@lists.linux.dev
X-Gm-Message-State: APuU4Z+v66hEoAgg6iEA5QB3VCzAOV/DbOqP5BA57P/p/DxZWCx3lQiE
	32UORShnXT0oFsVDoEqjkcbNksfhzbYTg+XkqOcV1z64QnjBRtrq06Nm
X-Gm-Gg: AZFdTZdp+JM9Rk69ZDAO5et2xo2TNmn7ExG2z8iqkRBAmoF42rG1+02iKBANdQqcnHU
	Kz3BNTy1ewiI19MC+1hGs4cV4v2GyEUuEGUP/cG4ZSEpRMlX5rgRumXLLciXGo/9SpD0VJi7pw9
	n7g59fyo9sUnn8tbIqg0Ds+kcWOUe/V9clBpdQYepIpQK72QhIQv09IQ6IN9mF6dU/S0RsKHiIa
	PBN0KzvcK07uXYYkO12Yx86t5w5yDromB9PvKTZdsdQsHfrcbCLv+AYlqDmujMIoZQZPeat75Il
	fKhLmjuq7CYGDFIadMzZmoeE3poOlETz6ZVey87v6IV06Tj3S/VUoqk/lYN9+zDkMYtxCibMl7O
	rtS+dFl+n6XkrA6GqyEDbn8IbvgnLdN29cCh1NWZwrkimOY3H8ztA+lhh83i1Nyt0SlxUFaBMEr
	jutourEaFIRvKpJDSzFhxn/HhJ3Bbdz1t9rmTBmUnUvGbro0h89xp6aNBCAVQiP7UxkUkVmSU5N
	n/v8znQI3QXCw7b7s8774BDVGgts0qa+TXnzztO3t7SswSpCRZEKNSgedANTv2/gPi2DRZmJWRg
	TyGjd4NVenvOVRJHc80jWOwNhkHlC0/roVQKRdvouHwy/CtirUPyo4LM7Teau6i1sBekPxpxHb1
	W5wmrOfZkD5HpcBVy7+pwxD8XdCXpEMPMP+vm3XAu6wFCiZ7lpiHB4VxRtl0/LA==
X-Received: by 2002:a05:6a20:748d:b0:40a:50b4:2a4e with SMTP id adf61e73a8af0-422f467581amr6246450637.34.1797272687147;
        Mon, 14 Dec 2026 10:24:47 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.24.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:24:46 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 2/2] selftests/damon/damos_apply_interval: handle
 early access_memory exit
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:06 +1100
Message-Id: <179727156615.57.16967254910521103137.b4-reply@b4>
To: Enze Li <lienze@kylinos.cn>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, shuah@kernel.org, sj@kernel.org, 
 Shuah Khan <skhan@linuxfoundation.org>, stable@vger.kernel.org
In-Reply-To: <20261210021206.112209-3-lienze@kylinos.cn>
References: <20261210021206.112209-1-lienze@kylinos.cn>
 <20261210021206.112209-3-lienze@kylinos.cn>
X-Mailer: b4 0.16.0

Hi Enze,

On Thu, 10 Dec 2026 10:12:06 +0800 Enze Li wrote:

> Skip instead of fail when any scheme has no stats collected.  An early
> exit of the target does not mean DAMON is broken.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
